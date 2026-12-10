# Routes API à ajouter dans `api.php` (même backend, même base de données)

L'app client utilise le même format que l'admin : `api.php?r=<route>`, header `X-Token`, JSON.

| Méthode | Route (`r=`)        | Corps / query                                                       | Réponse                       |
|---------|---------------------|---------------------------------------------------------------------|-------------------------------|
| POST    | `register`          | `name, phone, email, password`                                      | `{ "token": "..." }`          |
| POST    | `login` (existante) | `email, password`                                                   | `{ "token": "..." }`          |
| GET     | `me`                | –                                                                   | `{id,name,phone,email,orders_count}` |
| PUT     | `me`                | `name, phone`                                                       | `{ok:true}`                   |
| GET     | `services` (existante) | –                                                                | liste des services            |
| GET     | `my_orders`         | –                                                                   | **uniquement** les commandes du client connecté, champs : `id, service, address, status, payment_method, price, paid, date, scheduled_at, vehicle, note, reviewed` |
| POST    | `my_orders`         | `service_id, address, scheduled_at, payment_method, vehicle, note`  | `{id}`                        |
| PUT     | `my_orders?id=`     | `{status:"annulee"}`                                                | `{ok:true}`                   |
| GET     | `reviews` (existante) | –                                                                 | liste des avis                |
| POST    | `reviews`           | `stars, comment, order_id?`                                         | `{ok:true}`                   |

## Règles de sécurité IMPORTANTES (côté PHP)

1. **Rôle** : la table des utilisateurs doit avoir une colonne `role` (`admin` / `client`).
   `register` crée toujours `role = 'client'`.
2. Les routes **admin existantes** (`dashboard`, `orders`, `clients`, `PUT/POST/DELETE services`,
   `DELETE reviews`) doivent refuser (HTTP 403) un token dont le rôle n'est pas `admin`,
   sinon un client pourrait lire toutes les commandes.
3. `my_orders` : filtrer par l'utilisateur du token (`WHERE client_id = :uid`), jamais par un id envoyé par l'app.
4. `POST my_orders` : le serveur récupère le **prix depuis la table `services`** (ne jamais faire confiance au prix envoyé),
   met `status = 'nouvelle'`, `paid = 0`, `client_id` = utilisateur du token.
5. `PUT my_orders` : n'autoriser que `annulee`, uniquement sur ses propres commandes en statut `nouvelle` ou `confirmee`.
6. `POST reviews` : si `order_id` est fourni, vérifier qu'elle appartient au client et qu'elle est `terminee`.
7. Mots de passe : `password_hash()` / `password_verify()`.

## Squelette PHP (à adapter aux noms réels de vos tables/helpers)

```php
case 'register':
  $b = json_decode(file_get_contents('php://input'), true);
  if (empty($b['name']) || empty($b['email']) || strlen($b['password'] ?? '') < 6) fail(400, 'Données invalides');
  $st = $db->prepare('SELECT id FROM users WHERE email = ?'); $st->execute([$b['email']]);
  if ($st->fetch()) fail(409, 'Email déjà utilisé');
  $db->prepare('INSERT INTO users(name,phone,email,password,role) VALUES(?,?,?,?,"client")')
     ->execute([$b['name'], $b['phone'] ?? '', $b['email'], password_hash($b['password'], PASSWORD_DEFAULT)]);
  $token = make_token($db->lastInsertId());   // même fonction que dans 'login'
  out(['token' => $token]);

case 'my_orders':
  $u = require_user();                         // lit X-Token, renvoie l'utilisateur
  if ($method === 'GET') {
    $st = $db->prepare('SELECT o.*, (SELECT COUNT(*) FROM reviews r WHERE r.order_id = o.id) AS reviewed
                        FROM orders o WHERE o.client_id = ? ORDER BY o.date DESC');
    $st->execute([$u['id']]); out($st->fetchAll());
  }
  if ($method === 'POST') {
    $b = json_decode(file_get_contents('php://input'), true);
    $s = $db->prepare('SELECT name, price FROM services WHERE id = ?'); $s->execute([$b['service_id']]);
    $svc = $s->fetch() ?: fail(404, 'Service introuvable');
    $db->prepare('INSERT INTO orders(client_id,client_name,service,price,address,scheduled_at,payment_method,vehicle,note,status,paid,date)
                  VALUES(?,?,?,?,?,?,?,?,?,"nouvelle",0,NOW())')
       ->execute([$u['id'],$u['name'],$svc['name'],$svc['price'],$b['address'],$b['scheduled_at'],$b['payment_method'],$b['vehicle'] ?? '',$b['note'] ?? '']);
    out(['id' => $db->lastInsertId()]);
  }
  if ($method === 'PUT') {
    $db->prepare('UPDATE orders SET status="annulee" WHERE id=? AND client_id=? AND status IN ("nouvelle","confirmee")')
       ->execute([$_GET['id'], $u['id']]);
    out(['ok' => true]);
  }
```

Colonnes à ajouter si elles n'existent pas : `orders.client_id`, `orders.scheduled_at DATETIME`, `orders.vehicle VARCHAR(120)`,
`orders.note TEXT`, `reviews.order_id INT NULL`, `users.role`.

import 'package:flutter/material.dart';
import '../core/constants.dart';
import '../core/l10n.dart';
import '../models/review_model.dart';
import '../services/client_api_service.dart';
import '../widgets/common.dart';
import '../widgets/review_sheet.dart';

class ReviewsPage extends StatefulWidget {
  const ReviewsPage({super.key});
  @override
  State<ReviewsPage> createState() => _ReviewsPageState();
}

class _ReviewsPageState extends State<ReviewsPage> {
  late Future<List<ReviewModel>> future = ClientApi().reviews();

  Future<void> _refresh() async {
    setState(() => future = ClientApi().reviews());
    await future.catchError((_) => <ReviewModel>[]);
  }

  Future<void> _add() async {
    if (await showReviewSheet(context)) {
      if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(t('thanks_review'))));
      _refresh();
    }
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        backgroundColor: Colors.transparent,
        floatingActionButton: FloatingActionButton.extended(onPressed: _add, icon: const Icon(Icons.rate_review_rounded), label: Text(t('leave_review'))),
        body: PageBody(
          maxWidth: 700,
          child: RefreshIndicator(
            onRefresh: _refresh,
            child: FutureBuilder<List<ReviewModel>>(
              future: future,
              builder: (_, snap) {
                final list = snap.data ?? [];
                final avg = list.isEmpty ? 0.0 : list.fold<int>(0, (a, r) => a + r.stars) / list.length;
                return ListView(padding: const EdgeInsets.fromLTRB(16, 16, 16, 90), children: [
                  PageTitle(title: t('reviews_title_u'), subtitle: list.isEmpty ? '' : tn('review_count', list.length)),
                  const SizedBox(height: 16),
                  if (snap.connectionState != ConnectionState.done)
                    const Padding(padding: EdgeInsets.all(40), child: Center(child: CircularProgressIndicator()))
                  else if (snap.hasError)
                    Padding(padding: const EdgeInsets.only(top: 40), child: EmptyState(icon: Icons.wifi_off_rounded, text: '${snap.error}'))
                  else if (list.isEmpty)
                    Padding(padding: const EdgeInsets.only(top: 40), child: EmptyState(icon: Icons.star_outline_rounded, text: t('no_reviews_yet')))
                  else ...[
                    SoftCard(
                      child: Row(children: [
                        Text(avg.toStringAsFixed(1), style: const TextStyle(fontSize: 38, fontWeight: FontWeight.w800, color: kInk)),
                        const SizedBox(width: 14),
                        Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                          StarsRow(avg.round(), size: 22),
                          const SizedBox(height: 2),
                          Text(t('avg_rating'), style: const TextStyle(color: kMuted)),
                        ]),
                      ]),
                    ),
                    const SizedBox(height: 12),
                    for (final r in list)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: SoftCard(
                          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                            Row(children: [
                              InitialAvatar(r.clientName),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                                  Text(r.clientName, style: const TextStyle(fontWeight: FontWeight.w800, color: kInk)),
                                  Text(ago(r.date), style: const TextStyle(color: kMuted, fontSize: 12)),
                                ]),
                              ),
                              StarsRow(r.stars),
                            ]),
                            const SizedBox(height: 10),
                            Text(r.comment.isEmpty ? t('no_comment') : r.comment, style: const TextStyle(color: kInk, height: 1.4)),
                          ]),
                        ),
                      ),
                  ],
                ]);
              },
            ),
          ),
        ),
      );
}

import 'package:flutter/foundation.dart' show kDebugMode;
import 'package:flutter/material.dart';
import '../core/constants.dart';
import '../core/l10n.dart';
import '../models/service_model.dart';
import '../services/chat_service.dart';
import '../services/client_api_service.dart';

class ChatPage extends StatefulWidget {
  const ChatPage({super.key});
  @override
  State<ChatPage> createState() => _ChatPageState();
}

class _ChatPageState extends State<ChatPage> {
  final api = ChatService();
  final input = TextEditingController();
  final scroll = ScrollController();
  final msgs = <ChatMessage>[];
  List<ServiceModel> services = [];
  bool busy = false;

  @override
  void initState() {
    super.initState();
    ClientApi().services().then((v) => services = v).catchError((_) => services);
  }

  void _down() => WidgetsBinding.instance.addPostFrameCallback((_) {
        if (scroll.hasClients) scroll.animateTo(scroll.position.maxScrollExtent + 120, duration: const Duration(milliseconds: 250), curve: Curves.easeOut);
      });

  Future<void> send([String? preset]) async {
    final text = (preset ?? input.text).trim();
    if (text.isEmpty || busy) return;
    input.clear();
    setState(() {
      msgs.removeWhere((m) => m.isError);
      msgs.add(ChatMessage(text, fromUser: true));
      busy = true;
    });
    _down();
    try {
      final r = await api.ask(msgs, services);
      msgs.add(ChatMessage(r));
    } catch (e) {
      // En mode debug on affiche la vraie cause pour diagnostiquer
      final detail = kDebugMode ? '\n(${e.toString().replaceFirst('Exception: ', '')})' : '';
      msgs.add(ChatMessage('${t('chat_error')}$detail', isError: true));
    }
    if (mounted) setState(() => busy = false);
    _down();
  }

  Future<void> retry() async {
    final last = msgs.lastWhere((m) => m.fromUser, orElse: () => const ChatMessage(''));
    if (last.text.isEmpty) return;
    setState(() => msgs.removeWhere((m) => m.isError || m == last));
    await send(last.text);
  }

  @override
  Widget build(BuildContext context) {
    final showSuggestions = msgs.isEmpty;
    return Scaffold(
      backgroundColor: const Color(0xFFF4F7FD),
      appBar: AppBar(
        titleSpacing: 0,
        title: Row(children: [
          Container(
            width: 40,
            height: 40,
            decoration: const BoxDecoration(color: kYellow, shape: BoxShape.circle),
            child: const Icon(Icons.smart_toy_rounded, color: kNavy),
          ),
          const SizedBox(width: 10),
          Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(t('chat_title'), style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 16)),
            Row(children: [
              const CircleAvatar(radius: 4, backgroundColor: Color(0xFF2BD67B)),
              const SizedBox(width: 5),
              Text(t('chat_online'), style: const TextStyle(fontSize: 12, color: kMuted)),
            ]),
          ]),
        ]),
      ),
      body: Column(children: [
        Expanded(
          child: ListView(controller: scroll, padding: const EdgeInsets.fromLTRB(14, 16, 14, 8), children: [
            _Bubble(ChatMessage(t('chat_welcome'))),
            if (showSuggestions)
              Padding(
                padding: const EdgeInsets.only(top: 6),
                child: Wrap(spacing: 8, runSpacing: 8, children: [
                  for (final k in ['chat_s1', 'chat_s2', 'chat_s3', 'chat_s4'])
                    ActionChip(
                      label: Text(t(k), style: const TextStyle(fontSize: 13, color: kNavy, fontWeight: FontWeight.w600)),
                      backgroundColor: Colors.white,
                      side: const BorderSide(color: kLine),
                      onPressed: () => send(t(k)),
                    ),
                ]),
              ),
            for (final m in msgs) _Bubble(m, onRetry: m.isError ? retry : null),
            if (busy) const _Typing(),
          ]),
        ),
        SafeArea(
          top: false,
          child: Container(
            padding: const EdgeInsets.fromLTRB(12, 8, 12, 10),
            decoration: const BoxDecoration(color: Colors.white, boxShadow: kSoftShadow),
            child: Row(children: [
              Expanded(
                child: TextField(
                  controller: input,
                  minLines: 1,
                  maxLines: 4,
                  maxLength: 500,
                  textInputAction: TextInputAction.send,
                  onSubmitted: (_) => send(),
                  decoration: InputDecoration(
                    hintText: t('chat_hint'),
                    counterText: '',
                    filled: true,
                    fillColor: const Color(0xFFF4F7FD),
                    contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(24), borderSide: BorderSide.none),
                    enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(24), borderSide: BorderSide.none),
                    focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(24), borderSide: BorderSide.none),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              GestureDetector(
                onTap: () => send(),
                child: Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(color: busy ? kLine : kYellow, shape: BoxShape.circle),
                  child: Icon(Icons.send_rounded, color: kNavy, textDirection: TextDirection.ltr),
                ),
              ),
            ]),
          ),
        ),
      ]),
    );
  }
}

class _Bubble extends StatelessWidget {
  final ChatMessage m;
  final VoidCallback? onRetry;
  const _Bubble(this.m, {this.onRetry});

  @override
  Widget build(BuildContext context) {
    final me = m.fromUser;
    return Align(
      alignment: me ? AlignmentDirectional.centerEnd : AlignmentDirectional.centerStart,
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 4),
        constraints: BoxConstraints(maxWidth: MediaQuery.of(context).size.width * .78),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        decoration: BoxDecoration(
          color: me ? kNavy : (m.isError ? kRedSoft : Colors.white),
          borderRadius: BorderRadiusDirectional.only(
            topStart: const Radius.circular(18),
            topEnd: const Radius.circular(18),
            bottomStart: Radius.circular(me ? 18 : 4),
            bottomEnd: Radius.circular(me ? 4 : 18),
          ),
          boxShadow: kSoftShadow,
        ),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisSize: MainAxisSize.min, children: [
          SelectableText(m.text, style: TextStyle(height: 1.4, fontSize: 14.5, color: me ? Colors.white : (m.isError ? kRed : kInk))),
          if (onRetry != null)
            TextButton.icon(
              style: TextButton.styleFrom(padding: EdgeInsets.zero, minimumSize: const Size(0, 30), foregroundColor: kRed),
              onPressed: onRetry,
              icon: const Icon(Icons.refresh_rounded, size: 18),
              label: Text(t('chat_retry')),
            ),
        ]),
      ),
    );
  }
}

class _Typing extends StatefulWidget {
  const _Typing();
  @override
  State<_Typing> createState() => _TypingState();
}

class _TypingState extends State<_Typing> with SingleTickerProviderStateMixin {
  late final c = AnimationController(vsync: this, duration: const Duration(milliseconds: 1000))..repeat();
  @override
  void dispose() {
    c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Align(
        alignment: AlignmentDirectional.centerStart,
        child: Container(
          margin: const EdgeInsets.symmetric(vertical: 4),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(18), boxShadow: kSoftShadow),
          child: AnimatedBuilder(
            animation: c,
            builder: (_, __) => Row(mainAxisSize: MainAxisSize.min, children: [
              for (var i = 0; i < 3; i++)
                Container(
                  margin: const EdgeInsets.symmetric(horizontal: 2.5),
                  width: 8,
                  height: 8,
                  decoration: BoxDecoration(color: kBlue.withOpacity(.25 + .75 * (((c.value * 3 - i) % 3) < 1 ? 1 - ((c.value * 3 - i) % 3) : 0)), shape: BoxShape.circle),
                ),
            ]),
          ),
        ),
      );
}

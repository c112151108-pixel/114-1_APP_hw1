import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: ShowHidePage(),
    );
  }
}

class ShowHidePage extends StatefulWidget {
  const ShowHidePage({super.key});

  @override
  State<ShowHidePage> createState() => _ShowHidePageState();
}

class _ShowHidePageState extends State<ShowHidePage> {
  bool _visible = false;

  final String _text = '''
Hello World! 我是資工系三年級學生，
平常喜歡打打遊戲、追追劇，雖然已經大三了，但其實對未來還是沒什麼想法，
也不知道從甚麼時候開始，讀書變成是為了升學而讀，一路這樣走來，雖然對目前學的專業科目沒什麼反感，
但實在也沒什麼想更精進的想法，也只能就這樣繼續走下去吧，走一步看一步了。
                        ''';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('自傳APP')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () => setState(() => _visible = !_visible),
                child: const Text('顯示 / 隱藏'),
              ),
            ),
            const SizedBox(height: 12),
            // 動畫展開/收起
            AnimatedCrossFade(
              duration: const Duration(milliseconds: 200),
              crossFadeState:
              _visible ? CrossFadeState.showFirst : CrossFadeState.showSecond,
              firstChild: Expanded(
                child: Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.grey.shade100,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: Colors.grey.shade300),
                  ),
                  child: SingleChildScrollView(
                    child: Text(
                      _text,
                      style: const TextStyle(fontSize: 16, height: 1.4),
                    ),
                  ),
                ),
              ),
              // 隱藏時用個占位，讓區塊完全收起
              secondChild: const SizedBox.shrink(),
            ),
          ],
        ),
      ),
    );
  }
}

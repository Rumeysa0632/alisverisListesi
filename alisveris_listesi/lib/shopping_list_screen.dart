import 'package:flutter/material.dart';

class Urun {
  String ad;
  bool alindiMi;

  Urun({required this.ad, this.alindiMi = false});
}

class ShoppingListScreen extends StatefulWidget {
  const ShoppingListScreen({super.key});

  @override
  State<ShoppingListScreen> createState() => _ShoppingListScreenState();
}

class _ShoppingListScreenState extends State<ShoppingListScreen> {
  final List<Urun> _urunler = [];
  final TextEditingController _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _urunEkle() {
    final temizMetin = _controller.text.trim();
    if (temizMetin.isNotEmpty) {
      setState(() {
        _urunler.add(Urun(ad: temizMetin));
      });
      _controller.clear();
    }
  }

  void _urunSil(int index) {
    setState(() {
      _urunler.removeAt(index);
    });
  }

  void _durumDegistir(int index, bool? yeniDeger) {
    setState(() {
      _urunler[index].alindiMi = yeniDeger ?? false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final kalanUrunSayisi = _urunler.where((u) => !u.alindiMi).length;

    return Scaffold(
      appBar: AppBar(
        title: Text("Alışveriş Listesi ($kalanUrunSayisi Kalan)"),
        centerTitle: true,
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
        actions: [
          if (_urunler.isNotEmpty)
            IconButton(
              tooltip: "Tümünü Temizle",
              icon: const Icon(Icons.delete_sweep),
              onPressed: () {
                setState(() {
                  _urunler.clear();
                });
              },
            ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _controller,
                    onSubmitted: (_) => _urunEkle(),
                    decoration: const InputDecoration(
                      labelText: "Ne alınacak?",
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                ElevatedButton(
                  onPressed: _urunEkle,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.teal,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 18,
                    ),
                  ),
                  child: const Text("Ekle"),
                ),
              ],
            ),
            const SizedBox(height: 20),
            if (_urunler.isEmpty)
              const Expanded(
                child: Center(
                  child: Text(
                    "Listeniz şu an boş.\nYukarıdan yeni ürün ekleyebilirsiniz.",
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.grey, fontSize: 16),
                  ),
                ),
              )
            else
              Expanded(
                child: ListView.builder(
                  itemCount: _urunler.length,
                  itemBuilder: (context, index) {
                    final urun = _urunler[index];
                    return Card(
                      margin: const EdgeInsets.only(bottom: 8),
                      child: CheckboxListTile(
                        value: urun.alindiMi,
                        activeColor: Colors.teal,
                        onChanged: (deger) => _durumDegistir(index, deger),
                        title: Text(
                          urun.ad,
                          style: TextStyle(
                            decoration: urun.alindiMi
                                ? TextDecoration.lineThrough
                                : TextDecoration.none,
                            color: urun.alindiMi ? Colors.grey : Colors.black87,
                          ),
                        ),
                        secondary: IconButton(
                          icon: const Icon(
                            Icons.delete_outline,
                            color: Colors.redAccent,
                          ),
                          onPressed: () => _urunSil(index),
                        ),
                      ),
                    );
                  },
                ),
              ),
          ],
        ),
      ),
    );
  }
}


import 'package:material_ui/material_ui.dart';

class HerMessageBubble extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 15),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            decoration: BoxDecoration(
              color: colors.secondary,
              borderRadius: BorderRadius.circular(25),
            ),
            height: 50,
            width: 315,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              child: Text(
                'Laboris nulla eiusmod velit tempor nulla est.',
                style: TextStyle(color: Colors.white),
              ),
            ),
          ),
          SizedBox(height: 10),
          _ImageBublle(),
          SizedBox(height: 5),
        ],
      ),
    );
  }
}

class _ImageBublle extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return ClipRRect(
      borderRadius: BorderRadius.circular(30),
      child: Image.network(
        'https://media1.tenor.com/m/0_YDktK6QDsAAAAd/luis-rubiales-dimitir.gif',
        webHtmlElementStrategy: WebHtmlElementStrategy.prefer,
        width: size.width * 0.2,
        height: 150,
        fit: BoxFit.cover,
        loadingBuilder: (context, child, loadingProgress) {
          if (loadingProgress == null) return child;
          return Center(
            child: CircularProgressIndicator(
              value: loadingProgress.expectedTotalBytes != null
                  ? loadingProgress.cumulativeBytesLoaded /
                        loadingProgress.expectedTotalBytes!
                  : null
            ),
          );
        },
      ),
    );
  }
}

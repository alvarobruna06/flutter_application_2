import 'package:material_ui/material_ui.dart';

class MyMessageBubble extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 15),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Container(
            decoration: BoxDecoration(
              color: colors.primary,
              borderRadius: BorderRadius.circular(25)
            ),
            height: 50,
            width: 315,
            child: 
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                child: Text('Laboris nulla eiusmod velit tempor nulla est.',
                  style: TextStyle(color: Colors.white),
                ),
              ),
          ),
          SizedBox(
            height: 10,
          )
        ],
      ),
    );
  }
}
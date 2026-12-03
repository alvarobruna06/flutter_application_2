import 'package:material_ui/material_ui.dart';

class MessageFieldBox extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    final textController = TextEditingController();
    final size = MediaQuery.of(context).size;
    final colors = Theme.of(context).colorScheme;

    return TextFormField(
      controller: textController,
      decoration: InputDecoration(
        filled: true,
        suffixIcon: IconButton(
          onPressed: () {
            print('Enviado');
          },
          icon: Icon(Icons.send_outlined),
        ),
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(color: colors.primary),
          borderRadius: BorderRadius.circular(20),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(color: colors.primary),
          borderRadius: BorderRadius.circular(20),
        ),
      ),
      onFieldSubmitted: (value) {
        print('OnFieldSubmitted $value');
        textController.clear();
      },
      onChanged: (value) {
        print('OnChanged $value');
      },
    );
  }
}

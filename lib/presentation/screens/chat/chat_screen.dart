import 'package:flutter_application_2/presentation/widgets/chat/her_message_bubble.dart';
import 'package:flutter_application_2/presentation/widgets/chat/my_message_bubble.dart';
import 'package:flutter_application_2/presentation/widgets/shared/message_field_box.dart';
import 'package:material_ui/material_ui.dart';

class ChatScreen extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: Padding(
          padding: const EdgeInsets.all(8.0),
          child: CircleAvatar(
            backgroundImage: NetworkImage(
              'https://fotografias-2.larazon.es/clipping/cmsimages02/2026/11/29/7D39539C-4B63-4E53-A949-2EE965FD48FC/meme-feijoo-anotop_98.jpg?crop%3D1179%2C663%2Cx0%2Cy254%26width%3D1900%26height%3D1069%26optimize%3Dlow%26format%3Dwebply',
            ),
          ),
        ),
        title: Text('Mi amor ❤️'),
        centerTitle: false,
      ),
      body: _ChatView(),
    );
  }
}

class _ChatView extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10),
        child: Column(
          children: [
            Expanded(
                child: ListView.builder(
                    itemCount: 100,
                    itemBuilder: (context, index) {
                      return ( index % 2 == 0 )
                        ? const HerMessageBubble()
                        : const MyMessageBubble();
                    }
                )
            ),
            MessageFieldBox()
          ],
        ),
      ),
    );
  }
}
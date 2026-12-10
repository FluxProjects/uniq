import '../../../../controller/navigation/home/beauty_coach_controller.dart';
import '../../../../utils/basic_screen_imports.dart';
import '../../../../backend/model/ai_beauty/chat_model.dart';

class BeautyCoachScreen extends GetView<BeautyCoachController> {
  const BeautyCoachScreen({super.key});

  @override
  Widget build(BuildContext context) {
    if (!Get.isRegistered<BeautyCoachController>()) {
      Get.put(BeautyCoachController());
    }

    return Scaffold(
      backgroundColor: CustomColor.blackColor,
      appBar: PrimaryAppBar(
        appBar: AppBar(),
        title: TitleHeading2Widget(
          text: 'Beauty Coach',
          fontWeight: FontWeight.bold,
          color: CustomColor.primaryLightColor,
          maxLines: 1,
          textOverflow: TextOverflow.ellipsis,
        ),
        backgroundColor: CustomColor.transparentColor,
        elevation: 0,
        autoLeading: true,
        appbarColor: CustomColor.transparentColor,
      ),
      body: Column(
        children: [
          Expanded(
            child: Obx(
              () => ListView.builder(
                controller: controller.scrollController,
                padding: EdgeInsets.symmetric(
                  horizontal: Dimensions.paddingSize,
                  vertical: Dimensions.heightSize,
                ),
                itemCount: controller.messages.length,
                itemBuilder: (context, index) {
                  final message = controller.messages[index];
                  return _chatBubble(message);
                },
              ),
            ),
          ),
          if (controller.isLoading.value)
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: SizedBox(
                height: 20,
                width: 20,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  color: CustomColor.primaryLightColor,
                ),
              ),
            ),
          _inputArea(context),
        ],
      ),
    );
  }

  Widget _chatBubble(ChatMessage message) {
    bool isUser = message.isUser;
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: isUser
            ? CrossAxisAlignment.end
            : CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: isUser
                ? MainAxisAlignment.end
                : MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (!isUser) ...[
                CircleAvatar(
                  backgroundColor: CustomColor.primaryLightColor,
                  radius: 16,
                  child: Icon(
                    Icons.smart_toy,
                    color: CustomColor.blackColor,
                    size: 18,
                  ),
                ),
                horizontalSpace(8),
              ],
              Flexible(
                child: Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: isUser
                        ? CustomColor.primaryLightColor
                        : Colors.grey[900],
                    borderRadius: BorderRadius.only(
                      topLeft: const Radius.circular(16),
                      topRight: const Radius.circular(16),
                      bottomLeft: Radius.circular(isUser ? 16 : 0),
                      bottomRight: Radius.circular(isUser ? 0 : 16),
                    ),
                    border: Border.all(color: Colors.white10),
                  ),
                  child: Text(
                    message.content,
                    style: TextStyle(
                      color: isUser ? CustomColor.blackColor : Colors.white,
                      fontSize: 15,
                      height: 1.4,
                    ),
                    textDirection: message.isArabic
                        ? TextDirection.rtl
                        : TextDirection.ltr,
                  ),
                ),
              ),
              if (isUser) ...[
                horizontalSpace(8),
                const CircleAvatar(
                  backgroundColor: Colors.grey,
                  radius: 16,
                  child: Icon(Icons.person, color: Colors.white, size: 18),
                ),
              ],
            ],
          ),
          Padding(
            padding: EdgeInsets.only(
              top: 4,
              left: isUser ? 0 : 40,
              right: isUser ? 40 : 0,
            ),
            child: Text(
              message.formattedTime,
              style: TextStyle(
                color: Colors.white.withOpacity(0.4),
                fontSize: 10,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _inputArea(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(
        left: 16,
        right: 16,
        top: 12,
        bottom: MediaQuery.of(context).padding.bottom + 12,
      ),
      decoration: BoxDecoration(
        color: Colors.grey[900],
        border: const Border(top: BorderSide(color: Colors.white10)),
      ),
      child: Row(
        children: [
          Expanded(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                color: CustomColor.blackColor,
                borderRadius: BorderRadius.circular(25),
                border: Border.all(color: Colors.white10),
              ),
              child: TextField(
                controller: controller.inputController,
                cursorColor: CustomColor.primaryLightColor,
                style: const TextStyle(color: Colors.white),
                decoration: const InputDecoration(
                  hintText: 'Ask your beauty coach...',
                  hintStyle: TextStyle(color: Colors.white38),
                  border: InputBorder.none,
                ),
                onSubmitted: (_) => controller.sendMessage(),
              ),
            ),
          ),
          horizontalSpace(12),
          GestureDetector(
            onTap: controller.sendMessage,
            child: Container(
              height: 48,
              width: 48,
              decoration: BoxDecoration(
                color: CustomColor.primaryLightColor,
                shape: BoxShape.circle,
                gradient: const LinearGradient(
                  colors: [Color(0xFFD4AF37), Color(0xFFFFD700)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: const Icon(
                Icons.send,
                color: CustomColor.blackColor,
                size: 20,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

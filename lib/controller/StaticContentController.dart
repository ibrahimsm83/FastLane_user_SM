import 'package:get/get.dart';
import '../core/network/network_managers.dart';
import '../export_fastilne_user.dart';

enum StaticContentType { terms, privacy, about, faqs }

class StaticContentController extends GetxController {
  final NetworkManagers networkManager = Get.find();

  var isLoading = false.obs;
  var content = Rxn<StaticContent>();

  Future<void> fetchStaticContent(StaticContentType type) async {
    isLoading.value = true;
    try {
      // Map enum to API type string
      final typeString = {
        StaticContentType.terms: "tc",
        StaticContentType.privacy: "pp",
        StaticContentType.about: "about",
        StaticContentType.faqs: "faqs",
      }[type]!;

      final response = await networkManager
          .getRequest('user/content?type=$typeString', withAuth: false);
      if (response.data['status'] == 1 && response.data['data'] != null) {
        content.value = StaticContent.fromJson(response.data['data']);
      }
    } catch (e) {
      print("Error: $e");
    } finally {
      isLoading.value = false;
    }
  }
}

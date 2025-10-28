import 'package:get/get.dart';
import '../core/export_core.dart';
import '../export_fastilne_user.dart';
import '../model/attendence_model.dart';
import '../utils/toast_service.dart';

class EventAttendencyController extends GetxController {
  final NetworkManagers networkManager = Get.find();

  final RxString imageBaseUrl = ''.obs;
  final RxBool isLoading = false.obs;
  final RxList<Attendee> attendeesList = <Attendee>[].obs;
  final RxString searchQuery = ''.obs;

  @override
  void onInit() {
    super.onInit();
    // Debounce searchQuery changes to avoid too many rebuilds
    debounce(searchQuery, (_) {
      update(); // or simply refresh filteredAttendees indirectly
    }, time: const Duration(milliseconds: 300));
  }

  /// 🧭 Fetch Attendees API
  Future<void> fetchAttendees(int eventId) async {
    isLoading.value = true;
    try {
      final response =
      await networkManager.getRequest('event/event_attendes_list/${eventId}');

      if (response.data['status'] == 1 && response.data['data'] != null) {
        final List data = response.data['data'];

        final appInfoModel = await SharedPreferencesHelper.getAppInfo();
        if (appInfoModel != null) {
          imageBaseUrl.value = appInfoModel.appImageUrl ?? '';
        }

        // ✅ Parse Model
        attendeesList.value = Attendee.fromList(data);

        if (attendeesList.isNotEmpty) {
          print("✅ Total Attendees: ${attendeesList.length}");
          print("👤 First Attendee: ${attendeesList.first.userName}");
        }
      } else {
        GetToast.show("Error", responce: response.data);
      }
    } catch (e) {
      GetToast.show("Error", e: e);
    } finally {
      isLoading.value = false;
    }
  }

  /// 🔍 Filtered Attendees
  List<Attendee> get filteredAttendees {
    final query = searchQuery.value.trim().toLowerCase();
    if (query.isEmpty) return attendeesList;

    return attendeesList.where((a) {
      final name = a.userName?.toLowerCase() ?? '';
      final tier = a.ticketTier?.toLowerCase() ?? '';
      return name.contains(query) || tier.contains(query);
    }).toList();
  }
}

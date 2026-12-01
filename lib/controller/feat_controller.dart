import 'package:get/get.dart';
import 'package:http/http.dart' as httpp;
import '../modul/feat_model.dart';

class FeatController extends GetxController {
  var isLoading = false.obs;
  var teamList = <Team>[].obs;

  @override
  void onInit() {
    super.onInit();
    getTeam();
  }

  Future<void> getTeam() async {
    try {
      isLoading.value = true; // Aktifkan loading
      final url = Uri.parse("https://www.thesportsdb.com/api/v1/json/123/search_all_teams.php?l=English%20Premier%20League");
      final response = await httpp.get(url);
      isLoading.value = false; // Matikan loading setelah selesai

      if (response.statusCode == 200) {
        final data = premierLeagueModelFromJson(response.body);
        teamList.assignAll(data.teams);
      } else {
        Get.snackbar('Error', 'Failed to get Team');
      }
    } catch (err) {
      isLoading.value = false; // Matikan loading jika error
      Get.snackbar('Error', err.toString());
    }
  }
}
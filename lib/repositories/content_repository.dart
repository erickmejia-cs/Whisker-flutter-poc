import '../core/network/contentstack_client.dart';
import '../models/device.dart';
import '../models/home_page.dart';
import '../models/pet_profile.dart';

class ContentRepository {
  ContentRepository({ContentstackClient? client})
      : _client = client ?? ContentstackClient();

  final ContentstackClient _client;

  Future<HomePageContent> getHomePage() async {
    final entry = await _client.getSingleEntry(
      'home_page',
      referenceFields: ['featured_blogs'],
    );
    if (entry == null) {
      throw ContentstackException('No home_page entry found.');
    }
    return HomePageContent.fromJson(entry);
  }

  Future<List<Device>> getDevices() async {
    final entries = await _client.getEntries('device');
    final devices = entries.map(Device.fromJson).toList()
      ..sort((a, b) => a.sortOrder.compareTo(b.sortOrder));
    return devices;
  }

  Future<List<PetProfile>> getPets() async {
    final entries = await _client.getEntries('pet_profile');
    return entries.map(PetProfile.fromJson).toList();
  }
}

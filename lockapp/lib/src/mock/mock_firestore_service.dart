import 'package:lockapp/src/types/user_model.dart';
import 'package:lockapp/src/types/device_model.dart';
import 'package:lockapp/src/types/enums/user_role.dart';
import 'package:lockapp/src/mock/mock_data.dart';
import 'dart:async';

class MockFirestoreService {
  static String? get currentUserId => mockParentUser.id; // Simulate a logged-in parent

  // ===== USER OPERATIONS =====

  static Future<void> createUser(UserModel user) async {
    await Future.delayed(const Duration(milliseconds: 500));
    mockUsers.add(user);
  }

  static Future<UserModel?> getUser(String userId) async {
    await Future.delayed(const Duration(milliseconds: 200));
    return mockUsers.firstWhere((user) => user.id == userId, orElse: () => null as UserModel);
  }

  static Future<void> updateUser(String userId, Map<String, dynamic> updates) async {
    await Future.delayed(const Duration(milliseconds: 500));
    final index = mockUsers.indexWhere((user) => user.id == userId);
    if (index != -1) {
      // This is a simplified update. In a real mock, you'd apply updates more carefully.
      mockUsers[index] = mockUsers[index].copyWith(
        name: updates['name'] ?? mockUsers[index].name,
        profileImageUrl: updates['profile_image_url'] ?? mockUsers[index].profileImageUrl,
        updatedAt: DateTime.now(),
      );
    }
  }

  static Future<List<UserModel>> getUsersByRole(UserRole role) async {
    await Future.delayed(const Duration(milliseconds: 300));
    return mockUsers.where((user) => user.role == role && user.isActive).toList();
  }

  // ===== DEVICE OPERATIONS =====

  static Future<String> createDevice(DeviceModel device) async {
    await Future.delayed(const Duration(milliseconds: 500));
    final newDevice = device.copyWith(id: 'mock_device_${DateTime.now().millisecondsSinceEpoch}');
    mockDevices.add(newDevice);
    return newDevice.id;
  }

  static Future<DeviceModel?> getDevice(String deviceId) async {
    await Future.delayed(const Duration(milliseconds: 200));
    return mockDevices.firstWhere((device) => device.id == deviceId, orElse: () => null as DeviceModel);
  }

  static Future<List<DeviceModel>> getUserDevices(String userId) async {
    await Future.delayed(const Duration(milliseconds: 300));
    return mockDevices.where((device) => device.userId == userId).toList();
  }

  static Future<void> updateDevice(String deviceId, Map<String, dynamic> updates) async {
    await Future.delayed(const Duration(milliseconds: 500));
    final index = mockDevices.indexWhere((device) => device.id == deviceId);
    if (index != -1) {
      mockDevices[index] = mockDevices[index].copyWith(
        deviceName: updates['device_name'] ?? mockDevices[index].deviceName,
        status: updates['status'] != null ? DeviceStatusExtension.fromString(updates['status']) : mockDevices[index].status,
        isOnline: updates['is_online'] ?? mockDevices[index].isOnline,
        lastSeen: updates['last_seen'] ?? mockDevices[index].lastSeen,
        updatedAt: DateTime.now(),
      );
    }
  }

  static Future<void> updateDeviceOnlineStatus(String deviceId, bool isOnline) async {
    await updateDevice(deviceId, {
      'is_online': isOnline,
      'last_seen': DateTime.now(),
    });
  }

  static Future<void> deleteDevice(String deviceId) async {
    await Future.delayed(const Duration(milliseconds: 500));
    mockDevices.removeWhere((device) => device.id == deviceId);
  }

  static Future<DeviceModel?> getDeviceByDeviceId(String deviceId) async {
    await Future.delayed(const Duration(milliseconds: 200));
    return mockDevices.firstWhere((device) => device.deviceId == deviceId, orElse: () => null as DeviceModel);
  }

  // ===== DEVICE PAIRING OPERATIONS (Simplified) =====
  static Future<String> createDevicePairing({
    required String parentDeviceId,
    required String childDeviceId,
    required String parentUserId,
    required String childUserId,
  }) async {
    await Future.delayed(const Duration(milliseconds: 500));
    return 'mock_pairing_${DateTime.now().millisecondsSinceEpoch}';
  }

  static Future<List<Map<String, dynamic>>> getDevicePairings(String userId) async {
    await Future.delayed(const Duration(milliseconds: 300));
    return []; // Simplified: no mock pairings for now
  }

  static Future<void> updatePairingStatus(String pairingId, String status) async {
    await Future.delayed(const Duration(milliseconds: 500));
    // No-op for mock
  }

  // ===== APP LIST OPERATIONS (Simplified) =====
  static Future<void> addAppToDevice({
    required String deviceId,
    required String packageName,
    required String appName,
    String? version,
    String? iconUrl,
    String? category,
    bool isSystemApp = false,
  }) async {
    await Future.delayed(const Duration(milliseconds: 500));
    // No-op for mock
  }

  static Future<List<Map<String, dynamic>>> getDeviceApps(String deviceId) async {
    await Future.delayed(const Duration(milliseconds: 300));
    return []; // Simplified: no mock apps for now
  }

  static Future<void> updateAppLockStatus({
    required String deviceId,
    required String packageName,
    required bool isLocked,
  }) async {
    await Future.delayed(const Duration(milliseconds: 500));
    // No-op for mock
  }

  // ===== LOCK COMMANDS OPERATIONS (Simplified) =====
  static Future<String> sendLockCommand({
    required String parentDeviceId,
    required String childDeviceId,
    required String appPackageName,
    required String commandType,
  }) async {
    await Future.delayed(const Duration(milliseconds: 500));
    return 'mock_command_${DateTime.now().millisecondsSinceEpoch}';
  }

  static Future<List<Map<String, dynamic>>> getPendingLockCommands(String deviceId) async {
    await Future.delayed(const Duration(milliseconds: 300));
    return []; // Simplified: no mock commands for now
  }

  static Future<void> updateLockCommandStatus(String commandId, String status) async {
    await Future.delayed(const Duration(milliseconds: 500));
    // No-op for mock
  }

  // ===== USAGE STATS OPERATIONS (Simplified) =====
  static Future<void> addUsageStat({
    required String deviceId,
    required String userId,
    required String appPackageName,
    required String appName,
    required DateTime usageDate,
    required int totalTimeMinutes,
    required int openCount,
  }) async {
    await Future.delayed(const Duration(milliseconds: 500));
    // No-op for mock
  }

  static Future<List<Map<String, dynamic>>> getUsageStats({
    required String deviceId,
    DateTime? startDate,
    DateTime? endDate,
  }) async {
    await Future.delayed(const Duration(milliseconds: 300));
    return []; // Simplified: no mock usage stats for now
  }

  // ===== REAL-TIME LISTENERS (Simplified) =====
  static Stream<UserModel?> listenToUser(String userId) {
    return Stream.value(mockUsers.firstWhere((user) => user.id == userId, orElse: () => null as UserModel))
        .asBroadcastStream();
  }

  static Stream<List<DeviceModel>> listenToUserDevices(String userId) {
    return Stream.value(mockDevices.where((device) => device.userId == userId).toList())
        .asBroadcastStream();
  }

  static Stream<List<Map<String, dynamic>>> listenToDeviceApps(String deviceId) {
    return Stream.value([]); // Simplified
  }

  static Stream<List<Map<String, dynamic>>> listenToPendingLockCommands(String deviceId) {
    return Stream.value([]); // Simplified
  }
}
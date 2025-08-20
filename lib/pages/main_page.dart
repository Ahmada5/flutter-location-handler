import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:getlatlong/controller/homepage_controller.dart';

class MainPage extends StatelessWidget {
  final HomepageController controller = Get.put(HomepageController());
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Location Detector'),
        backgroundColor: Colors.blue.shade600,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: Container(
        width: double.infinity,
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            // Connection Status Card
            Obx(() => Card(
              color: controller.isOnline.value ? Colors.green.shade50 : Colors.orange.shade50,
              child: Padding(
                padding: EdgeInsets.all(16),
                child: Row(
                  children: [
                    Icon(
                      controller.isOnline.value ? Icons.wifi : Icons.wifi_off,
                      color: controller.isOnline.value ? Colors.green : Colors.orange,
                    ),
                    SizedBox(width: 10),
                    Text(
                      controller.isOnline.value ? 'Online Mode' : 'Offline Mode',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                        color: controller.isOnline.value ? Colors.green.shade700 : Colors.orange.shade700,
                      ),
                    ),
                  ],
                ),
              ),
            )),
            
            SizedBox(height: 20),
            
            // Location Status
            Obx(() => Text(
              controller.locationMessage.value,
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey.shade600,
              ),
              textAlign: TextAlign.center,
            )),
            
            SizedBox(height: 30),
            
            // Location Button
            Obx(() => controller.isLoading.value
                ? CircularProgressIndicator()
                : ElevatedButton.icon(
                    onPressed: controller.getUserLocation,
                    icon: Icon(Icons.my_location),
                    label: Text('Get My Location'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue.shade600,
                      foregroundColor: Colors.white,
                      padding: EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(25),
                      ),
                    ),
                  )
            ),
            
            SizedBox(height: 30),
            
            // Location Results
            Obx(() => controller.latitude.value != 0.0
                ? Expanded(
                    child: Card(
                      elevation: 4,
                      child: Padding(
                        padding: EdgeInsets.all(20),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Location Details',
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                                color: Colors.blue.shade700,
                              ),
                            ),
                            Divider(),
                            SizedBox(height: 10),
                            LocationDetailRow(
                              icon: Icons.location_on,
                              label: 'Latitude',
                              value: controller.latitude.value.toStringAsFixed(6),
                            ),
                            SizedBox(height: 15),
                            LocationDetailRow(
                              icon: Icons.location_on,
                              label: 'Longitude', 
                              value: controller.longitude.value.toStringAsFixed(6),
                            ),
                            SizedBox(height: 15),
                            LocationDetailRow(
                              icon: Icons.point_of_sale,
                              label: 'Accuracy',
                              value: '${controller.accuracy.value.toStringAsFixed(1)}m',
                            ),
                            SizedBox(height: 15),
                            LocationDetailRow(
                              icon: controller.isOnline.value ? Icons.wifi : Icons.wifi_off,
                              label: 'Mode',
                              value: controller.isOnline.value ? 'Online' : 'Offline',
                            ),
                            SizedBox(height: 20),
                            Center(
                              child: ElevatedButton.icon(
                                onPressed: controller.resetLocation,
                                icon: Icon(Icons.refresh),
                                label: Text('Reset'),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.grey.shade600,
                                  foregroundColor: Colors.white,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  )
                : Container()
            ),
          ],
        ),
      ),
    );
  }
}

class LocationDetailRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  
  const LocationDetailRow({
    Key? key,
    required this.icon,
    required this.label,
    required this.value,
  }) : super(key: key);
  
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, color: Colors.blue.shade600, size: 20),
        SizedBox(width: 10),
        Text(
          '$label:',
          style: TextStyle(
            fontWeight: FontWeight.w500,
            fontSize: 16,
            color: Colors.grey.shade700,
          ),
        ),
        SizedBox(width: 10),
        Expanded(
          child: Text(
            value,
            style: TextStyle(
              fontSize: 16,
              color: Colors.black87,
            ),
          ),
        ),
      ],
    );
  }
}
import 'dart:io';
import 'package:agro_ganit/controllers/sale_controller.dart';
import 'package:agro_ganit/utils/app_colors.dart';
import 'package:agro_ganit/utils/common_button.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:dotted_border/dotted_border.dart';

class DetailedSalePage extends StatelessWidget {
  final controller = Get.put(SaleController());

  @override
  Widget build(BuildContext context) {
    return GetBuilder<SaleController>(
      builder: (_) => Column(
        children: [
          for (int i = 0; i < controller.cropList.length; i++)
            _CropTile(index: i),
          _AddCropButton(),
          const SizedBox(height: 16),
          _WeightSummary(),
          const SizedBox(height: 16),
          _TransportDetails(),
          const SizedBox(height: 16),
          _BuyerDetails(),
          const SizedBox(height: 16),
          _PaymentDetails(),
          const SizedBox(height: 16),
          _SaleSummary(),
          const SizedBox(height: 16),
          _DateAndNotes(),
          const SizedBox(height: 16),
          _ReceiptUpload(),
          const SizedBox(height: 24),
          Obx(
            () {
              return controller.isLoading.value
                  ? const Center(child: CircularProgressIndicator())
                  : CommonButton(
                      text: 'Save Sale',
                      onTap: () {
                        controller.addDetailedSale();
                      },
                    );
            },
          ),
          const SizedBox(
            height: 20,
          )
          // _SaveButton(),
        ],
      ),
    );
  }
}

// ---------------- Crop Tile ----------------
class _CropTile extends StatelessWidget {
  final int index;
  const _CropTile({required this.index});

  @override
  Widget build(BuildContext context) {
    final c = Get.find<SaleController>();
    final crop = c.cropList[index];
    return Container(
      padding: const EdgeInsets.all(12),
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
          color: Colors.white, borderRadius: BorderRadius.circular(12)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("🌾 Crop #${index + 1}",
              style: const TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          fieldTitle('Select Crop*'),
          DropdownButtonFormField<String>(
            value: crop.crop,
            items: ['Wheat', 'Soybean', 'Chana']
                .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                .toList(),
            decoration: _inputDecoration("Select crop..."),
            onChanged: (val) => {crop.crop = val, c.update()},
          ),
          const SizedBox(height: 12),
          Container(
            decoration: BoxDecoration(
                color: const Color(0xffF9FAFB),
                borderRadius: BorderRadius.circular(10)),
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text("Weight Calculation",
                      style: TextStyle(fontWeight: FontWeight.bold)),
                  Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            subTitle('Number of Bags/Packs'),
                            TextField(
                              style: const TextStyle(
                                fontSize: 14,
                              ),
                              keyboardType: TextInputType.number,
                              decoration: _inputDecoration("Bags"),
                              onChanged: (val) => {
                                crop.bags = int.tryParse(val) ?? 0,
                                c.update()
                              },
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            subTitle('Weight per Bag (kg)'),
                            TextField(
                              style: const TextStyle(
                                fontSize: 14,
                              ),
                              keyboardType: TextInputType.number,
                              decoration: _inputDecoration("Weight/bag (kg)"),
                              onChanged: (val) => {
                                crop.weightPerBag = double.tryParse(val) ?? 0,
                                c.update()
                              },
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 15),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text("Total Weight: ",
                          style: TextStyle(fontWeight: FontWeight.w500)),
                      Text("${crop.totalWeight.toStringAsFixed(2)} kg",
                          style: const TextStyle(color: Colors.green)),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 15),
          const Text("Price Details",
              style: TextStyle(fontWeight: FontWeight.bold)),
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    subTitle('Rate per kg (₹)'),
                    TextField(
                      keyboardType: TextInputType.number,
                      decoration: _inputDecoration("Rate/kg"),
                      style: const TextStyle(
                        fontSize: 14,
                      ),
                      onChanged: (val) => {
                        crop.ratePerKg = double.tryParse(val) ?? 0,
                        c.update()
                      },
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    subTitle('Total Amount'),
                    Container(
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                          color: const Color(0xffF9FAFB),
                          borderRadius: BorderRadius.circular(10)),
                      child: Text("₹ ${crop.totalAmount.toStringAsFixed(2)}",
                          style: const TextStyle(
                              fontWeight: FontWeight.bold, fontSize: 14)),
                    ),
                  ],
                ),
              ),
            ],
          )
        ],
      ),
    );
  }
}

// ---------------- Weight Summary ----------------
class _WeightSummary extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final c = Get.find<SaleController>();
    return _sectionCard(
      title: "⚖️ Weight Summary",
      child: Container(
          decoration: BoxDecoration(
              color: const Color(0xffF9FAFB),
              borderRadius: BorderRadius.circular(10)),
          child: Padding(
            padding: const EdgeInsets.all(12.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text("Total Combined Weight:",
                    style: TextStyle(fontWeight: FontWeight.bold)),
                Text("${c.totalWeight.toStringAsFixed(2)} kg",
                    style: const TextStyle(
                        fontWeight: FontWeight.bold, color: AppColors.primary)),
              ],
            ),
          )),
    );
  }
}

// ---------------- Transport ----------------
class _TransportDetails extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final c = Get.find<SaleController>();
    return _sectionCard(
      title: "🚚 Transport Details",
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        subTitle('Vehicle Type'),
        DropdownButtonFormField<String>(
          value: c.vehicleType,
          items: ['Tractor', 'Truck', 'Tempo']
              .map((e) => DropdownMenuItem(value: e, child: Text(e)))
              .toList(),
          decoration: _inputDecoration("Vehicle Type"),
          onChanged: (val) => {c.vehicleType = val, c.update()},
        ),
        const SizedBox(height: 12),
        subTitle('Vehicle Number'),
        TextField(
          decoration: _inputDecoration("Vehicle Number"),
          onChanged: (val) => {c.vehicleNumber = val},
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  subTitle('Transport Cost (₹)'),
                  TextField(
                    decoration: _inputDecoration("₹ 0.00"),
                    keyboardType: TextInputType.number,
                    onChanged: (val) => {
                      c.transportCost = double.tryParse(val) ?? 0,
                      c.update()
                    },
                  ),
                ],
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  subTitle('Loading/Unloading (₹)'),
                  TextField(
                    decoration: _inputDecoration("₹ 0.00"),
                    keyboardType: TextInputType.number,
                    onChanged: (val) =>
                        {c.loadingCost = double.tryParse(val) ?? 0, c.update()},
                  ),
                ],
              ),
            ),
          ],
        )
      ]),
    );
  }
}

// ---------------- Buyer ----------------
class _BuyerDetails extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final c = Get.find<SaleController>();
    return _sectionCard(
      title: "👤 Buyer Details",
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          subTitle('Buyer Name'),
          TextField(
              decoration: _inputDecoration("Enter buyer Name"),
              onChanged: (v) => c.buyerName = v),
          const SizedBox(height: 10),
          subTitle('Contact Number'),
          TextField(
              decoration: _inputDecoration("Enter phone Number"),
              keyboardType: TextInputType.phone,
              onChanged: (v) => c.contact = v),
          const SizedBox(height: 10),
          subTitle('TMarket/Location'),
          TextField(
              decoration: _inputDecoration("Enter market or location"),
              onChanged: (v) => c.market = v),
        ],
      ),
    );
  }
}

// ---------------- Payment ----------------
class _PaymentDetails extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final c = Get.find<SaleController>();
    return _sectionCard(
      title: "💳 Payment Method",
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: ['Cash', 'UPI', 'Bank', 'Credit'].map((method) {
              final isSelected = c.paymentMethod == method;
              return Expanded(
                child: GestureDetector(
                  onTap: () => {c.paymentMethod = method, c.update()},
                  child: Container(
                    margin: const EdgeInsets.symmetric(horizontal: 4),
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    decoration: BoxDecoration(
                      color: isSelected ? Colors.green.shade100 : Colors.white,
                      border: Border.all(color: Colors.grey),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    alignment: Alignment.center,
                    child: Text(method),
                  ),
                ),
              );
            }).toList(),
          ),
          const SizedBox(
            height: 10,
          ),
          const Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: const [
              Text(
                "Rate History",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                "📈 View Trends",
                style: TextStyle(
                  color: AppColors.primary,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
          const SizedBox(
            height: 5,
          ),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0xFFF8F9FB),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header Row
                // const SizedBox(height: 8),

                // Subheader
                const Text(
                  "Recent rates for selected crops:",
                  style: TextStyle(color: Colors.grey),
                ),
                const SizedBox(height: 12),

                // Rate Rows
                _rateRow("Last 7 days avg:", "₹24.50/kg"),
                _rateRow("Last 30 days avg:", "₹23.75/kg"),
                _rateRow("Current market rate:", "₹25.00/kg", isGreen: true),
              ],
            ),
          ),
          const SizedBox(height: 10),
          subTitle('Payment Notes'),
          TextField(
              decoration: _inputDecoration("Any additional payment details..."),
              onChanged: (v) => c.paymentNotes = v),
        ],
      ),
    );
  }

  Widget _rateRow(String label, String value, {bool isGreen = false}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(fontSize: 14)),
          Text(
            value,
            style: TextStyle(
              fontSize: 14,
              color: isGreen ? AppColors.primary : Colors.black,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

// Rate history

// ---------------- Sale Summary ----------------
class _SaleSummary extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final c = Get.find<SaleController>();
    return _sectionCard(
      title: "📊 Sale Summary",
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Align(
              alignment: Alignment.center,
              child: subTitle('Add crops to see sale summary')),
          const Divider(),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text("Sale Amount:"),
              Text("₹${c.saleAmount.toStringAsFixed(2)}"),
            ],
          ),
          const Divider(),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text("Transport:", style: TextStyle(color: Colors.red)),
              Text("₹${c.transportCost}",
                  style: const TextStyle(color: Colors.red)),
            ],
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text("Loading/Unloading:",
                  style: TextStyle(color: Colors.red)),
              Text("₹${c.loadingCost}",
                  style: const TextStyle(color: Colors.red)),
            ],
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text("Total Expenses:",
                  style: TextStyle(color: Colors.red)),
              Text("₹${c.totalExpense.toStringAsFixed(2)}",
                  style: const TextStyle(color: Colors.red)),
            ],
          ),
          const Divider(),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text("Net Income:",
                  style: TextStyle(fontWeight: FontWeight.bold)),
              Text("₹${c.netIncome.toStringAsFixed(2)}",
                  style: const TextStyle(
                      color: Colors.green, fontWeight: FontWeight.bold)),
            ],
          ),
        ],
      ),
    );
  }
}

// ---------------- Date & Notes ----------------
class _DateAndNotes extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final c = Get.find<SaleController>();
    return _sectionCard(
      title: "🗓️ Date & Notes",
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        subTitle('Date of sale*'),
        InkWell(
          onTap: () async {
            final date = await showDatePicker(
              context: context,
              initialDate: DateTime.now(),
              firstDate: DateTime(2000),
              lastDate: DateTime(2100),
            );
            if (date != null) {
              c.saleDate = date;
              c.update();
            }
          },
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 12),
            decoration: BoxDecoration(
              border: Border.all(color: Colors.grey.shade300),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Text(c.saleDate == null
                ? "Select Date"
                : DateFormat('dd MMM yyyy').format(c.saleDate!)),
          ),
        ),
        const SizedBox(height: 10),
        subTitle('Notes'),
        TextField(
            decoration: _inputDecoration("Additional information"),
            onChanged: (v) => c.notes = v),
      ]),
    );
  }
}

// ---------------- Receipt Upload ----------------
class _ReceiptUpload extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final c = Get.find<SaleController>();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Icon(Icons.add_a_photo_outlined),
            SizedBox(
              width: 5,
            ),
            Text(
              'Receipt Photo',
              style: TextStyle(fontWeight: FontWeight.w500),
            ),
          ],
        ),
        const SizedBox(
          height: 10,
        ),
        DottedBorder(
          borderType: BorderType.RRect,
          radius: const Radius.circular(12),
          dashPattern: [6, 4],
          child: InkWell(
            onTap: c.pickReceipt,
            child: SizedBox(
              width: double.infinity, // 🛠️ FIXED LINE
              height: 140,
              child: Center(
                child: c.receipt == null
                    ? const Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.camera_alt_outlined,
                              size: 36, color: Colors.grey),
                          SizedBox(height: 8),
                          Text("Tap to upload receipt photo"),
                        ],
                      )
                    : Image.file(c.receipt!, height: 100),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

// ---------------- Add Crop Button ----------------
class _AddCropButton extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return InkWell(
       onTap: () {
         Get.find<SaleController>().addCrop();
       },
      child: DottedBorder(
          borderType: BorderType.RRect,
          radius: const Radius.circular(20),
          color: AppColors.primary,
          padding:
              const EdgeInsets.only(left: 20, right: 20, top: 10, bottom: 10),
          child: const Text(
            "+ Add Another Crop",
            style:
                TextStyle(color: AppColors.primary, fontWeight: FontWeight.w500),
          )),
    );

    //
    //   OutlinedButton(
    //   onPressed: () => Get.find<SaleController>().addCrop(),
    //   child: const Text("+ Add Another Crop"),
    // );
  }
}

// ---------------- Save Button ----------------
class _SaveButton extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ElevatedButton.icon(
      onPressed: () =>
          Get.snackbar("Saved", "Sale details saved successfully!"),
      icon: const Icon(Icons.save),
      label: const Text("Save Sale"),
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.green.shade700,
        padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 24),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
    );
  }
}

Widget fieldTitle(
  String title,
) =>
    Padding(
      padding: const EdgeInsets.only(bottom: 6, top: 16),
      child: Text(title,
          style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 14,
              color: AppColors.lightGrey)),
    );
Widget subTitle(
  String title,
) =>
    Padding(
      padding: const EdgeInsets.only(bottom: 6, top: 16),
      child: Text(title,
          style: const TextStyle(fontSize: 12, color: AppColors.lightGrey)),
    );

// ---------------- UI Helpers ----------------
InputDecoration _inputDecoration(String label) {
  return InputDecoration(
    fillColor: Colors.white,
    filled: true,

    hintText: label,
    hintStyle: const TextStyle(
        fontSize: 14,
        color: AppColors.lightGrey,
        fontWeight: FontWeight.normal),
    // labelText: label,
    border: InputBorder.none,
    isDense: true,
    enabledBorder: OutlineInputBorder(
        borderSide: BorderSide(color: Colors.grey.shade300),
        borderRadius: const BorderRadius.all(Radius.circular(18))),
    focusedBorder: OutlineInputBorder(
        borderSide: BorderSide(color: Colors.grey.shade300),
        borderRadius: const BorderRadius.all(
          Radius.circular(18),
        )),
  );
}

Widget _sectionCard({required String title, required Widget child}) {
  return Container(
    width: Get.width,
    padding: const EdgeInsets.all(12),
    decoration: BoxDecoration(
        color: Colors.white, borderRadius: BorderRadius.circular(12)),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        const SizedBox(height: 10),
        child,
      ],
    ),
  );
}

// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:bloc_test/logic/employee_attendance/employee_bloc.dart';
// import 'package:bloc_test/logic/employee_attendance/employee_event.dart';
// import 'package:bloc_test/logic/employee_attendance/employee_state.dart';

// class CheckInCheckOutPage extends StatelessWidget {
//   const CheckInCheckOutPage({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("Employee Check In / Out"),
//         centerTitle: true,
//       ),

//       body: BlocConsumer<EmployeeBloc, EmployeeState>(
//         listener: (context, state) {
//           if (state.message != null) {
//             ScaffoldMessenger.of(
//               context,
//             ).showSnackBar(SnackBar(content: Text(state.message!)));
//           }
//         },

//         builder: (context, state) {
//           final bloc = context.read<EmployeeBloc>();

//           return SingleChildScrollView(
//             padding: const EdgeInsets.all(16),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 const Text("Photo", style: TextStyle(fontSize: 16)),

//                 InkWell(
//                   onTap: () => bloc.add(PickImageEvent()),
//                   child: Container(
//                     height: 180,
//                     width: double.infinity,
//                     margin: const EdgeInsets.only(top: 12),
//                     decoration: BoxDecoration(
//                       color: Colors.grey.shade200,
//                       borderRadius: BorderRadius.circular(12),
//                       border: Border.all(color: Colors.black12),
//                     ),
//                     child: state.selectedImage != null
//                         ? Image.file(state.selectedImage!, fit: BoxFit.cover)
//                         : const Center(child: Text("Tap to Capture Photo")),
//                   ),
//                 ),

//                 const SizedBox(height: 20),

//                 const Text("Odometer Photo", style: TextStyle(fontSize: 16)),

//                 InkWell(
//                   onTap: () => bloc.add(PickOdoImageEvent()),
//                   child: Container(
//                     height: 180,
//                     width: double.infinity,
//                     margin: const EdgeInsets.only(top: 12),
//                     decoration: BoxDecoration(
//                       color: Colors.grey.shade200,
//                       borderRadius: BorderRadius.circular(12),
//                       border: Border.all(color: Colors.black12),
//                     ),
//                     child: state.selectedOdoImage != null
//                         ? Image.file(state.selectedOdoImage!, fit: BoxFit.cover)
//                         : const Center(
//                             child: Text("Tap to Capture Odometer Photo"),
//                           ),
//                   ),
//                 ),

//                 const SizedBox(height: 20),

//                 const Text(
//                   "Select Odometer Value",
//                   style: TextStyle(fontSize: 16),
//                 ),

//                 DropdownButton<String>(
//                   value: state.selectedOdometer,
//                   hint: const Text("Choose value"),
//                   isExpanded: true,
//                   items: bloc.odometerList
//                       .map((e) => DropdownMenuItem(value: e, child: Text(e)))
//                       .toList(),
//                   onChanged: (value) {
//                     bloc.add(SelectOdometerEvent(value!));
//                   },
//                 ),

//                 const SizedBox(height: 20),

//                 if (!state.isCheckedIn)
//                   SizedBox(
//                     width: double.infinity,
//                     child: ElevatedButton(
//                       onPressed: state.isLoading
//                           ? null
//                           : () => bloc.add(CheckinEvent()),
//                       child: state.isLoading
//                           ? const CircularProgressIndicator(color: Colors.white)
//                           : const Text("CHECK IN"),
//                     ),
//                   ),

//                 if (state.isCheckedIn)
//                   SizedBox(
//                     width: double.infinity,
//                     child: ElevatedButton(
//                       onPressed: state.isLoading
//                           ? null
//                           : () => bloc.add(CheckOutEvent()),
//                       style: ElevatedButton.styleFrom(
//                         backgroundColor: Colors.red,
//                       ),
//                       child: state.isLoading
//                           ? const CircularProgressIndicator(color: Colors.white)
//                           : const Text("CHECK OUT"),
//                     ),
//                   ),

//                 const SizedBox(height: 30),

//                 if (state.lastCheckIntime != null)
//                   Text("Last Check-In: ${state.lastCheckIntime}"),

//                 if (state.lastCheckOuttime != null)
//                   Text("Last Check-Out: ${state.lastCheckOuttime}"),
//               ],
//             ),
//           );
//         },
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:bloc_test/logic/employee_attendance/employee_bloc.dart';
import 'package:bloc_test/logic/employee_attendance/employee_event.dart';
import 'package:bloc_test/logic/employee_attendance/employee_state.dart';

class CheckInCheckOutPage extends StatelessWidget {
  const CheckInCheckOutPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Employee Check In / Out"),
        centerTitle: true,
      ),

      body: BlocConsumer<EmployeeBloc, EmployeeState>(
        listener: (context, state) {
          if (state.message != null) {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text(state.message!)));
          }
        },

        builder: (context, state) {
          final bloc = context.read<EmployeeBloc>();

          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "Check-In Details",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 16),

                Row(
                  children: [
                    GestureDetector(
                      onTap: () => bloc.add(PickImageEvent()),
                      child: Container(
                        padding: const EdgeInsets.all(3),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.1),
                              blurRadius: 6,
                              offset: const Offset(0, 3),
                            ),
                          ],
                          border: Border.all(
                            color: Colors.grey.shade300,
                            width: 2,
                          ),
                        ),
                        child: CircleAvatar(
                          radius: 45,
                          backgroundColor: Colors.grey.shade200,
                          backgroundImage: state.selectedImage != null
                              ? FileImage(state.selectedImage!)
                              : null,
                          child: state.selectedImage == null
                              ? Icon(
                                  Icons.camera_alt,
                                  size: 32,
                                  color: Colors.grey.shade600,
                                )
                              : null,
                        ),
                      ),
                    ),

                    const SizedBox(width: 20),

                    GestureDetector(
                      onTap: () => bloc.add(PickOdoImageEvent()),
                      child: Container(
                        padding: const EdgeInsets.all(3),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.1),
                              blurRadius: 6,
                              offset: const Offset(0, 3),
                            ),
                          ],
                          border: Border.all(
                            color: Colors.grey.shade300,
                            width: 2,
                          ),
                        ),
                        child: CircleAvatar(
                          radius: 45,
                          backgroundColor: Colors.grey.shade200,
                          backgroundImage: state.selectedOdoImage != null
                              ? FileImage(state.selectedOdoImage!)
                              : null,
                          child: state.selectedOdoImage == null
                              ? Icon(
                                  Icons.speed,
                                  size: 32,
                                  color: Colors.grey.shade600,
                                )
                              : null,
                        ),
                      ),
                    ),

                    const SizedBox(width: 20),

                    Expanded(
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(color: Colors.grey.shade300),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.05),
                              blurRadius: 5,
                              offset: const Offset(0, 3),
                            ),
                          ],
                        ),
                        child: DropdownButtonHideUnderline(
                          child: DropdownButton<String>(
                            value: state.selectedOdometer,
                            hint: const Text("Odometer"),
                            isExpanded: true,
                            items: bloc.odometerList
                                .map(
                                  (value) => DropdownMenuItem(
                                    value: value,
                                    child: Text(
                                      value,
                                      style: const TextStyle(fontSize: 15),
                                    ),
                                  ),
                                )
                                .toList(),
                            onChanged: (value) {
                              if (value != null) {
                                bloc.add(SelectOdometerEvent(value));
                              }
                            },
                          ),
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 30),

              
                if (!state.isCheckedIn)
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: state.isLoading
                          ? null
                          : () => bloc.add(CheckinEvent()),
                      child: state.isLoading
                          ? const CircularProgressIndicator(color: Colors.white)
                          : const Text("CHECK IN"),
                    ),
                  ),

                if (state.isCheckedIn)
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: state.isLoading
                          ? null
                          : () => bloc.add(CheckOutEvent()),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.red,
                      ),
                      child: state.isLoading
                          ? const CircularProgressIndicator(color: Colors.white)
                          : const Text("CHECK OUT"),
                    ),
                  ),

                const SizedBox(height: 30),

              
                if (state.lastCheckIntime != null)
                  Text(
                    "Last Check-In: ${state.lastCheckIntime}",
                    style: const TextStyle(fontSize: 15),
                  ),

                if (state.lastCheckOuttime != null)
                  Text(
                    "Last Check-Out: ${state.lastCheckOuttime}",
                    style: const TextStyle(fontSize: 15),
                  ),
              ],
            ),
          );
        },
      ),
    );
  }
}

// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:bloc_test/logic/employee_attendance/employee_bloc.dart';
// import 'package:bloc_test/logic/employee_attendance/employee_event.dart';
// import 'package:bloc_test/logic/employee_attendance/employee_state.dart';

// class CheckInCheckOutPage extends StatefulWidget {
//   const CheckInCheckOutPage({super.key});

//   @override
//   State<CheckInCheckOutPage> createState() => _CheckInCheckOutPageState();
// }

// class _CheckInCheckOutPageState extends State<CheckInCheckOutPage> {
//   @override
//   void initState() {
//     super.initState();
//     context.read<EmployeeBloc>().add(FetchEmployeeStatusEvent());
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("Employee Check In / Out"),
//         centerTitle: true,
//         actions: [IconButton(onPressed: () {}, icon: Icon(Icons.logout))],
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

//           return state.isLoading && state.lastCheckIntime == null
//               ? const Center(child: CircularProgressIndicator())
//               : SingleChildScrollView(
//                   padding: const EdgeInsets.all(16),
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       const Text(
//                         "Check-In Details",
//                         style: TextStyle(
//                           fontSize: 18,
//                           fontWeight: FontWeight.bold,
//                         ),
//                       ),
//                       const SizedBox(height: 16),

//                       Row(
//                         children: [
//                           GestureDetector(
//                             onTap: () => bloc.add(PickImageEvent()),
//                             child: Container(
//                               padding: const EdgeInsets.all(3),
//                               decoration: BoxDecoration(
//                                 shape: BoxShape.circle,
//                                 boxShadow: [
//                                   BoxShadow(
//                                     color: Colors.black.withOpacity(0.1),
//                                     blurRadius: 6,
//                                     offset: const Offset(0, 3),
//                                   ),
//                                 ],
//                                 border: Border.all(
//                                   color: Colors.grey.shade300,
//                                   width: 2,
//                                 ),
//                               ),
//                               child: CircleAvatar(
//                                 radius: 45,
//                                 backgroundColor: Colors.grey.shade200,
//                                 backgroundImage: state.selectedImage != null
//                                     ? FileImage(state.selectedImage!)
//                                     : null,
//                                 child: state.selectedImage == null
//                                     ? Icon(
//                                         Icons.camera_alt,
//                                         size: 32,
//                                         color: Colors.grey.shade600,
//                                       )
//                                     : null,
//                               ),
//                             ),
//                           ),
//                           const SizedBox(width: 20),
//                           GestureDetector(
//                             onTap: () => bloc.add(PickOdoImageEvent()),
//                             child: Container(
//                               padding: const EdgeInsets.all(3),
//                               decoration: BoxDecoration(
//                                 shape: BoxShape.circle,
//                                 boxShadow: [
//                                   BoxShadow(
//                                     color: Colors.black.withOpacity(0.1),
//                                     blurRadius: 6,
//                                     offset: const Offset(0, 3),
//                                   ),
//                                 ],
//                                 border: Border.all(
//                                   color: Colors.grey.shade300,
//                                   width: 2,
//                                 ),
//                               ),
//                               child: CircleAvatar(
//                                 radius: 45,
//                                 backgroundColor: Colors.grey.shade200,
//                                 backgroundImage: state.selectedOdoImage != null
//                                     ? FileImage(state.selectedOdoImage!)
//                                     : null,
//                                 child: state.selectedOdoImage == null
//                                     ? Icon(
//                                         Icons.speed,
//                                         size: 32,
//                                         color: Colors.grey.shade600,
//                                       )
//                                     : null,
//                               ),
//                             ),
//                           ),
//                         ],
//                       ),

//                       const SizedBox(height: 20),

//                       TextFormField(
//                         decoration: InputDecoration(
//                           border: OutlineInputBorder(
//                             borderRadius: BorderRadius.circular(20),
//                           ),
//                           hintText: 'Enter odometer value',
//                         ),
//                         onChanged: (value) {
//                           bloc.add(SelectOdometerEvent(value));
//                         },
//                       ),

//                       const SizedBox(height: 30),

//                       SizedBox(
//                         width: double.infinity,
//                         child: ElevatedButton(
//                           onPressed: state.isLoading
//                               ? null
//                               : () => bloc.add(CheckInOrOutEvent()),
//                           style: ElevatedButton.styleFrom(
//                             backgroundColor: state.isCheckedIn
//                                 ? Colors.red
//                                 : Colors.green,
//                           ),
//                           child: state.isLoading
//                               ? const CircularProgressIndicator(
//                                   color: Colors.white,
//                                 )
//                               : Text(
//                                   state.isCheckedIn ? "CHECK OUT" : "CHECK IN",
//                                   style: TextStyle(
//                                     color: state.isCheckedIn
//                                         ? Colors.white
//                                         : Colors.black,
//                                   ),
//                                 ),
//                         ),
//                       ),

//                       const SizedBox(height: 30),

//                       if (state.lastCheckIntime != null)
//                         Text(
//                           "Last Check-In: ${state.lastCheckIntime}",
//                           style: const TextStyle(fontSize: 15),
//                         ),
//                       if (state.lastCheckOuttime != null)
//                         Text(
//                           "Last Check-Out: ${state.lastCheckOuttime}",
//                           style: const TextStyle(fontSize: 15),
//                         ),
//                     ],
//                   ),
//                 );
//         },
//       ),
//     );
//   }
// }

import 'package:bloc_test/logic/auth/auth_bloc.dart';
import 'package:bloc_test/logic/check-in_out/check_in_out_bloc.dart';
import 'package:bloc_test/sceens/login_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CheckInCheckOutPage extends StatefulWidget {
  const CheckInCheckOutPage({super.key});

  @override
  State<CheckInCheckOutPage> createState() => _CheckInCheckOutPageState();
}

class _CheckInCheckOutPageState extends State<CheckInCheckOutPage> {
  @override
  void initState() {
    super.initState();
    context.read<CheckInOutBloc>().add(EmployeeStatusEvent());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Employee Check In / Out"),
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: () {
              showDialog(
                context: context,
                builder: (context) {
                  return AlertDialog(
                    title: Text('Are you sure you want to logout?'),
                    actions: [
                      TextButton(
                        onPressed: () {
                          context.read<AuthBloc>().add(
                            LogoutEvent(),
                          );
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(
                              builder: (context) => LoginScreen(),
                            ),
                          );
                        },
                        child: Text('YES'),
                      ),
                      TextButton(
                        onPressed: () {
                          Navigator.pop(context);
                        },
                        child: Text('Cancel'),
                      ),
                    ],
                  );
                },
              );
            },
            icon: Icon(Icons.logout),
          ),
        ],
      ),
      body: BlocConsumer<CheckInOutBloc, CheckInOutState>(
        listener: (context, state) {
          if (state.message != null) {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text(state.message!)));
          }
        },
        builder: (context, state) {
          final bloc = context.read<CheckInOutBloc>();

          return state.isLoading && state.lastCheckIntime == null
              ? const Center(child: CircularProgressIndicator())
              : SingleChildScrollView(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        "Check-In Details",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 16),

                      Row(
                        children: [
                          GestureDetector(
                            onTap: () => bloc.add(PersonPickImageEvent()),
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
                            onTap: () => bloc.add(OdoPickOdoImageEvent()),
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
                        ],
                      ),

                      const SizedBox(height: 20),

                      TextFormField(
                        decoration: InputDecoration(
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(20),
                          ),
                          hintText: 'Enter odometer value',
                        ),
                        onChanged: (value) {
                          bloc.add(OdometerEvent(value));
                        },
                      ),

                      const SizedBox(height: 30),

                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: state.isLoading
                              ? null
                              : () => bloc.add(CheckinCheckoutEvent()),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: state.isCheckedIn
                                ? Colors.red
                                : Colors.green,
                          ),
                          child: state.isLoading
                              ? const CircularProgressIndicator(
                                  color: Colors.white,
                                )
                              : Text(
                                  state.isCheckedIn ? "CHECK OUT" : "CHECK IN",
                                  style: TextStyle(
                                    color: state.isCheckedIn
                                        ? Colors.white
                                        : Colors.black,
                                  ),
                                ),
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

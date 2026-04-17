import 'package:asg_1/Vehicle.dart';
import 'package:flutter/material.dart';

class vehiclePaking extends StatefulWidget {
  const vehiclePaking({super.key});

  @override
  State<vehiclePaking> createState() => _vehiclePakingState();
  
}

class _vehiclePakingState extends State<vehiclePaking> {
  int totalEarning = 0;
  List<Vehicle> parkedVehicles = [];
  String? reg;
  String? selectedVehicle;
  String? searchedVehicle;
  List<Vehicle> filteredVehicles = [];
  TextEditingController regController = TextEditingController();

@override
  void initState() {
    super.initState();
    filteredVehicles = parkedVehicles;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      
      appBar: AppBar(title: Center(child: Text("Parking System")),titleTextStyle: TextStyle(fontSize: 20, color: Colors.black), backgroundColor: Colors.green,),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          
          children: [
            
            Center(
              child: Container(
                width: 200,
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.green),
                  borderRadius: BorderRadius.circular(5),

                  ),
                  child: Center(
                    child: Text("Total Earning: Rs  $totalEarning",
                    style: TextStyle(
                      color: Colors.green,
                      fontSize: 16,
                      fontWeight: FontWeight.bold),
                      )),
              
                ),
                
                
              ),

              const SizedBox(height: 15),

              Container(
                width: 350,
                child: TextFormField(
                  controller: regController,
                  onChanged: (value){
                    reg = value;
                  },
                  decoration: InputDecoration(
                    labelText: "Registration Number",
                    hintText: "AER-5712",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8)
                    )
                    
                  ),
                ),
                
                
              ),

              const SizedBox(height: 15),

              Row(
                
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  
                  Radio(
                    value: "Car",
                    groupValue: selectedVehicle,
                    onChanged: (value){
                      setState(() {
                        selectedVehicle = value!;
                      });
                    },
                    ),
                    
                    Text("Car"),
                    const SizedBox(width: 20),

                  Radio(
                    value: "Bike",
                    groupValue: selectedVehicle,
                    onChanged: (value){
                      setState(() {
                        selectedVehicle = value!;
                      });
                    },
                    
                    
                    ),
                    Text("Bike"),
                ],
              ),

              const SizedBox(height: 15),

              ElevatedButton(
                      onPressed: (){
                        if(reg != null && reg!.isNotEmpty && selectedVehicle != null)
                        { 
                          String reg1 = regController.text.trim(); 
                          if (reg1.isEmpty){return;

                          }
                          bool parked = parkedVehicles.any((element) => element.regNo.toLowerCase() == reg1.toLowerCase());
                          if (parked)
                          {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text("Already Parked!")
                            ),);
                            return;
                          }

                          setState(() {
                            
                            parkedVehicles.add(Vehicle(regNo: reg!, vehicleType: selectedVehicle!));
                            filteredVehicles = parkedVehicles;
                            regController.clear();
                          });
                        reg = '';
                        }
                      },                     
                     style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                      foregroundColor: Colors.white,
                      textStyle: TextStyle(fontSize: 12, fontWeight: FontWeight.bold)
                     ),
                     child: Text("Park In"),),

              const SizedBox(height: 15),
              TextField(
                decoration: InputDecoration(
                  labelText: "Search by Registration Number",
                  prefixIcon: Icon(Icons.search, color: Colors.green,),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10)
                    ),
                ),
                onChanged: (value){
                  setState(() {
                    searchedVehicle = value;
                    filteredVehicles = parkedVehicles.where((v) {
                      return v.regNo.toLowerCase().contains(searchedVehicle!.toLowerCase());
                      }).toList();
                  });
                  
                },
                
              ),
              
            Expanded(
              
              child: filteredVehicles.isEmpty ? Center(
                child: Text("No parked vehicles",
                  style: TextStyle(
                  fontSize: 14,
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                  ),
                ),
                ) : ListView.builder(
                itemCount: filteredVehicles.length,
                itemBuilder: (context, index) {
                  var v = filteredVehicles[index];
                  IconData icon = v.vehicleType == "Car" ? Icons.directions_car : Icons.motorcycle;
                  
                  return Container(
                    padding: EdgeInsets.all(10),
                    margin: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(8),
                      border:Border.all(color: Colors.green),
                    ),
                    child: ListTile(
                      leading: Icon(icon, color: Colors.green,),
                      title: Text(v.regNo),
                      trailing: ElevatedButton(onPressed: (){
                        setState(() {
                          parkedVehicles.remove(v);
                          filteredVehicles = parkedVehicles;
                        totalEarning += v.vehicleType == "Car" ? 100 : 50;
                        });

                      },
                      
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.green,
                        foregroundColor: Colors.white,
                      ),

                      child: Text("Park Out"),
                      ),
                    ),
                  );
                  
                  
                }
                )
                )
          ],
        ),
      ),
    );
  }
}
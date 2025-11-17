import 'package:bmi/widget/text_field2.dart';
import 'package:flutter/material.dart';
enum WeighType{kg, pound}
enum HeightType{cm, inch, feet}
class BmiCalculateAssignment extends StatefulWidget {
  const BmiCalculateAssignment({super.key});

  @override
  State<BmiCalculateAssignment> createState() => _BmiCalculateAssignmentState();
}

class _BmiCalculateAssignmentState extends State<BmiCalculateAssignment> {
  WeighType ? weighType = WeighType.kg;
  HeightType ? heightType = HeightType.cm;

  final TextEditingController _kgWeightController = TextEditingController();
  final TextEditingController _poundWeightController = TextEditingController();

  // Height
  // cm
  final TextEditingController _cmHeightController = TextEditingController();
  // inch
  final TextEditingController _inchHeightController = TextEditingController();
// feet
  final TextEditingController _feetHeightController = TextEditingController();
  final TextEditingController _feetInchHeightController = TextEditingController();


  String _bmiResult ="";
  String ? category;

  // 1 pound = 0.4535 kg
  double ? poundToKg(){
    final pound = double.tryParse(_poundWeightController.text.trim());
    if (pound == null || pound <=0) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Invalid pound value')));
      return null;
    };

    return pound * 0.4535;

  }

  // 1 m = 100 cm
  double ? cmToM(){
    final cm = double.tryParse(_cmHeightController.text.trim());
    if (cm == null || cm <=0)
      return null;
    return cm/100.0;
  }

  // 1 inch = 0.0254 m
  double ? inchToM(){
    final inch = double.tryParse(_inchHeightController.text.trim());
    if (inch == null || inch <=0)
      return null;

    return inch * 0.0254;
  }

  // 1 inch = 0.0254 m
  double ? feetInchToM(){
    final feet = double.tryParse(_feetHeightController.text.trim());
    final inch = double.tryParse(_feetInchHeightController.text.trim());

    if (feet == null || feet <=0 || inch ==null || inch <=0) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Invalid feet/inch value')));
      return null;
    };

    final totalInch = (feet*12)+inch;
    if(totalInch <=0){
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Heigh can not be null')));
      return null;
    }

    return totalInch * 0.0254;

  }

  void _calculate(){
   final weight = double.tryParse(_kgWeightController.text.trim());
   if(weight == null || weight <= 0){
     ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Invalid weight (kg) value')));
   }

   final kg = weighType == WeighType.kg ? weight : poundToKg();
    if(kg == null || kg <=0){
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Invalid Weigh value')));
    }

    final m = heightType == HeightType.cm ? cmToM() : heightType == HeightType.inch ? inchToM() : feetInchToM();

    if(m == null || m <=0){
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Invalid Height value')));
    }


   final bmi = (kg ?? 0) / ((m ?? 0) * (m ?? 0));
   final cat =categoryResult(bmi);

   print(bmi);

   setState(() {
     _bmiResult = bmi.toStringAsFixed(2);
     category = cat;
   });

  }



  // convert
  String categoryResult(double bmi){
    if(bmi < 18.5) return "Under weight,";
    if(bmi < 25) return "Normal";
    if(bmi < 30) return "Overweight";
    return "Obese";
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        title: Text('BMI Calculate',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: Colors.blue,
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: ListView(
          children: [
            Text('Select Weight type', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),),

            SegmentedButton<WeighType>(
              segments: [
                ButtonSegment(
                    label: Text('KG'),
                    value: WeighType.kg
                ),
                ButtonSegment(
                    label: Text('Pound'),
                    value: WeighType.pound
                ),
              ],
              selected: {weighType!},
              onSelectionChanged: (value){
                setState(() {
                  weighType = value.first;
                });
              },
            ),

            SizedBox(height: 15,),
            if(weighType == WeighType.kg)...[
              AppInputField(
                  controller: _kgWeightController,
                  labelText: 'Weigh in Kg',
                  textInputType: TextInputType.number
              ),
            ] else...[
              AppInputField(
                  controller: _poundWeightController,
                  labelText: 'Weigh in Pound',
                  textInputType: TextInputType.number
              ),
            ],
            SizedBox(height: 15,),
            Text('Select Height type', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),),
            SizedBox(height: 15,),
            SegmentedButton(
              segments: [
                ButtonSegment(
                  label: Text('CM'),
                  value: HeightType.cm,
                ),
                ButtonSegment(
                  label: Text('Inch'),
                  value: HeightType.inch,
                ),
                ButtonSegment(
                  label: Text('Feet'),
                  value: HeightType.feet,
                ),
              ],
              selected: {heightType},
              onSelectionChanged: (value){
                setState(() {
                  heightType = value.first;
                });
              },
            ),
            SizedBox(height: 15,),
            if(heightType == HeightType.cm)...[
              AppInputField(
                  controller: _cmHeightController,
                  labelText: 'Heigh in CM',
                  textInputType: TextInputType.number
              ),
            ] else if(heightType == HeightType.inch)...[
              AppInputField(
                  controller: _inchHeightController,
                  labelText: 'Height in Inch',
                  textInputType: TextInputType.number
              ),
            ]else...[
              Row(
                children: [
                  Expanded(child:  AppInputField(controller: _feetHeightController,
                      labelText: 'Height (Feet)',
                      textInputType: TextInputType.number
                  ),),
                  SizedBox(width: 10,),
                  Expanded(child: AppInputField(controller: _feetInchHeightController,
                      labelText: 'Height (Inch)',
                      textInputType: TextInputType.number
                  ),),
                ],
              ),

            ],
            SizedBox(height: 20,),
            ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  foregroundColor: Colors.white,
                ),
                onPressed: _calculate, child: Text('Calculate BMI')),
            SizedBox(height: 10,),
            Row(
              children: [
                Text('BMI Result :',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                Text(' ${_bmiResult}',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                    color: category =='Underweight' ? Colors.blue
                        : category == 'Normal' ? Colors.green
                        : category == 'Overweight' ? Colors.orange
                        : Colors.red,
                  ),
                ),
              ],
            ),

            SizedBox(height: 10,),
            if(category !=null)
              Row(
                children: [
                  Text('BMI Category :',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                  ),
                  Text(' ${category}',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                      color: category =='Underweight' ? Colors.blue
                          : category == 'Normal' ? Colors.green
                          : category == 'Overweight' ? Colors.orange
                          : Colors.red,
                    ),
                  ),
                ],
              ),


          ],

        ),
      ),
    );
  }
}
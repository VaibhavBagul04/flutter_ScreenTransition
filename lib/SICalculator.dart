import 'package:flutter/material.dart';
class SICalculator extends StatefulWidget{
  @override
  State<StatefulWidget> createState() {
    // TODO: implement createState
    return _SICalculator();
  }

}
class _SICalculator extends State<SICalculator>{
  TextEditingController principalController = TextEditingController(),
      roiController = TextEditingController(),
      termController = TextEditingController();

  double principal=0, roi=0, term=0;
  String resultText = "";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Calculator"),
        backgroundColor: Colors.blue,
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            getTextBox('Enter Principal Amount','Principal',principalController),
            getTextBox('Enter Rate Of Intrest','In Percentage',roiController),
            getTextBox('Enter Duration','InYear',termController),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton(onPressed: () {
                  principal = double.parse(principalController.text);
                  roi = double.parse(roiController.text);
                  term = double.parse(termController.text);
                  double result = principal + principal *roi*term/100;

                  setState(() {
                    resultText = 'The total payable amount on $principal rupees , with intrest $roi and term $term is $result';
                  });
                }, child: Text("Calculate")),
                ElevatedButton(onPressed: () {
                  setState(() {
                    principalController.text = '';
                    roiController.text = '';
                    termController.text = '';
                    resultText = '';
                  });
                }, child: Text("Reset")),
              ],
            ),
            Text(resultText),
          ],
        ),
      ),
    );
  }

  getTextBox(String hintText, String label, TextEditingController controller) {
    return Container(
      child: TextField(
        // keyboardType: .number,
        decoration: InputDecoration(
          hintText: hintText,
          labelText: label,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(5.0)),
        ),
        controller: controller,
      ),
    );
  }
}
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:proivdercourse/sample/provider/slider_provider.dart';
import 'package:provider/provider.dart';

class SliderExample extends StatefulWidget {
  const SliderExample({super.key});

  @override
  State<SliderExample> createState() => _SliderExampleState();
}

class _SliderExampleState extends State<SliderExample> {
  double value=1.0;
  @override
  Widget build(BuildContext context) {
    final sliderProvider=Provider.of<SliderProvider>(context,listen: false);
    print("build");
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Consumer<SliderProvider>(builder: (context,val,child){
            return Slider(
                min: 0,
                max: 1,
                value: val.val, onChanged:(valu){
              sliderProvider.setValue(valu);
            });
          }),

          Consumer<SliderProvider>(builder: (context,val,child){
            return Row(
              children: [
                Expanded(
                  child: Container(
                    height: 100,
                    decoration: BoxDecoration(
                        color: Colors.green.withOpacity(val.val)
                    ),
                    child: Center(
                      child:Text("Container-1"),
                    ),
                  ),
                ),Expanded(
                  child: Container(
                    height: 100,
                    decoration: BoxDecoration(
                        color: Colors.red.withOpacity(val.val)
                    ),
                    child: Center(
                      child:Text("Container-1"),
                    ),
                  ),
                )
              ],
            );
          })

        ],
      ),
    );
  }
}

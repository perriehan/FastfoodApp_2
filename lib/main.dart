import 'package:fastfood_app2/widgets/food_cart_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

void main() {
  runApp(const MyApp());
}

List<String> Categories = ["🔥 الافضل", "بيتزا", "مشويات", "حلويات", "محاشي"];

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        fontFamily: 'NotoKufi', // This forces the whole app to use it
      ),
      // Point the 'home' to your page class
      home: MyHomePage(title: 'Fastfood'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  @override
  Widget build(BuildContext context) {
    return Material(
      child: SingleChildScrollView(
        child: Column(
          children: [
            Image.asset(
              'core/assets/images/banner.png',
              height: 187.0,
              width: double.infinity,
              fit: BoxFit
                  .fill, // Use fill to ensure it hits all four corners of the 187px space
            ),
           
              Container(
                height: 102,
               // width: 350,
               alignment: Alignment.center,
                margin: EdgeInsets.only(top: 10,right: 20,left: 20),
                padding: EdgeInsets.symmetric(vertical: 10),
                decoration: BoxDecoration(
                  border: Border.all(color: Color(0xFFE6E6E6), width: 1),
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Image.asset(
                          'core/assets/icons/heart.png',
                          height: 24,
                          width: 24,
                        ),
                        SizedBox(height: 11),
                        Image.asset(
                          'core/assets/icons/Vector.png',
                          height: 24,
                          width: 24,
                        ),
                      ],
                    ),
              
                    Container(
                      margin: EdgeInsets.only(left: 20),
                      child: Padding(
                        padding: EdgeInsets.symmetric(horizontal: 12),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'اسم الطعم هنا',
                              style: TextStyle(
                                fontWeight: FontWeight.w700,
                                fontSize: 13,
                              ),
                            ),
              
                            Row(
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                Text(
                                  'طعام بحري , مشويات , اكلات سريعة',
                                  style: TextStyle(
                                    fontSize: 10,
                                    fontWeight: FontWeight.w400,
                                    color: Color(0xFF868686),
                                  ),
                                ),
                                SizedBox(width: 5),
                                SvgPicture.asset(
                                  'core/assets/icons/burger.svg',
                                  width: 18,
                                ),
                              ],
                            ),
              
                            Row(
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                Text(
                                  '(+100)',
                                  style: TextStyle(
                                    fontWeight: FontWeight.w300,
                                    fontSize: 10,
                                    color: Colors.black,
                                  ),
                                ),
                                SizedBox(width: 5),
                                Text(
                                  '5.0',
                                  style: TextStyle(
                                    fontWeight: FontWeight.w300,
                                    fontSize: 10,
                                    color: Colors.black,
                                  ),
                                ),
                                SizedBox(width: 5),
                                Icon(
                                  Icons.star_rate_rounded,
                                  color: Color(0xFFFFB700),
                                  size: 19,
                                ),
                              ],
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                Text(
                                  'متاح التوصيل',
                                  style: TextStyle(
                                    fontWeight: FontWeight.w400,
                                    fontSize: 10,
                                    color: Color(0xFF868686),
                                  ),
                                ),
                                SizedBox(width: 5),
              
                                Image.asset(
                                  'core/assets/icons/truck-fast.png',
                                  width: 20,
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                    Container(
                      decoration: BoxDecoration(
                        color: Color(0xFFD9D9D9),
                        border: Border.all(width: 2, color: Colors.white),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.1),
                            offset: Offset(0, 4),
                            blurRadius: 9,
                          ),
                        ],
                      ),
              
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(4),
                        child: Image.asset(
                          'core/assets/images/image1.jpg',
                          height: 81,
                          width: 63,
                          fit: BoxFit.fitHeight,
                        ),
                      ),
                    ),
                    SizedBox(width: 10),
                  ],
                ),
              ),
            
            SizedBox(height: 10,),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: SizedBox(
                
                height:30,
                child: ListView.builder(
                  itemCount: Categories.length + 1,
                  //shrinkWrap: true,
                  
                  scrollDirection: Axis.horizontal,
                  reverse: true,
                  itemBuilder: (context, index) {
                    if (index == 0) {
                      return Container(
                        
                        padding: EdgeInsets.symmetric(horizontal: 10,vertical: 2.5),
                        decoration: BoxDecoration(
                          
                          border: Border.all(color: Color(0xFFF55540), width: 1),
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Image.asset("core/assets/icons/setting-5.png"),
                      );
                    }
                   
                    return Container(
                       margin: EdgeInsets.only(right: 10),
                        padding: EdgeInsets.symmetric(horizontal: 10,vertical: 2.5),
                        decoration: BoxDecoration(
                           
                          border: Border.all(color: index == 1 ? const Color(0xFFF55540) : const Color(0xFFE6E6E6), width: 1),
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Text(
                          Categories[index - 1],
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w400,
                            color: index == 1 ? const Color(0xFFF55540) : const Color(0xFF727272),
                          ),
                          textDirection: TextDirection.rtl,
                        ),
                      );
                  },
                ),
              ),
            ),
           
            Padding(
              padding: const EdgeInsets.all(10),
              child: Column( 
                crossAxisAlignment: CrossAxisAlignment.end,
                 children: [ Text("🔥 الافضل", 
              textDirection: TextDirection.rtl,style: TextStyle(fontSize: 16,fontWeight: FontWeight.w700),),    
              SizedBox(height: 15,),
                GridView(gridDelegate:SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                   crossAxisSpacing: 10,
                   mainAxisSpacing: 10,
                   childAspectRatio: 1.25
              
                    ),
              
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                padding: EdgeInsets.symmetric(horizontal: 4,vertical: 0),
                children: [
                
                 Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                     Expanded(
      child: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          color: const Color(0xFFFEEEEC), // Background for transparent images
          borderRadius: BorderRadius.circular(8),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: Image.asset(
            "core/assets/images/pasta.png", 
            // BoxFit.cover makes the image fill the box completely 
            // so all 4 images look identical in size.
            fit: BoxFit.cover, 
          ),
        ),
      ),
    ),
      SizedBox(height: 3,),
                      Text("معكرونه بالصوص و قطع بانية حار",
                      style: TextStyle(fontSize: 10,fontWeight: FontWeight.w400),),
                        SizedBox(height: 3,),
                      Text("2.20 د.ك",
                      style: TextStyle(fontSize: 10,fontWeight: FontWeight.w400,color: Color(0xFF868686)),textDirection: TextDirection.rtl,),
                    ],
                  ),
                
                
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Expanded(
      child: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          color: const Color(0xFFFEEEEC), // Background for transparent images
          borderRadius: BorderRadius.circular(8),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: Image.asset(
            "core/assets/images/chicken.png", 
            // BoxFit.cover makes the image fill the box completely 
            // so all 4 images look identical in size.
            fit: BoxFit.contain, 
          ),
        ),
      ),
    ),
    SizedBox(height: 3,),
                    Text("معكرونه بالصوص و قطع بانية حار",
                    style: TextStyle(fontSize: 10,fontWeight: FontWeight.w400),),
                      SizedBox(height: 3,),
                    Text("2.20 د.ك",
                    style: TextStyle(fontSize: 10,fontWeight: FontWeight.w400,color: Color(0xFF868686)),textDirection: TextDirection.rtl,),
                  ],
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Expanded(
      child: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          color: const Color(0xFFFEEEEC), // Background for transparent images
          borderRadius: BorderRadius.circular(8),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: Image.asset(
            "core/assets/images/pizza.png", 
          
            fit: BoxFit.cover, 
          ),
        ),
      ),
    ),
      SizedBox(height: 3,),
                    Text("معكرونه بالصوص و قطع بانية حار",
                    style: TextStyle(fontSize: 10,fontWeight: FontWeight.w400),),
                      SizedBox(height: 3,),
                    Text("2.20 د.ك",
                    style: TextStyle(fontSize: 10,fontWeight: FontWeight.w400,color: Color(0xFF868686)),textDirection: TextDirection.rtl,),
                  ],
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Expanded(
      child: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          color: const Color(0xFFFEEEEC),
          borderRadius: BorderRadius.circular(8),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: Image.asset(
            "core/assets/images/salad.png", 
            
            fit: BoxFit.cover, 
          ),
        ),
      ),
    ),
      SizedBox(height: 3,),
                    Text("معكرونه بالصوص و قطع بانية حار",
                    style: TextStyle(fontSize: 10,fontWeight: FontWeight.w400),),
                      SizedBox(height: 3,),
                    Text("2.20 د.ك",
                    style: TextStyle(fontSize: 10,fontWeight: FontWeight.w400,color: Color(0xFF868686)),textDirection: TextDirection.rtl,),
                  ],
                )
                ],
                ),
                        ]
                        ),
            ),
           Padding(
  padding: const EdgeInsets.all(10),
  child: Column(
    crossAxisAlignment: CrossAxisAlignment.end,
    children: [
      const Text(
        '🍕 بيتزا',
        textDirection: TextDirection.rtl,
        style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
      ),
     const SizedBox(height: 10),
      ListView.separated(
        separatorBuilder: (context, index) => Divider(
          color: Color(0xFFE4E4E4),
          thickness: 1,
          indent: 8,
        ),
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: 3,
        padding: EdgeInsets.all(0),
        itemBuilder: (context, index) => 
        FoodCartWidget()
      ),
    ],
  ),
),
Opacity(opacity: 0.5,
  child: Container(
  width: 350,
  height: 57,
  padding: EdgeInsets.all(10),
    decoration: BoxDecoration(
      color: Color(0xFFF55540),
      borderRadius: BorderRadius.circular(8)
    ),
    child: Expanded(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text("0.00 ج.م",style: TextStyle(fontSize: 17,fontWeight: FontWeight.w700,color: Colors.white),textDirection: TextDirection.rtl,),
          Row(
            children: [
              Text('الإطلاع علي السلة',style: TextStyle(fontSize: 14,fontWeight: FontWeight.w700,color: Colors.white),textDirection: TextDirection.rtl,),
              SizedBox(width: 16,),
                 Container(
                  
                  
                  padding: EdgeInsets.all(10),
                  decoration: BoxDecoration(
                      color: Color(0xFFFFE9D9).withOpacity(0.3),
                      borderRadius: BorderRadius.circular(4)
                  ),
                  child: Text("0",style: TextStyle(fontSize: 16,fontWeight: FontWeight.w700,color: Colors.white),textAlign: TextAlign.center,),
                ),
              
            ],
          )
        ],
      ),
    ),
  ),
),
SizedBox(height: 30,)
          ],
        ),
      ),
      
    );
  }
}

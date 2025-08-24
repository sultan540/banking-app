import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyApp> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        body: LayoutBuilder(
          builder: (context, constraints) {
            double screenWidth = constraints.maxWidth;
            double screenHeight = constraints.maxHeight;

            return SingleChildScrollView(
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  minHeight: screenHeight, // يضمن على الأقل قد الشاشة
                ),
                child: Container(
                  padding: EdgeInsets.only(
                    //left: screenWidth * 0.13, // بدل 166
                    //right: screenWidth * 0.13, // بدل 166
                    top: screenHeight * 0.08, // بدل 80
                  ),
                  width: screenWidth,

                  color: const Color(0xff072146),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Image.asset("assets/BBVA_2019 1.png"),
                      SizedBox(height: screenHeight * 0.2), // بدل 175
                      Image.asset("assets/Ellipse 4.png"),
                      SizedBox(height: screenHeight * 0.05), // بدل 41
                      RichText(
                        text: const TextSpan(
                          text: "Hi,",
                          style: TextStyle(fontSize: 24, color: Colors.white),
                          children: [
                            TextSpan(
                              text: " Ramiro",
                              style: TextStyle(
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: screenHeight * 0.06), // بدل 45
                      Container(
                        height: 50,
                        width: screenWidth * 0.50, // بدل 228
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8),
                          color: const Color(0xff1873B9),
                        ),
                        child: TextButton(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const SecondPage(),
                              ),
                            );
                          },
                          child: Text(
                            "Log in",
                            style: TextStyle(color: Colors.white, fontSize: 16),
                          ),
                        ),
                      ),
                      SizedBox(height: screenHeight * 0.03),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.person, color: Colors.white),
                          TextButton(
                            onPressed: () {},
                            child: Text(
                              "Change user",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 16,
                              ),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: screenHeight * 0.17),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Container(
                                height: 56,
                                width: 56,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(24),
                                  border: Border.all(
                                    width: 1,
                                    color: Color(0xff1873B9),
                                  ),
                                ),
                                child: Icon(Icons.lock, color: Colors.white),
                                //Image.asset("assets/lock 1.png"),
                              ),
                              Text(
                                "Digital token",
                                style: TextStyle(
                                  fontSize: 12,
                                  color: Colors.white,
                                ),
                                textAlign: TextAlign.start,
                              ),
                            ],
                          ),
                          SizedBox(width: screenWidth * 0.050),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Container(
                                height: 56,
                                width: 56,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(24),
                                  border: Border.all(
                                    width: 1,
                                    color: Color(0xff1873B9),
                                  ),
                                ),
                                child: Icon(
                                  Icons.qr_code_rounded,
                                  color: Colors.white,
                                ),
                                //Image.asset("assets/lock 1.png"),
                              ),
                              Text(
                                "QR code",
                                style: TextStyle(
                                  fontSize: 12,
                                  color: Colors.white,
                                ),
                                textAlign: TextAlign.start,
                              ),
                            ],
                          ),
                          SizedBox(width: screenWidth * 0.060),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Container(
                                height: 56,
                                width: 56,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(24),
                                  border: Border.all(
                                    width: 1,
                                    color: Color(0xff1873B9),
                                  ),
                                ),
                                child: Icon(
                                  Icons.location_on,
                                  color: Colors.white,
                                ),
                                //Image.asset("assets/lock 1.png"),
                              ),
                              Text(
                                "Agencies",
                                style: TextStyle(
                                  fontSize: 12,
                                  color: Colors.white,
                                ),
                                textAlign: TextAlign.start,
                              ),
                            ],
                          ),
                          SizedBox(width: screenWidth * 0.06),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Container(
                                height: 56,
                                width: 56,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(24),
                                  border: Border.all(
                                    width: 1,
                                    color: Color(0xff1873B9),
                                  ),
                                ),
                                child: Icon(Icons.phone, color: Colors.white),
                                //Image.asset("assets/lock 1.png"),
                              ),
                              Text(
                                "Contact us",
                                style: TextStyle(
                                  fontSize: 12,
                                  color: Colors.white,
                                ),
                                textAlign: TextAlign.start,
                              ),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

class SecondPage extends StatefulWidget {
  const SecondPage({super.key});

  @override
  State<StatefulWidget> createState() {
    return _SecondPageState();
  }
}

class _SecondPageState extends State<SecondPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: LayoutBuilder(
        builder: (context, constraints) {
          double screenWidth = constraints.maxWidth;
          double screenHeight = constraints.maxHeight;

          return SingleChildScrollView(
            child: ConstrainedBox(
              constraints: BoxConstraints(
                minHeight: screenHeight, // يضمن على الأقل قد الشاشة
              ),
              child: SizedBox(
                height: screenHeight,
                child: Stack(
                  children: [
                    Container(
                      padding: EdgeInsets.only(
                        right: screenWidth * 0.0, // بدل 166
                        top: screenHeight * 0.06, // بدل 80
                      ),
                      width: screenWidth,

                      //height: screenHeight,
                      color: const Color(0xff072146),
                      child: Column(
                        children: [
                          Padding(
                            padding: EdgeInsets.only(left: screenWidth * 0.05),
                            child: Row(
                              children: [
                                IconButton(
                                  icon: Icon(
                                    Icons.arrow_back_ios,
                                    color: Colors.white,
                                  ), // أيقونة الرجوع
                                  onPressed: () {
                                    Navigator.pop(
                                      context,
                                    ); // بيرجع للصفحة الأولى
                                  },
                                ),
                                Image.asset(
                                  "assets/Ellipse 4.png",
                                  height: 40,
                                  width: 40,
                                ),
                                SizedBox(width: 15),
                                RichText(
                                  text: TextSpan(
                                    text: "Hi, ",
                                    style: TextStyle(fontSize: 20),
                                    children: [
                                      TextSpan(
                                        text: "Ramiro",
                                        style: TextStyle(
                                          fontSize: 20,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                Spacer(),
                                Icon(
                                  Icons.list_sharp,
                                  color: Colors.white,
                                  weight: 24,
                                ),
                                SizedBox(width: 25),
                              ],
                            ),
                          ),
                          SizedBox(height: screenHeight * 0.04),
                        ],
                      ),
                    ),
                    Positioned(
                      top: 115,
                      child: Container(
                        padding: EdgeInsets.only(left: 40, top: 20, right: 40),
                        height: 125,
                        width: screenWidth,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(30),
                            bottomLeft: Radius.circular(30),
                            bottomRight: Radius.circular(30),
                          ),
                          color: Color(0xff1873B9),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            //SizedBox(width: 30),
                            //SizedBox(height: 15),
                            Text(
                              "Income",
                              style: TextStyle(
                                fontSize: 16,
                                color: Colors.white,
                              ),
                            ),
                            Spacer(),
                            Text(
                              "+ \$ 7,000  ",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 16,
                              ),
                            ),
                            Icon(
                              Icons.arrow_forward_ios,
                              color: Colors.white,
                              weight: 24,
                            ),
                          ],
                        ),
                      ),
                    ),

                    Positioned(
                      top: 175,
                      child: Container(
                        padding: EdgeInsets.only(left: 40, top: 20, right: 40),
                        height: 138,
                        width: screenWidth,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(30),
                            bottomLeft: Radius.circular(30),
                            bottomRight: Radius.circular(30),
                          ),
                          color: Color(0xff2DCDCD),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            //SizedBox(width: 30),
                            //SizedBox(height: 15),
                            Text(
                              "Expenses",
                              style: TextStyle(
                                fontSize: 16,
                                color: Colors.white,
                              ),
                            ),
                            Spacer(),
                            Text(
                              "- \$ 2,213  ",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 16,
                              ),
                            ),
                            Icon(
                              Icons.arrow_forward_ios,
                              color: Colors.white,
                              weight: 24,
                            ),
                          ],
                        ),
                      ),
                    ),
                    Positioned(
                      top: 235,
                      child: Container(
                        padding: EdgeInsets.only(left: 40, top: 15, right: 40),
                        height: screenHeight * 0.80,
                        width: screenWidth,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(30),
                            bottomLeft: Radius.circular(30),
                            bottomRight: Radius.circular(30),
                          ),
                          color: Colors.white,
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "ACCOUNTS",
                              style: TextStyle(
                                fontSize: 16,
                                color: const Color(0xff60708F),
                              ),
                            ),
                            SizedBox(height: screenHeight * 0.005),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                //SizedBox(width: 30),
                                Text(
                                  "Independence account",
                                  style: TextStyle(
                                    fontSize: 16,
                                    color: Colors.blue,
                                  ),
                                ),
                                Spacer(),
                                Text(
                                  "\$ 3,079.21",
                                  style: TextStyle(
                                    color: const Color.fromARGB(255, 0, 0, 0),
                                    fontSize: 16,
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(
                              height: 25,
                              child: Row(
                                children: [
                                  Align(
                                    alignment: Alignment.center,
                                    child: Text(
                                      "4871",
                                      style: TextStyle(
                                        color: Color(0xff60708F),
                                        fontSize: 16,
                                      ),
                                    ),
                                  ),
                                  Spacer(),
                                  Align(
                                    alignment: Alignment.topRight,
                                    child: Text(
                                      "Balance available",
                                      style: TextStyle(
                                        color: Color(0xff60708F),
                                        fontSize: 12,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),

                            Divider(),
                            SizedBox(height: screenHeight * 0.008),
                            Row(
                              children: [
                                Text(
                                  "MY CARDS",
                                  style: TextStyle(
                                    color: Color(0xff60708F),
                                    fontSize: 16,
                                  ),
                                ),
                                Spacer(),
                                Icon(
                                  Icons.arrow_forward_ios,
                                  color: Color(0xff60708F),
                                  size: 17,
                                ),
                              ],
                            ),
                            SizedBox(height: screenHeight * 0.008),
                            Text(
                              "Line of credit",
                              style: TextStyle(
                                color: Color.fromARGB(255, 0, 0, 0),
                                fontSize: 12,
                              ),
                            ),
                            SizedBox(height: screenHeight * 0.003),
                            Text(
                              "\$9,000.00",
                              style: TextStyle(
                                color: Color.fromARGB(255, 0, 0, 0),
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                              ),
                            ),

                            Container(
                              margin: EdgeInsets.only(
                                top: screenHeight * 0.010,
                              ),
                              padding: EdgeInsets.all(18),
                              height: 285,
                              width: 207,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(25),
                                gradient: LinearGradient(
                                  begin: Alignment.topLeft,
                                  end: Alignment.bottomRight,
                                  colors: [
                                    Color(0xff174EB3),
                                    Color(0xff00D1FF),
                                    Color(0xff174EB3),
                                  ],
                                ),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Image.asset("assets/Union.png"),
                                  SizedBox(height: 60),
                                  Text(
                                    "Available",
                                    style: TextStyle(
                                      fontSize: 12,
                                      color: Colors.white,
                                    ),
                                  ),
                                  Text(
                                    "\$ 3,079.21",
                                    style: TextStyle(
                                      fontSize: 24,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.white,
                                    ),
                                  ),
                                  Spacer(),
                                  Row(
                                    children: [
                                      Image.asset("assets/g4158.png"),
                                      Spacer(),
                                      Text(
                                        "....9101",
                                        style: TextStyle(
                                          fontSize: 14,
                                          color: Colors.white,
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
      bottomNavigationBar: Container(
        padding: const EdgeInsets.only(top: 15),
        height: 72, // اختر ارتفاع ثابت مناسب
        decoration: const BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black12,
              spreadRadius: 0.5,
              blurRadius: 20,
              offset: Offset(5, 0),
            ),
          ],
        ),
        child: Row(
          children: [
            const Spacer(),
            Image.asset("assets/home 1.png"),
            const Spacer(),
            Image.asset("assets/fa-solid_piggy-bank.png"),
            const Spacer(),
            Image.asset("assets/plus 1.png"),
            const Spacer(),
            Image.asset("assets/notifications 1.png"),
            const Spacer(),
            Image.asset("assets/star 1.png"),
            const Spacer(),
          ],
        ),
      ),
    );
  }
}
/*
ElevatedButton(
            onPressed: () {
              // هنا ممكن نرجع للصفحة الأولى
              Navigator.pop(context);
            },
            child: const Text("ارجع للصفحة الأولى"),
          ),*/
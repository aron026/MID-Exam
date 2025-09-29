import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'My Profile App',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: ProfilePage(),
    );
  }
}

class ProfilePage extends StatelessWidget {
  void _showDialog(BuildContext context, String title, List<String> sections) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(title),
          content: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: sections
                  .map((section) => Padding(
                padding: const EdgeInsets.only(bottom: 12.0),
                child: Text(section),
              ))
                  .toList(),
            ),
          ),
          actions: [
            TextButton(
              child: Text('Close'),
              onPressed: () => Navigator.of(context).pop(),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: Text('GRC'),
        centerTitle: true,
        backgroundColor: Colors.red,
        elevation: 0,
      ),
      body: Stack(
        children: [
          Column(
            children: [
              Expanded(
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      GestureDetector(
                        onTap: () => _showDialog(context, 'GRC MISSION & VISION', [
                          'MISSION:\nGRC is creating a culture for successful, socially responsible, morally upright skilled workers and highly competent professionals through values-based quality education.',
                          'VISION:\nA global community of excellent individuals with values.',
                        ]),
                        child: Container(
                          width: 200,
                          height: 200,
                          decoration: BoxDecoration(
                            shape: BoxShape.rectangle,
                            border: Border.all(color: Colors.red, width: 3),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black26,
                                blurRadius: 40,
                                offset: Offset(0, 5),
                              ),
                            ],
                          ),
                          child: ClipOval(
                            child: Image.network(
                              'https://tse3.mm.bing.net/th/id/OIP.RXnmLj4q5wZ7kjz2IZfM_wHaDs?w=707&h=353&rs=1&pid=ImgDetMain&o=7&rm=3',
                              width: 200,
                              height: 200,
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                      ),
                      SizedBox(height: 40),
                      Text(
                        'GLOBAL RECIPROCAL COLLEGES',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                          color: Colors.red,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),

          // Top-left: Accountancy
          Positioned(
            top: 16,
            left: 16,
            child: GestureDetector(
              onTap: () => _showDialog(context, 'College of Accountancy', [
                'MISSION:\nInstill in minds and hearts of future CPAs the reliance in reaching their goals and to make home for them to be nurtured, motivated, encouraged to be competent and God-fearing individuals.',
                'VISION:\nTo be recognized as one of the producers of highly competent and responsive professionals in the field of Accountancy.',
              ]),
              child: Container(
                width: 200,
                height: 200,
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.red, width: 2),
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black26,
                      blurRadius: 20,
                      offset: Offset(0, 4),
                    ),
                  ],
                ),
                child: ClipOval(
                  child: Image.asset(
                    'accounting.jpg',
                    width: 200,
                    height: 200,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ),
          ),

          // Top-right: Education
          Positioned(
            top: 16,
            right: 16,
            child: GestureDetector(
              onTap: () => _showDialog(context, 'College of Education', [
                'MISSION:\nTo shape minds through values-based education and prepare future educators with integrity and excellence.',
                'VISION:\nTo be a center of excellence in teacher education.',
              ]),
              child: Container(
                width: 200,
                height: 200,
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.red, width: 2),
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black26,
                      blurRadius: 20,
                      offset: Offset(0, 4),
                    ),
                  ],
                ),
                child: ClipOval(
                  child: Image.asset(
                    'education.jpg',
                    width: 200,
                    height: 200,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ),
          ),

          // Bottom-left: Business
          Positioned(
            bottom: 16,
            left: 16,
            child: GestureDetector(
              onTap: () => _showDialog(context, 'College of Business Administration', [
                'MISSION:\nPrepares students with functional knowledge, practical skills, values, and work ethics to compete locally and globally.',
                'VISION:\nTo produce quality business professionals with values.',
              ]),
              child: Container(
                width: 200,
                height: 200,
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.red, width: 2),
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black26,
                      blurRadius: 20,
                      offset: Offset(0, 4),
                    ),
                  ],
                ),
                child: ClipOval(
                  child: Image.asset(
                    'business.jpg',
                    width: 200,
                    height: 200,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ),
          ),

          // Bottom-right: Computer Studies
          Positioned(
            bottom: 16,
            right: 16,
            child: GestureDetector(
              onTap: () => _showDialog(context, 'College of Computer Studies', [
                'MISSION:\nTo develop globally competitive IT professionals through innovative and scientific education.',
                'VISION:\nTo be a leading institution in computer studies and digital transformation.',
              ]),
              child: Container(
                width: 200,
                height: 200,
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.red, width: 2),
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black26,
                      blurRadius: 20,
                      offset: Offset(0, 4),
                    ),
                  ],
                ),
                child: ClipOval(
                  child: Image.asset(
                    'computer.jpg',
                    width: 200,
                    height: 200,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

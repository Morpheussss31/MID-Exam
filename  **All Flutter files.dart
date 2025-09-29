import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'My Profile App',
      theme: ThemeData(
        primarySwatch: Colors.yellow,
      ),
      home: ProfilePage(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  // URLs or routes you want to open when buttons are tapped
  final Map<String, String> links = {
    'CSS': 'https://link-to-css.com',
    'EDUC': 'https://link-to-educ.com',
    'COA': 'https://link-to-coa.com',
    'CBAE': 'https://link-to-cbae.com',
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Clickable Buttons with Image'),
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          SizedBox(height: 20),

          // Fixed image URL to an actual image, replace with your own valid URL
          Image.asset(
            'assets/Logs.jpg',
            height: 150,
          ),
          Text(
            'Global Reciprocal Colleges',
            style: TextStyle(
              fontSize: 50,
              color: Colors.deepPurpleAccent,
              fontWeight: FontWeight.w500,
            ),
          ),
          Text(
            'Courses',
            style: TextStyle(
              fontSize: 30,
              color: Colors.deepPurpleAccent,
              fontWeight: FontWeight.w500,
            ),
          ),

          SizedBox(height: 20),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: links.entries.map((entry) {
              return ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => HomePage()), // Changed to HomeScreen for clickable buttons
                  );
                },
                child: Text(entry.key),
              );
            }).toList(),
          ),

        ],
      ),
    );
  }
}

class EventPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Event")),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            Image.network(
              "https://flutter.dev/assets/homepage/carousel/slide_1-bg-4e2fcef74d8c6d1c3c8f6af9a3c1f5c1ed8f7bd2f5c9e8f2f6a7a84b85a0b8b9.png",
              height: 200,
              fit: BoxFit.cover,
            ),
            SizedBox(height: 20),
            Text(
              "Event Title",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),
            Text("This is the event description. Details about the event go here."),
          ],
        ),
      ),
    );
  }
}

class ProfilePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blueGrey[100],
      appBar: AppBar(
        title: Text('Profile'),
        centerTitle: true,
        backgroundColor: Colors.deepPurpleAccent,
        elevation: 0,
      ),
      body: Center(
        child: SingleChildScrollView(  // Added scroll for smaller devices
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Profile Picture
              Container(
                width: 160,
                height: 160,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: Colors.deepPurpleAccent,
                    width: 4,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.deepPurpleAccent,
                      blurRadius: 10,
                      offset: Offset(0, 5),
                    )
                  ],
                ),
                child: ClipOval(
                  child: Image.asset(
                    'assets/Logs.jpg', // Make sure this image exists and is declared in pubspec.yaml
                    width: 360,
                    height: 360,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              SizedBox(height: 20),
              Text(
                'Global Reciprocal Colleges',
                style: TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
              SizedBox(height: 80),
              Text(
                'College of CSS,EDUC,COA,CBAE',
                style: TextStyle(
                  fontSize: 18,
                  color: Colors.deepPurpleAccent,
                  fontWeight: FontWeight.w500,
                ),
              ),
              SizedBox(height: 30),
              Container(
                padding: EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(15),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black12,
                      blurRadius: 8,
                      offset: Offset(1, 3),
                    )
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Mission',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.deepPurpleAccent,
                      ),
                    ),
                    SizedBox(height: 10),
                    Text(
                      'GRC is creating a culture for successful, socially responsible,'
                          'morally upright skilled worker and highly'
                          'competent professionals through values-based quality education',
                      style: TextStyle(fontSize: 16),
                    ),
                    Text(
                      'Vission',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.deepPurpleAccent,
                      ),
                    ),
                    SizedBox(height: 10),
                    Text(
                      'A global community of excellent individuals with values.',
                      style: TextStyle(fontSize: 16),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 30),
              ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => HomeScreen()), // Changed to HomeScreen for clickable buttons
                  );
                },
                child: Text("Home Page"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
class HomePage extends StatelessWidget{
  final List<String> ImageUrls=[
    'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRea4r7xwrhrp3xfDgZTiIczTvSBcQlPvLAlg&s',
    'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRZTUX3aCD_w41yoN6OfUVRGifiVNOqKhdZbg&s',
    'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRZTUX3aCD_w41yoN6OfUVRGifiVNOqKhdZbg&s',
    'https://grc.edu.ph/wp-content/uploads/2020/09/images.jpg',
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('My Photo Gallery'),
        backgroundColor: Colors.deepOrangeAccent,
      ),
      body: Column(
        children: [
          Container(
            height: 300,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: ImageUrls.length,
              itemBuilder: (context,index) {
                return Container(
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: Image.network(
                      ImageUrls[index],
                      width: 400,
                      height: 300,
                      fit: BoxFit.cover,
                    ),
                  ),
                );
              },
            ),
          ),

          Padding(padding: EdgeInsets.all(16.0),
            child: Column(
              children: [
                Text('Image Gallery',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.purple,
                    )
                ),
                SizedBox(height: 8),
                Text('Swipe Left',
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.grey[600],
                  ),
                  textAlign: TextAlign.center,
                )
              ],
            ),

          ),
        ],
      ),
    );

  }
}





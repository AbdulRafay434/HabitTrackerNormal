
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_1/HabitClass.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final List<Habit> habits = [
    Habit(name: 'Morning Run', icon: Icons.directions_run, currentStreak: 10),
    Habit(name: 'Reading', icon: Icons.book, currentStreak: 8),
    Habit(name: 'Sleep', icon: Icons.mode_night, currentStreak: 7),
    Habit(name: 'Sleep', icon: Icons.mode_night, currentStreak: 7),
  ];

  int get doneTodayCount =>
    habits.where((habit) => habit.isDoneToday).length;

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      appBar: AppBar( 
        
        centerTitle: false,
        title: Padding(padding: EdgeInsetsGeometry.only(left: 10),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(padding: EdgeInsetsGeometry.only(left: 100)),
            Text('Good Morning',style: TextStyle(fontSize: 18),),
            Text('Rafay', style: TextStyle(fontWeight:FontWeight.bold, fontSize: 26), textAlign: TextAlign.start,),
            
          ],
        ),
        ),
        
        actions: [
           Padding( padding: EdgeInsetsGeometry.all(10),
                  child: Icon(CupertinoIcons.person_circle, size: 35, color: const Color.fromARGB(255, 131, 215, 134),),
          )
        ],
      ),

      body: Column(
        
      
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(padding: EdgeInsetsGeometry.all(10), 
          child: Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
                Padding(padding: EdgeInsetsGeometry.all(10), 
                child: Container( 
                  width: 100, 
                  height: 150, 
                  decoration: BoxDecoration(color: const Color.fromARGB(111, 197, 232, 218), 
                  borderRadius: BorderRadius.circular(10),
                  ),
                  
                  child: Column(
                    
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      SizedBox(height: 15,),
                      Text("$doneTodayCount", style: TextStyle(fontSize: 30, fontWeight: FontWeight.w900),),
                      Padding(padding: EdgeInsetsGeometry.all(5),child: Text("done today", style: TextStyle(fontSize: 18), textAlign: TextAlign.center,),)
                      
                    ],
                  ),
                  )
                  ),
                Padding(padding: EdgeInsetsGeometry.all(10), 
                child: Container( 
                  width: 100, 
                  height: 150, 
                  decoration: BoxDecoration(color: const Color.fromARGB(111, 197, 232, 218), 
                  borderRadius: BorderRadius.circular(10)),
                  child: Column(
                    
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      SizedBox(height: 15,),
                      Text("12", style: TextStyle(fontSize: 30, fontWeight: FontWeight.w900, color: const Color(0xFF1D9E75)),),
                      Padding(padding: EdgeInsetsGeometry.all(5),child: Text("day streak", style: TextStyle(fontSize: 18), textAlign: TextAlign.center,),)
                      
                    ],
                  ),
                  )
                  ),
                Padding(padding: EdgeInsetsGeometry.all(10), 
                child: Container( 
                  width: 100, 
                  height: 150, 
                  decoration: BoxDecoration(color: const Color.fromARGB(111, 197, 232, 218), 
                  borderRadius: BorderRadius.circular(10)),
                  child: Column(
                    
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      SizedBox(height: 15,),
                      Text("80%", style: TextStyle(fontSize: 30, fontWeight: FontWeight.w900),),
                      Padding(padding: EdgeInsetsGeometry.all(10),child: Text("this week", style: TextStyle(fontSize: 18), textAlign: TextAlign.center,),)
                      
                    ],
                  ),
                  )
                  ),
            ],
          ),
          ),
          Padding(padding: EdgeInsetsGeometry.all(20),
            child: Row(
              children: [
                Text("TODAY'S HABITS", 
                textAlign: TextAlign.start,
                style: TextStyle(fontSize: 18),
                ),
                SizedBox(width: 170,),
                GestureDetector(
                  onTap: () async{
                    final newHabit = await Navigator.push(context, MaterialPageRoute(builder: (context)=> AddHabitScreen() ));

                    if(newHabit !=null){
                      setState(() {
                        habits.add(newHabit);
                      });
                      
                    }
                  },
                  child: Icon(Icons.add),
                )
                
              ],
            )
            
          ),
          Expanded(
            child: ListView.builder(
              itemCount: habits.length,
              itemBuilder: (context, index){
                final habit = habits[index];
                return GestureDetector(
                  onTap: () {
                    Navigator.push(context, 
                    MaterialPageRoute(builder: (context)=> HabitDetails(habit: habit)));
                  },
                  child: 
                    Container(
                      height: 120,
                      margin: EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: const Color.fromARGB(255, 217, 217, 217),
                        borderRadius: BorderRadius.circular(10)
                      ),
                      child: Row(
                        children: [
                          Transform.scale(
                            scale: 1.3,
                            child: Checkbox(
                              checkColor: Colors.white,
                              focusColor: Color.fromARGB(255, 206, 206, 206),
                              hoverColor: const Color.fromARGB(255, 57, 86, 64),
                              activeColor: const Color.fromARGB(255, 4, 113, 30),
                              shape: CircleBorder(),
                              value: habit.isDoneToday,
                              onChanged: (bool? value) {
                                setState(() {
                                  habit.isDoneToday = value ?? false;
                                });
                              },
                            ),
                          ),
                          Icon(habit.icon, size: 26,),
                          Text(habit.name)
                        ],
                      ),
                    ),
                  
                );
              },
            ),
          )
        ],
      ),
        
      
      backgroundColor: Color.fromARGB(255, 234, 234, 234),
      
    );  
    }
}

class AddHabitScreen extends StatefulWidget {
  const AddHabitScreen({super.key});

  @override
  State<AddHabitScreen> createState() => _AddHabitScreenState();
}

class _AddHabitScreenState extends State<AddHabitScreen> {
  final TextEditingController _nameController = TextEditingController();
  IconData _selectedIcon = Icons.star;
  

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('New Habit')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Text('Habit Name'),
            SizedBox(height: 14,),
            TextFormField(
              controller: _nameController,
              decoration: InputDecoration(
                labelText: 'e.g. Morning Run ',
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(10))),
              
            ),
            const SizedBox(height: 16),

            Text('Goal'),
            SizedBox(height: 14,),
            TextFormField(
              
              decoration: InputDecoration(
                labelText: 'e.g. 30 mins ',
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(10))),
              
            ),
            const SizedBox(height: 16),
            Text('Icon'),
            SizedBox(height: 14,),
            // icon picker row
            Wrap(
              children: [Icons.star,Icons.directions_run,Icons.book,Icons.water,Icons.mode_night, Icons.directions_bike].map((icon) {
                return GestureDetector(
                  onTap: () => setState(() => _selectedIcon = icon),
                  child: Container(
                    margin: const EdgeInsets.fromLTRB(0,10,20,10 ),
                    padding: const EdgeInsets.all(15),
                    decoration: BoxDecoration(
                      color: _selectedIcon == icon
                          ? const Color(0xFFE8F7F1)
                          : Colors.grey.shade100,
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(
                        color: _selectedIcon == icon
                            ? const Color(0xFF1D9E75)
                            : Colors.grey.shade300,
                      ),
                    ),
                    child: Wrap(children: [ Icon(icon, size: 30)])
                  ),
                );
              }).toList(),
            ),

            const Spacer(),

            // save button — this is the key part
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF1D9E75),
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onPressed: () {
                  if (_nameController.text.isEmpty) return;

                  // build the new habit
                  final newHabit = Habit(
                    name: _nameController.text,
                    icon: _selectedIcon,
                    currentStreak: 0,
                
                  );

                  // pop back to home AND send the new habit with it
                  Navigator.pop(context, newHabit);
                },
                child: const Text('Save habit',
                  style: TextStyle(color: Colors.white, fontSize: 16)),
              ),
            ),

          ],
        ),
      ),
    );
  }
}

class HabitDetails extends StatelessWidget {

  final Habit habit;
  const HabitDetails({super.key, required this.habit});
  

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        leading: GestureDetector(
          onTap: () {
            Navigator.pop(context);
          },
          child: Icon(Icons.arrow_back),
        
        ),
        title: Text(habit.name, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 24),),
        actions: [
          Row(
            children: [
              Icon(Icons.edit),
              SizedBox(
                width: 15,
              ),
              
            ],
          ),
        ],
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            margin: EdgeInsets.all(20),
            width: double.infinity,
            height: 180,
            decoration: BoxDecoration(
              color: const Color.fromARGB(68, 191, 232, 192),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: const Color.fromARGB(255, 0, 103, 3))),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  
                  Icon(habit.icon, color: const Color.fromARGB(255, 2, 94, 5),size: 36,),
                  Text(habit.name, style: TextStyle(fontSize: 26, fontWeight: FontWeight.w700),),
                  Text("${habit.currentStreak} day streak", style: TextStyle(color: Colors.green, fontSize: 18, fontWeight: FontWeight.w600),)
                ],
              ),
              ),
              Padding(padding: EdgeInsets.only(left: 20), child:Text("THIS WEEK", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: const Color.fromARGB(255, 165, 165, 165)),)),
              Padding(padding: EdgeInsets.all(20), 
              child: Row(
                children: [
                  DayBox(day: 'M'),
                  DayBox(day: 'T'),
                  DayBox(day: 'W'),
                  DayBox(day: 'T'),
                  DayBox(day: 'F'),
                  DayBox(day: 'S'),
                  DayBox(day: 'S'),

                ],
              ),
              ),
              
              Padding(padding: EdgeInsets.all(20), child:
               Row(
                children: [
                  Container(
                    width: 160,
                    height: 180,
                    decoration: BoxDecoration(
                      color: const Color.fromARGB(68, 191, 232, 192),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: const Color.fromARGB(255, 0, 103, 3)),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text("${habit.currentStreak}", style: TextStyle(fontSize: 40, fontWeight: FontWeight.bold, color: Colors.green),),
                        Text("current streak")
                      ],
                    ),
                  ),
                  SizedBox(width: 20,),
                  Container(
                    width: 160,
                    height: 180,
                    decoration: BoxDecoration(
                      color: const Color.fromARGB(68, 191, 232, 192),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: const Color.fromARGB(255, 0, 103, 3)),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text("${habit.currentStreak}", style: TextStyle(fontSize: 40, fontWeight: FontWeight.bold),),
                        Text("Best streak")
                      ],
                    ),
                  )
                
                ],
               ) ,)
        ],
      ),
      
    );
  }
}

class DayBox extends StatefulWidget {
  final String day;
  const DayBox({super.key, required this.day});

  

  @override
  State<DayBox> createState() => _DayBox();
}

class _DayBox extends State<DayBox> {
  bool isChecked = false;

  @override
  Widget build(BuildContext context) {
    
    
    return GestureDetector(
      onTap: () {
        setState(() {
          isChecked = !isChecked;
        });
      },
      child: Padding(padding: EdgeInsets.all(5), child:
      Container(
        width: 40,
        height: 60,
      decoration: BoxDecoration(
        color: isChecked ? const Color.fromARGB(255, 185, 216, 186) : const Color.fromARGB(255, 181, 181, 181),
        
        borderRadius: BorderRadius.circular(10)
      ),
      child: Column(
        
        children: [
          SizedBox(height: 10,),
          Text(widget.day),
          SizedBox(height: 5,),
          Icon(Icons.circle, size: 18, color: isChecked ? const Color.fromARGB(255, 40, 91, 42) : const Color.fromARGB(255, 144, 144, 144),),
          
      ],
      ),
      
    
    )
    )
    );
    
  }
}
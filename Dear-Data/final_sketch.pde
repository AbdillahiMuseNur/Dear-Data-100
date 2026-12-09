
import java.time.*;
import java.time.format.DateTimeFormatter;
import java.util.*;

ArrayList<Car> cars = new ArrayList<Car>();

//Setup
color green = color(35,190,90);
color red = color(230,65,65);
color white = color(255);
color amber = color(230,170,45);
int total = 0;

int[][] attendanceData = {

  // OCTOBER
  {1,1,1}, {0,0,2}, {2,2,2}, {0,2,2},
  {1,1,2}, {2,2,2}, {2,2,2},
  {0,0,0}, {1,1,2}, {2,2,2},
  {0,2,2}, {0,0,2}, {2,2,2},
  {2,2,2}, {0,0,0}, {1,1,2},
  {2,2,2}, {0,2,2}, {0,0,2},
  {2,2,2}, {2,2,2}, {0,0,0},
  {1,1,2}, {2,2,2}, {0,2,2},
  {0,0,2}, {2,2,2},

  // NOVEMBER
  {2,2,2}, {0,0,0}, {0,0,2}, {2,2,2},
  {0,2,2}, {1,1,2}, {2,2,2}, {2,2,2},
  {2,2,2}, {2,2,2}, {2,2,2},
  {2,2,2}, {2,2,2}, {2,2,2}, {2,2,2}, 
  {0,1,0}, {1,1,2}, {2,2,2}, {1,2,2},
  {1,1,2}, {2,2,2}, {2,2,2},
  {1,1,1}, {0,1,2}, {2,2,2},
  {1,2,2}, {0,0,2}, {2,2,2},
  {2,2,2}, {0,1,1},

  // DECEMBER
  {0,0,2}, {2,2,2}, {1,2,2},
  {0,0,2}, {2,2,2}, {2,2,2},
  {0,1,1}, {1,1,2}
};

void setup() {
  size(1200,720);
  smooth();
  generateData();
}

//Draw
void draw() {
  background(48,125,75);

  drawTitle();
  drawRoads();

  for (Car c : cars) c.display();
  for (Car c : cars) c.hover();

  drawLegend();

  fill(255);
  textAlign(RIGHT);
  text("TOTAL OBSERVATIONS: " + total,1145,695);
}

void generateData() {
  LocalDate start = LocalDate.of(2026,10,5);

  for (int i=0; i<attendanceData.length; i++) {
    LocalDate d = start.plusDays(i);

    int[] results = attendanceData[i];

    int lectures = 0;

    for (int j=0; j<3; j++)
      if (results[j] != 2) lectures++;

    total += lectures == 0 ? 1 : lectures;

    cars.add(new Car(d,results,lectures));
  }
}

// TITLE

void drawTitle() {
  fill(255);
  textAlign(CENTER);
  textSize(30);
  text("THE ROAD TO UNIVERSITY",width/2,45);

  textSize(14);
  text("Ergis university adventure",width/2,72);
}

// ROADS

void drawRoads() {
  String[] months={"OCTOBER","NOVEMBER","DECEMBER"};

  for (int i=0; i<3; i++) {
    float y=135+i*175;

    fill(65);
    noStroke();
    rect(180,y,970,85);

    stroke(255);
    strokeWeight(2);
    line(180,y,1150,y);
    line(180,y+85,1150,y+85);

    stroke(220);
    for (int x=190; x<1140; x+=35)
      line(x,y+42,x+18,y+42);

    fill(255);
    noStroke();
    textAlign(RIGHT,CENTER);
    textSize(13);
    text(months[i],165,y+42);
  }
}

// LEGEND

void drawLegend() {
  int y=665;

  textAlign(LEFT);
  textSize(13);

  fill(green);
  rect(230,y-15,20,15,4);
  fill(255);
  text("Attended",260,y);

  fill(red);
  rect(355,y-15,20,15,4);
  fill(255);
  text("Didn't attend",385,y);

  fill(white);
  stroke(40);
  rect(510,y-15,20,15,4);
  noStroke();
  fill(255);
  text("No university",540,y);
}

// CAR CLASS

class Car {
  LocalDate date;
  int lectures;
  int attended=0;

  int[] results;

  float x,y;
  color body;

  Car(LocalDate d,int[] r,int l) {
    date=d;
    results=r;
    lectures=l;

    for (int i=0; i<3; i++)
      if (results[i]==1) attended++;

    int month=date.getMonthValue()-10;

    x=195+(date.getDayOfMonth()-1)*30.3;
    y=135+month*175+42;

    if (lectures==0)
      body=white;
    else if (attended==lectures)
      body=green;
    else if (attended==0)
      body=red;
    else
      body=amber;
  }

  void display() {
    noStroke();

    fill(15);
    rect(x-11,y-5,5,14,2);
    rect(x+6,y-5,5,14,2);

    fill(body);
    stroke(35);
    rect(x-13,y-7,26,14,5);

    noStroke();
    fill(65,110,140);
    rect(x-6,y-5,11,10,2);

    fill(255,240,150);
    rect(x+10,y-4,3,3);
    rect(x+10,y+1,3,3);
  }

  void hover() {
    if (mouseX<x-16 || mouseX>x+16 ||
        mouseY<y-15 || mouseY>y+15) return;

    float w=190;
    float h=lectures==0 ? 65:105;

    float bx=mouseX+15;
    float by=mouseY-h-10;

    if (bx+w>width) bx=mouseX-w-15;
    if (by<85) by=mouseY+20;

    fill(30);
    stroke(255);
    rect(bx,by,w,h,7);

    fill(255);
    noStroke();
    textAlign(LEFT);
    textSize(12);

    text(
      date.format(DateTimeFormatter.ofPattern("dd MMMM yyyy")),
      bx+10,by+20
    );

    if (lectures==0) {
      text("No lectures today",bx+10,by+45);
    } else {
      text("Lecture attendance:",bx+10,by+42);

      for (int i=0; i<3; i++) {
        if (results[i]==2) continue;

        float px=bx+30+i*45;
        float py=by+65;

        fill(results[i]==1 ? green:red);

        ellipse(px,py,12,12);
        rect(px-5,py+7,10,18,4);
      }
    }
  }
}

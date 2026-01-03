class Player
{
  int x, y;
  float w, h;
  PImage monkey, monkeyLeft, monkeyRight, monkeyUp, monkeyDown;

  float health, maxHealth;//health bar

  Player(int playerX, int playerY)//constructor
  {
    this.x = playerX;
    this.y = playerY;


    maxHealth = 100;
    health = maxHealth;

    //animation upon arrowkeypressed
    monkey = loadImage("munkey.png");
    monkeyLeft = loadImage("animunkeyleft.png");
    monkeyRight = loadImage("animunkeyright.png");
    monkeyUp = loadImage("animm.png");
    monkeyDown = loadImage("animunkeydown.png");

    w = monkey.width;
    h = monkey.height;
  }

  void compass(String compass)

  {
    if (compass.equals("up"))
    {
      monkey = monkeyUp;
    } else if (compass.equals("down"))
    {

      monkey = monkeyDown;
    } else if (compass.equals("left"))
    {

      monkey = monkeyLeft;
    } else if (compass.equals("right"))
    {
      monkey = monkeyRight;
    }
  }
  void reset()//regarding health bar
  {
    health = maxHealth;
  }

  boolean obstacleVplayer(Obstacles obstacle)
  {
    //return the result of checking if the melon has collided with the monkey
    return dist(this.x, this.y, obstacle.fruitX, obstacle.fruitY)<50;
  }
  

  void display()
  {
    image(monkey, width/2, height/2);

    stroke(255);//health bar background
    strokeWeight(1);
    fill(50);
    rectMode(CENTER);//draws from rectangles centre
    rect(x+40, y-10, 43, 4);

    rectMode(RADIUS);
    fill(0, 128, 0);//full health bar colour green
    noStroke();
    float hp = health/maxHealth;//calculates percentage of current health
    rect(x+40, y-9, hp*19, 1);
  }
}

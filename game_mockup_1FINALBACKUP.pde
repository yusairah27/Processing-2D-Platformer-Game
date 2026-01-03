 //<>//
//animation sequence for player or obstacle objects sequence of PImage

//high scores saved and read from file so file handling

//refactored maintainable code with meaningful variable names

//gameover screen

//reusable classes that are not reliant on global variables

//easy to read procedures with no name duplication

final int START = 0;
final int PLAYING = 3;
final int FINISHED = 1;
final int PAUSE = 2;
int gameMode = START;

//global variables
PImage background, startBackground, pause, gameOver, victory;
PImage bananaImage;
int bgX, bgY = 0;//global variable background location
int moveAmount = 1;//amount to move background

Player player1;
ArrayList<Bullet>bulletList;//arraylist to hold bullets so new bullets created each time
ArrayList<Obstacles>obstaclesList;

int numOfObstacles = 8;
//scores
int userCounter = 0;
int obstaclesCounter = 0;
int limit = 10;
int amountOfObstacles;
boolean bananasAdded = false;


void setup()//initialisation
{
  size(1200, 700);

  bulletList = new ArrayList<Bullet>();//calling constructor makes list
  obstaclesList = new ArrayList<Obstacles>();

  loadImages();
  generateObstacles();

  player1 = new Player(width/2, height/2);

  amountOfObstacles = obstaclesList.size();
}

void draw()//animation runs every 60th of a second
{
  if (gameMode == START)
  {
    startScreen();
  }

  if (gameMode == PLAYING)
  {
    playingScreen();
  }
  if (gameMode == PAUSE)
  {
    pauseScreen();
    if (keyPressed)
    {
      if (key == 'h')
      {
        gameMode = PLAYING;
      }
    }
  }

  if (gameMode == FINISHED)
  {
    finishedScreen();
  }
}

void loadImages()
{
  startBackground = loadImage("start3.png");
  startBackground.resize(width, height);

  background = loadImage("starb.jpg");//loads background jpg image from file directory
  background.resize(width, height);//sets image to be same size as the canvas

  pause = loadImage("pause.jpg");
  pause.resize(width, height);

  //rectMode(CENTER);
  gameOver = loadImage("gameOver.png");
  gameOver.resize(width, height);

  victory = loadImage("Victory.png");
  victory.resize(width, height);

  bananaImage = loadImage("bananaaa.png");
}

void generateObstacles()
{
  //randomised locations
  for (int i=0; i<numOfObstacles; i++)
  {
    //random movement
    int cx = (int)random(1200);//initial coconut obstacle positions
    int cy = (int)random(700);
    int mx = (int)random(1200);//melon positions
    int my = (int)random(700);
    Obstacles coconut = new Obstacles(cx, cy, -0.14, -0.14, loadImage("coconut.png"));
    Obstacles melon = new Melon(mx, my, -0.14, -0.14, loadImage("melon1.png"), 100);//call the constructor to initialise melon obstacle
    obstaclesList.add(melon);
    obstaclesList.add(coconut);
  }
}

void playingScreen()
{
  controls();//change monkey image

  scrollBackground();
  fill(0);

  updateBullets();
  updateObstacles();
  
  player1.display();

  scores();

  if (obstaclesCounter == 3 && !bananasAdded)//if attacked 3 times, player can use bananas to revive health
  {
    for (int i = 0; i<5; i++)
    {
      int bx = (int)random(1200);//banana positions
      int by = (int) random(500);
      Banana banana = new Banana(bx, by, -0.13, -0.13, bananaImage);
      obstaclesList.add(banana);
    }
    bananasAdded = true;
  }

  if (keyPressed)
  {
    if (key == 'j')
    {
      gameMode = PAUSE;
    }
  }
}

void updateObstacles()
{

  Obstacles hitObstacles = null;
  for (Obstacles theObstacles : obstaclesList)//for(each)loop that parses through all obstacles instead of just saying display
  {
    theObstacles.display();
    theObstacles.update();
    theObstacles.randomMovement();

    //if monkey player collides with one of the obstacles that is not a banana
    if (player1.obstacleVplayer(theObstacles)&& !(theObstacles instanceof Banana))
    {
      println("player damaged");
      hitObstacles = theObstacles;
      player1.health -= 10;
      obstaclesCounter += 1;//if obstacle hits monkey then score increases

      if (player1.health == 0 || amountOfObstacles<=0)
      {
        println("GAME OVER");
        gameMode = FINISHED;
      }
    } else if (theObstacles instanceof Banana)
    {
      ((Banana) theObstacles).reviveHealth(player1);
      if (((Banana) theObstacles).shouldRemove)
      {
        println("revive health");
        hitObstacles = theObstacles;//removal
      }
    }
  }
  if (hitObstacles != null)//has the collision occured
  {
    obstaclesList.remove(hitObstacles);
  }
  for (int i=obstaclesList.size()-1; i>=0; i--)//for loop that removes shot obstacles
  {
    Obstacles theObstacles = obstaclesList.get(i);

    if (theObstacles.shouldRemove)
    {
      obstaclesList.remove(i);//remove obstacle from list
      theObstacles = null;
    } else
    {
      theObstacles.update();//update obstacles position if not removed
    }
  }
}

void updateBullets()
{
  Obstacles hitObstacles = null;

  //player1.display();

  for (Bullet jBullet : bulletList)//for(each)loop that parses through all bullets
  {
    if (jBullet != null)
    {
      jBullet.display();
      jBullet.shootUp();
      jBullet.checkRemove();

      for (Obstacles theObstacles : obstaclesList)//for(each)loop that parses through all obstacles
      {
        jBullet.checkRemove();

        if (theObstacles.bulletvObstacle(jBullet) && !(theObstacles instanceof Banana))
        {
          hitObstacles = theObstacles;
          println("shot");//if bullet hits obstacle
          jBullet.shouldRemove = true;
        }
      }
    }
  }
  if (hitObstacles != null)
  {
    println("remove");
    obstaclesList.remove(hitObstacles);
    amountOfObstacles -= 1;
    userCounter += 1;//increase player score by 1 if successfully shoots an obstacle
  }
  for (int i=bulletList.size()-1; i>=0; i--)//for loop that removes unwanted bullets
  {

    Bullet jBullet = bulletList.get(i);
    jBullet.checkRemove();//check if bullet should be removed due to collision or out of bounds

    if (jBullet.shouldRemove == true)
    {
      bulletList.remove(i);//remove from the list
      jBullet = null;
    } else
    {
      jBullet.shootUp();//proceed to update bullet position
    }
  }
}

void startScreen()
{
  image(startBackground, bgX, bgY);

  if (keyPressed)
  {
    if (key == 'g')
    {
      gameMode = PLAYING;
      if (key == 'j')
      {
        gameMode = PAUSE;
      }
    }
  }
}

void pauseScreen()
{
  image(pause, bgX, bgY);
}

void finishedScreen()
{
  image(gameOver, this.bgX, this.bgY);  //displays the game over screen
}

void scrollBackground()//draws 3x3 grid of images so background is wrapped in all images
{
  for (int column=-1; column<2; column++)//3 columns of background images
  {
    for (int row=-1; row<2; row++)//3 rows of background images
    {
      image(background, bgX+(width*column), bgY+(height*row));
    }
  }
}

void scores()
{
  fill(75, 25, 95);
  square(width/2, 20, 40);
  fill(75, 25, 95);
  square(width/2+80, 20, 40);
  strokeWeight(7);
  stroke(0);
  line(width/2+40, 0, width/2+40, 60);

  //score display for monkey character
  fill(0);
  textSize(20);
  text("player", width/2-27, 17);
  text("enemy", width/2+53, 17);
  textSize(54);
  text(userCounter, width/2-17, 57);
  text(obstaclesCounter, width/2+67, 57);//score display for obstacles

  if (gameMode == FINISHED)
  {
    if (userCounter>obstaclesCounter)
    {
      image(victory, this.bgX, this.bgY);
    } else
    {
      finishedScreen();
    }
  }

  //if (gameMode == FINISHED && userCounter>obstaclesCounter)//decides whether to display game over or game won screen
  //{
  //  //player has won
  //  //display game won screen
  //  image(victory, this.bgX, this.bgY);
  //}
  //if ((amountOfObstacles<=2 && obstaclesCounter>userCounter )
  //  ||(obstaclesCounter>userCounter && obstaclesCounter + userCounter == 10))
  //{
  //  //player has lost enemies won
  //  //display game over screen
  //  finishedScreen();
  //}
}

void controls()
{
  if (keyPressed)
  {
    for (Obstacles theObstacles : obstaclesList)//for(each)loop that parses through all obstacles
    {
      if (keyCode == DOWN)
      {
        theObstacles.moveUp();
        bgY=bgY-moveAmount;
        player1.compass("down");
      }
      if (keyCode == UP)
      {
        theObstacles.moveDown();
        bgY=bgY+moveAmount;
        player1.compass("up");
      }
      if (keyCode == RIGHT)
      {
        theObstacles.moveLeft();
        bgX=bgX-moveAmount;
        player1.compass("right");
      }
      if (keyCode == LEFT)
      {
        theObstacles.moveRight();
        bgX=bgX+moveAmount;
        player1.compass("left");
      }
    }
    if (key == 'w')
    {
      bulletList.add(new Bullet(player1.x+47, player1.y));
    }
    if (key == 'a')
    {
      bulletList.add(new Bullet(player1.x+7, player1.y+47));
    }
    if (key == 's')
    {
      bulletList.add(new Bullet(player1.x+47, player1.y+97));
    }
    if (key == 'd')
    {
      bulletList.add(new Bullet(player1.x+77, player1.y+47));
    }
  }
  if (bgX>width || bgX<-width)//if x,y needed to reset
  {
    bgX=0;
  }
  if (bgY>height || bgY<-height)
  {
    bgY=0;
  }
}

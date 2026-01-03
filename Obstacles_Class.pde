class Obstacles//superclass
{
  float fruitX, fruitY;
  float speedX = -0.14, speedY = -0.14;//data members as obstacles are flying fruit
  PImage picture;

  boolean shouldRemove;//if enemy obstacle is shot

  Obstacles(int fruitX, int fruitY, float speedX, float speedY, PImage picture)//constructor
  {
    this.fruitX = fruitX;
    this.fruitY = fruitY;
    this.speedX = speedX;
    this.speedY = speedY;
    this.picture = picture;

    shouldRemove = false;
  }

  void update()//makes code more compact when called in draw
  {
    this.randomMovement();
  }

  void display()
  {
    image(picture, fruitX, fruitY);//creates melon image at x and y coordiantes from constructor
  }

  void moveDown()
  {
    //move all obstacles down
    fruitY = fruitY + 7;
  }
  void moveRight()
  {
    //move all obstacles right
    fruitX = fruitX + 7;
  }
  void moveUp()
  {
    //move all obstacles up
    fruitY = fruitY - 7;
  }
  void moveLeft()
  {
    //move all obstacles right
    fruitX = fruitX - 7;
  }

  void randomMovement()
  {  
    fruitX += random(-1, 1);
    fruitY += random(-1, 1);


    for (int i=0; i<obstaclesList.size(); i++)//for loop to change direction of motion
    {
      Obstacles theObstacles = obstaclesList.get(i);
      if (theObstacles.fruitX >=width)//if ball hits right hand side of screen
      {
        theObstacles.speedX = -speedX;//speed of ball changes to go left instead
      }
      if (theObstacles.fruitX<=0)//if left hand side of the screen is hit
      {
        theObstacles.speedX = -speedX;//changes the direction of ball to go right
      }
      fruitX = fruitX + speedX;//moves the ball right

      if (theObstacles.fruitY>=height)//if ball hits bottom of screen
      {
        theObstacles.speedY = -speedY;
      }
      if (theObstacles.fruitY<=0)//if ball hits top of screen
      {
        theObstacles.speedY = -speedY;
      }
      fruitY = fruitY + speedY;
    }
  }

  boolean bulletvObstacle(Bullet bulletCheck)
  {//return the result of checking if the bullet and obstacle have collided
    return dist(this.fruitX, this.fruitY, bulletCheck.x, bulletCheck.y) < 50;
  }

  boolean edgeCollide()
  {
    return fruitX>(width-40);//screen width
  }
 
}

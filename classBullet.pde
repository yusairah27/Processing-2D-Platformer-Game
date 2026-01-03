class Bullet
{
  int x, y;//data members
  int diameter;//for circular bullets
  int bulletSpeed;

  boolean shouldRemove;

  Bullet(int startX, int startY)//constructor
  {
    this.x = startX;//only necessary for these x,y as these are changing
    this.y = startY;

    diameter = 12;//set value which will not change
    bulletSpeed = 5;

    //if bullet is inactive needs to be removed from the list or wastes space
    shouldRemove = false;
  }

  void display()//methods
  {
    fill(10, 200, 30);//rgb fill colour
    circle(x, y, diameter);
  }


  void shootUp()//so bullet shoots upwards
  {
    if (key == 'w')
    {
      y -= bulletSpeed;
    } else if (key == 's')
    {
      y += bulletSpeed;
    } else if (key == 'a')
    {
      x -= bulletSpeed;
    } else if (key == 'd')
    {
      x += bulletSpeed;
    }
  }

  boolean outOfBounds()
  {
    return y <0;
  }

  void checkRemove()
  {
    if (y<0||x<0||x>width||y>height)//if bullet exceeds top of screen remove
    {
      shouldRemove = true;
    }
  }
}

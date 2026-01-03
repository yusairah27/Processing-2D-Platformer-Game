class Melon extends Obstacles//inheritance from superclass obstcales
{
  float health, maxHealth;//health bar

  Melon(int fruitX, int fruitY, float speedX, float speedY, PImage picture, float health)
  {
    super(fruitX, fruitY, speedX, speedY, picture);//inheritance using super
    this.health = health;

    this.maxHealth = 100;
    this.health = maxHealth;
  }

  void reset()
  {
    health = maxHealth;
  }

  boolean melonVbullet(Player player)
  {//return the result of checking if the melon and monkey player have collided
    return dist(this.fruitX, this.fruitY, player.x, player.y) < 50;
  }

  //if bullet hits melon health of melon reduces
  void takeDamage(int damage)
  {
    health -= damage;
    if (health <= 0)
    {
      shouldRemove = true;
    }
  }

  void display()
  {
    super.display();//calls method from superclass

    stroke(255);//health bar background
    strokeWeight(1);
    fill(50);
    rectMode(CENTER);//draws from rectangles centre
    rect(fruitX+40, fruitY-10, 43, 4);

    fill(0, 128, 0);//full health bar colour green
    noStroke();
    float hp = health/maxHealth;//calculates percentage of current health
    rectMode(RADIUS);
    rect(fruitX+40, fruitY-9, hp*19, 1);
  }
}

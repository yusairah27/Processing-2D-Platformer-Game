class Banana extends Obstacles
{
  Banana(int fruitX, int fruitY, float speedX, float speedY, PImage picture)
  {

    super(fruitX, fruitY, speedX, speedY, picture);//inheritance using super
  }

  @Override
    void randomMovement()
  {
    super.randomMovement();//inherit random movement from obstacles class
  }

  void reviveHealth(Player player)
  {
    if (player.obstacleVplayer(this))
    {
      player.health += 10;//increase player's health by 10 if player collides
      if (player.health>player.maxHealth)
      {
        player.health = player.maxHealth;//so that health doesn't exceed maximum
      }
      shouldRemove = true;//remove banana from screen after collision
    }
  }
}

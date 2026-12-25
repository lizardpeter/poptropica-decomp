function ShootBlocksUp()
{
   for(i = 1; i < 10; i++)
   {
      this["Skin" + i + "_mc"].VelocityY = 0 - (random(30) + 55);
   }
}
stop();
Friction = 0.35;
secsPerStep = 0.95;
Acceleration = 3;

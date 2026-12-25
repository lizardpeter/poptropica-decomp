function ShootBlocksUp()
{
   i = 1;
   while(i < 10)
   {
      this["Skin" + i + "_mc"].VelocityY = - (random(30) + 55);
      i++;
   }
}
stop();
Friction = 0.35;
secsPerStep = 0.95;
Acceleration = 3;

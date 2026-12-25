if(BallSelected != true)
{
   if(FirstPass == true)
   {
      _y += VelocityY * secsPerStep;
      VelocityY += Acceleration * secsPerStep;
      if(VelocityY > 0 and _y > StableY)
      {
         FirstPass = false;
         HeadedUp = false;
         VelocityY = 9;
         Acceleration = 1.2;
         Friction = 0.75;
      }
   }
   if(HeadedUp != true)
   {
      _y += VelocityY * secsPerStep;
      VelocityY -= Acceleration * secsPerStep;
      if(VelocityY < 0 and _y < StableY)
      {
         HeadedUp = true;
         VelocityY = -EaseVelocity - (random(10) + 8) * 0.2;
         EaseVelocity -= 1;
         if(EaseVelocity < EaseVelocityConstant)
         {
            EaseVelocity = EaseVelocityConstant;
         }
         Acceleration = EaseVelocity * 0.1;
      }
   }
   else if(HeadedUp == true and FirstPass != true)
   {
      _y += VelocityY * secsPerStep;
      VelocityY += Acceleration * secsPerStep;
      if(VelocityY > 0 and _y > StableY)
      {
         HeadedUp = false;
         VelocityY = EaseVelocity + (random(10) + 8) * 0.2;
         EaseVelocity -= 1;
         if(EaseVelocity < EaseVelocityConstant)
         {
            EaseVelocity = EaseVelocityConstant;
         }
      }
   }
}
else
{
   if(BallSelectedInitiated != true)
   {
      VelocityY = 4;
      BallSelectedInitiated = true;
   }
   _y += VelocityY * secsPerStep;
   VelocityY -= Acceleration * secsPerStep;
   if(VelocityY < 0.5 and AscentHasStarted != true)
   {
      AscentHasStarted = true;
      VelocityY = -40;
      if(_parent.GenderAlreadySelected != true)
      {
         _parent.GenderAlreadySelected = true;
         _parent.GlassBallGirlClip.BallSelected = true;
         CoolHissSound = new Sound();
         CoolHissSound.attachSound("CoolHissSound.wav");
         CoolHissSound.setPan((_x - 250) / 5 * 2);
         CoolHissSound.start();
      }
   }
   if(_y < -1000)
   {
      _parent._parent.nextFrame();
   }
}

rainDensity = 0;
rainAngle = 50;
raining = false;
onEnterFrame = function()
{
   this.clear();
   this.lineStyle(1, 16777215, 10);
   for(i = 1; i <= rainDensity; i++)
   {
      rainX = Math.random() * (640 + rainAngle) - rainAngle;
      rainY = 0;
      this.moveTo(rainX, rainY);
      this.lineTo(rainX + rainAngle, rainY + 480);
   }
   if(raining && rainDensity < 20)
   {
      rainDensity += 0.1;
   }
   else if(!raining && rainDensity > 0)
   {
      rainDensity -= 0.1;
   }
};

rainDensity = 0;
rainAngle = 50;
raining = false;
onEnterFrame = function()
{
   this.clear();
   this.lineStyle(1,16777215,10);
   i = 1;
   while(i <= rainDensity)
   {
      rainX = Math.random() * (640 + rainAngle) - rainAngle;
      rainY = 0;
      this.moveTo(rainX,rainY);
      this.lineTo(rainX + rainAngle,rainY + 480);
      i++;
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

function action()
{
   spark._visible = !spark._visible;
   if(spark._visible)
   {
      spark.onEnterFrame = function()
      {
         if(fadein && this._alpha < 100)
         {
            this._alpha += 4;
         }
         else if(!fadein && this._alpha > 20)
         {
            this._alpha -= 4;
         }
         else
         {
            fadein = !fadein;
         }
      };
   }
   else
   {
      spark._alpha = 0;
      fadein = true;
      delete spark.onEnterFrame;
   }
}
hideHair = true;
questOnly = true;
spark._visible = false;
spark._alpha = 0;
var fadein = true;

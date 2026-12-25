function fadeInOut()
{
   this.t += 0.08;
   this._alpha = 85 + 15 * Math.sin(this.t);
}
function pressButton()
{
   enteredValue += this.num;
}
function greenLight()
{
   blueOverlay.onRollOver = function()
   {
      _root.pointer.gotoAndStop("loading");
   };
   lightGreen.nextFrame();
   wait = 0;
   onEnterFrame = function()
   {
      wait++;
      if(wait > 30)
      {
         delete onEnterFrame;
         _root.scene.openDoor();
         _root.closePopup();
      }
   };
}
function redLight()
{
   lightRed.nextFrame();
   wait = 0;
   onEnterFrame = function()
   {
      wait++;
      if(wait > 30)
      {
         delete onEnterFrame;
         lightRed.prevFrame();
      }
   };
}
var enteredValue = "";
i = 0;
while(i <= 11)
{
   btn = this["btn" + i];
   btn.num = i;
   if(i == 10)
   {
      btn.num = "*";
   }
   if(i == 11)
   {
      btn.num = "#";
   }
   btn.onPress = pressButton;
   i++;
}
i = 1;
while(i <= 4)
{
   heat = this["heat" + i];
   heat.t = - i;
   heat.onEnterFrame = fadeInOut;
   i++;
}
btnEnter.onPress = function()
{
   if(enteredValue == "2014")
   {
      greenLight();
   }
   else
   {
      redLight();
   }
   enteredValue = "";
};

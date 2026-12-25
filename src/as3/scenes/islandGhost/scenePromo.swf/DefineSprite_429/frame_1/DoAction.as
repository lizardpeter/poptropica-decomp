function spin(fast)
{
   gFast = fast;
   this.onEnterFrame = function()
   {
      if(spinTime <= 0)
      {
         if(gFast)
         {
            spinTime = utils.Utils.getRandomNumber(10, 30);
            spinVel = utils.Utils.getRandomNumber(20, 50);
         }
         else
         {
            spinTime = utils.Utils.getRandomNumber(15, 120);
            spinVel = utils.Utils.getRandomNumber(-20, 20);
         }
      }
      spinTime--;
      this._rotation += spinVel;
   };
}
function stopSpin()
{
   delete this.onEnterFrame;
}
var spinTime = 0;
var spinVel = 0;
var gFast = false;

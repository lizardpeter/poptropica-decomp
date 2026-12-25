function turnPlatforms(platformNum)
{
   for(i = 1; i <= 4; i++)
   {
      tp = this["tp" + i];
      if(tp.num != platformNum)
      {
         tp.targetRotation += 90;
         _root.camera.scene.turnPlatform(tp.num);
      }
   }
}
takeClick.onRollOver = function()
{
   _root.pointer.gotoAndStop("loading");
};
takeClick._visible = false;
canShake = true;
onEnterFrame = function()
{
   if(takeClick._visible)
   {
      if(canShake)
      {
         canShake = false;
         this._x += 1;
      }
      else
      {
         canShake = true;
         this._x -= 1;
      }
   }
};

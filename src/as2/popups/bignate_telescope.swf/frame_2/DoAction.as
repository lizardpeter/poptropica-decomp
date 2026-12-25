say._visible = false;
midX = stageWidth / 2;
midY = stageHeight / 2;
char = _root.camera.scene.char;
onEnterFrame = function()
{
   scene._x += (0 - (_xmouse - midX)) / 10;
   scene._y += (0 - (_ymouse - midY)) / 10;
   if(scene._x > 0)
   {
      scene._x = 0;
   }
   else if(scene._x < -4800 + stageWidth)
   {
      scene._x = -4800 + stageWidth;
   }
   if(scene._y > 0)
   {
      scene._y = 0;
   }
   else if(scene._y < -2400 + stageHeight)
   {
      scene._y = -2400 + stageHeight;
   }
};
if(char.avatar.checkItem(98))
{
   scene.map._visible = false;
}
else
{
   hit.onEnterFrame = function()
   {
      if(this.hitTest(scene.map))
      {
         if(!char.avatar.checkEvent("sawMap"))
         {
            char.avatar.completeEvent("sawMap");
         }
         delete this.onEnterFrame;
         if(scene.map._visible)
         {
            say._xscale = say._yscale = 0;
            say._visible = true;
            say.onEnterFrame = function()
            {
               this._xscale = this._yscale += (100 - this._xscale) / 4;
            };
         }
      }
   };
}

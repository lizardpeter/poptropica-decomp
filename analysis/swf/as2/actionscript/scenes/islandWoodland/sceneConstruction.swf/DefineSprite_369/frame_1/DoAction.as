function checkDistance()
{
   dx = char._x - this._x;
   dy = char._y - this._y;
   d = Math.sqrt(dy * dy + dx * dx);
   if(d < 100)
   {
      if(!hiding)
      {
         hiding = true;
         mushroomAnimation.gotoAndPlay("hide");
      }
   }
   else if(hiding)
   {
      hiding = false;
      mushroomAnimation.gotoAndPlay("show");
   }
}
char = _root.camera.scene.char;
hiding = false;
onEnterFrame = checkDistance;

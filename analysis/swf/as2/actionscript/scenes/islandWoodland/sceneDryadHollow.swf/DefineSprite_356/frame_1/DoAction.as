function checkDistance()
{
   dx = char._x - this._x;
   dy = char._y - this._y;
   d = Math.sqrt(dy * dy + dx * dx);
   if(d < 200)
   {
      if(!played)
      {
         play();
         played = true;
      }
   }
   else if(played)
   {
      played = false;
   }
}
stop();
char = _root.camera.scene.char;
played = false;
onEnterFrame = checkDistance;

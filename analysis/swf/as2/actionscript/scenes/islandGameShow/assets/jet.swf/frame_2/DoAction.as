function moveJet()
{
   if(cancelling)
   {
      goalX = char._x;
      goalY = -500;
      wait++;
      if(wait > 90)
      {
         delete onEnterFrame;
         scene._y = 0;
         this.removeMovieClip();
      }
   }
   else if(entering)
   {
      goalX = char._x + 80;
      goalY = char._y - 80;
      wait++;
      if(wait > 50)
      {
         scene._y = 0;
         _root.popup("GameShow/jetDashboard.swf",true,true);
      }
   }
   else
   {
      goalX = char._x;
      goalY = char._y - 200;
   }
   t += 0.05;
   shakeMag = (1000 - (char._y - _Y)) / 250;
   if(shakeMag < 0)
   {
      shakeMag = 0;
   }
   if(shakeMag > 2)
   {
      shakeMag = 2;
   }
   scene._y = shakeMag * Math.sin(t * 20);
   ax = (goalX - _X) / 60;
   ay = (goalY - _Y) / 60 + 0.5 * Math.sin(t);
   if(Math.abs(ax) > maxAccel)
   {
      ax *= maxAccel / Math.abs(ax);
   }
   if(Math.abs(ay) > maxAccel)
   {
      ay *= maxAccel / Math.abs(ay);
   }
   vx += ax;
   vy += ay;
   vx *= damp;
   vy *= damp;
   _X = _X + vx;
   _Y = _Y + vy;
   _rotation = (vx + vy) / 2;
}
function cancelJet()
{
   wait = 0;
   entering = false;
   cancelling = true;
   _root.takeClick._visible = false;
}
function takeOff()
{
   char._visible = false;
   delete char.onEnterFrame;
   this.vy = 0;
   this.vx = 0;
   _parent.panChar = this;
   this.onEnterFrame = function()
   {
      this.vx -= 0.2;
      this.vy -= 0.5;
      this._x += this.vx;
      this._y += this.vy;
      if(this._y < -150)
      {
         delete this.onEnterFrame;
         char.exitRoom(this);
      }
   };
}
char = _parent.char;
scene = _parent;
_X = char._x;
_Y = char._y - 1000;
ax = 0;
ay = 0;
vx = 0;
vy = 0;
damp = 0.85;
maxAccel = 2;
t = 4;
wait = 0;
_root.convertToBitmap(jetVector,true);
onEnterFrame = moveJet;
hit.angle = 360;
hit.labelText = "FLY";
hit.onRollOver = _root.exitClickRollOver;
hit.onRelease = function()
{
   _root.takeClick._visible = true;
   entering = true;
};

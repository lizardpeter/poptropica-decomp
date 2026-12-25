stop();
ground = _parent.baseGround;
t = 0;
mag = 6;
t2 = 0;
this.onEnterFrame = function()
{
   if(Math.random() * 20 < 1)
   {
      eyes.play();
   }
   t += mag / 20;
   tail._rotation = mag * Math.sin(t) + mag;
};

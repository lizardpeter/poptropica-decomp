stop();
this.lid._visible = false;
_parent.lid2.lid._visible = false;
var t = 0;
this.onEnterFrame = function()
{
   if(t == 3)
   {
      this.lid._visible = false;
      _parent.lid2.lid._visible = false;
   }
   else if(t == 120)
   {
      this.lid._visible = true;
      _parent.lid2.lid._visible = true;
      t = 0;
   }
   t++;
};

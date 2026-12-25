stop();
wolf.gotoAndPlay("growl");
var wait = 0;
this.onEnterFrame = function()
{
   wait++;
   if(wait > 90)
   {
      wait = 0;
      this.gotoAndPlay("secondPass");
      delete this.onEnterFrame;
   }
};

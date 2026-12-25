function loadChar()
{
   function initChar()
   {
      char.createBackPlayer();
      char.avatar.nextFrame();
      delete char.onPress;
      wait = 0;
      onEnterFrame = function()
      {
         char.avatar.gotoAndStop(815);
         char.avatar.head.eyes.pupils.gotoAndStop(2);
         char.avatar.head.mouth.gotoAndStop(40);
         wait++;
         if(wait > 10)
         {
            delete onEnterFrame;
            char.filters = savedFilter;
            char.setMask(charMask);
            _parent.nextFrame();
         }
      };
   }
   savedFilter = char.filters;
   var _loc2_ = new MovieClipLoader();
   _loc2_.loadClip("char.swf", char);
   onEnterFrame = function()
   {
      if(char.loadingFinished)
      {
         delete onEnterFrame;
         initChar();
      }
   };
}
stop();
if(_root.desc == "MainHall")
{
   loadChar();
}
else
{
   nextFrame();
}

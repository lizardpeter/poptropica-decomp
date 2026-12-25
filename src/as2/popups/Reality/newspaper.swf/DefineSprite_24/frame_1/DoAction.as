function loadChar()
{
   function initChar()
   {
      char.createNPC(0, 0, 0, 0, "specific", 1, null, 16505690, 0, "casual", "angry", "buckyLucas", 1, "buckyLucas", "buckyLucas", "buckyLucas", 1, 1, "buckyLucas", "buckyLucas");
      char.avatar.nextFrame();
      delete char.onPress;
      wait = 0;
      onEnterFrame = function()
      {
         char.avatar.gotoAndStop(815);
         char.avatar.head.eyes.pupils.gotoAndStop(2);
         wait++;
         if(wait > 10)
         {
            delete onEnterFrame;
            char.filters = savedFilter;
            char.setMask(charMask);
            this._visible = true;
            _parent.nextFrame();
         }
      };
   }
   savedFilter = char.filters;
   var _loc3_ = new MovieClipLoader();
   _loc3_.loadClip("char.swf", char);
   onEnterFrame = function()
   {
      if(char.loadingFinished)
      {
         delete onEnterFrame;
         initChar();
      }
   };
}
this._visible = false;
loadChar();

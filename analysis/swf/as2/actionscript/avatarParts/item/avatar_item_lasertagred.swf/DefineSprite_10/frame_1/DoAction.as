function action()
{
   _parent._parent._parent.action("sword");
}
function fire()
{
   fireLaser.gotoAndPlay("shoot");
}
function checkHits(laser)
{
   if(!scene.common)
   {
      return undefined;
   }
   i = 0;
   while(i <= 6)
   {
      nextChar = scene["char" + i];
      if(i == 0)
      {
         nextChar = scene.char;
      }
      if(nextChar != _parent._parent._parent)
      {
         if(nextChar.hitTest(laser))
         {
            buzz(nextChar);
         }
      }
      i++;
   }
}
function buzz(curChar)
{
   curChar.electrify(16522797);
   curChar.action("pop");
   curChar.createEmptyMovieClip("buzzWaiter",5000);
   curChar.buzzWaiter.wait = 0;
   curChar.buzzWaiter.onEnterFrame = function()
   {
      this.wait++;
      if(this.wait > 5)
      {
         delete this.onEnterFrame;
         this._parent.unElectrify();
         this.removeMovieClip();
      }
   };
}
scene = _root.camera.scene;

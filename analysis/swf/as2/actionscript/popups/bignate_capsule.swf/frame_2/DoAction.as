function win()
{
   _root.popupBack.btnClose.onRelease = function()
   {
      _root.camera.scene.char.avatar.completeEvent("foundCapsule");
      _root.camera.scene.char.exitRoom(bg);
   };
   bg.swapDepths(100);
   bg.onRollOver = function()
   {
      _root.pointer.gotoAndStop("loading");
   };
   wait = 0;
   onEnterFrame = function()
   {
      wait++;
      if(wait == 30)
      {
         nextFrame();
         delete onEnterFrame;
      }
   };
}
stop();
startX = box._x;
startY = box._y;
targetX = box._x;
targetY = box._y;
dragging = false;
box.shape.onRollOver = box.hatch.onRollOver = _root.useArrow;
box.shape.onPress = function()
{
   offsetY = _ymouse - box._y;
   dragging = true;
};
box.shape.onRelease = box.shape.onReleaseOutside = function()
{
   dragging = false;
};
box.hatch.onPress = function()
{
   if(box._y < 300)
   {
      box.play();
      win();
   }
};
box.onEnterFrame = function()
{
   if(dragging)
   {
      targetY = _ymouse - offsetY;
      if(targetY > startY)
      {
         targetY = startY;
      }
      else if(targetY < 243)
      {
         targetY = 243;
      }
      targetX = startX + (targetY - startY) / 2;
   }
   this._x += (targetX - this._x) / 8;
   this._y += (targetY - this._y) / 8;
   this._rotation = (this._y - startY) / 6;
};

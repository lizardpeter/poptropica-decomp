function scrollPhoto()
{
   var _loc3_ = box._x - this._xmouse;
   var _loc2_ = box._y - this._ymouse;
   var _loc4_ = Math.sqrt(_loc3_ * _loc3_ + _loc2_ * _loc2_);
   if(_loc4_ > 50)
   {
      photo._x += _loc3_ / 18;
      photo._y += _loc2_ / 18;
      if(photo._x > box._x - box._width / 2)
      {
         photo._x = box._x - box._width / 2;
      }
      if(photo._x < box._x + box._width / 2 - photo._width)
      {
         photo._x = box._x + box._width / 2 - photo._width;
      }
      if(photo._y > box._y - box._height / 2)
      {
         photo._y = box._y - box._height / 2;
      }
      if(photo._y < box._y + box._height / 2 - photo._height)
      {
         photo._y = box._y + box._height / 2 - photo._height;
      }
   }
}
function finish()
{
   _root.camera.scene.completeStation1();
   _root.popupBack.btnClose.onRelease();
}
stop();
var scene = this;
var par = this._parent;
scene.onEnterFrame = function()
{
   if(this._xmouse > box._x - box._width / 2 && this._xmouse < box._x + box._width / 2 && this._ymouse > box._y - box._height / 2 && this._ymouse < box._y + box._height / 2)
   {
      _root.pointer.gotoAndStop("target");
      scrollPhoto();
   }
   else
   {
      _root.useArrow();
   }
};
scene.onMouseDown = function()
{
   _root.pointer.target._alpha = 100;
};
photo.hitClip.onPress = function()
{
   par.showMessage("That\'s it!","The dark side of the moon should block the view of the stars behind it. But in this \'\'photo\'\' you can see the stars, proving it\'s a fake.","Finish",finish);
   delete scene.onEnterFrame;
};

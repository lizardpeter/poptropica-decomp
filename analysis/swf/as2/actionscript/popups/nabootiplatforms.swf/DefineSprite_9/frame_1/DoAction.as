this._rotation = _root.camera.scene["tp" + num]._rotation;
curRotation = this._rotation;
targetRotation = curRotation;
onPress = function()
{
   _parent.turnPlatforms(num);
};
onEnterFrame = function()
{
   if(curRotation < targetRotation)
   {
      curRotation += 2;
      _parent.takeClick._visible = true;
   }
   else if(this._name == "tp1")
   {
      _root.useArrow();
      _parent.takeClick._visible = false;
   }
   this._rotation = curRotation;
};

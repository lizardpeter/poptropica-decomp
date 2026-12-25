var c = 1;
while(c <= 6)
{
   this["text" + c]._visible = false;
   trace(this["text" + c]);
   this["color" + c].colorNum = c;
   this["color" + c].onRollOver = function()
   {
      _parent.colorPicker["text" + this.colorNum]._visible = true;
   };
   this["color" + c].onRollOut = function()
   {
      _parent.colorPicker["text" + this.colorNum]._visible = false;
   };
   this["color" + c].onRelease = function()
   {
      _root.camera.scene.ActivateEyeMachine(this.colorNum);
      _root.closePopup();
   };
   c++;
}

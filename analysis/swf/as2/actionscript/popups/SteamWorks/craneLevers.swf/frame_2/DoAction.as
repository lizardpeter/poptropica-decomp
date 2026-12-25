function pressLever()
{
   this.dragging = true;
}
function releaseLever()
{
   this.onRollOut();
   this.dragging = false;
}
function moveLever()
{
   if(this.dragging)
   {
      this.gy = _ymouse;
   }
   if(this.gy < this.by - yLimit)
   {
      this.gy = this.by - yLimit;
   }
   else if(this.gy > this.by + yLimit)
   {
      this.gy = this.by + yLimit;
   }
   this._y += (this.gy - this._y) / 4;
}
function startCrane()
{
   val1 = lever1._y - lever1.by;
   val2 = lever2._y - lever2.by;
   val3 = lever3._y - lever3.by;
   _root.camera.scene.startCrane(val1,val2,val3);
   _root.popupBack.btnClose.onRelease();
}
yLimit = 110;
i = 1;
while(i <= 3)
{
   lever = this["lever" + i];
   lever.onRollOver = _root.useArrow;
   lever.onRollOut = function()
   {
      _root.pointer.gotoAndStop("arrow");
   };
   lever.onPress = pressLever;
   lever.onRelease = lever.onReleaseOutside = releaseLever;
   lever.by = lever._y;
   lever.onEnterFrame = moveLever;
   lever._y = lever.gy = _root.camera.scene.craneLevers["lever" + i]._y;
   i++;
}
btnGo.onRollOver = _root.useArrow;
btnGo.onRollOut = function()
{
   _root.pointer.gotoAndStop("arrow");
};
btnGo.onRelease = startCrane;

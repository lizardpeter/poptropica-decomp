stop();
for(i = 0; i < 26; i++)
{
   this["b" + i].btn.onRelease = function()
   {
      curFloor = parseFloat(this._parent._name.toString().substr(1));
      gotoAndPlay("end");
   };
   this["b" + i].btn.onRollOver = function()
   {
      _root.pointer.gotoAndStop("click");
      if(this._currentframe != 3)
      {
         this.gotoAndStop(2);
      }
   };
   this["b" + i].btn.onRollOut = function()
   {
      _root.pointer.gotoAndStop("arrow");
      if(this._currentframe != 3)
      {
         this.gotoAndStop(1);
      }
   };
}

wait = 0;
var nonMemberBlockEnabled = true;
onEnterFrame = function()
{
   delX = _parent.plane._x - this._x;
   delY = _parent.plane._y - this._y;
   distance = Math.sqrt(delX * delX + delY * delY);
   if(distance < 30 && _parent.speed < 1 && _parent.canLand)
   {
      delete onEnterFrame;
      if(!nonMemberBlockEnabled || _root.isActiveMember() || this._name == "NabootiMain" || this._name == "Nile1")
      {
         _root.camera.scene.char.exitRoom(this);
      }
      else
      {
         _root.popup("Nabooti/nonMemberBlock.swf", true);
      }
   }
   if(selecting || clicked)
   {
      wait++;
      if(wait > 10)
      {
         wait = 0;
         ring = Ring.duplicateMovieClip("ring" + getNextHighestDepth(), getNextHighestDepth());
         ring.onEnterFrame = function()
         {
            this._xscale = this._yscale += 5;
            this._alpha -= 5;
            if(this._alpha <= 0)
            {
               this.removeMovieClip();
            }
         };
      }
   }
};
onRollOver = function()
{
   selecting = true;
   wait = 20;
};
onRollOut = function()
{
   selecting = false;
};
onPress = function()
{
   clicked = true;
   _parent.clicking = false;
   _parent.tX = this._x;
   _parent.tY = this._y;
   _parent.speedFactor = 8;
   _parent.spacing = 40;
};

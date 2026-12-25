stop();
this._xscale = this._yscale = 400;
blackAlpha = 0;
this.onEnterFrame = function()
{
   if(!_parent.pausedGame)
   {
      this._x += (_parent.char._x - this._x) / 4;
      this._y += (_parent.char._y - 50 - this._y) / 4;
      if(_parent.char.swimming)
      {
         this._xscale = 99;
         blackAlpha = 100;
         blackness._alpha = blackAlpha;
         _parent.char.mouseFollow = false;
         _root.responding = true;
         _root.showSay(_parent.char,"Torches don\'t work in water.\nI\'ll need to be more careful!");
         _root.takeClick._visible = true;
         _parent.char.sayFunction = function()
         {
            _parent.char.exitRoom(_parent.doorHit);
         };
         delete _parent.char.onEnterFrame;
         delete this.onEnterFrame;
         return undefined;
      }
      if(_parent.char.avatar.item.flame._xscale > 0)
      {
         _parent.char.avatar.item.flame._xscale -= 0.1;
         _parent.char.avatar.item.flame._yscale -= 0.1;
      }
      if(this._xscale >= 100)
      {
         this._xscale = this._yscale -= 0.5;
      }
      else
      {
         blackAlpha += 0.2;
         blackness._alpha = blackAlpha;
         if(blackAlpha >= 100)
         {
            _parent.char.mouseFollow = false;
            _root.responding = true;
            _root.showSay(_parent.char,"The torch burned out.\nI\'ll have to move faster!");
            _root.takeClick._visible = true;
            _parent.char.sayFunction = function()
            {
               _parent.char.exitRoom(_parent.doorHit);
            };
            delete _parent.char.onEnterFrame;
            delete this.onEnterFrame;
         }
      }
   }
   if(_parent.torchReset.hitTest(_parent.char.hit))
   {
      _parent.char.avatar.item.flame._xscale = _parent.char.avatar.item.flame._yscale = 120;
      blackAlpha = 0;
      blackness._alpha = blackAlpha;
      this._xscale = this._yscale = 400;
   }
};

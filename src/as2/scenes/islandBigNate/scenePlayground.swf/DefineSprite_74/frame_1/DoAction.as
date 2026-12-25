function digHole()
{
   holeDepth++;
   hole = Hole.duplicateMovieClip("hole" + holeDepth, holeDepth);
   hole._x = _parent.spitsy._x - _parent.spitsy._xscale / 100 * 25;
   if(hole._x > 900 && hole._x < 1060 && !foundCapsule && _parent.char.avatar.checkItem(98) && !_parent.girls._visible)
   {
      _parent.holeTarget._x = hole._x;
      foundCapsule = true;
      hole.capsule.onRollOver = _root.useArrow;
      hole.capsule.onRelease = function()
      {
         _parent.getCapsule();
      };
   }
   else
   {
      hole.capsule._visible = false;
   }
   hole._xscale = hole._yscale = 0;
   hole.onEnterFrame = function()
   {
      if(this._xscale < 100)
      {
         this._xscale = this._yscale += 3;
      }
      else
      {
         delete this.onEnterFrame;
         if(!_parent.char.avatar.checkItem(98) && !_parent.girls._visible)
         {
            _root.manualSay(_parent.char, "Digging is a good idea, but\nI could really use a map.");
         }
      }
      dirtDepth++;
      dirt = Dirt.duplicateMovieClip("dirt" + dirtDepth, dirtDepth);
      dirt._x = this._x;
      dirt._xscale = dirt._yscale = Math.random() * 50 + 75;
      dirt._rotation = Math.random() * 360;
      dirt.velX = Math.random() * 10 - 5;
      dirt.velY = Math.random() * 8 - 8;
      dirt.onEnterFrame = function()
      {
         this.velY += 1.5;
         this._x += this.velX;
         this._y += this.velY;
         if(this._y > 0)
         {
            this.onEnterFrame = function()
            {
               if(this._alpha > 0)
               {
                  this._alpha -= 5;
               }
               else
               {
                  this.removeMovieClip();
               }
            };
         }
      };
   };
}
holeDepth = 0;
dirtDepth = 5000;

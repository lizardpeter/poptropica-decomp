class ArmyGuy extends GameElemBase
{
   function ArmyGuy(container, player, gameObj) /*: 6 5 4 3 */
   {
      super(container, player, gameObj);
      this.hazardous = true;
      this.destroyWhenHit = false;
      this.onlyDestroyFromAbove = true;
      this.damage = 0.1;
      this.hitRotations = 1;
      this.hitForce = 15;
   }
   function destroy()
   {
      super.destroy();
   }
   function init(__char, __xMin, __xMax) /*: 5 2 4 3 */
   {
      this._xMin = __xMin;
      this._xMax = __xMax;
      this._char = __char;
      this._active = true;
      this._startedWalking = false;
   }
   function startWalking()
   {
      this._startedWalking = true;
      if(this.__get__isStationary())
      {
      }
      this._char.moveToPoint(new flash.geom.Point(this._xMin, this._char.__get__y()));
   }
   function get isStationary()
   {
      return Math.abs(this._xMin - this._xMax) < 10;
   }
   function update()
   {
      if(!this.__get__isStationary())
      {
         if(!this._startedWalking)
         {
            if(this._char.__get__clip()._y + 100 > this._player.__get__clip()._y)
            {
               this.startWalking();
            }
         }
         else if(this._char.__get__x() <= this._xMin && this._char.__get__clip()._xscale > 0)
         {
            this._char.moveToPoint(new flash.geom.Point(this._xMax, this._char.__get__y()));
            this._char.__get__clip()._xscale = -Math.abs(this._char.__get__clip()._xscale);
         }
         else if(this._char.__get__x() >= this._xMax && this._char.__get__clip()._xscale < 0)
         {
            this._char.moveToPoint(new flash.geom.Point(this._xMin, this._char.__get__y()));
            this._char.__get__clip()._xscale = Math.abs(this._char.__get__clip()._xscale);
         }
      }
   }
   function get hitShape()
   {
      return this._char.__get__clip();
   }
   function attack()
   {
      this._char.__get__clip().action("attack");
   }
   function hit()
   {
      this._active = false;
      this._char.knockBack(30, -20, 20);
      com.greensock.TweenMax.delayedCall(2, this.delayAfterFallComplete, null, this);
   }
   function get clip()
   {
      return this._char.__get__clip();
   }
   function delayAfterFallComplete()
   {
      this._asset._visible = false;
   }
   function scaleChar(scale)
   {
      this._char.__get__clip()._yscale = this._char.__get__clip().charScale = scale;
      this._char.__get__clip()._xscale = this._char.__get__clip().dir * this._char.__get__clip().charScale;
   }
}

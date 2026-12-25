class ArmyGuy extends GameElemBase
{
   var _active;
   var _asset;
   var _char;
   var _player;
   var _startedWalking;
   var _xMax;
   var _xMin;
   var damage;
   var destroyWhenHit;
   var hazardous;
   var hitForce;
   var hitRotations;
   var onlyDestroyFromAbove;
   function ArmyGuy(container, player, gameObj)
   {
      super(container,player,gameObj);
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
   function init(__char, __xMin, __xMax)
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
      if(!this.isStationary)
      {
      }
      this._char.moveToPoint(new flash.geom.Point(this._xMin,this._char.y));
   }
   function get isStationary()
   {
      return Math.abs(this._xMin - this._xMax) < 10;
   }
   function update()
   {
      if(!this.isStationary)
      {
         if(!this._startedWalking)
         {
            if(this._char.clip._y + 100 > this._player.clip._y)
            {
               this.startWalking();
            }
         }
         else if(this._char.x <= this._xMin && this._char.clip._xscale > 0)
         {
            this._char.moveToPoint(new flash.geom.Point(this._xMax,this._char.y));
            this._char.clip._xscale = - Math.abs(this._char.clip._xscale);
         }
         else if(this._char.x >= this._xMax && this._char.clip._xscale < 0)
         {
            this._char.moveToPoint(new flash.geom.Point(this._xMin,this._char.y));
            this._char.clip._xscale = Math.abs(this._char.clip._xscale);
         }
      }
   }
   function get hitShape()
   {
      return this._char.clip;
   }
   function attack()
   {
      this._char.clip.action("attack");
   }
   function hit()
   {
      this._active = false;
      this._char.knockBack(30,-20,20);
      com.greensock.TweenMax.delayedCall(2,this.delayAfterFallComplete,null,this);
   }
   function get clip()
   {
      return this._char.clip;
   }
   function delayAfterFallComplete()
   {
      this._asset._visible = false;
   }
   function scaleChar(scale)
   {
      this._char.clip._yscale = this._char.clip.charScale = scale;
      this._char.clip._xscale = this._char.clip.dir * this._char.clip.charScale;
   }
}

class FaucetHandle extends MovieClip
{
   var basex;
   var isTurned;
   var onEnterFrame;
   var onRelease;
   var onRollOver;
   var t;
   var targetFunction;
   static var MIN_XSCALE = 60;
   function FaucetHandle()
   {
      super();
      this.isTurned = false;
      this.basex = this._x;
      this.onRollOver = _root.useArrow;
      this.onRelease = this.clickHandle;
      this.targetFunction = this.reachedHandle;
   }
   function clickHandle()
   {
      _root.camera.scene.char.clickClipTarget(this);
   }
   function reachedHandle()
   {
      if(this.isTurned == false)
      {
         this.t = 0;
         this.onEnterFrame = this.turnOn;
      }
      else
      {
         this.onEnterFrame = this.turnOff;
      }
      delete this.onRelease;
   }
   function turnOn()
   {
      this.t += 0.1;
      var _loc2_ = Math.cos(this.t);
      if(this._xscale > 0)
      {
         this._x = this.basex - 20 + 20 * _loc2_;
         this._xscale = 100 * _loc2_;
         if(this._xscale < MIN_XSCALE)
         {
            this._xscale = MIN_XSCALE;
            this.endTurn();
         }
      }
      else
      {
         this._x = this.basex + 20 - 20 * _loc2_;
         this._xscale = -100 * _loc2_;
         if(- this._xscale < MIN_XSCALE)
         {
            this._xscale = - MIN_XSCALE;
            this.endTurn();
         }
      }
   }
   function turnOff()
   {
      this.t -= 0.1;
      var _loc2_ = Math.cos(this.t);
      if(this._xscale > 0)
      {
         if(this.t <= 0)
         {
            this._xscale = 100;
            this._x = this.basex;
            this.endTurn();
         }
         else
         {
            this._x = this.basex - 20 + 20 * _loc2_;
            this._xscale = 100 * _loc2_;
         }
      }
      else if(this.t <= 0)
      {
         this._x = this.basex;
         this._xscale = -100;
         this.endTurn();
      }
      else
      {
         this._x = this.basex + 20 - 20 * _loc2_;
         this._xscale = -100 * _loc2_;
      }
   }
   function endTurn()
   {
      delete this.onEnterFrame;
      this.onRelease = this.clickHandle;
      this.isTurned = !this.isTurned;
      if(this.isTurned == true)
      {
         _root.camera.scene.faucet.turnOn();
      }
      else
      {
         _root.camera.scene.faucet.turnOff();
      }
   }
}

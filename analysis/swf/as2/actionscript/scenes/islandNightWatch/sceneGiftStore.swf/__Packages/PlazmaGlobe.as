class PlazmaGlobe extends MovieClip
{
   var clickFunc;
   var globeMC;
   var iIndex;
   var reboltFunc;
   var scene;
   var nMaxForkDepth = 2;
   var nMaxBolts = 5;
   var nMinBolts = 2;
   var scaleDecriment = 45;
   var nMaxReboltTime = 900;
   var nMinReboltTime = 200;
   var bMouseTracking = false;
   var bBolting = false;
   function PlazmaGlobe(gMC, iId)
   {
      super();
      this.stop();
      this.scene = this._parent;
      this.globeMC = gMC;
      this.iIndex = iId;
      this.globeMC.onMC._visible = this.globeMC.globeGlowMC._visible = false;
      this.globeMC.hitMC.onRollOver = mx.utils.Delegate.create(this,this.startTrackMouse);
      this.globeMC.hitMC.onRollOut = mx.utils.Delegate.create(this,this.restoreCenter);
      this.globeMC.hitMC.onRelease = mx.utils.Delegate.create(this,this.togglePower);
   }
   function init()
   {
      trace("PG: init!");
   }
   function togglePower()
   {
      if(!this.bBolting)
      {
         _root.char.clickClipTarget(this._parent);
         this.reBolt(this.globeMC.ballHolderMC,0);
         this.globeMC.onMC._visible = this.globeMC.globeGlowMC._visible = true;
         this.globeMC.offMC._visible = false;
      }
      else
      {
         this.clearBolt(this.globeMC.ballHolderMC);
         this.globeMC.onMC._visible = this.globeMC.globeGlowMC._visible = false;
         this.globeMC.offMC._visible = true;
      }
      this.bBolting = !this.bBolting;
      this.clickFunc(this);
   }
   function reBolt(boltMC, iDepth)
   {
      this.clearBolt(boltMC);
      var _loc7_ = this.nMinBolts + Math.round(Math.random() * (this.nMaxBolts - this.nMinBolts));
      var _loc4_ = new Array();
      boltMC.aBolts = _loc4_;
      if(iDepth == 1)
      {
         this.globeMC.centerGlowMC._xscale = this.globeMC.centerGlowMC._yscale = 30 + Math.random() * 90;
         this.reboltFunc(this);
      }
      var _loc8_;
      if(iDepth < this.nMaxForkDepth)
      {
         _loc8_ = this.nMinReboltTime + Math.round((this.nMaxReboltTime - this.nMinReboltTime) / (iDepth + 1) * Math.random());
         boltMC.uT = _global.setTimeout(mx.utils.Delegate.create(this,this.reBolt),_loc8_,boltMC,iDepth);
      }
      var _loc3_ = 0;
      while(_loc3_ < _loc7_)
      {
         _loc4_[_loc3_] = boltMC.boltHolder.attachMovie("boltMC","b" + boltMC.boltHolder.getNextHighestDepth(),boltMC.boltHolder.getNextHighestDepth());
         if(iDepth == 0 && this.bMouseTracking)
         {
            _loc4_[_loc3_]._rotation = Math.atan(this.globeMC.hitMC._ymouse / this.globeMC.hitMC._xmouse) * 180 / 3.141592653589793;
            if(this.globeMC.hitMC._xmouse < 0)
            {
               _loc4_[_loc3_]._rotation = -180 + _loc4_[_loc3_]._rotation;
            }
            _loc4_[_loc3_]._rotation += 20 - Math.random() * 40;
         }
         else
         {
            _loc4_[_loc3_]._rotation = Math.random() * 360;
         }
         _loc4_[_loc3_]._xscale = 45 + this.scaleDecriment * Math.random();
         _loc4_[_loc3_]._yscale = this.scaleDecriment;
         _loc3_ = _loc3_ + 1;
      }
      _loc3_ = 0;
      while(_loc3_ < _loc7_)
      {
         if(iDepth < this.nMaxForkDepth)
         {
            this.reBolt(_loc4_[_loc3_],iDepth + 1);
         }
         else if(Math.random() > 0.3)
         {
            _loc4_[_loc3_].glowMC = _loc4_[_loc3_].boltHolder.attachMovie("glowBall","glowMC",_loc4_[_loc3_].boltHolder.getNextHighestDepth());
            _loc4_[_loc3_].glowMC._xscale = _loc4_[_loc3_].glowMC._yscale = Math.random() * 250;
         }
         _loc3_ = _loc3_ + 1;
      }
   }
   function clearBolt(boltMC)
   {
      var _loc2_ = 0;
      while(boltMC.boltHolder["b" + _loc2_] != undefined)
      {
         if(boltMC.boltHolder["b" + _loc2_].glowMC != undefined)
         {
            boltMC.boltHolder["b" + _loc2_].glowMC.removeMovieClip();
         }
         this.clearBolt(boltMC.boltHolder["b" + _loc2_]);
         boltMC.boltHolder["b" + _loc2_].removeMovieClip();
         _loc2_ = _loc2_ + 1;
      }
      if(boltMC.uT != undefined)
      {
         clearTimeout(boltMC.uT);
      }
      if(boltMC.aBolts != undefined)
      {
         boltMC.aBolts = null;
      }
   }
   function startTrackMouse()
   {
      _root.useArrow();
      this.bMouseTracking = true;
   }
   function restoreCenter()
   {
      this.bMouseTracking = false;
      this.globeMC.ballHolderMC._y = this.globeMC.ballHolderMC._x = this.globeMC.centerGlowMC._y = this.globeMC.centerGlowMC._x = 22;
   }
}

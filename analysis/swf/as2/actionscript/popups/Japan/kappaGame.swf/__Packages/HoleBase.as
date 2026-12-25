class HoleBase extends MovieClip
{
   var _asset;
   var _blocked;
   var _btn;
   var hole;
   function HoleBase(asset)
   {
      super();
      this._blocked = false;
      this._asset = asset;
      if(this._asset.btn != undefined)
      {
         this._btn = this._asset.btn;
         this._btn.onRelease = function()
         {
            this.hole.onBtnClick();
         };
         this._btn.hole = this;
         this._btn.onRollOver = this.hilite;
         this._btn.onRollOut = this.unHilite;
      }
      this._asset.hole = this;
      this._asset.mcKappa.hole = this;
   }
   function hilite()
   {
      var _loc2_ = new flash.filters.GlowFilter(16777028,0.8,6,6,10,3,false);
      this.filters = [_loc2_];
   }
   function unHilite()
   {
      this.filters = [];
   }
   function init()
   {
      trace("[HoleBase] init");
   }
   function start()
   {
      trace("[HoleBase] start. blocked:" + this._blocked);
      if(!this._blocked)
      {
         this._asset.mcKappa.gotoAndPlay("eat");
         _global.gGame.reactToEatInProgress();
      }
      else
      {
         this._asset.mcKappa.gotoAndPlay("blocked");
         if(this._asset.btn)
         {
            this._asset.btn.gotoAndPlay("rattle");
         }
      }
   }
   function holeBlocked()
   {
      trace("[HoleBase]  holeBlocked");
      this._blocked = true;
   }
   function holeUnBlocked()
   {
      trace("[HoleBase]  holeBlocked");
      this._blocked = false;
   }
   function kappaBlockComplete()
   {
      _global.gGame.kappaBlockComplete();
   }
   function kappaReachBait()
   {
      _global.gGame.kappaReachBait();
   }
   function kappaEatComplete()
   {
      _global.gGame.kappaEatComplete();
   }
   function onBtnClick()
   {
      trace("HoleBase] onBtnClick, this:," + this + "," + "blocked:" + this._blocked);
      this._asset.btn.play();
   }
   function get asset()
   {
      return this._asset;
   }
   function set asset(value)
   {
      this._asset = value;
   }
   function get blocked()
   {
      return this._blocked;
   }
   function set blocked(value)
   {
      trace("[HoleBase] set blocked:" + value + "   asset:" + this._asset);
      this._blocked = value;
   }
}

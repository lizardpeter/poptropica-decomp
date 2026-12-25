class KappaGame extends MovieClip
{
   var _asset;
   var _holeArr;
   var _holeIndex;
   var _mainHole;
   function KappaGame(r, asset)
   {
      super();
      this._asset = asset;
   }
   function initGame()
   {
      trace("[KappaGame] initGame");
      this._holeArr = new Array();
      this._mainHole = new HoleBase(this._asset.mcMainHole);
      this._mainHole.blocked = true;
      this._holeArr.push(this._mainHole);
      var _loc5_ = new HoleBase(this._asset.mcHoleBoulderAsset);
      this._holeArr.push(_loc5_);
      var _loc8_ = new LilyPadHole(this._asset.mcLilyPadHoleAsset);
      this._holeArr.push(_loc8_);
      var _loc7_ = new TreeHole(this._asset.mcTreeHoleAsset);
      this._holeArr.push(_loc7_);
      var _loc6_ = new LanternHole(this._asset.mcLanternHoleAsset);
      this._holeArr.push(_loc6_);
      var _loc3_ = 0;
      var _loc4_;
      while(_loc3_ < this._holeArr.length)
      {
         _loc4_ = this._holeArr[_loc3_];
         _loc4_.init();
         _loc3_ = _loc3_ + 1;
      }
      this._asset.mcBait.mcFish.mcJustFish.onRelease = function()
      {
         _global.gGame.onBaitClick();
      };
      this._asset.mcBait.mcFish.mcJustFish.onRollOver = this.hilite;
      this._asset.mcBait.mcFish.mcJustFish.onRollOut = this.unHilite;
   }
   function hilite()
   {
      var _loc2_ = new flash.filters.GlowFilter(16777028,0.8,5,5,10,3,false);
      this.filters = [_loc2_];
   }
   function unHilite()
   {
      this.filters = [];
   }
   function onBaitClick()
   {
      trace("[KappaGame] onBaitClick asset,mcNet:" + this._asset + "," + this._asset.mcNet + "," + this._parent + "," + this._parent.mcNet);
      this._asset.mcNet.gotoAndPlay("bait");
      this._asset.mcBait.gotoAndStop("clear");
   }
   function baitInNet()
   {
      this._holeIndex = 0;
      this.startKappa();
   }
   function reactToEatInProgress()
   {
   }
   function kappaReachBait()
   {
      this._asset.mcNet.gotoAndStop(1);
   }
   function kappaBlockComplete()
   {
      this.advanceToNextHole();
   }
   function kappaEatComplete()
   {
      trace("[KappaGame] onKappaEatComplete");
      var _loc2_ = 0;
      var _loc3_;
      while(_loc2_ < this._holeArr.length)
      {
         _loc3_ = this._holeArr[_loc2_];
         _loc3_.init();
         _loc2_ = _loc2_ + 1;
      }
      this._asset.char.action("stomp");
      com.greensock.TweenMax.delayedCall(1.75,this.returnCharToNormal);
   }
   function returnCharToNormal()
   {
      trace("[KappaGame] returnCharToNormal");
      _global.gGame.asset.char.action("stand");
      _global.gGame.asset.mcBait.gotoAndPlay("new");
   }
   function startKappa()
   {
      trace("[KappaGame] startKappa");
      if(this._holeArr[1].blocked)
      {
         this._holeIndex = this._holeIndex + 1;
      }
      var _loc2_ = this._holeArr[this._holeIndex];
      _loc2_.start();
   }
   function advanceToNextHole()
   {
      trace("[KappaGame] advanceToNextHole");
      if(this._holeIndex < this._holeArr.length - 1)
      {
         this._holeIndex = this._holeIndex + 1;
         this._holeArr[this._holeIndex].start();
      }
      else
      {
         this._asset.mcNet.gotoAndPlay("caught");
         com.greensock.TweenMax.delayedCall(1,this.makeCharSmile);
         com.greensock.TweenMax.delayedCall(3,this.showWinDialog);
      }
   }
   function makeCharSmile()
   {
      _global.gGame.asset.char.action("laugh");
   }
   function get asset()
   {
      return this._asset;
   }
   function showWinDialog()
   {
      _global.gGame.asset.gotoAndPlay("win");
   }
}

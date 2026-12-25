class LilyPadHole extends HoleBase
{
   var _asset;
   var _frogJumpDir;
   var _frogPadNum;
   var _kappaPadNum;
   function LilyPadHole(asset)
   {
      super(asset);
      this._frogPadNum = 0;
      this._frogJumpDir = 1;
      this._kappaPadNum = 0;
   }
   function init()
   {
      trace("[LilyPadHole] init. asset:" + this.asset);
      var _loc2_ = this._kappaPadNum;
      this._kappaPadNum = int(Math.random() * 3);
      while(this._kappaPadNum == _loc2_)
      {
         this._kappaPadNum = int(Math.random() * 3);
      }
      var _loc3_ = this.asset.mcKappa["pad" + this._kappaPadNum];
      this.asset.mcBubbles._x = _loc3_._x;
      this.asset.mcBubbles._y = _loc3_._y + 38;
   }
   function start()
   {
      trace("[LilyPadHole] start. _frogPadNum:" + this._frogPadNum + "  _kappaPadNum:" + this._kappaPadNum);
      var _loc2_ = (this._frogPadNum != this._kappaPadNum ? "kappaEat" : "kappaBlocked") + this._kappaPadNum;
      this.asset.mcKappa.gotoAndPlay(_loc2_);
      if(this._frogPadNum == this._kappaPadNum)
      {
         this.asset.btn.mcFrog.play();
      }
   }
   function onBtnClick()
   {
      this._frogPadNum += this._frogJumpDir;
      if(this._frogPadNum == 0 && this._frogJumpDir == -1 || this._frogPadNum == 2)
      {
         this._frogJumpDir *= -1;
      }
      this._asset.btn.play();
      trace("[LilyPadHole] onBtnClick. _frogPadNum:" + this._frogPadNum);
   }
}

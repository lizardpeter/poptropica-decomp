class LilyPadHole extends HoleBase
{
   function LilyPadHole(asset)
   {
      super(asset);
      this._frogPadNum = 0;
      this._frogJumpDir = 1;
      this._kappaPadNum = 0;
   }
   function init()
   {
      trace("[LilyPadHole] init. asset:" + this.__get__asset());
      var _loc2_ = this._kappaPadNum;
      this._kappaPadNum = int(Math.random() * 3);
      while(this._kappaPadNum == _loc2_)
      {
         this._kappaPadNum = int(Math.random() * 3);
      }
      var _loc3_ = this.__get__asset().mcKappa["pad" + this._kappaPadNum];
      this.__get__asset().mcBubbles._x = _loc3_._x;
      this.__get__asset().mcBubbles._y = _loc3_._y + 38;
   }
   function start()
   {
      trace("[LilyPadHole] start. _frogPadNum:" + this._frogPadNum + "  _kappaPadNum:" + this._kappaPadNum);
      var _loc2_ = (this._frogPadNum == this._kappaPadNum ? "kappaBlocked" : "kappaEat") + this._kappaPadNum;
      this.__get__asset().mcKappa.gotoAndPlay(_loc2_);
      if(this._frogPadNum == this._kappaPadNum)
      {
         this.__get__asset().btn.mcFrog.play();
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

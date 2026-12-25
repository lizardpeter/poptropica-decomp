function triggerAlert() /*: 5 */
{
   smoke_mc.onEnterFrame = function()
   {
      var _loc4_ = this.getNextHighestDepth();
      var _loc3_ = this.attachMovie("aPuff", "aPuff" + _loc4_, _loc4_);
      _loc3_._xscale = _loc3_._yscale = random(30) + 70;
      _loc3_._x = random(100);
      _loc3_.onEnterFrame = function()
      {
         this._xscale = this._yscale += Math.random() * 2;
         this._alpha -= 2;
         this._y -= 3;
         this._x = this._x - Math.floor(Math.random() * 1 - 1) - Math.random() * 1;
         if(this._alpha <= 0)
         {
            this.removeMovieClip();
         }
      };
      if(_root.camera.scene.char.avatar.checkEvent("nightwatch_sawTanningLady"))
      {
         delete smoke_mc.onEnterFrame;
      }
   };
}
if(_root.camera.scene.sharedContent.alertStage == 5 && _root.camera.scene.char.avatar.checkEvent("nightwatch_sawSnakeInGadget") && !_root.camera.scene.char.avatar.checkEvent("nightwatch_sawSnakeInTanning"))
{
   bed1.by = bed1._y;
   bed1.t = random(3);
   bed1.maxMag = bed1.mag = 6;
   bed1.onEnterFrame = function()
   {
      this.t += 0.7853981633974483;
      this._y = this.by - Math.abs(this.mag * Math.sin(this.t));
      this.mag -= 0.4;
      if(this.mag <= 0)
      {
         this.mag = 0;
      }
      if(this.t > 25.132741228718345)
      {
         this.t = 0;
         this.mag = this.maxMag;
      }
   };
}

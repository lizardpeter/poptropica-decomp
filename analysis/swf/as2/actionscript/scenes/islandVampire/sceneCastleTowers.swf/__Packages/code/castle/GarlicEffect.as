class code.castle.GarlicEffect extends MovieClip
{
   var onEnterFrame;
   static var __instance;
   var c = 1;
   function GarlicEffect()
   {
      super();
      __instance = this;
      this.cacheAsBitmap = true;
   }
   function Emit()
   {
      this.onEnterFrame = Delegate.create(this,this.Produce);
      _root.camera.scene.usedGarlic = true;
   }
   function StopEmitting()
   {
      delete this.onEnterFrame;
   }
   function Produce()
   {
      this.CreatePuff(random(3) + 1);
      _root.camera.scene.CheckForGarlic();
   }
   function CreatePuff($num)
   {
      function OffSet($emitter, $puff, $oX, $oY)
      {
      }
      function Destroy($puff)
      {
         $puff.removeMovieClip();
      }
      this._x = _root.camera.scene.char._x;
      this._y = _root.camera.scene.char._y;
      var _loc3_ = this.attachMovie("puff" + $num,"puff" + this.c,this.getNextHighestDepth());
      _loc3_._alpha = random(65);
      _loc3_._xscale = random(30) + 50;
      _loc3_._yscale = _loc3_._xscale;
      _loc3_._rotation = random(360);
      com.greensock.TweenMax.to(_loc3_,3,{_alpha:0,bezierThrough:[{_x:(Math.random() * 2 - 1) * 30,_y:-30},{_x:(Math.random() * 2 - 1) * 20,_y:-55},{_x:(Math.random() * 2 - 1) * 10,_y:-70}],onUpdate:OffSet,onUpdateParams:[this,_loc3_,this._x,this._y],onComplete:Destroy,onCompleteParams:[_loc3_]});
      this.c++;
   }
}

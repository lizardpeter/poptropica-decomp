class game.objects.Missile extends game.objects.GameObject implements game.objects.IDestructable
{
   function Missile($mc)
   {
      super($mc);
   }
   function Init()
   {
   }
   function WhoAmI()
   {
   }
   function GetMC()
   {
      return this.mc;
   }
   function GetEObject()
   {
      return new Object();
   }
   function TakeDamage() /*: 11 */
   {
      var _loc3_ = _root.camera.scene.attachMovie("BrokenMissile", String("bMissile" + random(9999)), _root.camera.scene.getNextHighestDepth());
      _loc3_._x = this.mc._x;
      _loc3_._y = this.mc._y;
      _loc3_._rotation = this.mc._rotation;
      var _loc7_ = 0;
      var _loc6_ = 0;
      var _loc5_ = game.entities.EntityManager.player.char._x - _loc3_._x;
      var _loc4_ = game.entities.EntityManager.player.char._y - 40 - _loc3_._y;
      var _loc8_ = Math.sqrt(_loc5_ * _loc5_ + _loc4_ * _loc4_);
      _loc5_ /= _loc8_;
      _loc4_ /= _loc8_;
      _loc7_ += _loc5_ * -100;
      _loc6_ += _loc4_ * -80;
      com.greensock.TweenLite.to(_loc3_, 0.6, {_x: _loc3_._x + _loc7_, _y: _loc3_._y + _loc6_ + 40});
      delete this.mc.onEnterFrame;
      this.mc.removeMovieClip();
      game.actions.FireMissile.missiles--;
      game.entities.EntityManager.RemoveDestructable(this);
      _root.trc("Missile is HIT");
   }
   function Destroy()
   {
      return new Object();
   }
}

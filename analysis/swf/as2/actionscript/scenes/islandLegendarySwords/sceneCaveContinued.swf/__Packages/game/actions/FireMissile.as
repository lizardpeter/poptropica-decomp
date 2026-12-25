class game.actions.FireMissile
{
   var _x;
   var _y;
   var onEnterFrame;
   static var missiles = 0;
   var hitType = "missile";
   function FireMissile($launcher, $target)
   {
   }
   static function Launch($launcher, $target)
   {
      function LockOn()
      {
         trace("Attempting Lock");
         HomeToTarget(missile,missileD,$target);
      }
      missiles++;
      var missile = _root.camera.scene.attachMovie("projMissile",String("missle" + random(9999)),_root.camera.scene.getNextHighestDepth());
      var missileD = new game.objects.Missile(missile);
      missile.classLink = game.actions.FireMissile;
      game.entities.EntityManager.NewDestructable(missileD);
      missile._rotation = -90;
      missile._x = $launcher._x;
      missile._y = $launcher._y - 40;
      com.greensock.TweenLite.to(missile,1,{_y:missile._y - 150,onComplete:LockOn});
   }
   static function HomeToTarget($missile, $missileD, $target)
   {
      function Destroy()
      {
         Explode($missile._x,$missile._y);
         removeMovieClip($missile);
         game.entities.EntityManager.RemoveDestructable($missileD);
         missiles--;
      }
      FaceTarget($missile,$target);
      $missile.hitType = "missile";
      $missile.onEnterFrame = function()
      {
         FaceTarget(this,$target);
         var _loc3_ = 0;
         var _loc2_ = 0;
         var _loc5_ = $target._x - this._x;
         var _loc4_ = $target._y - 40 - this._y;
         var _loc6_ = Math.sqrt(_loc5_ * _loc5_ + _loc4_ * _loc4_);
         _loc5_ /= _loc6_;
         _loc4_ /= _loc6_;
         _loc3_ += _loc5_ * 10;
         _loc2_ += _loc4_ * 10;
         var _loc7_ = Math.sqrt(_loc3_ * _loc3_ + _loc2_ * _loc2_);
         if(_loc7_ > 10)
         {
            _loc3_ = _loc3_ * 10 / _loc7_;
            _loc2_ = _loc2_ * 10 / _loc7_;
         }
         this._x += _loc3_;
         this._y += _loc2_;
         PuffSmoke(this._x,this._y);
         if(_loc6_ < 20)
         {
            delete this.onEnterFrame;
            game.entities.EntityManager.player.Stun($missile);
            Destroy();
         }
      };
   }
   static function PuffSmoke($x, $y)
   {
      var _loc2_ = _root.camera.scene.attachMovie("partSmoke",String("smoke" + random(9999)),_root.camera.scene.getNextHighestDepth());
      _loc2_._x = $x;
      _loc2_._y = $y;
      _loc2_._rotation = random(360);
   }
   static function Explode($x, $y)
   {
      var _loc2_ = _root.camera.scene.attachMovie("partExplode",String("explode" + random(9999)),_root.camera.scene.getNextHighestDepth());
      _loc2_._x = $x;
      _loc2_._y = $y;
   }
   static function FaceTarget($missile, $target)
   {
      var _loc1_ = Math.atan2($target._y - 40 - $missile._y,$target._x - $missile._x);
      $missile._rotation = ToDegrees(_loc1_);
   }
   static function ToDegrees($radians)
   {
      return $radians * 57.29577951308232;
   }
}

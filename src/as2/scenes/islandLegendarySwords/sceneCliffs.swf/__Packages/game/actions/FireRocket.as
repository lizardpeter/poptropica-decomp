class game.actions.FireRocket
{
   static var rockets = 0;
   var hitType = "rocket";
   function FireRocket()
   {
   }
   static function Launch($launchX, $launchY, $target) /*: 14 12 13 5 */
   {
      function Explode()
      {
         var _loc2_ = _root.camera.scene.attachMovie("RocketExplosion", String("rocketExplode" + random(9999)), _root.camera.scene.getNextHighestDepth());
         _loc2_.hitType = "rocketExplode";
         _loc2_._x = rocket._x;
         _loc2_._y = rocket._y + 40;
         if(_loc2_.hitTest(game.entities.EntityManager.player.char))
         {
            game.entities.EntityManager.player.Stun(_loc2_);
         }
         if(_loc2_.hitTest(game.entities.MiniBossMissile.schar) && game.entities.MiniBossMissile.dying != true)
         {
            game.entities.MiniBossMissile.schar.avatar.gotoAndPlay("hitReact_big");
            game.entities.MiniBossMissile.HitFromRocket();
         }
         removeMovieClip(rocket);
         removeMovieClip(warning);
      }
      function PuffSmoke()
      {
         var _loc2_ = _root.camera.scene.attachMovie("partSmoke", String("smoke" + random(9999)), _root.camera.scene.getNextHighestDepth());
         _loc2_._x = rocket._x;
         _loc2_._y = rocket._y;
         _loc2_._rotation = random(360);
      }
      _root.trc("LAUNCHING ROCKET!");
      var rocket = _root.camera.scene.attachMovie("Rocket", String("rocket" + random(9999)), _root.camera.scene.getNextHighestDepth());
      rocket._x = $launchX;
      rocket._y = $launchY;
      rocket._rotation = -90;
      rocket.onEnterFrame = PuffSmoke;
      var _loc4_ = $target._x + (random(300) - 150);
      var warning = _root.camera.scene.attachMovie("RocketWarning", String("warning" + random(9999)), _root.camera.scene.getNextHighestDepth());
      warning._x = _loc4_;
      warning._y = _root.camera.scene.baseGround;
      com.greensock.TweenMax.to(rocket, 2.5, {bezierThrough: [{_x: game.actions.FireRocket.MidPoint(rocket._x, $target._x), _y: $target._y - 500}, {_x: _loc4_, _y: _root.camera.scene.baseGround - 40}], orientToBezier: true, ease: com.greensock.easing.Linear.easeNone, onComplete: Explode});
   }
   static function MidPoint($originX, $targetX)
   {
      return $originX - ($originX - $targetX) / 2;
   }
}

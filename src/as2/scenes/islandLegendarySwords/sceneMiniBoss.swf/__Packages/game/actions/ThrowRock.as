class game.actions.ThrowRock
{
   static var rocks = 0;
   static var scene = _root.camera.scene;
   var hitType = "rock";
   function ThrowRock()
   {
   }
   static function Throw($launchX, $launchY, $target) /*: 16 15 14 7 */
   {
      function Explode()
      {
         var _loc2_ = _root.camera.scene.attachMovie("RockBreak", String("rockBreak" + game.actions.ThrowRock.rocks), _root.camera.scene.getNextHighestDepth());
         _loc2_.hitType = "rock";
         _loc2_._x = rock._x;
         _loc2_._y = rock._y + 40;
         if(_loc2_.hitTest(game.entities.EntityManager.player.char))
         {
            game.entities.EntityManager.player.Stun(_loc2_);
         }
         removeMovieClip(rock);
      }
      function CheckForHit()
      {
         for(var _loc4_ in game.actions.ThrowRock.scene)
         {
            _loc3_ = game.actions.ThrowRock.scene[_loc4_];
            if(_loc3_.id == "hit" && _loc3_.funcName == "platformHit")
            {
               if(_loc3_.hitTest(this.coordinates.x, this.coordinates.y, true))
               {
                  _root.trc("hit plat");
               }
            }
         }
      }
      _root.trc("Throw Rock!");
      game.actions.ThrowRock.rocks++;
      var rock = _root.camera.scene.attachMovie("Rock", String("rock" + game.actions.ThrowRock.rocks), _root.camera.scene.getNextHighestDepth());
      rock._x = $launchX;
      rock._y = $launchY;
      rock.isObject = true;
      rock.coordinates = new Object();
      _root.trc(rock._x + ":" + rock._y);
      var _loc6_ = $target._x + (random(300) - 150);
      com.greensock.TweenMax.to(rock, 2.4, {bezierThrough: [{_x: game.actions.ThrowRock.MidPoint(rock._x, $target._x), _y: $launchY - 300}, {_x: _loc6_, _y: $target._y}], orientToBezier: true, ease: com.greensock.easing.Linear.easeNone, onComplete: Explode});
   }
   static function MidPoint($originX, $targetX)
   {
      return $originX - ($originX - $targetX) / 2;
   }
}

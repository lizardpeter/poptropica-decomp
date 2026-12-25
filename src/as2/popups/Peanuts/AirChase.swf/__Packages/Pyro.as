class Pyro
{
   static var mGroup = null;
   static var COLOR_RED = 16724736;
   static var COLOR_WHITE = 16119285;
   static var COLOR_BLACK = 1644825;
   static var COLOR_ORANGE = 16737792;
   static var COLOR_GREY = 6710886;
   static var COLOR_YELLOW = 16763904;
   static var GROUP_TRAILS = 0;
   static var GROUP_SMALL_EXPLOSIONS = 1;
   static var GROUP_EXPLOSIONS = 2;
   static var SMALL_EXPLOSION_PARTICLES = 7;
   static var EXPLOSION_PARTICLES = 15;
   static var TRAIL_LINE_SIZE = 0.25;
   function Pyro()
   {
   }
   static function init(scope)
   {
      trace("initing pyro : " + scope);
      Pyro.mScope = scope;
      Pyro.mGroup = new GroupManager();
      caurina.transitions.properties.ColorShortcuts.init();
   }
   static function updateTrail(id, color, alpha, size, offset, transition) /*: 8 2 3 6 4 5 7 */
   {
      var _loc1_ = Pyro.mGroup.getElementByID(id, Pyro.GROUP_TRAILS);
      _loc1_.color = color;
      _loc1_.alpha = alpha;
      _loc1_.size = size;
      _loc1_.offset = offset;
      _loc1_.transition = transition;
   }
   static function getTrailContainer(id)
   {
      var _loc1_ = Pyro.mGroup.getElementByID(id, Pyro.GROUP_TRAILS);
      return _loc1_.container;
   }
   static function removeTrail(id)
   {
      var _loc1_ = Pyro.mGroup.getElementByID(id, Pyro.GROUP_TRAILS);
      _loc1_.target = null;
      Pyro.mGroup.removeGroupedElement(id, Pyro.GROUP_TRAILS);
   }
   static function removeSmallExplosion(id)
   {
      var _loc1_ = Pyro.mGroup.getElementByID(id, Pyro.GROUP_SMALL_EXPLOSIONS);
      _loc1_.container.removeMovieClip();
      _loc1_.container = null;
      _loc1_.particles = null;
      Pyro.mGroup.removeGroupedElement(id, Pyro.GROUP_SMALL_EXPLOSIONS);
   }
   static function removeExplosion(id)
   {
      var _loc1_ = Pyro.mGroup.getElementByID(id, Pyro.GROUP_EXPLOSIONS);
      _loc1_.container.removeMovieClip();
      _loc1_.container = null;
      _loc1_.particles = null;
      Pyro.mGroup.removeGroupedElement(id, Pyro.GROUP_EXPLOSIONS);
   }
   static function createSmallExplosion(xTarget, yTarget, color) /*: 10 7 8 6 */
   {
      if(Pyro.mGroup == null)
      {
         Pyro.mGroup = new GroupManager();
      }
      var _loc5_ = new Object();
      _loc5_.particles = new Array();
      var _loc3_ = Pyro.mScope.getNextHighestDepth();
      var _loc4_ = Pyro.mScope.createEmptyMovieClip("explosionContainer" + _loc3_, _loc3_);
      _loc5_.container = _loc4_;
      var _loc1_ = undefined;
      for(var _loc2_ = 0; _loc2_ < Pyro.SMALL_EXPLOSION_PARTICLES; _loc2_++)
      {
         _loc3_ = _loc4_.getNextHighestDepth();
         _loc1_ = _loc4_.createEmptyMovieClip("particle" + _loc3_, _loc3_);
         _loc1_.lineStyle(utils.Utils.getRandomNumber(3, 6), color, 100);
         _loc1_.lineTo(1, 1);
         _loc1_._x = xTarget;
         _loc1_._y = yTarget;
         _loc1_.velX = Math.random() * 10 - 5;
         _loc1_.velY = Math.random() * 10 - 5;
         _loc5_.particles.push(_loc1_);
      }
      var _loc9_ = Pyro.mGroup.addElement(_loc5_, undefined, Pyro.GROUP_SMALL_EXPLOSIONS);
      _loc5_.id = _loc9_;
      return _loc9_;
   }
   static function createExplosion(xTarget, yTarget, chunks, trailAsset, trailSize) /*: 22 13 14 12 17 8 */
   {
      if(Pyro.mGroup == null)
      {
         Pyro.mGroup = new GroupManager();
      }
      if(trailSize == undefined)
      {
         trailSize = 10;
      }
      var _loc9_ = new Object();
      _loc9_.particles = new Array();
      var _loc3_ = Pyro.mScope.getNextHighestDepth();
      var _loc6_ = Pyro.mScope.createEmptyMovieClip("explosionContainer" + _loc3_, _loc3_);
      var _loc7_ = _loc6_.createEmptyMovieClip("puffContainer", _loc6_.getNextHighestDepth());
      _loc9_.container = _loc6_;
      var _loc1_ = undefined;
      var _loc20_ = 5;
      var _loc2_ = undefined;
      for(var _loc5_ = 0; _loc5_ < _loc20_; _loc5_++)
      {
         _loc3_ = _loc7_.getNextHighestDepth();
         _loc2_ = _loc7_.attachMovie(trailAsset, "particle" + _loc3_, _loc3_);
         _loc2_._xscale = _loc2_._yscale = trailSize * 2;
         _loc2_._rotation = utils.Utils.getRandomNumber(0, 359);
         _loc2_._x = xTarget + utils.Utils.getRandomNumber(-25, 25);
         _loc2_._y = yTarget + utils.Utils.getRandomNumber(-25, 25);
         utils.ColorUtils.setClipColor(_loc2_, utils.ColorUtils.convertHexToRGB(Pyro.COLOR_ORANGE));
         caurina.transitions.Tweener.addTween(_loc2_, {_color: Pyro.COLOR_GREY, _xscale: 400, _yscale: 400, time: 1, transition: "easeOutElastic"});
         caurina.transitions.Tweener.addTween(_loc2_, {_alpha: 0, time: 1, transition: "linear"});
      }
      for(var _loc4_ = 0; _loc4_ < chunks.length; _loc4_++)
      {
         _loc3_ = _loc6_.getNextHighestDepth();
         _loc1_ = _loc6_.attachMovie(chunks[_loc4_], "particle" + _loc3_, _loc3_);
         _loc1_._x = xTarget;
         _loc1_._y = yTarget;
         _loc1_.velX = Math.random() * 20 - 10;
         _loc1_.velY = Math.random() * 20 - 10;
         _loc1_._rotation = utils.Utils.getRandomNumber(0, 359);
         _loc1_.trailID = Pyro.createTrail(_loc1_, Pyro.COLOR_RED, 100, trailSize, 4, {_alpha: 0, time: 0.5, _color: Pyro.COLOR_BLACK, transition: "linear", _xscale: 200, _yscale: 200}, trailAsset);
         _loc9_.particles.push(_loc1_);
      }
      var _loc21_ = Pyro.mGroup.addElement(_loc9_, undefined, Pyro.GROUP_EXPLOSIONS);
      _loc9_.id = _loc21_;
      return _loc21_;
   }
   static function createTrail(target, color, alpha, size, offset, transition, asset) /*: 10 4 3 8 5 6 9 7 */
   {
      if(Pyro.mGroup == null)
      {
         Pyro.mGroup = new GroupManager();
      }
      var _loc1_ = new Object();
      _loc1_.target = target;
      _loc1_.color = color;
      _loc1_.alpha = alpha;
      _loc1_.size = size;
      _loc1_.offset = offset;
      _loc1_.transition = transition;
      _loc1_.asset = asset;
      _loc1_.container = Pyro.mScope;
      var _loc2_ = Pyro.mGroup.addElement(_loc1_, undefined, Pyro.GROUP_TRAILS);
      return _loc2_;
   }
   static function updateEffects(xOffset, yOffset) /*: 3 2 1 */
   {
      if(Pyro.mGroup.getTotalGroupElements(Pyro.GROUP_TRAILS) > 0)
      {
         Pyro.updateTrails(xOffset, yOffset);
      }
      if(Pyro.mGroup.getTotalGroupElements(Pyro.GROUP_SMALL_EXPLOSIONS) > 0)
      {
         Pyro.updateSmallExplosions();
      }
      if(Pyro.mGroup.getTotalGroupElements(Pyro.GROUP_EXPLOSIONS) > 0)
      {
         Pyro.updateExplosions();
      }
   }
   static function updateTrails(xOffset, yOffset) /*: 5 4 3 */
   {
      var _loc1_ = undefined;
      for(var _loc2_ = 0; _loc2_ < Pyro.mGroup.getTotalGroupElements(Pyro.GROUP_TRAILS); _loc2_++)
      {
         _loc1_ = Pyro.mGroup.getGroupedElementByIndex(_loc2_, Pyro.GROUP_TRAILS);
         Pyro.drawTrail(_loc1_.target, _loc1_.container, _loc1_.color, _loc1_.alpha, _loc1_.size, _loc1_.offset, _loc1_.transition, _loc1_.asset, xOffset, yOffset);
      }
   }
   static function updateSmallExplosions()
   {
      var _loc2_ = undefined;
      for(var _loc1_ = 0; _loc1_ < Pyro.mGroup.getTotalGroupElements(Pyro.GROUP_SMALL_EXPLOSIONS); _loc1_++)
      {
         _loc2_ = Pyro.mGroup.getGroupedElementByIndex(_loc1_, Pyro.GROUP_SMALL_EXPLOSIONS);
         Pyro.drawSmallExplosion(_loc2_.id, _loc2_.particles);
      }
   }
   static function updateExplosions()
   {
      var _loc2_ = undefined;
      for(var _loc1_ = 0; _loc1_ < Pyro.mGroup.getTotalGroupElements(Pyro.GROUP_EXPLOSIONS); _loc1_++)
      {
         _loc2_ = Pyro.mGroup.getGroupedElementByIndex(_loc1_, Pyro.GROUP_EXPLOSIONS);
         Pyro.drawExplosion(_loc2_.id, _loc2_.particles);
      }
   }
   static function drawSmallExplosion(id, particles)
   {
      if(particles.length == 0)
      {
         Pyro.removeSmallExplosion(id);
         return;
      }
      var _loc1_ = undefined;
      for(var _loc2_ = 0; _loc2_ < particles.length; _loc2_++)
      {
         _loc1_ = particles[_loc2_];
         _loc1_.velX *= 0.95;
         _loc1_.velY *= 0.95;
         _loc1_.velY += 0.3;
         _loc1_._x += _loc1_.velX;
         _loc1_._y += _loc1_.velY;
         _loc1_._alpha -= 1;
         if(_loc1_._alpha <= 0)
         {
            _loc1_.removeMovieClip();
            particles.splice(_loc2_, 1);
         }
      }
   }
   static function drawExplosion(id, particles)
   {
      if(particles.length == 0)
      {
         Pyro.removeExplosion(id);
         return;
      }
      var _loc1_ = undefined;
      var _loc5_ = undefined;
      for(var _loc2_ = 0; _loc2_ < particles.length; _loc2_++)
      {
         _loc1_ = particles[_loc2_];
         _loc1_.velX *= 0.95;
         _loc1_.velY *= 0.95;
         _loc1_.velY += 0.3;
         _loc1_._x += _loc1_.velX;
         _loc1_._y += _loc1_.velY;
         _loc1_._rotation += _loc1_.velY;
         _loc1_._xscale -= 1;
         _loc1_._yscale -= 1;
         _loc1_._alpha -= 2;
         if(_loc1_._alpha <= 0)
         {
            Pyro.removeTrail(_loc1_.trailID);
            _loc1_.removeMovieClip();
            particles.splice(_loc2_, 1);
         }
      }
   }
   static function drawTrail(target, container, color, alpha, size, particleOffset, transition, asset, xOffset, yOffset) /*: 17 6 9 10 15 11 5 16 12 8 7 */
   {
      if(xOffset == undefined)
      {
         xOffset = 0;
      }
      if(yOffset == undefined)
      {
         yOffset = 0;
      }
      var _loc2_ = container.getNextHighestDepth();
      var _loc4_ = {x: target._x, y: target._y};
      var _loc3_ = utils.Utils.copyObject(transition);
      target._parent.localToGlobal(_loc4_);
      var _loc1_ = undefined;
      if(asset == undefined)
      {
         _loc1_ = container.createEmptyMovieClip("trail" + _loc2_, _loc2_);
         _loc1_.lineStyle(size, color, alpha);
         _loc1_.lineTo(Pyro.TRAIL_LINE_SIZE, Pyro.TRAIL_LINE_SIZE);
      }
      else
      {
         _loc1_ = container.attachMovie(asset, "trail" + _loc2_, _loc2_);
         _loc1_._xscale = _loc1_._yscale = size;
         _loc1_._rotation = utils.Utils.getRandomNumber(0, 359);
         utils.ColorUtils.setClipColor(_loc1_, utils.ColorUtils.convertHexToRGB(color));
      }
      _loc1_._x = _loc4_.x + utils.Utils.getRandomNumber(-particleOffset, particleOffset) + xOffset;
      _loc1_._y = _loc4_.y + utils.Utils.getRandomNumber(-particleOffset, particleOffset) + yOffset;
      _loc3_.onComplete = Delegate.create(Pyro, Pyro.removeClip);
      _loc3_.onCompleteParams = [_loc1_];
      caurina.transitions.Tweener.addTween(_loc1_, _loc3_);
   }
   static function removeClip(clip)
   {
      clip.removeMovieClip();
   }
}

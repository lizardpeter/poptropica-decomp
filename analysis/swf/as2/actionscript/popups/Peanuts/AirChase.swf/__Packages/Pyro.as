class Pyro
{
   static var mScope;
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
      mScope = scope;
      mGroup = new GroupManager();
      caurina.transitions.properties.ColorShortcuts.init();
   }
   static function updateTrail(id, color, alpha, size, offset, transition)
   {
      var _loc1_ = mGroup.getElementByID(id,GROUP_TRAILS);
      _loc1_.color = color;
      _loc1_.alpha = alpha;
      _loc1_.size = size;
      _loc1_.offset = offset;
      _loc1_.transition = transition;
   }
   static function getTrailContainer(id)
   {
      var _loc1_ = mGroup.getElementByID(id,GROUP_TRAILS);
      return _loc1_.container;
   }
   static function removeTrail(id)
   {
      var _loc1_ = mGroup.getElementByID(id,GROUP_TRAILS);
      _loc1_.target = null;
      mGroup.removeGroupedElement(id,GROUP_TRAILS);
   }
   static function removeSmallExplosion(id)
   {
      var _loc1_ = mGroup.getElementByID(id,GROUP_SMALL_EXPLOSIONS);
      _loc1_.container.removeMovieClip();
      _loc1_.container = null;
      _loc1_.particles = null;
      mGroup.removeGroupedElement(id,GROUP_SMALL_EXPLOSIONS);
   }
   static function removeExplosion(id)
   {
      var _loc1_ = mGroup.getElementByID(id,GROUP_EXPLOSIONS);
      _loc1_.container.removeMovieClip();
      _loc1_.container = null;
      _loc1_.particles = null;
      mGroup.removeGroupedElement(id,GROUP_EXPLOSIONS);
   }
   static function createSmallExplosion(xTarget, yTarget, color)
   {
      if(mGroup == null)
      {
         mGroup = new GroupManager();
      }
      var _loc5_ = new Object();
      _loc5_.particles = new Array();
      var _loc3_ = mScope.getNextHighestDepth();
      var _loc4_ = mScope.createEmptyMovieClip("explosionContainer" + _loc3_,_loc3_);
      _loc5_.container = _loc4_;
      var _loc1_;
      var _loc2_ = 0;
      while(_loc2_ < SMALL_EXPLOSION_PARTICLES)
      {
         _loc3_ = _loc4_.getNextHighestDepth();
         _loc1_ = _loc4_.createEmptyMovieClip("particle" + _loc3_,_loc3_);
         _loc1_.lineStyle(utils.Utils.getRandomNumber(3,6),color,100);
         _loc1_.lineTo(1,1);
         _loc1_._x = xTarget;
         _loc1_._y = yTarget;
         _loc1_.velX = Math.random() * 10 - 5;
         _loc1_.velY = Math.random() * 10 - 5;
         _loc5_.particles.push(_loc1_);
         _loc2_ = _loc2_ + 1;
      }
      var _loc9_ = mGroup.addElement(_loc5_,undefined,GROUP_SMALL_EXPLOSIONS);
      _loc5_.id = _loc9_;
      return _loc9_;
   }
   static function createExplosion(xTarget, yTarget, chunks, trailAsset, trailSize)
   {
      if(mGroup == null)
      {
         mGroup = new GroupManager();
      }
      if(trailSize == undefined)
      {
         trailSize = 10;
      }
      var _loc9_ = new Object();
      _loc9_.particles = new Array();
      var _loc3_ = mScope.getNextHighestDepth();
      var _loc6_ = mScope.createEmptyMovieClip("explosionContainer" + _loc3_,_loc3_);
      var _loc7_ = _loc6_.createEmptyMovieClip("puffContainer",_loc6_.getNextHighestDepth());
      _loc9_.container = _loc6_;
      var _loc1_;
      var _loc20_ = 5;
      var _loc2_;
      var _loc5_ = 0;
      while(_loc5_ < _loc20_)
      {
         _loc3_ = _loc7_.getNextHighestDepth();
         _loc2_ = _loc7_.attachMovie(trailAsset,"particle" + _loc3_,_loc3_);
         _loc2_._xscale = _loc2_._yscale = trailSize * 2;
         _loc2_._rotation = utils.Utils.getRandomNumber(0,359);
         _loc2_._x = xTarget + utils.Utils.getRandomNumber(-25,25);
         _loc2_._y = yTarget + utils.Utils.getRandomNumber(-25,25);
         utils.ColorUtils.setClipColor(_loc2_,utils.ColorUtils.convertHexToRGB(COLOR_ORANGE));
         caurina.transitions.Tweener.addTween(_loc2_,{_color:COLOR_GREY,_xscale:400,_yscale:400,time:1,transition:"easeOutElastic"});
         caurina.transitions.Tweener.addTween(_loc2_,{_alpha:0,time:1,transition:"linear"});
         _loc5_ = _loc5_ + 1;
      }
      var _loc4_ = 0;
      while(_loc4_ < chunks.length)
      {
         _loc3_ = _loc6_.getNextHighestDepth();
         _loc1_ = _loc6_.attachMovie(chunks[_loc4_],"particle" + _loc3_,_loc3_);
         _loc1_._x = xTarget;
         _loc1_._y = yTarget;
         _loc1_.velX = Math.random() * 20 - 10;
         _loc1_.velY = Math.random() * 20 - 10;
         _loc1_._rotation = utils.Utils.getRandomNumber(0,359);
         _loc1_.trailID = createTrail(_loc1_,COLOR_RED,100,trailSize,4,{_alpha:0,time:0.5,_color:COLOR_BLACK,transition:"linear",_xscale:200,_yscale:200},trailAsset);
         _loc9_.particles.push(_loc1_);
         _loc4_ = _loc4_ + 1;
      }
      var _loc21_ = mGroup.addElement(_loc9_,undefined,GROUP_EXPLOSIONS);
      _loc9_.id = _loc21_;
      return _loc21_;
   }
   static function createTrail(target, color, alpha, size, offset, transition, asset)
   {
      if(mGroup == null)
      {
         mGroup = new GroupManager();
      }
      var _loc1_ = new Object();
      _loc1_.target = target;
      _loc1_.color = color;
      _loc1_.alpha = alpha;
      _loc1_.size = size;
      _loc1_.offset = offset;
      _loc1_.transition = transition;
      _loc1_.asset = asset;
      _loc1_.container = mScope;
      var _loc2_ = mGroup.addElement(_loc1_,undefined,GROUP_TRAILS);
      return _loc2_;
   }
   static function updateEffects(xOffset, yOffset)
   {
      if(mGroup.getTotalGroupElements(GROUP_TRAILS) > 0)
      {
         updateTrails(xOffset,yOffset);
      }
      if(mGroup.getTotalGroupElements(GROUP_SMALL_EXPLOSIONS) > 0)
      {
         updateSmallExplosions();
      }
      if(mGroup.getTotalGroupElements(GROUP_EXPLOSIONS) > 0)
      {
         updateExplosions();
      }
   }
   static function updateTrails(xOffset, yOffset)
   {
      var _loc1_;
      var _loc2_ = 0;
      while(_loc2_ < mGroup.getTotalGroupElements(GROUP_TRAILS))
      {
         _loc1_ = mGroup.getGroupedElementByIndex(_loc2_,GROUP_TRAILS);
         drawTrail(_loc1_.target,_loc1_.container,_loc1_.color,_loc1_.alpha,_loc1_.size,_loc1_.offset,_loc1_.transition,_loc1_.asset,xOffset,yOffset);
         _loc2_ = _loc2_ + 1;
      }
   }
   static function updateSmallExplosions()
   {
      var _loc2_;
      var _loc1_ = 0;
      while(_loc1_ < mGroup.getTotalGroupElements(GROUP_SMALL_EXPLOSIONS))
      {
         _loc2_ = mGroup.getGroupedElementByIndex(_loc1_,GROUP_SMALL_EXPLOSIONS);
         drawSmallExplosion(_loc2_.id,_loc2_.particles);
         _loc1_ = _loc1_ + 1;
      }
   }
   static function updateExplosions()
   {
      var _loc2_;
      var _loc1_ = 0;
      while(_loc1_ < mGroup.getTotalGroupElements(GROUP_EXPLOSIONS))
      {
         _loc2_ = mGroup.getGroupedElementByIndex(_loc1_,GROUP_EXPLOSIONS);
         drawExplosion(_loc2_.id,_loc2_.particles);
         _loc1_ = _loc1_ + 1;
      }
   }
   static function drawSmallExplosion(id, particles)
   {
      if(particles.length == 0)
      {
         removeSmallExplosion(id);
         return undefined;
      }
      var _loc1_;
      var _loc2_ = 0;
      while(_loc2_ < particles.length)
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
            particles.splice(_loc2_,1);
         }
         _loc2_ = _loc2_ + 1;
      }
   }
   static function drawExplosion(id, particles)
   {
      if(particles.length == 0)
      {
         removeExplosion(id);
         return undefined;
      }
      var _loc1_;
      var _loc5_;
      var _loc2_ = 0;
      while(_loc2_ < particles.length)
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
            removeTrail(_loc1_.trailID);
            _loc1_.removeMovieClip();
            particles.splice(_loc2_,1);
         }
         _loc2_ = _loc2_ + 1;
      }
   }
   static function drawTrail(target, container, color, alpha, size, particleOffset, transition, asset, xOffset, yOffset)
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
      var _loc4_ = {x:target._x,y:target._y};
      var _loc3_ = utils.Utils.copyObject(transition);
      target._parent.localToGlobal(_loc4_);
      var _loc1_;
      if(asset == undefined)
      {
         _loc1_ = container.createEmptyMovieClip("trail" + _loc2_,_loc2_);
         _loc1_.lineStyle(size,color,alpha);
         _loc1_.lineTo(TRAIL_LINE_SIZE,TRAIL_LINE_SIZE);
      }
      else
      {
         _loc1_ = container.attachMovie(asset,"trail" + _loc2_,_loc2_);
         _loc1_._xscale = _loc1_._yscale = size;
         _loc1_._rotation = utils.Utils.getRandomNumber(0,359);
         utils.ColorUtils.setClipColor(_loc1_,utils.ColorUtils.convertHexToRGB(color));
      }
      _loc1_._x = _loc4_.x + utils.Utils.getRandomNumber(- particleOffset,particleOffset) + xOffset;
      _loc1_._y = _loc4_.y + utils.Utils.getRandomNumber(- particleOffset,particleOffset) + yOffset;
      _loc3_.onComplete = Delegate.create(Pyro,removeClip);
      _loc3_.onCompleteParams = [_loc1_];
      caurina.transitions.Tweener.addTween(_loc1_,_loc3_);
   }
   static function removeClip(clip)
   {
      clip.removeMovieClip();
   }
}

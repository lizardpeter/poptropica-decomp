class fx.Pyro
{
   var mGroup = null;
   var mEffectsActive = false;
   var COLOR_RED = 16724736;
   var COLOR_WHITE = 16119285;
   var COLOR_BLACK = 1644825;
   var COLOR_ORANGE = 16737792;
   var COLOR_GREY = 6710886;
   var COLOR_YELLOW = 16763904;
   var COLOR_LIGHT_YELLOW = 16777165;
   var COLOR_LIGHT_BLUE = 14084863;
   var COLOR_PURE_WHITE = 16777215;
   var GROUP_TRAILS = 0;
   var GROUP_SMALL_EXPLOSIONS = 1;
   var GROUP_EXPLOSIONS = 2;
   var GROUP_SPARKS = 3;
   var GROUP_PARTICLE_BURST = 4;
   var GROUP_FIRE = 5;
   var SMALL_EXPLOSION_PARTICLES = 7;
   var EXPLOSION_PARTICLES = 15;
   var SPARKS_PARTICLES = 35;
   var TRAIL_LINE_SIZE = 0.25;
   function Pyro(scope)
   {
      this.mScope = scope;
      this.mGroup = new GroupManager();
      caurina.transitions.properties.ColorShortcuts.init();
   }
   function destroy()
   {
      this.mEffectsActive = false;
      this.mGroup.deleteAllElements();
      this.mScope = null;
   }
   function createSparks(xTarget, yTarget, maxY, color, range, total) /*: 15 12 13 8 10 3 11 */
   {
      this.mEffectsActive = true;
      if(this.mGroup == null)
      {
         this.mGroup = new GroupManager();
      }
      if(color == undefined)
      {
         color = this.COLOR_LIGHT_BLUE;
      }
      if(range == undefined)
      {
         range = new flash.geom.Point(0, 0);
      }
      if(total == undefined)
      {
         total = this.SPARKS_PARTICLES;
      }
      var _loc5_ = this.mScope.getNextHighestDepth();
      var _loc6_ = this.mScope.createEmptyMovieClip("sparksContainer" + _loc5_, _loc5_);
      var _loc2_ = undefined;
      var _loc9_ = new flash.filters.GlowFilter(this.COLOR_PURE_WHITE, 1, 20, 20, 1);
      var _loc7_ = new Object();
      _loc7_.particles = new Array();
      _loc7_.container = _loc6_;
      for(var _loc4_ = 0; _loc4_ < total; _loc4_++)
      {
         _loc5_ = _loc6_.getNextHighestDepth();
         _loc2_ = _loc6_.createEmptyMovieClip("spark" + _loc5_, _loc5_);
         _loc2_.lineStyle(utils.Utils.getRandomNumber(3, 4), color, 100);
         _loc2_.lineTo(1, 1);
         _loc2_.filters = [_loc9_];
         _loc2_._x = xTarget + utils.Utils.getRandomNumber(-range.x, range.x);
         _loc2_._y = yTarget + utils.Utils.getRandomNumber(-range.y, range.y);
         _loc2_.velX = Math.random() * 8 - 4;
         _loc2_.initVelY = _loc2_.velY = Math.random() * -8 - 2;
         _loc2_.minAlpha = utils.Utils.getRandomNumber(0, 25);
         _loc2_.coolRate = utils.Utils.getRandomNumber(1, 4);
         if(maxY == undefined)
         {
            _loc2_.maxY = utils.Utils.getRandomNumber(-range.y, range.y);
         }
         else
         {
            _loc2_.maxY = maxY;
         }
         _loc2_._alpha = utils.Utils.getRandomNumber(100, 300);
         _loc2_._rotation = utils.Utils.getRandomNumber(0, 359);
         _loc7_.particles.push(_loc2_);
      }
      var _loc14_ = this.mGroup.addElement(_loc7_, undefined, this.GROUP_SPARKS);
      _loc7_.id = _loc14_;
      return _loc14_;
   }
   function createParticleBurst(xTarget, yTarget, fadeRate, asset, color, movementVars, fadeWait) /*: 15 12 13 10 9 7 3 11 */
   {
      this.mEffectsActive = true;
      if(this.mGroup == null)
      {
         this.mGroup = new GroupManager();
      }
      if(fadeRate == undefined)
      {
         fadeRate = 1;
      }
      var _loc4_ = this.mScope.getNextHighestDepth();
      var _loc6_ = this.mScope.createEmptyMovieClip("particleBurstContainer" + _loc4_, _loc4_);
      var _loc2_ = undefined;
      var _loc8_ = new Object();
      _loc8_.particles = new Array();
      _loc8_.container = _loc6_;
      for(var _loc5_ = 0; _loc5_ < this.SMALL_EXPLOSION_PARTICLES; _loc5_++)
      {
         _loc4_ = _loc6_.getNextHighestDepth();
         if(asset == undefined)
         {
            _loc2_ = _loc6_.createEmptyMovieClip("particle" + _loc4_, _loc4_);
            _loc2_.lineStyle(utils.Utils.getRandomNumber(3, 6), color, 100);
            _loc2_.lineTo(1, 1);
         }
         else
         {
            _loc2_ = _loc6_.attachMovie(asset, "particle" + _loc4_, _loc4_);
            if(color != undefined)
            {
               utils.ColorUtils.setClipColor(_loc2_, color);
            }
         }
         _loc2_._x = xTarget;
         _loc2_._y = yTarget;
         _loc2_._alpha = 140;
         _loc2_.fadeRate = fadeRate;
         _loc2_.fadeWait = fadeWait;
         if(movementVars._rotation != undefined)
         {
            _loc2_.rotationRate = movementVars._rotation;
         }
         if(movementVars.velX != undefined)
         {
            _loc2_.velX = movementVars.velX;
         }
         else
         {
            _loc2_.velX = Math.random() * 10 - 5;
         }
         if(movementVars.velY != undefined)
         {
            _loc2_.velY = movementVars.velY;
         }
         else
         {
            _loc2_.velY = Math.random() * 10 - 5;
         }
         if(movementVars.gravity != undefined)
         {
            _loc2_.gravity = movementVars.gravity;
         }
         if(movementVars._rotation != undefined)
         {
            _loc2_._rotation = utils.Utils.getRandomNumber(0, 359);
         }
         _loc8_.particles.push(_loc2_);
      }
      var _loc14_ = this.mGroup.addElement(_loc8_, undefined, this.GROUP_PARTICLE_BURST);
      _loc8_.id = _loc14_;
      return _loc14_;
   }
   function createFire(container, xTarget, yTarget, color, alpha, size, offset, transition, asset) /*: 12 0 5 7 4 10 6 8 11 9 */
   {
      this.mEffectsActive = true;
      if(this.mGroup == null)
      {
         this.mGroup = new GroupManager();
      }
      var _loc2_ = new Object();
      _loc2_.container = this.mScope;
      _loc2_.position = new flash.geom.Point(xTarget, yTarget);
      _loc2_.color = color;
      _loc2_.alpha = alpha;
      _loc2_.size = size;
      _loc2_.offset = offset;
      _loc2_.transition = transition;
      _loc2_.asset = asset;
      _loc2_.particles = new Array();
      var _loc3_ = this.mGroup.addElement(_loc2_, undefined, this.GROUP_FIRE);
      return _loc3_;
   }
   function createSmallExplosion(xTarget, yTarget, color) /*: 11 8 9 7 */
   {
      this.mEffectsActive = true;
      if(this.mGroup == null)
      {
         this.mGroup = new GroupManager();
      }
      var _loc4_ = this.mScope.getNextHighestDepth();
      var _loc5_ = this.mScope.createEmptyMovieClip("explosionContainer" + _loc4_, _loc4_);
      var _loc2_ = undefined;
      var _loc6_ = new Object();
      _loc6_.particles = new Array();
      _loc6_.container = _loc5_;
      for(var _loc3_ = 0; _loc3_ < this.SMALL_EXPLOSION_PARTICLES; _loc3_++)
      {
         _loc4_ = _loc5_.getNextHighestDepth();
         _loc2_ = _loc5_.createEmptyMovieClip("particle" + _loc4_, _loc4_);
         _loc2_.lineStyle(utils.Utils.getRandomNumber(3, 6), color, 100);
         _loc2_.lineTo(1, 1);
         _loc2_._x = xTarget;
         _loc2_._y = yTarget;
         _loc2_.velX = Math.random() * 10 - 5;
         _loc2_.velY = Math.random() * 10 - 5;
         _loc2_.fadeRate = 2;
         _loc6_.particles.push(_loc2_);
      }
      var _loc10_ = this.mGroup.addElement(_loc6_, undefined, this.GROUP_SMALL_EXPLOSIONS);
      _loc6_.id = _loc10_;
      return _loc10_;
   }
   function createExplosion(xTarget, yTarget, chunks, trailAsset, trailSize) /*: 23 14 15 13 18 9 */
   {
      this.mEffectsActive = true;
      if(this.mGroup == null)
      {
         this.mGroup = new GroupManager();
      }
      if(trailSize == undefined)
      {
         trailSize = 10;
      }
      var _loc10_ = new Object();
      _loc10_.particles = new Array();
      var _loc4_ = this.mScope.getNextHighestDepth();
      var _loc7_ = this.mScope.createEmptyMovieClip("explosionContainer" + _loc4_, _loc4_);
      var _loc8_ = _loc7_.createEmptyMovieClip("puffContainer", _loc7_.getNextHighestDepth());
      _loc10_.container = _loc7_;
      var _loc2_ = undefined;
      var _loc21_ = 5;
      var _loc3_ = undefined;
      for(var _loc6_ = 0; _loc6_ < _loc21_; _loc6_++)
      {
         _loc4_ = _loc8_.getNextHighestDepth();
         _loc3_ = _loc8_.attachMovie(trailAsset, "particle" + _loc4_, _loc4_);
         _loc3_._xscale = _loc3_._yscale = trailSize * 2;
         _loc3_._rotation = utils.Utils.getRandomNumber(0, 359);
         _loc3_._x = xTarget + utils.Utils.getRandomNumber(-25, 25);
         _loc3_._y = yTarget + utils.Utils.getRandomNumber(-25, 25);
         utils.ColorUtils.setClipColor(_loc3_, utils.ColorUtils.convertHexToRGB(this.COLOR_ORANGE));
         caurina.transitions.Tweener.addTween(_loc3_, {_color: this.COLOR_GREY, _xscale: 400, _yscale: 400, time: 1, transition: "easeOutElastic"});
         caurina.transitions.Tweener.addTween(_loc3_, {_alpha: 0, time: 1, transition: "linear"});
      }
      for(var _loc5_ = 0; _loc5_ < chunks.length; _loc5_++)
      {
         _loc4_ = _loc7_.getNextHighestDepth();
         _loc2_ = _loc7_.attachMovie(chunks[_loc5_], "particle" + _loc4_, _loc4_);
         _loc2_._x = xTarget;
         _loc2_._y = yTarget;
         _loc2_.velX = Math.random() * 20 - 10;
         _loc2_.velY = Math.random() * 20 - 10;
         _loc2_._rotation = utils.Utils.getRandomNumber(0, 359);
         _loc2_.trailID = this.createTrail(_loc2_, this.COLOR_RED, 100, trailSize, 4, {_alpha: 0, time: 0.5, _color: this.COLOR_BLACK, transition: "linear", _xscale: 200, _yscale: 200}, trailAsset);
         _loc10_.particles.push(_loc2_);
      }
      var _loc22_ = this.mGroup.addElement(_loc10_, undefined, this.GROUP_EXPLOSIONS);
      _loc10_.id = _loc22_;
      return _loc22_;
   }
   function createTrail(target, color, alpha, size, offset, transition, asset) /*: 11 5 4 9 6 7 10 8 */
   {
      this.mEffectsActive = true;
      if(this.mGroup == null)
      {
         this.mGroup = new GroupManager();
      }
      var _loc2_ = new Object();
      _loc2_.target = target;
      _loc2_.color = color;
      _loc2_.alpha = alpha;
      _loc2_.size = size;
      _loc2_.offset = offset;
      _loc2_.transition = transition;
      _loc2_.asset = asset;
      _loc2_.container = this.mScope;
      var _loc3_ = this.mGroup.addElement(_loc2_, undefined, this.GROUP_TRAILS);
      return _loc3_;
   }
   function update(xOffset, yOffset) /*: 4 3 2 */
   {
      if(this.mGroup.getTotalGroupElements(this.GROUP_TRAILS) > 0)
      {
         this.updateTrails(xOffset, yOffset);
      }
      if(this.mGroup.getTotalGroupElements(this.GROUP_SMALL_EXPLOSIONS) > 0)
      {
         this.updateSmallExplosions();
      }
      if(this.mGroup.getTotalGroupElements(this.GROUP_EXPLOSIONS) > 0)
      {
         this.updateExplosions();
      }
      if(this.mGroup.getTotalGroupElements(this.GROUP_SPARKS) > 0)
      {
         this.updateSparks();
      }
      if(this.mGroup.getTotalGroupElements(this.GROUP_PARTICLE_BURST) > 0)
      {
         this.updateParticleBurst();
      }
      if(this.mGroup.getTotalGroupElements(this.GROUP_FIRE) > 0)
      {
         this.updateFires(xOffset, yOffset);
      }
   }
   function checkForActiveEffects()
   {
      if(this.mEffectsActive)
      {
         if(this.mGroup.getTotalGroupElements(this.GROUP_EXPLOSIONS) > 0 || this.mGroup.getTotalGroupElements(this.GROUP_SMALL_EXPLOSIONS) > 0 || this.mGroup.getTotalGroupElements(this.GROUP_TRAILS) > 0)
         {
            this.mEffectsActive = true;
            return true;
         }
         else
         {
            this.mEffectsActive = false;
            return false;
         }
      }
      else
      {
         return false;
      }
   }
   function updateFires(xOffset, yOffset) /*: 6 5 4 */
   {
      var _loc3_ = undefined;
      for(var _loc2_ = 0; _loc2_ < this.mGroup.getTotalGroupElements(this.GROUP_FIRE); _loc2_++)
      {
         _loc3_ = this.mGroup.getGroupedElementByIndex(_loc2_, this.GROUP_FIRE);
         this.drawFire(_loc3_, xOffset, yOffset);
      }
   }
   function updateTrail(id, color, alpha, size, offset, transition) /*: 9 3 4 7 5 6 8 */
   {
      var _loc2_ = this.mGroup.getElementByID(id, this.GROUP_TRAILS);
      _loc2_.color = color;
      _loc2_.alpha = alpha;
      _loc2_.size = size;
      _loc2_.offset = offset;
      _loc2_.transition = transition;
   }
   function updateTrails(xOffset, yOffset) /*: 6 5 4 */
   {
      var _loc2_ = undefined;
      for(var _loc3_ = 0; _loc3_ < this.mGroup.getTotalGroupElements(this.GROUP_TRAILS); _loc3_++)
      {
         _loc2_ = this.mGroup.getGroupedElementByIndex(_loc3_, this.GROUP_TRAILS);
         this.drawTrail(_loc2_.target, _loc2_.container, _loc2_.color, _loc2_.alpha, _loc2_.size, _loc2_.offset, _loc2_.transition, _loc2_.asset, xOffset, yOffset);
      }
   }
   function updateSparks()
   {
      var _loc3_ = undefined;
      for(var _loc2_ = 0; _loc2_ < this.mGroup.getTotalGroupElements(this.GROUP_SPARKS); _loc2_++)
      {
         _loc3_ = this.mGroup.getGroupedElementByIndex(_loc2_, this.GROUP_SPARKS);
         this.drawSparks(_loc3_.id, _loc3_.particles);
      }
   }
   function updateParticleBurst()
   {
      var _loc3_ = undefined;
      for(var _loc2_ = 0; _loc2_ < this.mGroup.getTotalGroupElements(this.GROUP_PARTICLE_BURST); _loc2_++)
      {
         _loc3_ = this.mGroup.getGroupedElementByIndex(_loc2_, this.GROUP_PARTICLE_BURST);
         this.drawSmallExplosion(_loc3_.id, _loc3_.particles, this.GROUP_PARTICLE_BURST);
      }
   }
   function updateSmallExplosions()
   {
      var _loc3_ = undefined;
      for(var _loc2_ = 0; _loc2_ < this.mGroup.getTotalGroupElements(this.GROUP_SMALL_EXPLOSIONS); _loc2_++)
      {
         _loc3_ = this.mGroup.getGroupedElementByIndex(_loc2_, this.GROUP_SMALL_EXPLOSIONS);
         this.drawSmallExplosion(_loc3_.id, _loc3_.particles, this.GROUP_SMALL_EXPLOSIONS);
      }
   }
   function updateExplosions()
   {
      var _loc3_ = undefined;
      for(var _loc2_ = 0; _loc2_ < this.mGroup.getTotalGroupElements(this.GROUP_EXPLOSIONS); _loc2_++)
      {
         _loc3_ = this.mGroup.getGroupedElementByIndex(_loc2_, this.GROUP_EXPLOSIONS);
         this.drawExplosion(_loc3_.id, _loc3_.particles);
      }
   }
   function getTrailContainer(id)
   {
      var _loc2_ = this.mGroup.getElementByID(id, this.GROUP_TRAILS);
      return _loc2_.container;
   }
   function removeFire(id)
   {
      var _loc3_ = this.mGroup.getElementByID(id, this.GROUP_FIRE);
      this.mGroup.removeGroupedElement(id, this.GROUP_FIRE);
   }
   function removeTrail(id)
   {
      var _loc2_ = this.mGroup.getElementByID(id, this.GROUP_TRAILS);
      _loc2_.target = null;
      this.mGroup.removeGroupedElement(id, this.GROUP_TRAILS);
   }
   function removeSmallExplosion(id, groupID)
   {
      if(groupID == undefined)
      {
         groupID = this.GROUP_SMALL_EXPLOSIONS;
      }
      var _loc2_ = this.mGroup.getElementByID(id, groupID);
      _loc2_.container.removeMovieClip();
      _loc2_.container = null;
      _loc2_.particles = null;
      this.mGroup.removeGroupedElement(id, groupID);
   }
   function removeExplosion(id)
   {
      var _loc2_ = this.mGroup.getElementByID(id, this.GROUP_EXPLOSIONS);
      _loc2_.container.removeMovieClip();
      _loc2_.container = null;
      _loc2_.particles = null;
      this.mGroup.removeGroupedElement(id, this.GROUP_EXPLOSIONS);
   }
   function removeSparks(id)
   {
      var _loc2_ = this.mGroup.getElementByID(id, this.GROUP_SPARKS);
      _loc2_.container.removeMovieClip();
      _loc2_.container = null;
      _loc2_.particles = null;
      this.mGroup.removeGroupedElement(id, this.GROUP_SPARKS);
   }
   function getEffect(id, group) /*: 4 3 2 */
   {
      return this.mGroup.getElementByID(id, group);
   }
   function drawSparks(id, particles)
   {
      if(particles.length == 0)
      {
         this.removeSparks(id);
         return;
      }
      var _loc2_ = undefined;
      for(var _loc3_ = 0; _loc3_ < particles.length; _loc3_++)
      {
         _loc2_ = particles[_loc3_];
         _loc2_.velX *= 0.95;
         _loc2_.velY *= 0.95;
         _loc2_.velY += 0.45;
         _loc2_._x += _loc2_.velX;
         _loc2_._rotation += _loc2_.velX * 2;
         if(_loc2_.velY < 0 || _loc2_._y < _loc2_.maxY)
         {
            _loc2_._y += _loc2_.velY;
         }
         else
         {
            _loc2_.velY = _loc2_.initVelY * 0.35;
            _loc2_.initVelY = _loc2_.velY;
            _loc2_._y = _loc2_.maxY;
         }
         _loc2_._alpha -= _loc2_.coolRate;
         if(_loc2_._alpha <= _loc2_.minAlpha)
         {
            _loc2_.filters = null;
            _loc2_.removeMovieClip();
            particles.splice(_loc3_, 1);
         }
      }
   }
   function drawSmallExplosion(id, particles, group) /*: 7 6 4 5 */
   {
      if(particles.length == 0)
      {
         this.removeSmallExplosion(id, group);
         return;
      }
      var _loc2_ = undefined;
      for(var _loc3_ = 0; _loc3_ < particles.length; _loc3_++)
      {
         _loc2_ = particles[_loc3_];
         _loc2_.velX *= 0.95;
         _loc2_.velY *= 0.95;
         if(_loc2_.gravity)
         {
            _loc2_.velY += _loc2_.gravity;
         }
         _loc2_._x += _loc2_.velX;
         _loc2_._y += _loc2_.velY;
         if(_loc2_.rotationRate)
         {
            _loc2_._rotation += _loc2_.rotationRate;
         }
         if(_loc2_.fadeWait <= 0)
         {
            _loc2_._alpha -= _loc2_.fadeRate;
         }
         else
         {
            _loc2_.fadeWait--;
         }
         if(_loc2_._alpha <= 0)
         {
            _loc2_.removeMovieClip();
            particles.splice(_loc3_, 1);
         }
      }
   }
   function drawExplosion(id, particles)
   {
      if(particles.length == 0)
      {
         this.removeExplosion(id);
         return;
      }
      var _loc2_ = undefined;
      var _loc6_ = undefined;
      for(var _loc3_ = 0; _loc3_ < particles.length; _loc3_++)
      {
         _loc2_ = particles[_loc3_];
         _loc2_.velX *= 0.95;
         _loc2_.velY *= 0.95;
         _loc2_.velY += 0.3;
         _loc2_._x += _loc2_.velX;
         _loc2_._y += _loc2_.velY;
         _loc2_._rotation += _loc2_.velY;
         _loc2_._xscale -= 1;
         _loc2_._yscale -= 1;
         _loc2_._alpha -= 2;
         if(_loc2_._alpha <= 0)
         {
            this.removeTrail(_loc2_.trailID);
            _loc2_.removeMovieClip();
            particles.splice(_loc3_, 1);
         }
      }
   }
   function drawFire(element, xOffset, yOffset) /*: 3 0 2 1 */
   {
      if(xOffset == undefined)
      {
         xOffset = 0;
      }
      if(yOffset == undefined)
      {
         yOffset = 0;
      }
   }
   function drawTrail(target, container, color, alpha, size, particleOffset, transition, asset, xOffset, yOffset) /*: 18 7 10 12 17 13 6 11 14 9 8 */
   {
      if(xOffset == undefined)
      {
         xOffset = 0;
      }
      if(yOffset == undefined)
      {
         yOffset = 0;
      }
      var _loc3_ = container.getNextHighestDepth();
      var _loc5_ = {x: target._x, y: target._y};
      var _loc4_ = utils.Utils.copyObject(transition);
      target._parent.localToGlobal(_loc5_);
      var _loc2_ = undefined;
      if(asset == undefined)
      {
         _loc2_ = container.createEmptyMovieClip("trail" + _loc3_, _loc3_);
         _loc2_.lineStyle(size, color, alpha);
         _loc2_.lineTo(this.TRAIL_LINE_SIZE, this.TRAIL_LINE_SIZE);
      }
      else
      {
         _loc2_ = container.attachMovie(asset, "trail" + _loc3_, _loc3_);
         _loc2_._xscale = _loc2_._yscale = size;
         if(transition._rotation)
         {
            _loc2_._rotation = utils.Utils.getRandomNumber(0, transition._rotation);
         }
         utils.ColorUtils.setClipColor(_loc2_, color);
      }
      _loc2_._x = _loc5_.x + utils.Utils.getRandomNumber(-particleOffset, particleOffset) + xOffset;
      _loc2_._y = _loc5_.y + utils.Utils.getRandomNumber(-particleOffset, particleOffset) + yOffset;
      _loc4_.onComplete = Delegate.create(this, this.removeClip);
      _loc4_.onCompleteParams = [_loc2_];
      caurina.transitions.Tweener.addTween(_loc2_, _loc4_);
   }
   function removeClip(clip)
   {
      clip.removeMovieClip();
   }
   function get container()
   {
      return this.mScope;
   }
}

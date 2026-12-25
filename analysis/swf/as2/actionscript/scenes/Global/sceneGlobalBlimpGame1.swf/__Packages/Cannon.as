class Cannon
{
   var INIT_BARREL_Y;
   var mAim;
   var mClip;
   var mContainer;
   var mFireContainer;
   var mID;
   var mTarget;
   var mCooldownTime = 0;
   var mActive = true;
   var COOLDOWN = 50;
   var FIRE_ASSET = "iceBullet";
   function Cannon(container, clip)
   {
      trace("Cannon :: new Cannon : " + arguments);
      this.mContainer = container;
      this.mClip = clip;
      this.INIT_BARREL_Y = this.mClip.barrel._y;
      var _loc3_ = this.mContainer.getNextHighestDepth();
      this.mFireContainer = this.mContainer.createEmptyMovieClip("fireContainer" + _loc3_,_loc3_);
      this.mAim = new MouseRotate(container,clip,1);
      mx.events.EventDispatcher.initialize(this);
   }
   function destroy()
   {
      this.mClip._visible = false;
   }
   function reset()
   {
      this.mClip._rotation = 0;
   }
   function toString()
   {
      return "cannon";
   }
   function update(cameraOffset)
   {
      var _loc2_ = utils.SceneUtils.getDistanceBetweenClips(this.mTarget,this.mClip,true);
      if(_loc2_ < 400 && this.mActive)
      {
         this.mAim.update();
         this.mCooldownTime = this.mCooldownTime + 1;
         if(this.mCooldownTime > this.COOLDOWN)
         {
            this.mCooldownTime = 0;
            this.fire(cameraOffset);
         }
      }
      this.updateFire();
   }
   function getClip()
   {
      return this.mClip;
   }
   function setTarget(target)
   {
      this.mTarget = target;
      this.mAim.setRotationTarget(target);
   }
   function setID(id)
   {
      this.mID = id;
   }
   function getID()
   {
      return this.mID;
   }
   function get position()
   {
      return new flash.geom.Point(this.mContainer._x + this.mClip._x,this.mContainer._y + this.mClip._y);
   }
   function checkHits(clip)
   {
      for(var _loc3_ in this.mFireContainer)
      {
         if(clip.hitTest(this.mFireContainer[_loc3_]))
         {
            return this.mFireContainer[_loc3_];
         }
      }
      return null;
   }
   function updateFire()
   {
      for(var _loc2_ in this.mFireContainer)
      {
         this.updateFireClip(this.mFireContainer[_loc2_]);
      }
   }
   function updateFireClip(clip)
   {
      clip._x += clip.velX;
      clip._y += clip.velY;
      if(clip.wait > 18)
      {
         clip._alpha -= 10;
      }
      clip.wait = clip.wait + 1;
      if(clip._alpha < 0)
      {
         clip.removeMovieClip();
      }
   }
   function removeClip(clip)
   {
      clip.removeMovieClip();
      clip = null;
   }
   function fire(cameraOffset)
   {
      caurina.transitions.Tweener.addTween(this.mClip.barrel,{time:0.75,transition:"easeOutElastic",_y:-25});
      caurina.transitions.Tweener.addTween(this.mClip.barrel,{delay:0.75,time:0.25,transition:"linear",_y:this.INIT_BARREL_Y});
      var _loc18_ = 5;
      var _loc2_ = new flash.geom.Point(this.mClip.target._x,this.mClip.target._y);
      this.mClip.localToGlobal(_loc2_);
      _loc2_.x += cameraOffset.x - com.poptropica.models.PopModelConst.gameplayX;
      _loc2_.y += cameraOffset.y - com.poptropica.models.PopModelConst.gameplayY;
      var _loc10_ = _loc2_.x;
      var _loc9_ = _loc2_.y;
      var _loc4_ = 100;
      var _loc5_ = this.mFireContainer.getNextHighestDepth();
      var _loc3_ = this.mFireContainer.attachMovie(this.FIRE_ASSET,this.FIRE_ASSET + _loc5_,_loc5_,{_x:_loc10_,_y:_loc9_,_xscale:_loc4_,_yscale:_loc4_});
      _loc3_._rotation = this.mClip._rotation;
      var _loc6_ = 10;
      var _loc8_ = Math.sin(this.mClip._rotation * 3.141592653589793 / 180) * _loc6_;
      var _loc7_ = Math.cos(this.mClip._rotation * 3.141592653589793 / 180) * _loc6_ * -1;
      _loc3_.velX = _loc8_;
      _loc3_.velY = _loc7_;
      _loc3_.wait = 0;
   }
   function deactivate()
   {
      this.mActive = false;
   }
   function activate()
   {
      this.mActive = true;
   }
}

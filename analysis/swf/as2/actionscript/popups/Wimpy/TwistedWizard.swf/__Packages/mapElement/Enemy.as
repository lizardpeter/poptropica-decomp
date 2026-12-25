class mapElement.Enemy
{
   var dispatchEvent;
   var mClip;
   var mFireRange;
   var mNodeSize;
   var mPath;
   var mPathIndex;
   var mPosition;
   var mScope;
   var mDamage = 0;
   var mHitDamage = 10;
   var MAX_DAMAGE = 100;
   var mTakingDamage = false;
   var MOVEMENT_SPEED = 0.01;
   var mDestroyed = false;
   var mAttacking = false;
   var mFollowingPath = false;
   var mAttackTime = 1000;
   function Enemy(scope, clip, position)
   {
      this.mScope = scope;
      this.mClip = clip;
      this.mPosition = position;
      mx.events.EventDispatcher.initialize(this);
      caurina.transitions.properties.ColorShortcuts.init();
   }
   function destroy()
   {
      caurina.transitions.Tweener.removeTweens(this.mClip);
      this.mClip.removeMovieClip();
      this.mClip = null;
      this.mScope = null;
      this.mPosition = null;
      this.mFollowingPath = false;
   }
   function getClip()
   {
      return this.mClip;
   }
   function setFireRange(min, max)
   {
      this.mFireRange = new Object();
      this.mFireRange.min = min;
      this.mFireRange.max = max;
   }
   function takeDamage(damage)
   {
      if(!this.mDestroyed)
      {
         this.mDamage += damage;
         if(this.mDamage >= this.MAX_DAMAGE)
         {
            this.die();
         }
         else
         {
            caurina.transitions.Tweener.addTween(this.mClip.art,{_color:16750848,time:0.25,transition:"linear"});
            caurina.transitions.Tweener.addTween(this.mClip.art,{delay:0.25,_color:null,time:0.5,transition:"linear"});
         }
      }
   }
   function moveTo(x, y)
   {
      var _loc2_;
      var _loc3_;
      var _loc4_;
      var _loc5_;
      if(!this.mDestroyed && this.mClip)
      {
         _loc2_ = new flash.geom.Point(this.mClip._x,this.mClip._y);
         _loc3_ = new flash.geom.Point(x,y);
         _loc4_ = flash.geom.Point.distance(_loc2_,_loc3_);
         _loc5_ = this.MOVEMENT_SPEED * _loc4_;
         if(!_loc2_.equals(_loc3_))
         {
            caurina.transitions.Tweener.addTween(this.mClip,{time:_loc5_,transition:"linear",_x:x,_y:y,onComplete:Delegate.create(this,this.reachedTarget)});
         }
         else
         {
            this.reachedTarget();
         }
      }
   }
   function reachedTarget()
   {
      if(this.mFollowingPath)
      {
         this.nextWaypoint();
      }
   }
   function isAttacking()
   {
      return this.mAttacking;
   }
   function attack(x, y)
   {
      if(!this.mDestroyed && !this.mAttacking)
      {
         this.mAttacking = true;
         this.dispatchEvent({type:"Attack",position:new flash.geom.Point(x,y),damage:this.mHitDamage});
         _global.setTimeout(Delegate.create(this,this.attackComplete),this.mAttackTime);
      }
   }
   function attackComplete()
   {
      this.mAttacking = false;
   }
   function isFollowingPath()
   {
      return this.mFollowingPath;
   }
   function followPath(path, nodeSize)
   {
      caurina.transitions.Tweener.removeTweens(this.mClip);
      this.mFollowingPath = true;
      this.mPathIndex = 0;
      this.mPath = path;
      this.mNodeSize = nodeSize;
      this.nextWaypoint();
   }
   function frenzy()
   {
      this.mClip.frenzy = true;
      this.MOVEMENT_SPEED = 0.005;
      this.mAttackTime = 750;
   }
   function nextWaypoint()
   {
      var _loc2_;
      if(!this.mDestroyed)
      {
         if(this.mPathIndex < this.mPath.length)
         {
            _loc2_ = this.mPath[this.mPathIndex];
            this.moveTo(_loc2_[1] * this.mNodeSize,_loc2_[0] * this.mNodeSize);
            this.mPathIndex = this.mPathIndex + 1;
         }
         else
         {
            this.mFollowingPath = false;
            this.dispatchEvent({type:"ReachedTarget",enemy:this});
         }
      }
   }
   function die()
   {
      if(!this.mDestroyed)
      {
         this.mDestroyed = true;
         this.mFollowingPath = false;
         caurina.transitions.Tweener.removeTweens(this.mClip);
         this.mClip.gotoAndPlay("shock");
         _global.setTimeout(Delegate.create(this,this.destroyed),3000);
      }
   }
   function destroyed()
   {
      this.dispatchEvent({type:"Destroyed",enemy:this});
   }
}

class Hydra extends MovieClip
{
   var heads;
   var necks;
   var nextHit;
   var onEnterFrame;
   var tx;
   var ty;
   static var DEG_PER_RAD = 57.29577951308232;
   static var NORMAL = 1;
   static var NOTICE = 2;
   static var HUNGRY = 3;
   static var HIT = 4;
   static var DEAD = 5;
   var time = 0;
   function Hydra()
   {
      super();
   }
   function init(dead)
   {
      this.initNecks();
      this.nextHit = 0;
      var _loc2_;
      if(dead == true)
      {
         _loc2_ = 0;
         while(_loc2_ < this.necks.length)
         {
            this.killHead(this.necks[_loc2_]);
            _loc2_ = _loc2_ + 1;
         }
      }
      else
      {
         Tendril.Group = this;
         this.startNecks();
      }
   }
   function initNecks()
   {
      var _loc2_ = 0;
      var _loc3_;
      var _loc4_;
      this.necks = new Array();
      this.heads = new Array();
      var _loc5_ = -1.5707963267948966;
      do
      {
         _loc3_ = this["t" + _loc2_];
         _loc4_ = this["h" + _loc2_];
         this.necks[_loc2_] = _loc3_;
         _loc3_.head = this.heads[_loc2_] = _loc4_;
         _loc4_.hit._visible = false;
         _loc5_ += 0.3141592653589793;
         if(_loc2_ == 0 || _loc2_ == 2)
         {
            _loc3_.init(4,70,_loc5_,3.141592653589793 * Math.random());
         }
         else
         {
            _loc3_.init(4,50,_loc5_,3.141592653589793 * Math.random());
         }
         _loc4_.gotoAndStop(NORMAL);
         _loc4_.hittable = false;
         _loc2_ = _loc2_ + 1;
         _loc3_ = this["t" + _loc2_];
      }
      while(_loc3_ != null);
   }
   function hitHead(i)
   {
      function follow()
      {
         var _loc2_ = n.getEndPt();
         this._x = n._x + _loc2_.x;
         this._y = n._y + _loc2_.y;
      }
      var n = this.necks[i];
      var _loc4_ = this.heads[i];
      n.doShake(20);
      _loc4_.gotoAndStop(HIT);
      _loc4_.onEnterFrame = follow;
      this.mySplice(this.heads,i);
      this.mySplice(this.necks,i);
   }
   function killHead(t)
   {
      function matchAngle()
      {
         var _loc2_ = t.getEndPt();
         this._x = t._x + _loc2_.x;
         this._y = t._y + _loc2_.y;
         this._rotation += (DEG_PER_RAD * _loc2_.a - this._rotation) / 32;
         if(t.onEnterFrame == null)
         {
            delete this.onEnterFrame;
         }
      }
      t.die(0.39269908169872414,1.8849555921538759);
      t.head.gotoAndStop(DEAD);
      t.head.onEnterFrame = matchAngle;
   }
   function doRes(t)
   {
      if(this.heads.length == 0)
      {
         return undefined;
      }
      var _loc2_ = t.head;
      _loc2_.gotoAndStop(NORMAL);
      _loc2_.hittable = false;
      t.doReset();
      this.heads.push(_loc2_);
      this.necks.push(t);
   }
   function mySplice(a, i)
   {
      a[i] = a[a.length - 1];
      a.length -= 1;
   }
   function checkHits(char)
   {
      if(char.hit.hitTest(this.heads[this.nextHit].hit) == true)
      {
         if(char.vSpeed > 0 && this.heads[this.nextHit].hittable == true)
         {
            _root.showSound("thump",char._x * this._parent.scaleFactor,char._y * this._parent.scaleFactor,4,false);
            this.hitHead(this.nextHit);
            char.vSpeed = -20;
         }
         else
         {
            char.hitChar(-6,-15,8,null);
            _root.showSound("ouch",char._x * this._parent.scaleFactor,char._y * this._parent.scaleFactor,4,false);
         }
      }
      this.nextHit = (this.nextHit + 1) % this.heads.length;
   }
   function update()
   {
      var _loc5_;
      var _loc6_;
      var _loc4_;
      var _loc7_ = this.necks.length;
      var _loc3_ = 0;
      while(_loc3_ < _loc7_)
      {
         _loc6_ = this.heads[_loc3_];
         _loc4_ = this.necks[_loc3_];
         _loc5_ = _loc4_.getEndPt();
         _loc6_._x = _loc4_._x + _loc5_.x;
         _loc6_._y = _loc4_._y + _loc5_.y;
         _loc6_._rotation = 50 + 0.7 * DEG_PER_RAD * _loc5_.a;
         _loc3_ = _loc3_ + 1;
      }
      if(++this.time >= 90)
      {
         this.time = 0;
         this.doAttack(_root.scene.char);
      }
   }
   function TendrilReset(t)
   {
      t.head.hittable = false;
      t.head.gotoAndStop(NORMAL);
   }
   function ShakeDone(t)
   {
      var _loc3_ = t.head._currentframe;
      if(_loc3_ == NOTICE)
      {
         t.head.gotoAndStop(HUNGRY);
         t.seekTo(this.tx,this.ty);
      }
      else if(_loc3_ == HUNGRY)
      {
         t.head.gotoAndStop(NORMAL);
         t.doReset();
      }
      else if(_loc3_ == HIT)
      {
         this.killHead(t);
      }
   }
   function WaitDone(t)
   {
      this.doRes(t);
   }
   function TendrilDead(t)
   {
      if(this.heads.length == 0)
      {
         this._parent.doWin();
      }
      else
      {
         t.doWait(600);
      }
   }
   function startNecks()
   {
      var _loc2_ = 0;
      while(_loc2_ < this.necks.length)
      {
         this.necks[_loc2_].run();
         _loc2_ = _loc2_ + 1;
      }
      this.onEnterFrame = this.update;
   }
   function doAttack(char)
   {
      var _loc5_ = Math.floor(this.necks.length * Math.random());
      var _loc4_ = this.necks[_loc5_];
      var _loc2_ = this.heads[_loc5_];
      var _loc3_ = char._x - this._x;
      if(_loc3_ < _loc4_._x + 40 || _loc3_ > 660)
      {
         return undefined;
      }
      _loc2_.hittable = true;
      _loc2_.gotoAndStop(NOTICE);
      this.tx = _loc3_;
      this.ty = char._y - 50 - this._y;
      _loc4_.seekTo(_loc2_._x - 60,_loc2_._y - 200);
   }
}

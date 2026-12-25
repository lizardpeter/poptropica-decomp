class BatRack
{
   var balls;
   var bats;
   var char;
   var heldBat;
   var onBallHit;
   var scene;
   var swinging;
   var targetBat;
   var waitSwingFunc;
   function BatRack(sc, ballList)
   {
      this.scene = sc;
      this.char = sc.char;
      this.balls = ballList;
      this.swinging = false;
      this.initBats(sc);
   }
   function clickBat(b)
   {
      this.char.clickClipTarget(b);
      this.targetBat = b;
      b.onEnterFrame = mx.utils.Delegate.create(this,this.waitBat);
   }
   function waitBat()
   {
      if(this.char.targetClip != this.targetBat)
      {
         delete this.targetBat.onEnterFrame;
         this.targetBat = null;
      }
      else if(Math.abs(this.char._x - this.targetBat._x) < 20 && Math.abs(this.char._y - this.targetBat._y) < 80)
      {
         delete this.targetBat.onEnterFrame;
         this.arriveBat();
      }
   }
   function arriveBat()
   {
      if(this.heldBat != null)
      {
         delete this.heldBat.onEnterFrame;
         if(this.heldBat == this.targetBat)
         {
            this.char.avatar.loadPart("item");
            this.placeBat();
         }
         else
         {
            this.placeBat();
            this.takeBat();
         }
      }
      else
      {
         this.takeBat();
      }
      this.targetBat = null;
   }
   function takeBat()
   {
      this.char.avatar.loadPart("item","nw_bat" + this.targetBat.id,mx.utils.Delegate.create(this,this.batLoaded));
      this.heldBat = this.targetBat;
      this.targetBat._alpha = 0;
   }
   function batLoaded()
   {
      this.char.avatar.item.active_obj.action = mx.utils.Delegate.create(this,this.batAction);
      this.char.avatar.item.active_obj.fire = mx.utils.Delegate.create(this,this.startSwing);
   }
   function startSwing()
   {
      if(this.waitSwingFunc == null)
      {
         this.waitSwingFunc = mx.utils.Delegate.create(this,this.waitSwing);
      }
      this.heldBat.onEnterFrame = this.waitSwingFunc;
      this.swinging = true;
   }
   function batAction()
   {
      this.char.action("baseballSwing");
   }
   function waitSwing()
   {
      var _loc2_;
      var _loc4_;
      var _loc3_;
      if(this.char.speed != 0 || this.char.charState != "action")
      {
         delete this.heldBat.onEnterFrame;
         this.swinging = false;
      }
      else
      {
         _loc4_ = this.char.avatar.item;
         _loc3_ = this.balls.length - 1;
         while(_loc3_ >= 0)
         {
            _loc2_ = this.balls[_loc3_];
            if(!(_loc4_.hitTest(_loc2_) != true || _loc2_.vx > 0 && this.char._xscale < 0 || _loc2_.vx < 0 && this.char._xscale > 0))
            {
               _loc2_.vx = -1.2 * _loc2_.vx;
               if(_loc2_.vy > 0 && Math.random() < 0.7)
               {
                  _loc2_.vy = -2 - 4 * Math.random();
               }
               this.onBallHit(_loc2_);
               break;
            }
            _loc3_ = _loc3_ - 1;
         }
      }
   }
   function isSwinging()
   {
      return this.swinging;
   }
   function placeBat()
   {
      this.heldBat._alpha = 100;
      this.heldBat = null;
   }
   function makeBatClick(b)
   {
      var _loc3_ = function()
      {
         arguments.callee.obj.clickBat(arguments.callee.bat);
      };
      _loc3_.obj = this;
      _loc3_.bat = b;
      return _loc3_;
   }
   function initBats(sc)
   {
      var _loc4_ = 0;
      var _loc3_ = sc["bat" + _loc4_];
      this.bats = [];
      while(_loc3_ != null)
      {
         this.bats.push(_loc3_);
         _loc3_.id = _loc4_;
         _loc3_.onRollOver = _root.useArrow;
         _loc3_.onRelease = this.makeBatClick(_loc3_);
         _loc4_ = _loc4_ + 1;
         _loc3_ = sc["bat" + _loc4_];
      }
   }
}

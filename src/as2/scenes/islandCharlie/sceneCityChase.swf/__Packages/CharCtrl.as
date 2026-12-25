class CharCtrl
{
   function CharCtrl(mc, charles)
   {
      this.jumping = false;
      this.char = mc;
      this.ground = this.char._y;
      this.vx = this.vy = 0;
      this.char._xscale = -this.char.charScale;
      this.charlie = charles;
   }
   function doStart()
   {
      delete this.char.jump;
      delete this.char.onEnterFrame;
      this.doUpdate = this.waitCharlie;
   }
   function setHits(hitObjs)
   {
      this.hits = hitObjs;
      var _loc4_ = undefined;
      for(var _loc3_ = this.hits.length - 1; _loc3_ >= 0; _loc3_--)
      {
         _loc4_ = this.hits[_loc3_];
         _loc4_.onRollOver = _root.useArrow;
         _loc4_.onPress = this.doClick;
         _loc4_.ctrl = this;
      }
   }
   function doClick()
   {
      this.ctrl.clickHit(this);
   }
   function clickHit(hit)
   {
      if(this.vx <= 0 || this.jumping == true)
      {
         return;
      }
      this.doJump();
   }
   function doRun()
   {
      this.char.avatar.gotoAndPlay("run");
      this.doUpdate = this.runLoop;
   }
   function waitCharlie()
   {
      if(this.char._x - this.charlie._x <= 0)
      {
         _root.takeClick._visible = false;
         this.maxSpeed = this.charlie.runMaxSpeed;
         this.doRun();
         delete this.charlie;
      }
   }
   function runLoop()
   {
      if(this.vx < this.maxSpeed)
      {
         this.vx += 0.5;
         if(Math.abs(this.maxSpeed - this.vx) <= 1)
         {
            this.vx = this.maxSpeed;
         }
      }
      this.char._x += this.vx;
      if(this.jumping)
      {
         this.char._y += this.vy;
         this.vy += 1.5;
         if(this.vy >= 0 && this.char._y >= this.ground)
         {
            this.char._y = this.ground;
            this.vy = 0;
            this.jumping = false;
            this.char.avatar.gotoAndPlay("run");
         }
         else
         {
            if(this.char.charState == "jump")
            {
               this.char.avatar.gotoAndPlay("falling");
               this.char.charState = null;
            }
            for(_loc2_ = this.hits.length - 1; _loc2_ >= 0; _loc2_--)
            {
               this.testHit(this.hits[_loc2_]);
            }
         }
      }
   }
   function endLoop()
   {
      if(this.jumping == true)
      {
         this.char._x += this.vx;
         this.char._y += this.vy;
         this.vy += 1.5;
         if(this.vy >= 0 && this.char._y >= this.ground)
         {
            this.char._y = this.ground;
            this.vy = 0;
            this.vx = 0;
            this.jumping = false;
            if(this.charlieWon)
            {
               this.char.avatar.gotoAndPlay("stand");
            }
            else
            {
               this.char.avatar.gotoAndPlay("grief");
            }
         }
         else if(this.char.charState == "jump")
         {
            this.char.avatar.gotoAndPlay("falling");
            this.char.charState = null;
         }
      }
   }
   function testHit(obj)
   {
      if(obj.isHit || obj._y < this.char._y - this.char._height || this.char._x < obj._x - obj._width / 2 || this.char._x > obj._x + obj._width / 2)
      {
         return false;
      }
      obj.doHit(this);
      return true;
   }
   function doWin()
   {
      this.char.avatar.gotoAndPlay("celebrate");
      this.jumping = true;
      this.vy = -12;
      this.vx = 0;
      this.charlieWon = true;
      this.doUpdate = this.endLoop;
   }
   function doJump()
   {
      this.char.avatar.gotoAndPlay("celebrate");
      this.jumping = true;
      this.vy = -16;
   }
   function doLose()
   {
      if(this.jumping == false)
      {
         this.char.action("grief");
      }
      else
      {
         this.vx = 0;
      }
      this.doUpdate = this.endLoop;
   }
   function getChar()
   {
      return this.char;
   }
}

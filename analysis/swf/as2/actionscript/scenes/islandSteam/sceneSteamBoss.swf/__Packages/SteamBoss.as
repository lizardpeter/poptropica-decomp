class SteamBoss extends MovieClip
{
   var bossBack;
   var gx;
   var gy;
   var head;
   var hit;
   var hx;
   var hy;
   var neck;
   var onEnterFrame;
   var stem0;
   var stem1;
   var stem2;
   var timer;
   function SteamBoss()
   {
      super();
      this.hx = this.head._x;
      this.hy = this.head._y;
      this.timer = 0;
      this.hit = this.head;
   }
   function init()
   {
      Stem.TIME_INC = 0.2;
      Stem.ACC_FACTOR = 0.8;
      this.stem0.setAmplitude(16);
      this.stem1.setAmplitude(18);
      this.stem2.setAmplitude(22);
      this.stem0.init();
      this.stem1.init();
      this.stem2.init();
      this.bitmapBoss();
      this.neck._visible = false;
      this.head.doFace(BossHead.SMILE);
   }
   function doStart()
   {
      this.stem0.doStart();
      this.stem1.doStart();
      this.stem2.doStart();
      this.head.doStart();
   }
   function doStop()
   {
      this.stem0.doStop();
      this.stem1.doStop();
      this.stem2.doStop();
      this.head.doStop();
   }
   function doRam()
   {
      this.head.doFace(BossHead.RAM);
      this.gx = this.head._x + 500;
      this.gy = this.head._y;
      this.onEnterFrame = this.shakeHead;
   }
   function shakeHead()
   {
      this.head._x += -2 + 4 * Math.random();
      this.head._y += -2 + 4 * Math.random();
      if(++this.timer > 30)
      {
         this.timer = 0;
         this.neck._visible = true;
         this.onEnterFrame = this.moveHead;
      }
   }
   function moveHead()
   {
      var _loc3_ = this.gx - this.head._x;
      var _loc2_ = this.gy - this.head._y;
      this.head._x += _loc3_ / 4;
      this.head._y += _loc2_ / 4;
      this.neck._width = this.head._x - this.hx;
      if(Math.sqrt(_loc3_ * _loc3_ + _loc2_ * _loc2_) < 1)
      {
         this.head.vx = 0;
         this.onEnterFrame = this.springBack;
      }
   }
   function retractHead()
   {
      this.onEnterFrame = this.pullBack;
   }
   function pullBack()
   {
      var _loc4_ = this.hx - this.head._x;
      var _loc3_ = this.hy - this.head._y;
      this.head._x += _loc4_ / 3;
      this.head._y += _loc3_ / 3;
      this.neck._width = this.head._x - this.hx;
      if(Math.sqrt(_loc4_ * _loc4_ + _loc3_ * _loc3_) < 1)
      {
         this.head._x = this.hx;
         this.head._y = this.hy;
         this.neck._visible = false;
         this.head.doFace(BossHead.SMILE);
         _root.camera.scene.ramDone();
         delete this.onEnterFrame;
      }
   }
   function springBack()
   {
      var _loc2_ = this.head._x - this.hx;
      this.head.vx = 0.9 * (this.head.vx - _loc2_ / 10);
      this.head._x += this.head.vx;
      this.neck._width = _loc2_;
      if(this.head._x < this.hx)
      {
         this.head._x = this.hx;
         this.head.vx *= -0.5;
         if(Math.abs(this.head.vx) < 2)
         {
            this.head.vx = 0;
            this.head._x = this.hx;
            this.neck._visible = false;
            delete this.onEnterFrame;
         }
         if(this.head._currentframe != BossHead.SNARL && this.head._currentframe != BossHead.HURT)
         {
            this.head.doFace(BossHead.SNARL);
         }
      }
   }
   function doKill()
   {
      delete this.head.onEnterFrame;
      this.head.doFace(BossHead.DEAD);
      Stem.TIME_INC = 0.1;
      this.brown();
   }
   function brown()
   {
      var color = new flash.geom.ColorTransform();
      color.rgb = 8613438;
      color.redMultiplier = color.redOffset / 255;
      color.greenMultiplier /= 255;
      color.blueMultiplier /= 255;
      var ct = new flash.geom.ColorTransform();
      this.timer = 0;
      this.onEnterFrame = function()
      {
         this.timer += 0.007;
         if(this.timer >= 0.3)
         {
            delete this.onEnterFrame;
            this.doStop();
         }
         ct.redMultiplier = 1 - this.timer + this.timer * color.redMultiplier;
         ct.greenMultiplier = 1 - this.timer + this.timer * color.greenMultiplier;
         ct.blueMultiplier = 1 - this.timer + this.timer * color.blueMultiplier;
         this.transform.colorTransform = ct;
      };
   }
   function bitmapBoss()
   {
      var _loc3_ = _root.camera.scene.scaleFactor;
      var _loc4_ = this.bossBack.vClip;
      var _loc6_ = new flash.display.BitmapData(_loc4_._width * _loc3_,_loc4_._height * _loc3_,true,16777215);
      _loc6_.draw(_loc4_,new flash.geom.Matrix(_loc3_,0,0,_loc3_,0,0));
      var _loc5_ = this.bossBack.createEmptyMovieClip("bm_clip",1);
      _loc5_.attachBitmap(_loc6_,1,null,false);
      _loc5_._xscale = _loc5_._yscale /= _loc3_;
      _loc4_._visible = false;
   }
}

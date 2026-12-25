class ZeusEyes extends MovieClip
{
   var angle;
   var ct;
   var hittable;
   var hurting;
   var leftEye;
   var onEnterFrame;
   var player;
   var rightEye;
   var scene;
   var timer;
   var rad_per_deg = 0.017453292519943295;
   var life = 100;
   function ZeusEyes()
   {
      super();
      this.hittable = false;
   }
   function init(s, p)
   {
      this.scene = s;
      this.player = p;
      this.angle = 45;
      this.hurting = 0;
   }
   function doStart()
   {
      this.timer = 0;
      this.ct = new flash.geom.ColorTransform(1,1,1,1,0,0,0,0);
      this._visible = true;
      this.onEnterFrame = this.doUpdate;
      this.hittable = true;
   }
   function makeBolts()
   {
      var _loc2_;
      var _loc3_ = this.angle;
      var _loc6_;
      var _loc5_;
      var _loc7_ = this.scene.getNextHighestDepth();
      var _loc4_ = 0;
      while(_loc4_ < 6)
      {
         _loc3_ = (_loc3_ + 60) % 360;
         _loc6_ = Math.cos(this.rad_per_deg * _loc3_);
         _loc5_ = Math.sin(this.rad_per_deg * _loc3_);
         _loc2_ = this.scene.attachMovie("Bolt","b" + _loc7_,_loc7_++);
         _loc2_.stop();
         _loc2_._alpha = 60;
         _loc2_._x = this._x + 200 * _loc6_;
         _loc2_._y = this._y + 100 * _loc5_;
         _loc2_._rotation = _loc3_;
         _loc2_._xscale = _loc2_._yscale = 300;
         _loc2_.vx = 40 * _loc6_;
         _loc2_.vy = 40 * _loc5_;
         this.scene.addBolt(_loc2_);
         _loc4_ = _loc4_ + 1;
      }
      this.angle += 45;
   }
   function doUpdate()
   {
      this.lookPlayer();
      if(this.timer++ % 90 == 0)
      {
         this.makeBolts();
      }
      if(this.ct.redOffset > 0)
      {
         this.transform.colorTransform = this.ct;
         this.ct.redOffset = this.ct.blueOffset = this.ct.greenOffset -= 3;
      }
   }
   function testBolt(b)
   {
      if(this.hittable == false)
      {
         return false;
      }
      var _loc5_ = b._x - this._x;
      var _loc4_ = b._y - this._y;
      var _loc2_ = new flash.geom.Point(0,0);
      b.localToGlobal(_loc2_);
      if(this.leftEye.hitTest(_loc2_.x,_loc2_.y,true) || this.rightEye.hitTest(_loc2_.x,_loc2_.y,true))
      {
         this.ct.redOffset = this.ct.blueOffset = this.ct.greenOffset = 80;
         this.life -= 3;
         if(this.life <= 0)
         {
            this.hittable = false;
            this.scene.makeSparks(this._x + this.leftEye._x,this._y + this.leftEye._y);
            this.scene.makeSparks(this._x + this.rightEye._x,this._y + this.rightEye._y);
            this.onEnterFrame = this.blinkOut;
         }
         return true;
      }
      return false;
   }
   function blinkOut()
   {
      this.lookPlayer();
      this.ct.redOffset = this.ct.blueOffset = this.ct.greenOffset += 1;
      this.transform.colorTransform = this.ct;
      if(this.ct.redOffset >= 170)
      {
         this.scene.sparkExplode(this._x + this.leftEye._x,this._y + this.leftEye._y);
         this.scene.sparkExplode(this._x + this.rightEye._x,this._y + this.rightEye._y);
         this.scene.eyesDied();
         this.onEnterFrame = this.quickFade;
      }
   }
   function quickFade()
   {
      this.lookPlayer();
      this.ct.redOffset = this.ct.blueOffset = this.ct.greenOffset -= 4;
      this.transform.colorTransform = this.ct;
      if(this.ct.redOffset <= 0)
      {
         delete this.onEnterFrame;
         this._visible = false;
      }
   }
   function lookPlayer()
   {
      var _loc5_ = this.player._x - (this._x + this.leftEye._x);
      var _loc4_ = this.player._y - (this._y + this.leftEye._y);
      var _loc3_ = Math.atan2(_loc4_,_loc5_);
      var _loc2_ = this.leftEye.pupil;
      _loc2_._x += (50 * Math.cos(_loc3_) - _loc2_._x) / 4;
      _loc2_._y += (34 * Math.sin(_loc3_) - _loc2_._y) / 4;
      _loc5_ = this.player._x - (this._x + this.rightEye._x);
      _loc4_ = this.player._y - (this._y + this.rightEye._y);
      _loc3_ = Math.atan2(_loc4_,_loc5_);
      _loc2_ = this.rightEye.pupil;
      _loc2_._x += (30 * Math.cos(_loc3_) - _loc2_._x) / 4;
      _loc2_._y += (40 * Math.sin(_loc3_) - _loc2_._y) / 4;
   }
}

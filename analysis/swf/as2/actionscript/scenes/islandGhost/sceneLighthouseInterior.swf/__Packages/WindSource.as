class WindSource extends MovieClip
{
   var cos;
   var debris;
   var onEnterFrame;
   var sin;
   var timer;
   static var Bitmaps;
   static var Char;
   static var DebrisDepth;
   static var WIND_TIME = 93;
   static var WAIT_TIME = 124;
   static var WIND_HEIGHT = 80;
   static var WIND_SPEED = 30;
   function WindSource()
   {
      super();
      DebrisDepth = 100;
      var _loc3_ = this._rotation * 0.017453292519943295;
      this.cos = Math.cos(_loc3_);
      this.sin = Math.sin(_loc3_);
      this._visible = false;
      this.debris = [];
   }
   function init()
   {
      if(Bitmaps == null)
      {
         MakeBitmaps(this);
      }
      this.timer = Math.floor(WAIT_TIME * Math.random());
      this.onEnterFrame = this.doWait;
   }
   function doWait()
   {
      var _loc2_;
      if(++this.timer > WAIT_TIME)
      {
         this.timer = 0;
         _loc2_ = Char._y - this._y;
         if(_loc2_ < 700 && _loc2_ > -100)
         {
            this.onEnterFrame = this.doWind;
         }
      }
   }
   function doWind()
   {
      if(++this.timer > WIND_TIME)
      {
         this.timer = 0;
         this.onEnterFrame = this.waitDebris;
      }
      var _loc2_;
      var _loc3_;
      if(this.timer % 6 == 0)
      {
         _loc2_ = this._parent.createEmptyMovieClip("windDebris" + DebrisDepth,DebrisDepth++);
         _loc2_.attachBitmap(Bitmaps[Math.floor(Math.random() * Bitmaps.length)],1,null,true);
         _loc3_ = WIND_HEIGHT * (-1 + 2 * Math.random());
         _loc2_._x = this._x - this.sin * _loc3_;
         _loc2_._y = this._y + this.cos * _loc3_;
         _loc2_.vx = (WIND_SPEED - 2 + 4 * Math.random()) * this.cos;
         _loc2_.vy = _loc2_.vx * (this.sin / this.cos);
         this.debris.push(_loc2_);
      }
      this.moveDebris();
   }
   function waitDebris()
   {
      if(this.debris.length > 0)
      {
         this.moveDebris();
      }
      else
      {
         this.onEnterFrame = this.doWait;
      }
   }
   function moveDebris()
   {
      var _loc2_;
      var _loc6_;
      var _loc5_;
      var _loc4_ = this.debris.length;
      var _loc3_ = _loc4_ - 1;
      var _loc0_;
      while(_loc3_ >= 0)
      {
         _loc2_ = this.debris[_loc3_];
         _loc2_._x += _loc2_.vx;
         _loc2_._y += _loc2_.vy;
         if(Math.abs(_loc2_._y - this._y) > 800)
         {
            _loc2_.removeMovieClip();
            this.debris[_loc3_] = this.debris[_loc4_ - 1];
            _loc4_ = this.debris.length = _loc4_ - 1;
         }
         if(this._parent.charFalling != true)
         {
            _loc6_ = _loc2_._x - Char._x;
            _loc5_ = _loc2_._y - (Char._y - Char._height / 2);
            if(_loc6_ * _loc6_ + _loc5_ * _loc5_ < 4900)
            {
               this._parent.blowChar(_loc2_);
            }
         }
         _loc3_ = _loc3_ - 1;
      }
   }
   static function MakeBitmaps(src)
   {
      var _loc1_ = src.attachMovie("WindDebris","debris",1);
      _loc1_.stop();
      var _loc5_ = _loc1_._totalframes;
      Bitmaps = new Array(_loc5_);
      var _loc4_;
      var _loc3_;
      var _loc2_ = 0;
      while(_loc2_ < _loc5_)
      {
         _loc4_ = new flash.display.BitmapData(_loc1_._width,_loc1_._height,true,16777215);
         _loc3_ = _loc1_.transform.matrix;
         _loc3_.tx += _loc1_._width / 2;
         _loc3_.ty += _loc1_._height / 2;
         _loc4_.draw(_loc1_,_loc3_);
         Bitmaps[_loc2_] = _loc4_;
         _loc1_.nextFrame();
         _loc2_ = _loc2_ + 1;
      }
      _loc1_.removeMovieClip();
   }
}

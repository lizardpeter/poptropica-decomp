class WindSource extends MovieClip
{
   static var WIND_TIME = 93;
   static var WAIT_TIME = 124;
   static var WIND_HEIGHT = 80;
   static var WIND_SPEED = 30;
   function WindSource()
   {
      super();
      WindSource.DebrisDepth = 100;
      var _loc3_ = this._rotation * 0.017453292519943295;
      this.cos = Math.cos(_loc3_);
      this.sin = Math.sin(_loc3_);
      this._visible = false;
      this.debris = [];
   }
   function init()
   {
      if(WindSource.Bitmaps == null)
      {
         WindSource.MakeBitmaps(this);
      }
      this.timer = Math.floor(WindSource.WAIT_TIME * Math.random());
      this.onEnterFrame = this.doWait;
   }
   function doWait()
   {
      if(++this.timer > WindSource.WAIT_TIME)
      {
         this.timer = 0;
         _loc2_ = WindSource.Char._y - this._y;
         if(_loc2_ < 700 && _loc2_ > -100)
         {
            this.onEnterFrame = this.doWind;
         }
      }
   }
   function doWind()
   {
      if(++this.timer > WindSource.WIND_TIME)
      {
         this.timer = 0;
         this.onEnterFrame = this.waitDebris;
      }
      if(this.timer % 6 == 0)
      {
         _loc2_ = this._parent.createEmptyMovieClip("windDebris" + WindSource.DebrisDepth, WindSource.DebrisDepth++);
         _loc2_.attachBitmap(WindSource.Bitmaps[Math.floor(Math.random() * WindSource.Bitmaps.length)], 1, null, true);
         _loc3_ = WindSource.WIND_HEIGHT * (-1 + 2 * Math.random());
         _loc2_._x = this._x - this.sin * _loc3_;
         _loc2_._y = this._y + this.cos * _loc3_;
         _loc2_.vx = (WindSource.WIND_SPEED - 2 + 4 * Math.random()) * this.cos;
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
      var _loc2_ = undefined;
      var _loc6_ = undefined;
      var _loc5_ = undefined;
      var _loc4_ = this.debris.length;
      for(var _loc3_ = _loc4_ - 1; _loc3_ >= 0; _loc3_--)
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
         if(this._parent.charFalling == true)
         {
         }
         else
         {
            _loc6_ = _loc2_._x - WindSource.Char._x;
            _loc5_ = _loc2_._y - (WindSource.Char._y - WindSource.Char._height / 2);
            if(_loc6_ * _loc6_ + _loc5_ * _loc5_ < 4900)
            {
               this._parent.blowChar(_loc2_);
            }
         }
      }
   }
   static function MakeBitmaps(src)
   {
      var _loc1_ = src.attachMovie("WindDebris", "debris", 1);
      _loc1_.stop();
      var _loc5_ = _loc1_._totalframes;
      WindSource.Bitmaps = new Array(_loc5_);
      var _loc4_ = undefined;
      var _loc3_ = undefined;
      for(var _loc2_ = 0; _loc2_ < _loc5_; _loc2_++)
      {
         _loc4_ = new flash.display.BitmapData(_loc1_._width, _loc1_._height, true, 16777215);
         _loc3_ = _loc1_.transform.matrix;
         _loc3_.tx += _loc1_._width / 2;
         _loc3_.ty += _loc1_._height / 2;
         _loc4_.draw(_loc1_, _loc3_);
         WindSource.Bitmaps[_loc2_] = _loc4_;
         _loc1_.nextFrame();
      }
      _loc1_.removeMovieClip();
   }
}

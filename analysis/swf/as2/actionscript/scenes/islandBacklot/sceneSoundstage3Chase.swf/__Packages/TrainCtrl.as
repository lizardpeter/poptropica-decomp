class TrainCtrl
{
   var actor;
   var bitmaps;
   var carFrames;
   var carHeight;
   var cars;
   var entering;
   var mc;
   var noMoreCars;
   var targetX;
   var vx;
   var CAR_ASSET = "TrainCar";
   function TrainCtrl(clip, front, a)
   {
      this.mc = clip;
      this.mc._x = front._x;
      this.mc._y = front._y + front._height;
      this.actor = a;
      this.entering = true;
      this.bitmaps = [];
      this.initFront(front);
      var _loc2_ = this.mc.attachMovie(this.CAR_ASSET,"tempCar",this.mc.getNextHighestDepth());
      this.carFrames = _loc2_._totalframes;
      this.carHeight = _loc2_._height;
      _loc2_.removeMovieClip();
      this.addCar(this.cars[0]);
      this.vx = -12;
   }
   function update()
   {
      if(this.targetX != null)
      {
         this.doTarget();
      }
      var _loc3_;
      var _loc2_;
      if(this.entering)
      {
         _loc3_ = this.actor.getNpc();
         _loc2_ = this.mc._x + this.cars[0]._x - _loc3_._x;
         if(_loc2_ > 0 && _loc2_ < 80)
         {
            this.actor.hop();
         }
      }
      this.updateCars();
   }
   function doTarget()
   {
      var _loc2_ = this.cars[this.cars.length - 1];
      var _loc3_ = this.targetX - (_loc2_._x + _loc2_._width);
      if(Math.abs(_loc3_) > 200)
      {
         return undefined;
      }
      this.vx += (_loc3_ / 28 - this.vx) / 6;
      if(Math.abs(this.vx) < 1)
      {
         this.vx = 0;
         this.targetX = null;
      }
   }
   function stopTrain(tX)
   {
      this.targetX = tX - this.mc._x;
      this.noMoreCars = true;
   }
   function updateCars()
   {
      var _loc4_ = this.cars[0];
      var _loc5_;
      if(this.mc._x + _loc4_._x + _loc4_._width < -80)
      {
         _loc4_.removeMovieClip();
         this.cars.shift();
         if(this.cars.length == 0)
         {
            _root.trc("ALL CARS GONE");
            return undefined;
         }
         _loc4_ = this.cars[0];
      }
      _loc4_._x += this.vx;
      var _loc3_ = 1;
      while(_loc3_ < this.cars.length)
      {
         _loc5_ = this.cars[_loc3_];
         _loc5_._x = _loc4_._x + _loc4_._width - 3;
         _loc4_ = _loc5_;
         _loc3_ = _loc3_ + 1;
      }
      if(this.noMoreCars != true)
      {
         if(this.mc._x + _loc4_._x + _loc4_._width < 700)
         {
            this.addCar(_loc4_);
         }
      }
   }
   function initFront(front)
   {
      var _loc4_ = new flash.display.BitmapData(front._width,front._height,true,0);
      _loc4_.draw(front);
      var _loc3_ = this.mc.createEmptyMovieClip("front",1);
      _loc3_.attachBitmap(_loc4_,1,null,true);
      _loc3_._y = - front._height;
      _loc3_._x = front._x - this.mc._x;
      this.mc.swapDepths(front);
      front.removeMovieClip();
      this.cars = [_loc3_];
   }
   function addCar(prevCar)
   {
      var _loc3_ = this.mc.getNextHighestDepth();
      var _loc2_;
      var _loc4_ = Math.floor(Math.random() * this.carFrames) + 1;
      var _loc5_;
      var _loc0_;
      if(this.bitmaps[_loc4_] == null)
      {
         _loc2_ = this.mc.attachMovie(this.CAR_ASSET,"car" + _loc3_,_loc3_);
         _loc2_.gotoAndStop(_loc4_);
         _loc5_ = this.bitmaps[_loc4_] = new flash.display.BitmapData(_loc2_._width,_loc2_._height,true,0);
         _loc5_.draw(_loc2_);
         _loc2_.removeMovieClip();
      }
      else
      {
         _loc5_ = this.bitmaps[_loc4_];
      }
      _loc2_ = this.mc.createEmptyMovieClip("car" + _loc3_,_loc3_);
      _loc2_.attachBitmap(_loc5_,1,null,true);
      _loc2_._x = prevCar._x + prevCar._width - 3;
      _loc2_._y = - this.carHeight;
      this.cars.push(_loc2_);
   }
   function getFrontCar()
   {
      return this.cars[0];
   }
   function getBackCar()
   {
      return this.cars[this.cars.length - 1];
   }
   function getCarHeight()
   {
      return this.carHeight;
   }
}

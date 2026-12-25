class CatDish extends Mover
{
   var _width;
   var _x;
   var _y;
   var foodClip;
   var foodCount;
   var food_bm;
   var ground;
   var hittable;
   var onDish;
   var onEnterFrame;
   var origin;
   var vx;
   var ymin;
   static var X_PAD = 40;
   static var FULL_COUNT = 8;
   static var MAX_GROUND = 14;
   var topWidth = 100;
   var friction = 0.6;
   var oiled = false;
   function CatDish()
   {
      super();
      this.hittable = true;
   }
   function init()
   {
      super.init();
      this.vx = 0;
      this.ymin = 0;
      this.foodCount = 0;
      this.food_bm = new flash.display.BitmapData(this._width - 2,120,true,16777215);
      this.foodClip.attachBitmap(this.food_bm,1,null,true);
      this.origin = new flash.geom.Point(0,0);
      this.ground = [];
   }
   function doHit(char)
   {
      if(this.onDish == true)
      {
         if(char.currentHit == null)
         {
            char.ground = char.baseGround;
         }
         this.onDish = false;
      }
      var _loc4_ = char._x - this._x;
      if(Math.abs(_loc4_) > this._width / 2)
      {
         return false;
      }
      var _loc5_;
      if(char._y < this._y)
      {
         if(char.vSpeed >= 0)
         {
            _loc5_ = new flash.geom.Point(char._x - this._x - this.foodClip._x,char._y - this._y - this.foodClip._y - 2);
            if(this.food_bm.hitTest(this.origin,100,_loc5_) == true)
            {
               this.onDish = true;
               char.ground = char._y;
            }
         }
         return false;
      }
      if(char._y - this._y < char.maxVSpeed && char.vSpeed >= 0 && Math.abs(_loc4_) < this.topWidth)
      {
         this.onDish = true;
         char.ground = char._y = this._y;
         return false;
      }
      if(_loc4_ < 0)
      {
         char._x = this._x - this._width / 2;
         if(char.speed <= 0)
         {
            return false;
         }
         if(!this.oiled && this.foodCount > FULL_COUNT)
         {
            if(char.pushRight != true && char.speed > 10)
            {
               char.pushRight = true;
               _root.manualSay(char,"It\'s too heavy. I can\'t\nslide it.");
            }
            return false;
         }
         char.pushRight = true;
      }
      else
      {
         char._x = this._x + this._width / 2;
         if(char.speed >= 0)
         {
            return false;
         }
         if(!this.oiled && this.foodCount > FULL_COUNT)
         {
            if(char.pushLeft != true && char.speed < -10)
            {
               char.pushLeft = true;
               _root.manualSay(char,"It\'s too heavy. I can\'t\nslide it.");
            }
            return false;
         }
         char.pushLeft = true;
      }
      this.vx -= 110 / _loc4_;
      char.speed *= 0.6;
      this.onEnterFrame = this.doMove;
      return false;
   }
   function foodHit(f)
   {
      var _loc4_ = f._x - this._x;
      if(Math.abs(_loc4_) > this.topWidth - f._width || f.vy < 0)
      {
         return false;
      }
      var _loc3_ = f._y - this._y;
      if(_loc3_ > 20 || _loc3_ < this.foodClip._y + f._height)
      {
         return false;
      }
      if(Math.random() < 0.04)
      {
         return false;
      }
      var _loc5_ = new flash.geom.Point(f._x - this._x - this.foodClip._x,f._y - this._y - this.foodClip._y);
      if(_loc3_ < 0 && this.food_bm.hitTest(this.origin,100,_loc5_) == false)
      {
         return false;
      }
      if(f.vy > 4)
      {
         f.vy *= -0.3;
         f.vx = -8 + 16 * Math.random();
         return false;
      }
      this.addFood(f);
      return true;
   }
   function addGround(food)
   {
      if(this.ground.length >= MAX_GROUND)
      {
         food.removeMovieClip();
      }
      else
      {
         food.onEnterFrame = food.doRoll;
         food.enableHits();
         this.ground.push(food);
      }
   }
   function objHit(food)
   {
      if(food._y < this._y)
      {
         return undefined;
      }
      var _loc3_ = food._x - this._x;
      if(Math.abs(_loc3_) > this._width / 2)
      {
         return undefined;
      }
      if(Math.abs(_loc3_) < 2)
      {
         _loc3_ = 2;
      }
      if(_loc3_ > 0)
      {
         if(food.vx <= 0)
         {
            food.vx = - food.vx + _loc3_ / this._width;
            food._x = this._x + this._width / 2;
         }
      }
      else if(food.vx >= 0)
      {
         food.vx = - food.vx + _loc3_ / this._width;
         food._x = this._x - this._width / 2;
      }
   }
   function doOil()
   {
      this.oiled = true;
      this.friction = 0.7;
   }
   function addFood(f)
   {
      this.foodCount++;
      var _loc2_ = f.transform.matrix.clone();
      _loc2_.tx = f._x - this._x - this.foodClip._x;
      _loc2_.ty = f._y - this._y - this.foodClip._y;
      this.food_bm.draw(f,_loc2_);
   }
   function doMove()
   {
      this._x += this.vx;
      this.vx *= this.friction;
      if(this._x - this._width / 2 < X_PAD)
      {
         this._x = this._width / 2 + X_PAD;
      }
      else if(this._x + this._width / 2 > Entity.CurScene.rightLimit - X_PAD)
      {
         this._x = Entity.CurScene.rightLimit - this._width / 2 - X_PAD;
      }
      var _loc2_;
      var _loc3_ = this.ground.length - 1;
      while(_loc3_ >= 0)
      {
         _loc2_ = this.ground[_loc3_];
         if(_loc2_.onEnterFrame == null)
         {
            this.objHit(_loc2_);
            _loc2_.onEnterFrame = _loc2_.doRoll;
         }
         _loc3_ = _loc3_ - 1;
      }
      this.updateCells();
      if(Math.abs(this.vx) <= 1)
      {
         this.vx = 0;
         Entity.Char.avatar.FunBrain_so.data.shrinkDishX = this._x;
         delete this.onEnterFrame;
      }
   }
   function getMinX()
   {
      return this._x - this._width / 2;
   }
   function getMaxX()
   {
      return this._x + this._width / 2;
   }
}

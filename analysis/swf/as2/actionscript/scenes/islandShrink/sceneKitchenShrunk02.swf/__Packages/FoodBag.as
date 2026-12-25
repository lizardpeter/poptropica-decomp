class FoodBag extends Entity
{
   var _width;
   var _x;
   var _y;
   var curDepth;
   var endDepth;
   var falling;
   var foods;
   var hittable;
   var onEnterFrame;
   var panClip;
   var pourTime;
   var startDepth;
   var vy;
   static var POUR_TIME = 30;
   static var FOOD_X = 140;
   static var FOOD_Y = 158;
   function FoodBag()
   {
      super();
      this.hittable = true;
      this.vy = 0;
      this.pourTime = 0;
      this.foods = [];
      this.falling = [];
   }
   function init()
   {
      super.init();
      this.panClip = Entity.CurScene.bagPan;
      this.initFood();
   }
   function doHit(char)
   {
      var _loc4_ = char._x - this._x;
      if(_loc4_ > 0.5 * this._width || _loc4_ < -0.4 * this._width)
      {
         if(Entity.CurScene.panChar == this.panClip)
         {
            Entity.CurScene.panChar = char;
         }
         return false;
      }
      var _loc3_ = char._y - this._y;
      if(_loc3_ < -2 || _loc3_ > char.maxVSpeed)
      {
         return false;
      }
      if(Entity.CurHit != this)
      {
         char.currentHit = Entity.CurHit = this;
         this.vy += 0.4 * char.vSpeed;
         Entity.CurScene.panChar = this.panClip;
         this.startPour();
      }
      return true;
   }
   function doFoods()
   {
      var _loc4_ = Entity.CurScene.catDish;
      var _loc2_;
      var _loc3_ = this.falling.length - 1;
      while(_loc3_ >= 0)
      {
         _loc2_ = this.falling[_loc3_];
         _loc2_._x += _loc2_.vx;
         _loc2_._y += _loc2_.vy;
         _loc2_.vy = 0.92 * (_loc2_.vy + 1.5);
         if(_loc4_.foodHit(_loc2_) == true)
         {
            this.falling.splice(_loc3_,1);
            _loc2_.removeMovieClip();
         }
         _loc3_ = _loc3_ - 1;
      }
      if(this.falling.length > 0)
      {
         _loc2_ = this.falling[0];
         if(_loc2_._y > Entity.CurScene.baseGround)
         {
            this.falling.shift();
            Entity.CurScene.catDish.addGround(_loc2_);
         }
      }
      else
      {
         delete this.onEnterFrame;
      }
   }
   function doPour()
   {
      if(++this.pourTime > POUR_TIME)
      {
         if(Entity.CurScene.panChar == this.panClip)
         {
            Entity.CurScene.panChar = Entity.Char;
         }
         this.onEnterFrame = this.doFoods;
      }
      var _loc4_ = this.foods.length;
      var _loc2_;
      var _loc5_;
      var _loc3_ = 0;
      while(_loc3_ < 2)
      {
         _loc2_ = Entity.CurScene.attachMovie("FoodPiece","f" + this.curDepth,this.curDepth--);
         if(this.curDepth < this.startDepth)
         {
            this.curDepth = this.endDepth;
         }
         _loc2_.gotoAndStop(Math.floor(Math.random() * _loc2_._totalframes) + 1);
         _loc2_._rotation = 360 * Math.random();
         _loc2_._x = this._x + FOOD_X + 32 * Math.random();
         _loc2_._y = this._y + FOOD_Y - 40 * Math.random();
         _loc2_.vy = 0;
         _loc2_.vx = -2 + 4 * Math.random();
         this.foods.push(_loc2_);
         if(_loc4_ > 0)
         {
            _loc4_ = _loc4_ - 1;
            _loc5_ = MovieClip(this.foods.shift());
            this.falling.push(_loc5_);
         }
         _loc3_ = _loc3_ + 1;
      }
      this.doFoods();
   }
   function startPour()
   {
      var _loc2_ = this.panClip._x - Entity.CurScene.catDish._x;
      if(Math.abs(_loc2_) < Entity.CurScene.catDish._width / 2)
      {
         this.pourTime = -30;
      }
      else
      {
         this.pourTime = 0;
      }
      this.onEnterFrame = this.doPour;
   }
   function initFood()
   {
      this.startDepth = Entity.CurScene.getNextHighestDepth();
      this.endDepth = this.startDepth + 1000;
      this.curDepth = this.endDepth - 7;
      var _loc2_;
      var _loc3_ = this.curDepth + 1;
      while(_loc3_ <= this.endDepth)
      {
         _loc2_ = Entity.CurScene.attachMovie("FoodPiece","f" + _loc3_,_loc3_);
         _loc2_.gotoAndStop(Math.floor(Math.random() * _loc2_._totalframes) + 1);
         _loc2_._rotation = 360 * Math.random();
         _loc2_._x = this._x + FOOD_X + 32 * Math.random();
         _loc2_._y = this._y + FOOD_Y - 40 * Math.random();
         _loc2_.vy = 0;
         _loc2_.vx = -2 + 4 * Math.random();
         this.foods.push(_loc2_);
         _loc3_ = _loc3_ + 1;
      }
   }
}

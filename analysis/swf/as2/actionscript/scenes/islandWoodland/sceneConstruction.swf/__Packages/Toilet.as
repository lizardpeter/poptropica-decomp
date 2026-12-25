class Toilet extends MovieClip
{
   var flushedChar;
   var lever;
   var onEnterFrame;
   var power;
   var streams;
   var timer;
   var turning;
   var color = 3407871;
   function Toilet()
   {
      super();
      this.power = 0;
   }
   function init(myLever)
   {
      this.lever = myLever;
      myLever.init(-20,0,this);
      myLever.setState(Lever.DOWN);
      this.streams = new Array(3);
      var _loc2_ = this.streams.length - 1;
      while(_loc2_ >= 0)
      {
         this.streams[_loc2_] = [];
         _loc2_ = _loc2_ - 1;
      }
   }
   function startTurn()
   {
      if(this.lever.isDown == false)
      {
         return undefined;
      }
      if(this.power < 5)
      {
         this.timer = 0;
         this.power = 5;
      }
      this.lever.disable();
      this.turning = true;
      this.flushedChar = false;
      this.onEnterFrame = this.doUpdate;
   }
   function turnDone()
   {
      if(this.lever.isDown == true)
      {
         return undefined;
      }
      this.turning = false;
      this.lever.doTurn();
   }
   function doUpdate()
   {
      if(this.turning == true)
      {
         this.power += 0.3;
      }
      else
      {
         this.power -= 0.1;
      }
      this.timer++;
      if(this.turning == true || this.power > 5)
      {
         this.makePoints();
      }
      if(this._parent.char.currentHit == this._parent.toiletPlatform && this.flushedChar == false)
      {
         this.flushedChar = true;
         this._parent.flushChar();
      }
      var _loc3_;
      var _loc2_;
      var _loc5_ = this.streams.length - 1;
      var _loc4_;
      while(_loc5_ >= 0)
      {
         _loc3_ = this.streams[_loc5_];
         _loc4_ = _loc3_.length - 1;
         while(_loc4_ >= 0)
         {
            _loc2_ = _loc3_[_loc4_];
            _loc2_.x += _loc2_.vx;
            _loc2_.y += _loc2_.vy;
            _loc2_.vy += 1.5;
            _loc4_ = _loc4_ - 1;
         }
         while(_loc3_.length > 0 && (_loc2_.y > 0 || _loc2_.vy > 8))
         {
            _loc3_.shift();
            if(_loc3_.length > 0)
            {
               _loc2_ = _loc3_[0];
            }
         }
         _loc5_ = _loc5_ - 1;
      }
      if(_loc3_.length == 0)
      {
         this.clear();
         this.lever.enable();
         delete this.onEnterFrame;
      }
      else
      {
         this.doDraw();
      }
   }
   function makePoints()
   {
      var _loc2_ = this.streams.length - 1;
      while(_loc2_ >= 0)
      {
         this.streams[_loc2_].push({x:-2 + 2 * _loc2_,y:0,vx:-0.5 + 0.5 * _loc2_,vy:- this.power - Math.random()});
         _loc2_ = _loc2_ - 1;
      }
   }
   function doDraw()
   {
      this.clear();
      this.lineStyle(1,this.color,70);
      var _loc7_;
      var _loc5_;
      var _loc4_;
      var _loc2_;
      var _loc6_ = this.streams.length - 1;
      var _loc3_;
      while(_loc6_ >= 0)
      {
         _loc7_ = this.streams[_loc6_];
         _loc5_ = -2 + 2 * _loc6_;
         _loc4_ = 0;
         this.moveTo(_loc5_,_loc4_);
         _loc3_ = _loc7_.length - 1;
         while(_loc3_ >= 0)
         {
            _loc2_ = _loc7_[_loc3_];
            this.curveTo(_loc5_,_loc4_,(_loc2_.x + _loc5_) / 2,(_loc2_.y + _loc4_) / 2);
            _loc5_ = _loc2_.x;
            _loc4_ = _loc2_.y;
            _loc3_ = _loc3_ - 1;
         }
         _loc6_ = _loc6_ - 1;
      }
   }
}

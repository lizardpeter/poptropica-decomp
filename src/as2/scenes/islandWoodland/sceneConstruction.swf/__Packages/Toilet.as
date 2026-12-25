class Toilet extends MovieClip
{
   var color = 3407871;
   function Toilet()
   {
      super();
      this.power = 0;
   }
   function init(myLever)
   {
      this.lever = myLever;
      myLever.init(-20, 0, this);
      myLever.setState(Lever.DOWN);
      this.streams = new Array(3);
      for(var _loc2_ = this.streams.length - 1; _loc2_ >= 0; _loc2_--)
      {
         this.streams[_loc2_] = [];
      }
   }
   function startTurn()
   {
      if(this.lever.isDown == false)
      {
         return;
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
         return;
      }
      else
      {
         this.turning = false;
         this.lever.doTurn();
      }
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
      var _loc3_ = undefined;
      var _loc2_ = undefined;
      for(var _loc5_ = this.streams.length - 1; _loc5_ >= 0; _loc5_--)
      {
         _loc3_ = this.streams[_loc5_];
         for(_loc4_ = _loc3_.length - 1; _loc4_ >= 0; _loc4_--)
         {
            _loc2_ = _loc3_[_loc4_];
            _loc2_.x += _loc2_.vx;
            _loc2_.y += _loc2_.vy;
            _loc2_.vy += 1.5;
         }
         while(_loc3_.length > 0 && (_loc2_.y > 0 || _loc2_.vy > 8))
         {
            _loc3_.shift();
            if(_loc3_.length > 0)
            {
               _loc2_ = _loc3_[0];
            }
         }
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
   function makePoints() /*: 7 */
   {
      for(var _loc2_ = this.streams.length - 1; _loc2_ >= 0; _loc2_--)
      {
         this.streams[_loc2_].push({x: -2 + 2 * _loc2_, y: 0, vx: -0.5 + 0.5 * _loc2_, vy: -this.power - Math.random()});
      }
   }
   function doDraw()
   {
      this.clear();
      this.lineStyle(1, this.color, 70);
      var _loc7_ = undefined;
      var _loc5_ = undefined;
      var _loc4_ = undefined;
      var _loc2_ = undefined;
      for(var _loc6_ = this.streams.length - 1; _loc6_ >= 0; _loc6_--)
      {
         _loc7_ = this.streams[_loc6_];
         _loc5_ = -2 + 2 * _loc6_;
         _loc4_ = 0;
         this.moveTo(_loc5_, _loc4_);
         for(_loc3_ = _loc7_.length - 1; _loc3_ >= 0; _loc3_--)
         {
            _loc2_ = _loc7_[_loc3_];
            this.curveTo(_loc5_, _loc4_, (_loc2_.x + _loc5_) / 2, (_loc2_.y + _loc4_) / 2);
            _loc5_ = _loc2_.x;
            _loc4_ = _loc2_.y;
         }
      }
   }
}

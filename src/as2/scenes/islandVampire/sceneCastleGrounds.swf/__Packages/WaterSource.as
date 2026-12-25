class WaterSource extends MovieClip
{
   var DEG_PER_RAD = 57.29577951308232;
   var RAD_PER_DEG = 0.017453292519943295;
   var PROC_WAIT = 3;
   var maxY = 600;
   var damp = 0.98;
   var color = 3381708;
   var thickness = 16;
   var gravity = 1.5;
   var vx_init = 12;
   var vy_init = -6;
   function WaterSource() /*: 7 */
   {
      super();
      this.guide._visible = false;
      this.streams = [];
      this.activeStream = null;
      this.waterHits = [];
      this.isOn = false;
      this.timer = 0;
      this.origin = {x: 0, y: 0, normx: 0, normy: 0};
      this.filters = [new flash.filters.ColorMatrixFilter([1, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0.6, 0])];
      this.initDroplet();
      this.drops = [];
   }
   function doUpdate()
   {
      var _loc5_ = undefined;
      var _loc2_ = undefined;
      var _loc6_ = undefined;
      var _loc3_ = undefined;
      var _loc4_ = undefined;
      this.timer++;
      if(this.isOn == true)
      {
         if(this.activeStream == null)
         {
            this.activeStream = [];
            this.streams.push(this.activeStream);
            this.timer = 0;
         }
         if(this.timer % this.PROC_WAIT == 0)
         {
            this.makePoint(0, 0, this.vx_init + Math.sin(this.timer / 10), this.vy_init);
         }
      }
      _loc6_ = this.streams.length - 1;
      for(; _loc6_ >= 0; _loc6_--)
      {
         _loc7_ = 0;
         _loc5_ = this.streams[_loc6_];
         _loc4_ = _loc5_.length;
         for(_loc3_ = 0; _loc3_ < _loc4_; _loc3_++)
         {
            _loc2_ = _loc5_[_loc3_];
            if(_loc2_.sink == null || --_loc2_.sink > 0)
            {
               break;
            }
         }
         if(_loc3_ > 0)
         {
            _loc5_.splice(0, _loc3_);
            _loc4_ -= _loc3_;
            if(_loc4_ <= 1)
            {
               this.removeStream(_loc6_);
               continue;
            }
            _loc3_ = 0;
         }
         while(_loc3_ < _loc4_)
         {
            _loc2_ = _loc5_[_loc3_++];
            if(_loc2_.sink != null)
            {
               _loc2_.sink--;
               continue;
            }
            _loc2_.vy = this.damp * (_loc2_.vy + this.gravity);
            _loc2_.vx = this.damp * _loc2_.vx;
            _loc2_.x += _loc2_.vx;
            _loc2_.y += _loc2_.vy;
            if(_loc2_.y > this.maxY)
            {
               _loc2_.sink = this.PROC_WAIT;
               continue;
            }
            this.checkHits(_loc2_);
         }
      }
      this.doDraw();
      this.doDrops();
   }
   function doDraw()
   {
      this.clear();
      this.lineStyle(this.thickness, this.color, 100, true);
      var _loc8_ = undefined;
      var _loc2_ = undefined;
      var _loc3_ = undefined;
      var _loc9_ = undefined;
      var _loc6_ = undefined;
      var _loc7_ = undefined;
      var _loc5_ = undefined;
      var _loc4_ = undefined;
      var _loc11_ = undefined;
      var _loc10_ = undefined;
      _loc9_ = this.streams.length - 1;
      for(; _loc9_ >= 0; _loc9_--)
      {
         _loc8_ = this.streams[_loc9_];
         _loc6_ = _loc8_.length;
         if(_loc8_ == this.activeStream)
         {
            _loc2_ = this.origin;
            _loc3_ = _loc8_[--_loc6_];
         }
         else
         {
            if(_loc6_ < 2)
            {
               continue;
            }
            _loc2_ = _loc8_[--_loc6_];
            _loc3_ = _loc8_[--_loc6_];
         }
         _loc11_ = _loc10_ = 0;
         this.moveTo(_loc2_.x, _loc2_.y);
         while(_loc6_ >= 0)
         {
            _loc3_ = _loc8_[_loc6_--];
            _loc5_ = _loc3_.x - _loc2_.x;
            _loc4_ = _loc3_.y - _loc2_.y;
            _loc7_ = Math.sqrt(_loc5_ * _loc5_ + _loc4_ * _loc4_);
            if(_loc7_ < this.thickness / 2)
            {
               continue;
            }
            if(_loc5_ * _loc11_ + _loc4_ * _loc10_ <= -_loc7_ * 0.2)
            {
               if(this.splitStream(_loc8_, _loc6_ + 2) == true)
               {
                  _loc9_++;
                  break;
               }
            }
            _loc5_ /= _loc7_;
            _loc4_ /= _loc7_;
            _loc11_ = _loc5_;
            _loc10_ = _loc4_;
            this.curveTo(_loc2_.x, _loc2_.y, (_loc3_.x + _loc2_.x) / 2, (_loc3_.y + _loc2_.y) / 2);
            _loc2_ = _loc3_;
         }
         this.lineTo(_loc3_.x, _loc3_.y);
      }
   }
   function checkHits(p)
   {
      var _loc3_ = undefined;
      var _loc8_ = undefined;
      var _loc7_ = undefined;
      var _loc9_ = undefined;
      var _loc11_ = undefined;
      var _loc10_ = undefined;
      var _loc6_ = undefined;
      var _loc5_ = undefined;
      var _loc4_ = this.waterHits.length - 1;
      for(; _loc4_ >= 0; _loc4_--)
      {
         _loc3_ = this.waterHits[_loc4_];
         _loc9_ = _loc3_._x - this._x;
         _loc11_ = _loc3_._y - this._y;
         _loc8_ = p.x - _loc9_;
         _loc7_ = p.y - _loc11_;
         _loc10_ = _loc8_ * _loc3_.cos + _loc7_ * _loc3_.sin;
         if(Math.abs(_loc10_) > _loc3_.r)
         {
            continue;
         }
         _loc6_ = _loc8_ * _loc3_.sin - _loc7_ * _loc3_.cos;
         if(Math.abs(_loc6_) > this.thickness)
         {
            continue;
            continue;
         }
         if(_loc3_.sinkNow == true)
         {
            p.vx = p.vy = 0;
            p.sink = this.PROC_WAIT;
            this.listener.doSink(_loc3_, p);
            this.makeDrops(p.x, p.y, 5);
            continue;
         }
         if(_loc3_.noSink == true)
         {
            this.listener.waterHit(_loc3_, p);
            this.makeDrops(p.x, p.y, 3);
            continue;
         }
         _loc5_ = p.vx * _loc3_.sin - p.vy * _loc3_.cos;
         if(_loc5_ < 0)
         {
            p.vx -= 1.2 * _loc5_ * _loc3_.sin;
            p.vy -= -1.2 * _loc5_ * _loc3_.cos;
            p.x += (this.thickness - _loc6_) * _loc3_.sin;
            p.y += (0 - (this.thickness - _loc6_)) * _loc3_.cos;
         }
         if(_loc3_.sink == true && p.vx * p.vx + p.vy * p.vy < 25)
         {
            p.vx = p.vy = 0;
            p.sink = this.PROC_WAIT;
            this.listener.doSink(_loc3_, p);
         }
      }
   }
   function updateHit(hit)
   {
      hit.cos = Math.cos(this.RAD_PER_DEG * hit._rotation);
      hit.sin = Math.sin(this.RAD_PER_DEG * hit._rotation);
      hit.r = Math.sqrt(hit._width * hit._width + hit._height * hit._height) / 2;
   }
   function addHit(hit)
   {
      hit.cos = Math.cos(this.RAD_PER_DEG * hit._rotation);
      hit.sin = Math.sin(this.RAD_PER_DEG * hit._rotation);
      hit.r = Math.sqrt(hit._width * hit._width + hit._height * hit._height) / 2;
      this.waterHits.push(hit);
   }
   function removeHit(hit)
   {
      for(var _loc2_ = this.waterHits.length - 1; _loc2_ >= 0; _loc2_--)
      {
         if(this.waterHits[_loc2_] != hit)
         {
         }
         else
         {
            this.waterHits[_loc2_] = this.waterHits.length - 1;
            this.waterHits.length -= 1;
            return;
         }
      }
   }
   function makePoint(x, y, vx, vy) /*: 6 5 4 3 2 */
   {
      this.activeStream.push({x: x, y: y, vx: vx, vy: vy});
   }
   function enable()
   {
      this.isOn = true;
      this.onEnterFrame = this.doUpdate;
   }
   function disable()
   {
      this.isOn = false;
      this.activeStream = null;
   }
   function unpause()
   {
      if(this.onEnterFrame == null)
      {
         this.onEnterFrame = this.doUpdate;
      }
   }
   function pause()
   {
      delete this.onEnterFrame;
   }
   function splitStream(s, i, push)
   {
      if(i > 1 && i < s.length)
      {
         if(push == true)
         {
            this.streams.push(s.splice(0, i));
         }
         else
         {
            this.streams.unshift(s.splice(0, i));
         }
         return true;
      }
      else
      {
         return false;
      }
   }
   function removeStream(i)
   {
      this.streams[i] = this.streams[this.streams.length - 1];
      this.streams.length -= 1;
      if(this.isOn == false && this.streams.length <= 0 && this.drops.length == 0)
      {
         delete this.onEnterFrame;
      }
   }
   function setMaxY(my)
   {
      this.maxY = my - this._y;
   }
   function isRunning()
   {
      return this.isOn;
   }
   function setDamp(d)
   {
      this.damp = d;
   }
   function setThickness(n)
   {
      this.thickness = n;
   }
   function setInitVelocity(vxi, vyi)
   {
      this.vx_init = vxi;
      this.vy_init = vyi;
   }
   function setListener(obj)
   {
      this.listener = obj;
   }
   function overlaps(q0x, q0y, q1x, q1y, p0x, p0y, p1x, p1y) /*: 13 8 6 12 10 7 5 11 9 */
   {
      var _loc2_ = p1x - p0x;
      var _loc1_ = p1y - p0y;
      var _loc4_ = (q0x - p0x) * _loc1_ - (q0y - p0y) * _loc2_;
      var _loc3_ = (q1x - p0x) * _loc1_ - (q1y - p0y) * _loc2_;
      if(_loc4_ * _loc3_ <= 0)
      {
         return true;
      }
      _loc2_ = q1x - q0x;
      _loc1_ = q1y - q0y;
      _loc4_ = (p0x - q0x) * _loc1_ - (p0y - q0y) * _loc2_;
      _loc3_ = (p1x - q0x) * _loc1_ - (p1y - q0y) * _loc2_;
      if(_loc4_ * _loc3_ <= 0)
      {
         return true;
      }
      return false;
   }
   function makeDrops(x, y, count) /*: 8 7 6 5 */
   {
      var _loc4_ = this.getNextHighestDepth();
      var _loc2_ = undefined;
      for(var _loc3_ = count; _loc3_ > 0; _loc3_--)
      {
         _loc2_ = this.createEmptyMovieClip("drop" + _loc4_, _loc4_++);
         _loc2_.attachBitmap(this.dropBitmap, 1, null, true);
         _loc2_._x = x - this.dropBitmap.width / 2;
         _loc2_._y = y - this.dropBitmap.height / 2;
         _loc2_._xscale = _loc2_._yscale = 60 + 20 * Math.random();
         _loc2_.vx = -4 + 8 * Math.random();
         _loc2_.vy = -8;
         this.drops.push(_loc2_);
      }
   }
   function doDrops()
   {
      var _loc2_ = undefined;
      var _loc4_ = this.drops.length - 1;
      for(var _loc3_ = this.drops.length - 1; _loc3_ >= 0; _loc3_--)
      {
         _loc2_ = this.drops[_loc3_];
         _loc2_._x += _loc2_.vx;
         _loc2_._y += _loc2_.vy;
         _loc2_.vx *= 0.8;
         _loc2_.vy = 0.9 * (_loc2_.vy + 1.5);
         _loc2_._xscale = _loc2_._yscale -= 2;
         if(_loc2_._xscale <= 20)
         {
            _loc2_.removeMovieClip();
            this.drops[_loc3_] = this.drops[_loc4_];
            this.drops.length = _loc4_--;
         }
         else
         {
            this.dropHit(_loc2_);
         }
      }
      if(this.isOn == false && this.drops.length <= 0 && this.streams.length <= 0)
      {
         delete this.onEnterFrame;
      }
   }
   function dropHit(p)
   {
      var _loc2_ = undefined;
      var _loc6_ = undefined;
      var _loc5_ = undefined;
      var _loc10_ = undefined;
      var _loc8_ = undefined;
      var _loc7_ = undefined;
      var _loc9_ = undefined;
      var _loc11_ = undefined;
      for(var _loc4_ = this.waterHits.length - 1; _loc4_ >= 0; _loc4_--)
      {
         _loc2_ = this.waterHits[_loc4_];
         _loc9_ = _loc2_._x - this._x;
         _loc11_ = _loc2_._y - this._y;
         _loc8_ = p._x - _loc9_;
         _loc7_ = p._y - _loc11_;
         _loc10_ = _loc8_ * _loc2_.cos + _loc7_ * _loc2_.sin;
         if(Math.abs(_loc10_) > _loc2_.r)
         {
         }
         else
         {
            _loc6_ = _loc8_ * _loc2_.sin - _loc7_ * _loc2_.cos;
            if(Math.abs(_loc6_) > this.thickness)
            {
            }
            else
            {
               _loc5_ = p.vx * _loc2_.sin - p.vy * _loc2_.cos;
               if(_loc5_ > 0)
               {
               }
               else
               {
                  p.vx -= 1.8 * _loc5_ * _loc2_.sin;
                  p.vy -= -1.8 * _loc5_ * _loc2_.cos;
                  p._x += (this.thickness - _loc6_) * _loc2_.sin;
                  p._y += (0 - (this.thickness - _loc6_)) * _loc2_.cos;
                  return;
               }
            }
         }
      }
   }
   function initDroplet()
   {
      var _loc8_ = this.createEmptyMovieClip("drop", 1);
      var _loc4_ = undefined;
      var _loc3_ = undefined;
      var _loc6_ = this.thickness + this.thickness * 1;
      var _loc7_ = this.thickness + this.thickness * 0;
      var _loc9_ = undefined;
      var _loc10_ = undefined;
      var _loc5_ = 0.7853981633974483;
      var _loc2_ = _loc5_;
      _loc8_.beginFill(this.color, 100);
      _loc8_.moveTo(_loc6_, _loc7_);
      while(_loc2_ <= 6.283185307179586)
      {
         _loc4_ = this.thickness + this.thickness * Math.cos(_loc2_);
         _loc3_ = this.thickness + this.thickness * Math.sin(_loc2_);
         _loc9_ = this.thickness + this.thickness * Math.cos(_loc2_ - _loc5_ / 2);
         _loc10_ = this.thickness + this.thickness * Math.sin(_loc2_ - _loc5_ / 2);
         _loc8_.curveTo(2 * _loc9_ - 0.5 * (_loc4_ + _loc6_), 2 * _loc10_ - 0.5 * (_loc3_ + _loc7_), _loc4_, _loc3_);
         _loc6_ = _loc4_;
         _loc7_ = _loc3_;
         _loc2_ += _loc5_;
      }
      _loc8_.endFill();
      this.dropBitmap = new flash.display.BitmapData(2 * this.thickness, 2 * this.thickness, true, 0);
      this.dropBitmap.draw(_loc8_);
      _loc8_.removeMovieClip();
   }
   function activeLength()
   {
      return this.activeStream.length;
   }
}

class PuffMgr
{
   var downLimit;
   var fadeIn;
   var fadeOut;
   var puff_bm;
   var puffs;
   var rightLimit;
   var scene;
   var spawn = true;
   function PuffMgr()
   {
   }
   function init(mc)
   {
      var _loc2_ = mc.attachMovie("Puff","tempPuff",mc.getNextHighestDepth());
      this.puff_bm = new flash.display.BitmapData(_loc2_._width,_loc2_._height,true,0);
      this.puff_bm.draw(_loc2_);
      _loc2_.removeMovieClip();
      this.puffs = [];
      this.fadeOut = [];
      this.fadeIn = [];
      this.scene = mc;
      this.rightLimit = this.scene.rightLimit;
      this.downLimit = this.scene.downLimit;
   }
   function copyPuff(mc, clip, d)
   {
      var _loc2_ = clip.createEmptyMovieClip("puff" + d,d);
      _loc2_.attachBitmap(this.puff_bm,1,null,true);
      _loc2_._alpha = 60;
      _loc2_._xscale = mc._xscale;
      _loc2_._yscale = mc._yscale;
      _loc2_.vx = mc.vx;
      _loc2_.vy = mc.vy;
      return _loc2_;
   }
   function spawnPuff(x, y, vx, vy)
   {
      var _loc3_ = this.scene.getNextHighestDepth();
      var _loc2_ = this.scene.createEmptyMovieClip("puff" + _loc3_,_loc3_);
      _loc2_.attachBitmap(this.puff_bm,1,null,true);
      _loc2_._alpha = 0;
      _loc2_._xscale = 60 + 20 * Math.random();
      _loc2_._yscale = 60 + 20 * Math.random();
      if(vx == null)
      {
         _loc2_.vx = -8 + 16 * Math.random();
         _loc2_.vy = -4 + 8 * Math.random();
      }
      else
      {
         _loc2_.vx = vx;
         _loc2_.vy = vy;
      }
      _loc2_._x = x;
      _loc2_._y = y;
      this.fadeIn.push(_loc2_);
   }
   function makePuff(clip, d)
   {
      var _loc2_ = clip.createEmptyMovieClip("puff" + d,d);
      _loc2_.attachBitmap(this.puff_bm,1,null,true);
      _loc2_._alpha = 60;
      _loc2_._xscale = 60 + 20 * Math.random();
      _loc2_._yscale = 60 + 20 * Math.random();
      _loc2_.vx = -8 + 16 * Math.random();
      _loc2_.vy = -4 + 8 * Math.random();
      return _loc2_;
   }
   function doUpdate()
   {
      var _loc2_;
      if(this.spawn && Math.random() < 0.05)
      {
         this.spawnPuff(Math.random() * this.rightLimit,Math.random() * this.downLimit);
      }
      var _loc3_ = this.puffs.length - 1;
      var _loc4_ = _loc3_;
      while(_loc4_ >= 0)
      {
         _loc2_ = this.puffs[_loc4_];
         _loc2_._x += _loc2_.vx;
         _loc2_._y += _loc2_.vy;
         if(_loc2_._x > this.rightLimit || _loc2_._x < -20 || _loc2_._y < -20 || _loc2_._y > this.downLimit)
         {
            this.puffs[_loc4_] = this.puffs[_loc3_];
            this.puffs.length = _loc3_--;
            _loc2_.removeMovieClip();
         }
         _loc4_ = _loc4_ - 1;
      }
      _loc3_ = this.fadeOut.length - 1;
      _loc4_ = _loc3_;
      while(_loc4_ >= 0)
      {
         _loc2_ = this.fadeOut[_loc4_];
         _loc2_._x += _loc2_.vx;
         _loc2_._y += _loc2_.vy;
         _loc2_._alpha -= 2;
         if(_loc2_._alpha <= 0)
         {
            this.fadeOut[_loc4_] = this.fadeOut[_loc3_];
            this.fadeOut.length = _loc3_--;
            _loc2_.removeMovieClip();
         }
         _loc4_ = _loc4_ - 1;
      }
      _loc3_ = this.fadeIn.length - 1;
      _loc4_ = _loc3_;
      while(_loc4_ >= 0)
      {
         _loc2_ = this.fadeIn[_loc4_];
         _loc2_._x += _loc2_.vx;
         _loc2_._y += _loc2_.vy;
         _loc2_._alpha += 4;
         if(_loc2_._alpha >= 60)
         {
            this.fadeIn[_loc4_] = this.fadeIn[_loc3_];
            this.fadeIn.length = _loc3_--;
            this.puffs.push(_loc2_);
         }
         _loc4_ = _loc4_ - 1;
      }
   }
   function getPuffs()
   {
      return this.puffs;
   }
   function fadePuffs(a)
   {
      this.fadeOut = this.fadeOut.concat(a);
   }
   function setSpawn(b)
   {
      this.spawn = b;
   }
}

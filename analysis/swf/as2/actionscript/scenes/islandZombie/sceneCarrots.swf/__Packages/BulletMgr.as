class BulletMgr
{
   var bulletBm;
   var removeMovieClip;
   var scene;
   var shells;
   var splatBm;
   var cnt = 0;
   function BulletMgr(sc, pixer)
   {
      var _loc3_ = sc.attachMovie("Bullet","tmpBullet",sc.getNextHighestDepth());
      this.bulletBm = pixer.getPixmap(_loc3_,true,_loc3_._width / 2,_loc3_._height / 2);
      _loc3_.removeMovieClip();
      var _loc2_ = sc.attachMovie("BulletShell","tmpShell",sc.getNextHighestDepth());
      this.splatBm = pixer.getPixmap(_loc2_,true,_loc2_._width / 2,_loc2_._height / 2);
      _loc2_.removeMovieClip();
      this.scene = sc;
   }
   function makeBullet(bx, by)
   {
      var _loc3_ = this.scene.createEmptyMovieClip("mc" + this.cnt++,this.scene.getNextHighestDepth());
      _loc3_._x = bx;
      _loc3_._y = by;
      var _loc2_ = _loc3_.createEmptyMovieClip("sub",1);
      _loc2_.attachBitmap(this.bulletBm,1);
      _loc2_._x = (- _loc2_._width) / 2;
      _loc2_._y = (- _loc2_._height) / 2;
      return _loc3_;
   }
   function makeSplat(bullet)
   {
      var _loc5_ = bullet.getDepth();
      while(this.scene.getInstanceAtDepth(_loc5_ = _loc5_ - 1) != null)
      {
      }
      var _loc4_ = this.scene.createEmptyMovieClip("splat" + this.cnt++,_loc5_);
      _loc4_._x = bullet._x;
      _loc4_._y = bullet._y;
      _loc4_._xscale = _loc4_._yscale = bullet._xscale;
      var _loc0_;
      var _loc6_ = _loc4_.shells = [];
      var _loc2_;
      var _loc3_ = 0;
      while(_loc3_ < 3)
      {
         _loc2_ = _loc4_.attachMovie("BulletShell","bs" + _loc3_,_loc3_);
         _loc2_._x = -2 + 4 * Math.random();
         _loc2_._y = -2 + 4 * Math.random();
         _loc2_.vx = -12 + 24 * Math.random();
         _loc2_.vy = -12 + 24 * Math.random();
         _loc6_.push(_loc2_);
         _loc3_ = _loc3_ + 1;
      }
      _loc4_.onEnterFrame = this.updateSplat;
      return _loc4_;
   }
   function updateSplat()
   {
      var _loc4_ = this.shells;
      var _loc2_;
      var _loc3_ = _loc4_.length - 1;
      while(_loc3_ >= 0)
      {
         _loc2_ = _loc4_[_loc3_];
         _loc2_._x += _loc2_.vx;
         _loc2_._y += _loc2_.vy;
         _loc2_._xscale = _loc2_._yscale -= 6;
         _loc3_ = _loc3_ - 1;
      }
      if(_loc2_._xscale <= 4)
      {
         this.removeMovieClip();
      }
   }
}

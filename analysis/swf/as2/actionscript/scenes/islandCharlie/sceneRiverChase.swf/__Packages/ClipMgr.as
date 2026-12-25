class ClipMgr
{
   var char;
   var creamClips;
   var creator;
   var dispatchEvent;
   var nxtLoc;
   var panMgr;
   var riverClips;
   var scene;
   var waterY;
   var clipOrder = [5,3,7,0,2,1,4,8,1,0,2,5,7,3,2,2,6];
   var clipLocs = [291,875,1380,1739,2120,2478,3087,3846,4220,4520,4820,5420,6100,6700,7100,7500,8000];
   function ClipMgr(sc, player, panner, depther)
   {
      this.scene = sc;
      this.char = player;
      this.panMgr = panner;
      this.creator = new ClipCreator(sc,depther);
      mx.events.EventDispatcher.initialize(this);
   }
   function init(riverY)
   {
      this.waterY = riverY;
      this.riverClips = [];
      this.creamClips = [];
      this.creator.initTypes();
      this.makeClips();
   }
   function doUpdate()
   {
      if(this.nxtLoc > 0 && this.nxtLoc - this.panMgr.viewMax < 1000)
      {
         this.makeClips();
      }
      var _loc2_;
      var _loc3_ = this.riverClips.length - 1;
      while(_loc3_ >= 0)
      {
         _loc2_ = this.riverClips[_loc3_];
         _loc2_.doUpdate();
         _loc3_ = _loc3_ - 1;
      }
      if(this.riverClips.length >= 0)
      {
         _loc2_ = this.riverClips[0];
         if(_loc2_._x + _loc2_._width < - this.panMgr.panLimit - 100)
         {
            this.shiftClip(this.riverClips);
         }
      }
      _loc3_ = this.creamClips.length - 1;
      while(_loc3_ >= 0)
      {
         _loc2_ = this.creamClips[_loc3_];
         _loc2_.doUpdate();
         _loc2_.testHit(this.char);
         if(_loc2_._x + _loc2_._width < - this.panMgr.panLimit)
         {
            this.spliceClip(this.creamClips,_loc3_);
         }
         _loc3_ = _loc3_ - 1;
      }
   }
   function makeClips()
   {
      var _loc2_ = this.panMgr.viewMax + 1000;
      var _loc3_ = this.creator.makeClip(Number(this.clipOrder.shift()),Number(this.clipLocs.shift()),this.waterY);
      this.riverClips.push(_loc3_);
      while(this.clipOrder.length > 0)
      {
         this.nxtLoc = this.clipLocs[0];
         if(this.nxtLoc > _loc2_)
         {
            return undefined;
         }
         this.riverClips.push(this.creator.makeClip(this.clipOrder[0],this.nxtLoc,this.waterY));
         this.clipOrder.shift();
         this.clipLocs.shift();
      }
      this.nxtLoc = -1;
      this.dispatchEvent({target:this,type:"reachedEnd"});
   }
   function addCreams(a)
   {
      this.creamClips = this.creamClips.concat(a);
   }
   function makeEndAt(endx)
   {
      var _loc3_ = this.creator.makeEnd(endx,this.waterY);
      var _loc2_ = this.riverClips[this.riverClips.length - 1];
      var _loc5_;
      if(endx - _loc2_._x > (_loc2_._width + _loc3_._width) / 2 + 320)
      {
         _loc5_ = this.creator.fillClips(_loc2_._x + _loc2_._width / 2,_loc3_._x - _loc3_._width / 2,this.waterY);
         this.riverClips = this.riverClips.concat(_loc5_);
      }
      else
      {
         while(this.riverClips.length > 0 && _loc2_._x + _loc2_._width / 2 + 20 > endx - _loc3_._width / 2)
         {
            this.riverClips.pop();
            _loc2_.doDelete();
            _loc2_ = this.riverClips[this.riverClips.length - 1];
         }
      }
      this.riverClips.push(_loc3_);
      _loc3_.initPlats();
   }
   function makeRocksAt(x)
   {
      var _loc2_ = this.creator.makeRocks(x,this.waterY);
      this.riverClips.push(_loc2_);
   }
   function shiftClip(a)
   {
      var _loc1_ = MovieClip(a.shift());
      _loc1_.doDelete();
   }
   function spliceClip(a, i)
   {
      var _loc2_ = a[i];
      a[i] = a[a.length - 1];
      a.pop();
      _loc2_.doDelete();
   }
}

class RaceTrack extends MovieClip
{
   var endBitmap;
   var endTrack;
   var endTrackX;
   var maxTracks;
   var midBitmap;
   var midTrack;
   var numTracks;
   var startBitmap;
   var startTrack;
   var tracks;
   function RaceTrack()
   {
      super();
      this.tracks = [];
   }
   function init(max)
   {
      this.maxTracks = max;
      this.makeBitmaps();
      this.initTracks();
   }
   function makeBitmaps()
   {
      var _loc2_ = this.startTrack;
      var _loc3_ = new flash.display.BitmapData(690,_loc2_._height,true,0);
      _loc3_.draw(_loc2_);
      this.startBitmap = _loc3_;
      _loc2_ = this.midTrack;
      _loc3_ = new flash.display.BitmapData(1920,_loc2_._height,true,0);
      _loc3_.draw(_loc2_);
      this.midBitmap = _loc3_;
      _loc2_ = this.endTrack;
      _loc3_ = new flash.display.BitmapData(964,_loc2_._height,true,0);
      _loc3_.draw(_loc2_);
      this.endBitmap = _loc3_;
   }
   function initTracks()
   {
      this.endTrackX = this.endTrack._x;
      var _loc2_ = this.createTrack(0,this.startTrack._y,this.startBitmap);
      _loc2_ = this.createTrack(_loc2_,this.midTrack._y,this.midBitmap);
      this.createTrack(_loc2_,this.midTrack._y,this.midBitmap);
      this.startTrack.swapDepths(100);
      this.startTrack.removeMovieClip();
      this.midTrack.swapDepths(100);
      this.midTrack.removeMovieClip();
      this.endTrack.swapDepths(100);
      this.endTrack.removeMovieClip();
      this.numTracks = 2;
   }
   function doScroll(vel)
   {
      var _loc5_;
      if(this.endTrack != null)
      {
         this._parent.myMenu.hurdle0.text = this._x + this.endTrack._x - vel;
         if(this._x + this.endTrack._x - vel < 0)
         {
            _loc5_ = this._x + this.endTrack._x - vel;
            this.endTrack._x = - this._x;
            this._parent.char._x -= _loc5_;
            return undefined;
         }
      }
      var _loc3_;
      var _loc2_ = this.tracks.length - 1;
      while(_loc2_ >= 0)
      {
         _loc3_ = this.tracks[_loc2_];
         _loc3_._x -= vel;
         _loc2_ = _loc2_ - 1;
      }
      if(_loc3_._x <= - _loc3_._width)
      {
         this.tracks.shift();
         this.advanceTrack(_loc3_);
      }
   }
   function getEndDist()
   {
      return this.startBitmap.width + this.maxTracks * this.midBitmap.width;
   }
   function advanceTrack(t)
   {
      if(this.numTracks == this.maxTracks)
      {
         t.attachBitmap(this.endBitmap,1,"auto",false);
         this.endTrack = t;
         this._parent.nearFinish();
         this.numTracks = this.numTracks + 1;
      }
      else
      {
         if(this.numTracks > this.maxTracks)
         {
            return undefined;
         }
         this.numTracks = this.numTracks + 1;
         if(t.bitmap != this.midBitmap)
         {
            t.bitmap = this.midBitmap;
            t.attachBitmap(this.midBitmap,1,"auto",false);
         }
      }
      var _loc3_ = this.tracks[this.tracks.length - 1];
      t._x = _loc3_._x + _loc3_._width - 2;
      this.tracks.push(t);
   }
   function createTrack(x, y, bitmap)
   {
      var _loc3_ = this.getNextHighestDepth();
      var _loc2_ = this.createEmptyMovieClip("t" + _loc3_,_loc3_);
      _loc2_._x = x;
      _loc2_._y = y;
      _loc2_.bitmap = bitmap;
      _loc2_.attachBitmap(bitmap,1,"auto",false);
      this.tracks.push(_loc2_);
      return x + bitmap.width - 1;
   }
}

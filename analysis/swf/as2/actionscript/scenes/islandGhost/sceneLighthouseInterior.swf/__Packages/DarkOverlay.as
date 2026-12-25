class DarkOverlay extends MovieClip
{
   var baseRed;
   var camera;
   var displayBitmap;
   var glowMultiply;
   var halfSize;
   var lightPts;
   var mat;
   var onEnterFrame;
   var origin;
   var redScreen;
   static var RED_CHANNEL = 1;
   static var ALPHA_CHANNEL = 8;
   function DarkOverlay()
   {
      super();
      this.mat = new flash.geom.Matrix();
      this.origin = new flash.geom.Point(0,0);
      this.lightPts = [];
   }
   function init(cam, darkness)
   {
      this.camera = cam;
      this._x = - cam._x - 50;
      this._y = - cam._y - 20;
      var _loc2_ = this.attachMovie("GlowMultiply","glowMultiply",100);
      this.glowMultiply = new flash.display.BitmapData(_loc2_._width,_loc2_._height,false,0);
      this.glowMultiply.draw(_loc2_);
      _loc2_.removeMovieClip();
      this.halfSize = this.glowMultiply.width / 2;
      this.baseRed = darkness >> 8;
      this.redScreen = new flash.display.BitmapData(740,500,false,this.baseRed);
      this.displayBitmap = new flash.display.BitmapData(800,600,true,16777215);
      this.displayBitmap.fillRect(this.displayBitmap.rectangle,darkness);
      this.attachBitmap(this.displayBitmap,1,null,true);
      this.onEnterFrame = this.drawLights;
   }
   function drawLights()
   {
      var _loc2_;
      var _loc5_;
      var _loc4_;
      this._x = - this.camera._x - 50;
      this._y = - this.camera._y - 20;
      this.redScreen.fillRect(this.redScreen.rectangle,this.baseRed);
      var _loc3_ = this.lightPts.length - 1;
      while(_loc3_ >= 0)
      {
         _loc2_ = this.lightPts[_loc3_];
         if(_loc2_.scale != null)
         {
            this.mat.a = this.mat.d = _loc2_.scale;
            this.mat.tx = _loc2_.x - this._x - _loc2_.scale * this.halfSize;
            this.mat.ty = _loc2_.y - this._y - _loc2_.scale * this.halfSize;
            this.redScreen.draw(this.glowMultiply,this.mat,null,"multiply");
            this.mat.a = this.mat.d = 1;
         }
         else
         {
            this.mat.tx = _loc2_.x - this._x - this.halfSize;
            this.mat.ty = _loc2_.y - this._y - this.halfSize;
            this.redScreen.draw(this.glowMultiply,this.mat,null,"multiply");
         }
         _loc3_ = _loc3_ - 1;
      }
      this.displayBitmap.copyChannel(this.redScreen,this.redScreen.rectangle,this.origin,RED_CHANNEL,ALPHA_CHANNEL);
   }
   function pushLight(p, scale)
   {
      if(scale != null)
      {
         p.scale = scale;
      }
      this.lightPts.push(p);
   }
   function popLight()
   {
      this.lightPts.pop();
   }
   function removeLight(p)
   {
      var _loc2_ = 0;
      while(_loc2_ < this.lightPts.length)
      {
         if(this.lightPts[_loc2_] == p)
         {
            this.lightPts.splice(_loc2_,1);
            return undefined;
         }
         _loc2_ = _loc2_ + 1;
      }
   }
   function doStop()
   {
      delete this.onEnterFrame;
   }
   function doStart()
   {
      this.onEnterFrame = this.drawLights;
   }
}

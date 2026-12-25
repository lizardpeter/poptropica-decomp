class SrcScreen extends MovieClip
{
   var onEnterFrame;
   var srcBitmap;
   var srcClip;
   var srcMatrix;
   var srcRect;
   function SrcScreen()
   {
      super();
      this._visible = false;
   }
   function init(bounds)
   {
      this.srcBitmap = new flash.display.BitmapData(bounds.width,bounds.height,false,0);
      this.attachBitmap(this.srcBitmap,1);
   }
   function doUpdate()
   {
      this.srcMatrix.a = this.srcBitmap.width / this.srcRect.width;
      this.srcMatrix.d = this.srcBitmap.height / this.srcRect.height;
      this.srcMatrix.tx = (- this.srcRect.x) * this.srcMatrix.a;
      this.srcMatrix.ty = (- this.srcRect.y) * this.srcMatrix.d;
      this.srcBitmap.draw(this.srcClip,this.srcMatrix);
   }
   function doStart(src, r, autoUpdate)
   {
      this.srcClip = src;
      this.srcRect = r;
      this.srcMatrix = new flash.geom.Matrix(1,0,0,1,- r.x,- r.y);
      this.srcMatrix.a = this.srcBitmap.width / r.width;
      this.srcMatrix.d = this.srcBitmap.height / r.height;
      this.srcBitmap.draw(this.srcClip,this.srcMatrix);
      this._visible = true;
      if(autoUpdate == true)
      {
         this.onEnterFrame = this.doUpdate;
      }
   }
   function getRect()
   {
      return this.srcRect;
   }
   function setSource(s)
   {
      this.srcClip = s;
   }
   function getSource()
   {
      return this.srcClip;
   }
}

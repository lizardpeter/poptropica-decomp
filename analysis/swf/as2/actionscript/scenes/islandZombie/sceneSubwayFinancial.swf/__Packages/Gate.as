class Gate extends MovieClip
{
   var door;
   var dyWall;
   var onEnterFrame;
   var vector;
   var wall;
   var ymax;
   var ymin;
   var gateOpen = false;
   function Gate()
   {
      super();
      _root.convertToBitmap(this.vector);
      _root.convertToBitmap(this.door);
      this.ymax = this.door._y;
      this.ymin = this.door._y - this.door._height;
   }
   function init(w, startOpen)
   {
      this.wall = w;
      this.dyWall = this.wall._y - this.door._y;
      this.setOpen(startOpen);
   }
   function isOpen()
   {
      return this.gateOpen;
   }
   function openGate()
   {
      this.onEnterFrame = this.doOpen;
   }
   function closeGate()
   {
      this.onEnterFrame = this.doClose;
   }
   function doOpen()
   {
      var _loc2_ = (this.ymin - this.door._y) / 6;
      if(Math.abs(_loc2_) <= 2)
      {
         delete this.onEnterFrame;
         this.door._y = this.ymin;
      }
      else
      {
         this.door._y += _loc2_;
      }
      this.wall._y = this.door._y + this.dyWall;
   }
   function doClose()
   {
      var _loc2_ = (this.ymax - this.door._y) / 6;
      if(Math.abs(_loc2_) <= 2)
      {
         delete this.onEnterFrame;
         this.door._y = this.ymax;
      }
      else
      {
         this.door._y += _loc2_;
      }
      this.wall._y = this.door._y + this.dyWall;
   }
   function setOpen(b)
   {
      this.gateOpen = b;
      if(b == true)
      {
         this.door._y = this.ymin;
      }
      else
      {
         this.door._y = this.ymax;
      }
      this.wall._y = this.door._y + this.dyWall;
   }
}

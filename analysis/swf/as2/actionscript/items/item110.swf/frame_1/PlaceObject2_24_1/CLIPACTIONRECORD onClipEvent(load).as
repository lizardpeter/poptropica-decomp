onClipEvent(load){
   function bitmapCard()
   {
      _root.trc("bitmapCard\n");
      var _loc3_ = new flash.geom.Matrix();
      var _loc4_ = new flash.display.BitmapData(280,400,false,16777215);
      _loc3_.translate(140,200);
      _loc4_.draw(this.backVector,_loc3_);
      this.back.attachBitmap(_loc4_,this.getNextHighestDepth());
      this.back._x -= 140;
      this.back._y -= 200;
      this.backVector._visible = false;
   }
}

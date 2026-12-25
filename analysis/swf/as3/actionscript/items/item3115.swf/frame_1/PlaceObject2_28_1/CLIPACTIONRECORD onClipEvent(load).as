onClipEvent(load){
   function bitmapCard()
   {
      var _loc2_ = new flash.geom.Matrix();
      var _loc3_ = new flash.display.BitmapData(280,400,false,16777215);
      _loc2_.translate(140,200);
      _loc3_.draw(this.backVector,_loc2_);
      this.back.attachBitmap(_loc3_,this.getNextHighestDepth());
      this.back._x -= 140;
      this.back._y -= 200;
      this.backVector._visible = false;
   }
   if(this.outfit && _parent._parent._parent.deckDropDown)
   {
      this.recolorBitmapChar = function()
      {
         var bitmapVisible = this.outfitBitmap._visible;
         var outfitVisible = this.outfit._visible;
         this.outfitBitmap._visible = false;
         this.outfit._visible = true;
         this.onEnterFrame = function()
         {
            bitmapChar();
            this.outfit._visible = outfitVisible;
            this.outfitBitmap._visible = bitmapVisible;
            delete onEnterFrame;
         };
      };
      this.bitmapChar = function()
      {
         var _loc2_ = new flash.geom.Matrix();
         var _loc3_ = new flash.display.BitmapData(280,400,true,16777215);
         _loc2_.translate(140,200);
         _loc3_.draw(this.outfit,_loc2_);
         this.outfitBitmap.removeMovieClip();
         this.createEmptyMovieClip("outfitBitmap",5000);
         this.outfitBitmap._x = this.outfit._x;
         this.outfitBitmap._y = this.outfit._y;
         this.outfitBitmap.attachBitmap(_loc3_,5001);
         this.outfitBitmap._x -= 140;
         this.outfitBitmap._y -= 200;
         this.outfit._visible = false;
         false;
         false;
      };
      this.count = 0;
      this.onEnterFrame = function()
      {
         if(outfit.model.loadingFinished)
         {
            this.count++;
            if(this.count > 1)
            {
               bitmapChar();
               delete this.onEnterFrame;
            }
         }
      };
   }
}

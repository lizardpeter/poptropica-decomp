onClipEvent(enterFrame){
   this._x = 410 - _root.camera._x;
   if(this._x > 770)
   {
      this._x = 770;
   }
}

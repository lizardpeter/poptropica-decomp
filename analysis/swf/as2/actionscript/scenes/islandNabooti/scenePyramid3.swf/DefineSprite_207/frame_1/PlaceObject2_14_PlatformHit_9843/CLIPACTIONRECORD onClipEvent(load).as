onClipEvent(load){
   correctNum = 2;
   spacing = this._width / 4;
   leftLimit = this._x - (2 - (correctNum - 1)) * spacing;
   rightLimit = leftLimit + spacing;
}

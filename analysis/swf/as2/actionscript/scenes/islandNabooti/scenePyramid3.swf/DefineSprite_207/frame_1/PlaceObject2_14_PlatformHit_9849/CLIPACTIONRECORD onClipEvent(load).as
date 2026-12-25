onClipEvent(load){
   correctNum = 3;
   spacing = this._width / 4;
   leftLimit = this._x - (2 - (correctNum - 1)) * spacing;
   rightLimit = leftLimit + spacing;
}

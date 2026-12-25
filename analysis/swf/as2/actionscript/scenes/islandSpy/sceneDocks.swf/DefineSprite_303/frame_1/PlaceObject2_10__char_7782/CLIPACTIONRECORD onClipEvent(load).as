onClipEvent(load){
   id = "hit";
   funcName = "enemyHit";
   comicSound = "whack";
   hitSpin = -4;
   hitVSpeed = -15;
   hitSpeed = 15;
   targetLeft = this._x - 400;
   targetRight = this._x + 400;
   wait = 0;
   leftLimit = 1060;
   rightLimit = 2570;
   startY = this._y;
   isMasked = true;
   pauseWait = 0;
}

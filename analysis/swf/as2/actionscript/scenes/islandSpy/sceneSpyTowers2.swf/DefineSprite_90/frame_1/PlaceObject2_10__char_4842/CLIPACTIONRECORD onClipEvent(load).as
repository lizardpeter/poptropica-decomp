onClipEvent(load){
   id = "hit";
   funcName = "enemyHit";
   comicSound = "pow";
   hitSpin = -4;
   hitVSpeed = -15;
   hitSpeed = 15;
   targetLeft = this._x - 400;
   targetRight = this._x + 400;
   wait = 0;
   leftLimit = 2600;
   rightLimit = 3470;
   startY = this._y;
   isMasked = true;
   pauseWait = 0;
}

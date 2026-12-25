onClipEvent(load){
   id = "hit";
   funcName = "enemyHit";
   comicSound = "pow";
   hitSpin = -4;
   hitVSpeed = -15;
   hitSpeed = 15;
   targetLeft = this._x - 50;
   targetRight = this._x + 350;
   wait = 0;
   leftLimit = 1100;
   rightLimit = 1760;
   startY = this._y;
   isMasked = true;
   pauseWait = 0;
}

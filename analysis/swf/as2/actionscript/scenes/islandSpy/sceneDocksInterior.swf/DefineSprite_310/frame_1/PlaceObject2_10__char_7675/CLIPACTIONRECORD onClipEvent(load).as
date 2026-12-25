onClipEvent(load){
   id = "hit";
   funcName = "enemyHit";
   comicSound = "chomp";
   hitSpin = -4;
   hitVSpeed = -10;
   hitSpeed = 15;
   targetLeft = this._x - 600;
   targetRight = this._x + 600;
   wait = 0;
   leftLimit = 640;
   rightLimit = 2360;
   startY = this._y;
   isMasked = true;
   pauseWait = 0;
}

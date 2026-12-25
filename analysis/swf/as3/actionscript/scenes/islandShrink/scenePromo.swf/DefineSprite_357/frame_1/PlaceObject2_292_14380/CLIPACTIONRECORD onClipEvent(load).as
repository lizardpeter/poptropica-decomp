onClipEvent(load){
   this.points = [new flash.geom.Point(this._x,this._y),new flash.geom.Point(4800,this._y)];
   this.velocity = 5;
   this.friction = 1.5;
}

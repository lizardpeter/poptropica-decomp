function explode()
{
   i = 1;
   while(i <= 5)
   {
      piece = Piece.duplicateMovieClip("piece" + i,i);
      piece._alpha = 100;
      piece._xscale = piece._yscale = Math.random() * 50 + 50;
      piece._rotation = Math.random() * 360;
      piece.velX = Math.random() * 20 - 10;
      piece.velY = Math.random() * 20 - 10;
      piece.onEnterFrame = function()
      {
         this._x += this.velX;
         this._y += this.velY;
         this._xscale = this._yscale -= 10;
         if(this._xscale <= 0)
         {
            this.removeMovieClip();
         }
      };
      i++;
   }
}
id = "hit";
funcName = "enemyHit";
hitSpin = -12;
hitVSpeed = -10;
hitSpeed = 10;
comicSound = "crunch";
velX = 0;
velY = 0;
gravity = 1.5;
isObject = true;
var coordinates = new Object();
turn = 0;
wait = 0;
this._x = Math.random() * (_parent.stageWidth - 400) + 200;
this._y = -50;
onEnterFrame = function()
{
   if(velY < 30)
   {
      velY += gravity;
   }
   this._x += velX;
   this._y += velY;
   this.shape._rotation += turn;
   wait++;
   var _loc3_;
   if(wait > 10)
   {
      for(var _loc4_ in this._parent)
      {
         _loc3_ = this._parent[_loc4_];
         if(_loc3_.id == "hit" && _loc3_.funcName == "platformHit" && velY > 0)
         {
            if(_loc3_.hitTest(this.coordinates.x,this.coordinates.y,true))
            {
               velY *= -0.5;
               velX += _loc3_._rotation / 2;
               turn = velX;
               wait = 0;
               explode();
            }
         }
      }
   }
   if(this._y > _parent.downLimit + 200)
   {
      velX = 0;
      velY = 0;
      turn = 0;
      if(_parent.char._y > 650)
      {
         this._x = _parent.char._x;
         this._y = -50;
      }
   }
};

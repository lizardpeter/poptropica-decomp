function init()
{
   onEnterFrame = moveDown;
}
function moveDown()
{
   _y += 5;
   platform._x = this._x - xSpace;
   platform._y = this._y - ySpace;
   if(_y >= botY)
   {
      _y = botY;
      onEnterFrame = rotateDown;
      hidePlatform();
   }
}
function rotateDown()
{
   _rotation -= 10;
   if(_rotation <= -180)
   {
      _rotation = -180;
      onEnterFrame = moveUp;
      platform.id = "hit";
   }
}
function moveUp()
{
   _y -= 5;
   platform._x = this._x + xSpace;
   platform._y = this._y - ySpace;
   if(_y <= topY)
   {
      _y = topY;
      onEnterFrame = rotateUp;
      hidePlatform();
   }
}
function rotateUp()
{
   _rotation -= 10;
   if(_rotation <= 0)
   {
      _rotation = 0;
      onEnterFrame = moveDown;
      platform.id = "hit";
   }
}
function hidePlatform()
{
   platform.id = null;
   if(_parent.char.currentHit == platform)
   {
      _parent.char.currentHit = null;
      _parent.char.ground = _parent.baseGround;
   }
}
topY = _y;
xSpace = 123;
ySpace = 30;

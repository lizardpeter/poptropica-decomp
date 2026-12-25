function clickMerlin()
{
   if(!landed && !landing && !holdPosition)
   {
      _root.createEmptyMovieClip("merClick", _root.popupDepth + 10);
      _root.merClick.beginFill(0, 0);
      _root.merClick.moveTo(0, 0);
      _root.merClick.lineTo(stageWidth, 0);
      _root.merClick.lineTo(stageWidth, stageHeight);
      _root.merClick.lineTo(0, stageHeight);
      _root.pointer.gotoAndStop("target");
      _root.merClick.onRelease = function()
      {
         following = false;
         tX = _parent._xmouse;
         tY = _parent._ymouse;
         this.removeMovieClip();
      };
   }
}
function land(posX, posY) /*: 3 2 1 */
{
   following = false;
   landing = true;
   landed = false;
   tX = posX;
   tY = posY;
}
function follow()
{
   landing = false;
   landed = false;
   following = true;
}
var stageWidth = com.poptropica.models.PopModelConst.__get__gameplayWidth();
var stageHeight = com.poptropica.models.PopModelConst.__get__gameplayHeight();
var savedEOF;
speed = 0.8;
t = 0;
char = _root.camera.scene.char;
velX = 0;
velY = 0;
accelX = 0;
accelY = 0;
damp = 0.8;
tX = this._x;
tY = this._y;
leftBound = 1440;
rightBound = 2400;
onEnterFrame = function()
{
   if(landed)
   {
      wing1._rotation += (70 - wing1._rotation) / 4;
      wing1.tip._rotation += (30 - wing1.tip._rotation) / 4;
      wing2._rotation = -wing1._rotation;
      wing2.tip._rotation = -wing1.tip._rotation;
   }
   else
   {
      t += speed;
      wing1._rotation = 70 * Math.sin(t) - 10;
      wing1.tip._rotation = 60 * Math.sin(t - 1.5);
      wing2._rotation = -wing1._rotation;
      wing2.tip._rotation = -wing1.tip._rotation;
   }
   if(following)
   {
      if(_parent.merlinAttacking)
      {
         tX = char._x - 100 * Math.abs(char._xscale) / char._xscale;
         tY = char._y;
      }
      else
      {
         tX = char._x + 100 * Math.abs(char._xscale) / char._xscale;
         tY = char._y - 150;
      }
   }
   if(tX > rightBound)
   {
      tX = rightBound;
   }
   delX = tX - this._x;
   delY = tY - this._y;
   accelX = delX / 60;
   accelY = delY / 60;
   velX += accelX;
   velY += accelY;
   velX *= damp;
   velY *= damp;
   this._x += velX;
   this._y += velY;
   if(char._x - this._x <= 0)
   {
      this._xscale = 100;
   }
   else
   {
      this._xscale = -100;
   }
   speed = Math.sqrt(velX * velX + velY * velY) / 60 + 0.2;
   this._y += -1 * Math.sin(t);
   if(!following)
   {
      if(velX <= 0)
      {
         this._xscale = 100;
      }
      else
      {
         this._xscale = -100;
      }
      if(Math.abs(delX) < 4 && Math.abs(delY) < 4)
      {
         if(landing)
         {
            landed = true;
         }
         else if(!holdPosition)
         {
            following = true;
         }
      }
   }
   this._rotation = velX * 2;
   head._rotation = (0 - 100 / this._xscale) * this._rotation;
};
savedEOF = this.onEnterFrame;
delete this.onEnterFrame;

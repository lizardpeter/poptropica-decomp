function setPosition(clip)
{
   clip.t = curAngle + clip.tOffset;
   clip._y = baseY + r * Math.sin(clip.t);
   clip._yscale = 100 * Math.cos(clip.t);
   clip.tint._alpha = 100 - clip._yscale;
   if(clip._yscale <= 0 || clip.t > 2 || clip.t < -2)
   {
      clip._visible = false;
   }
   else
   {
      clip._visible = true;
   }
}
stop();
_root.trackCampaign("BigNate","OpenedComic",_root.comicTitle);
fldTitle.text = _root.comicTitle;
comicFolder = _root.comicFolder;
numComics = _root.numComics;
tStep = 0.95;
r = 190;
baseY = stageHeight / 2 + 10;
curAngle = 0;
targetAngle = 0;
speed = 0;
accel = 0;
damp = 0.8;
minAngle = 0;
maxAngle = (numComics - 1) * tStep;
i = 1;
while(i <= numComics)
{
   item = attachMovie("Item","item" + i,100 - i);
   item.tOffset = (i - 1) * tStep;
   item._x = stageWidth / 2;
   if(i == 0 || i == numComics + 1)
   {
      item.filler = true;
   }
   else
   {
      item.imageURL = "images/" + comicFolder + "/" + i + ".gif";
   }
   setPosition(item);
   item.onEnterFrame = function()
   {
      setPosition(this);
   };
   if(i != 0 && i != numComics + 1)
   {
      item.onRollOver = function()
      {
         targetClip = this;
      };
   }
   i++;
}
targetClip = item1;
onEnterFrame = function()
{
   if(Math.abs(baseY - _ymouse) > 100)
   {
      if(_ymouse < baseY)
      {
         targetAngle = curAngle + 0.5;
      }
      else
      {
         targetAngle = curAngle - 0.5;
      }
      if(targetAngle > minAngle)
      {
         targetAngle = minAngle;
      }
      else if(targetAngle < - maxAngle)
      {
         targetAngle = - maxAngle;
      }
   }
   else
   {
      targetAngle = - targetClip.tOffset;
   }
   accel = (targetAngle - curAngle) / 20;
   speed += accel;
   speed *= damp;
   curAngle += speed;
};

function init()
{
   instructions.bubble.onEnterFrame = instructions.shrink;
   onEnterFrame = swapTiles;
   i = 1;
   while(i <= 8)
   {
      tile = this["t" + i];
      tile.play();
      i++;
   }
}
function swapTiles()
{
   wait++;
   if(wait > 10)
   {
      wait = 0;
      tileNum = Math.ceil(Math.random() * 8);
      tile1 = this["t" + tileNum];
      tileNum = Math.ceil(Math.random() * 8);
      tile2 = this["t" + tileNum];
      posHold = tile1.pos;
      tile1.pos = tile2.pos;
      tile2.pos = posHold;
      curDepth++;
      tile1.swapDepths(curDepth);
      curDepth++;
      tile2.swapDepths(curDepth);
      swaps++;
      if(swaps > 24)
      {
         delete onEnterFrame;
         instructions.bubble.fldBubble.text = "Now show me where the tile is.";
         instructions.bubble.onEnterFrame = instructions.grow;
         i = 1;
         while(i <= 8)
         {
            tile = this["t" + i];
            tile.onPress = function()
            {
               this.play();
               if(this.id == targetNum)
               {
                  win = true;
               }
               else
               {
                  win = false;
               }
               j = 1;
               while(j <= 8)
               {
                  delete this._parent["t" + j].onPress;
                  j++;
               }
            };
            i++;
         }
      }
   }
}
stop();
factor = 8;
wait = 0;
curDepth = 0;
swaps = 0;
damp = 0.7;
win = false;
targetNum = Math.ceil(Math.random() * 8);
instructions.tile.flip.figure.gotoAndStop(targetNum);
i = 1;
while(i <= 8)
{
   tile = this["t" + i];
   tile.flip.figure.gotoAndStop(i);
   tile.pos = this["p" + i];
   tile.velX = 0;
   tile.velY = 0;
   tile.id = i;
   tile.onEnterFrame = function()
   {
      this.delX = this.pos._x - this._x;
      this.delY = this.pos._y - this._y;
      this.accelX = this.delX / 10;
      this.accelY = this.delY / 10;
      this.velX += this.accelX;
      this.velY += this.accelY;
      this.velX *= damp;
      this.velY *= damp;
      this._x += this.velX;
      this._y += this.velY;
   };
   i++;
}
onEnterFrame = function()
{
   wait++;
   if(wait > 155)
   {
      wait = 0;
      init();
   }
};

function makeNewBlossom()
{
   var _loc3_;
   var _loc2_;
   if(Math.random() < 0.03)
   {
      _loc3_ = Math.floor(randRange(0,arrayX.length - 1));
      this.attachMovie("Blossom","b" + bNum,this.getNextHighestDepth());
      _loc2_ = this["b" + bNum];
      _loc2_._x = arrayX[_loc3_];
      _loc2_._y = arrayY[_loc3_];
      _loc2_.xPos = arrayX[_loc3_];
      _loc2_.rot = randRange(-2,2);
      _loc2_.vy = 4;
      _loc2_.ang = 0;
      _loc2_.inc = randRange(-1,1);
      _loc2_.onEnterFrame = moveBlossom;
      bNum++;
   }
}
function moveBlossom()
{
   if(this._y < 2200)
   {
      this._x = this.xPos + Math.sin(this.ang) * 300;
      this.ang += this.inc * 0.02;
      this._y += this.vy;
      this._rotation += this.rot;
   }
   else
   {
      this.removeMovieClip();
      delete this.onEnterFrame;
   }
}
function randRange(min, max)
{
   var _loc1_ = Math.floor(Math.random() * (max - min + 1)) + min;
   return _loc1_;
}
var bNum = 1;
var arrayX = new Array(271,350,385,500,590,625,885,1070,1140,1280,1185,1235,1340);
var arrayY = new Array(1527,1550,1490,1340,1290,1370,1400,1330,1400,1390,1510,1540,1525);
this.onEnterFrame = makeNewBlossom;

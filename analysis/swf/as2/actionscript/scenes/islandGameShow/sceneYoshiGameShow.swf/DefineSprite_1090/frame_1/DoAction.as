function runBlossoms()
{
   this.onEnterFrame = makeNewBlossom;
}
function makeNewBlossom()
{
   var _loc3_;
   if(bNum % 2 == 0)
   {
      this.attachMovie("blossom","b" + bNum,this.getNextHighestDepth());
      _loc3_ = this["b" + bNum];
      _loc3_._x = randRange(-300,300);
      _loc3_._y = randRange(0,10);
      _loc3_._rotation = randRange(0,360);
      _loc3_.rot = randRange(-3,3);
      _loc3_.vx = randRange(-4,4);
      _loc3_.vy = randRange(6,10);
      _loc3_.onEnterFrame = moveBlossom;
   }
   bNum++;
   if(bNum > 200)
   {
      bNum = 0;
      delete this.onEnterFrame;
      _root.takeClick._visible = false;
      _root.camera.scene.panChar = _root.camera.scene.char;
   }
}
function moveBlossom()
{
   if(this._y < 600)
   {
      this._x += this.vx;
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

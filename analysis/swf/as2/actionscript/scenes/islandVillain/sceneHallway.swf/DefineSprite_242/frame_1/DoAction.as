function runShower()
{
   this.onEnterFrame = makeNewDrop;
}
function makeNewDrop()
{
   var _loc4_ = 0;
   var _loc3_;
   while(_loc4_ < 10)
   {
      this.attachMovie("drop","d" + dNum,this.getNextHighestDepth());
      _loc3_ = this["d" + dNum];
      _loc3_._x = randRange(-45,45);
      _loc3_._y = randRange(-5,5);
      dNum++;
      if(dNum == 300)
      {
         _root.camera.scene.char.action("tremble");
      }
      _loc4_ = _loc4_ + 1;
   }
   if(dNum > 900)
   {
      dNum = 0;
      _root.camera.scene.waitForPhase4();
      delete this.onEnterFrame;
   }
}
function randRange(min, max)
{
   var _loc1_ = Math.floor(Math.random() * (max - min + 1)) + min;
   return _loc1_;
}
var dNum = 1;

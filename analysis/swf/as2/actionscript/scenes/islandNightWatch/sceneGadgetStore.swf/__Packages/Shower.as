class Shower extends MovieClip
{
   var hit;
   var onEnterFrame;
   var dropCounter = 0;
   var showering = false;
   function Shower()
   {
      super();
      this.hit.onPress = Delegate.create(this,this.hitOnPress);
      this.hit.onRollOver = Delegate.create(this,this.hitOnRollOver);
   }
   function hitOnRollOver()
   {
      _root.useArrow();
   }
   function hitOnPress()
   {
      _root.manualSay(_root.camera.scene.char,"I guess you\'d always\nbe clean!");
      if(!this.showering)
      {
         this.showering = true;
         this.startShower();
      }
   }
   function startShower(clip)
   {
      this.onEnterFrame = Delegate.create(this,this.makeDrops);
   }
   function makeDrops()
   {
      var _loc3_;
      var _loc2_;
      if(this.dropCounter < 100)
      {
         _loc3_ = 0;
         while(_loc3_ < 3)
         {
            _loc2_ = this.attachMovie("drop","drop" + this.dropCounter,this.getNextHighestDepth());
            if(_loc3_ == 0)
            {
               _loc2_._x = 88;
               _loc2_._y = 234;
            }
            else if(_loc3_ == 1)
            {
               _loc2_._x = 101;
               _loc2_._y = 235;
            }
            else if(_loc3_ == 2)
            {
               _loc2_._x = 112;
               _loc2_._y = 229;
            }
            _loc2_.init(this.randRange(-1,4),this.randRange(10,15));
            this.dropCounter++;
            _loc3_ = _loc3_ + 1;
         }
      }
      else
      {
         this.dropCounter = 0;
         this.showering = false;
         delete this.onEnterFrame;
      }
   }
   function randRange(min, max)
   {
      var _loc1_ = Math.floor(Math.random() * (max - min + 1)) + min;
      return _loc1_;
   }
}

class ACMeter extends MovieClip
{
   var hit;
   var onEnterFrame;
   var torched = false;
   var sparkCounter = 0;
   function ACMeter()
   {
      super();
      this.hit.onPress = Delegate.create(this,this.hitOnPress);
      this.hit.onRollOver = Delegate.create(this,this.hitOnRollOver);
   }
   function hitOnRollOver()
   {
      if(!this.torched)
      {
         _root.useArrow();
      }
   }
   function hitOnPress()
   {
      if(!this.torched)
      {
         if(Math.abs(this._x - _root.camera.scene.char._x) < 100)
         {
            if(_root.camera.scene.char.avatar.itemFrame == "nw_blowtorch")
            {
               _root.camera.scene.gScene.hitBlock(this);
               _root.camera.scene.char.action("saluteend");
               this.torched = true;
               this.gotoAndPlay("torch");
            }
            else
            {
               _root.manualSay(_root.camera.scene.char,"I wonder if I could\ntorch this?");
            }
         }
         else
         {
            _root.manualSay(_root.camera.scene.char,"I can\'t reach it from here.");
         }
      }
   }
   function torch(clip)
   {
      this.onEnterFrame = Delegate.create(this,this.makeSparks);
   }
   function stopTorch(clip)
   {
      if(this._name == "acB")
      {
         _root.camera.scene.gScene.turnOffSystemB();
      }
      else
      {
         _root.camera.scene.gScene.turnOffSystemA();
      }
      delete this.onEnterFrame;
   }
   function makeSparks()
   {
      var _loc3_ = 0;
      var _loc2_;
      var _loc4_;
      while(_loc3_ < 2)
      {
         _loc2_ = this.attachMovie("spark","spark" + this.sparkCounter,this.getNextHighestDepth());
         _loc2_._x += this.randRange(-5,5);
         _loc2_._y += this.randRange(-30,30);
         _loc4_ = this._rotation;
         _loc2_.init(this.randRange(-3,3),Math.random() + 0.5,_loc4_);
         this.sparkCounter++;
         _loc3_ = _loc3_ + 1;
      }
   }
   function randRange(min, max)
   {
      var _loc1_ = Math.floor(Math.random() * (max - min + 1)) + min;
      return _loc1_;
   }
}

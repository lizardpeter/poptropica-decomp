class Grate extends MovieClip
{
   var onEnterFrame;
   var platform;
   var wall;
   var grateClosed = false;
   var grateTorched = false;
   var sparkCounter = 0;
   function Grate()
   {
      super();
   }
   function init(w, p)
   {
      this.wall = w;
      if(p != null)
      {
         this.platform = p;
         this.platform.id = "nohit";
      }
      this.wall.id = "nohit";
   }
   function onRollOver()
   {
      if(this.grateClosed && !this.grateTorched)
      {
         _root.useArrow();
      }
   }
   function closeGrate()
   {
      if(!this.grateClosed)
      {
         this.gotoAndPlay("close");
         this.grateClosed = true;
         this.wall.id = "hit";
         if(this.platform != undefined)
         {
            this.platform.id = "hit";
         }
      }
   }
   function onPress()
   {
      if(this.grateClosed && !this.grateTorched)
      {
         if(Math.abs(this._x - _root.camera.scene.char._x) < 100)
         {
            if(_root.camera.scene.char.avatar.itemFrame == "nw_blowtorch")
            {
               _root.camera.scene.gScene.hitBlock(this);
               _root.camera.scene.char.action("saluteend");
               this.grateTorched = true;
               this.gotoAndPlay("torch");
            }
            else
            {
               _root.manualSay(_root.camera.scene.char,"I need to find a way\nthrough this.");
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
      delete this.onEnterFrame;
      this.wall.id = "nohit";
      if(this.platform != undefined)
      {
         this.platform.id = "nohit";
      }
      if(_root.camera.scene.char.currentHit == this.platform)
      {
         _root.camera.scene.char.platformOff();
      }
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

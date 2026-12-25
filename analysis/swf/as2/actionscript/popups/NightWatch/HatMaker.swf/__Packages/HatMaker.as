class HatMaker
{
   var _activeAttribute;
   var _asset;
   var _btnNames;
   var _choiceNumMax;
   var _choices;
   var _making;
   var _rotation;
   var _x;
   var _y;
   var avatarPart;
   var colorwayString;
   var deltaRot;
   var deltaX;
   var deltaY;
   var logoString;
   var styleString;
   var _iconNames = ["Thread","Bell","Needle","Clock"];
   function HatMaker(pTarget)
   {
      super(pTarget);
      mx.events.EventDispatcher.initialize(this._asset);
      this._asset = pTarget;
      this._asset.onEnterFrame = com.poptropica.util.EventDelegate.create(this,this.checkLoaded);
   }
   function dispatchEvent()
   {
   }
   function addEventListener()
   {
   }
   function removeEventListener()
   {
   }
   function checkLoaded()
   {
      if(this._asset._framesloaded >= this._asset._totalframes)
      {
         delete this._asset.onEnterFrame;
         this._asset.play();
         this._asset.onEnterFrame = com.poptropica.util.EventDelegate.create(this,this.update);
      }
   }
   function setBtnInteractions(mc)
   {
      mc.onRollOver = com.poptropica.util.EventDelegate.create(this,this.onBtnRollOver,mc);
      mc.onRollOut = mc.onReleaseOutside = com.poptropica.util.EventDelegate.create(this,this.onBtnRollOut,mc);
      mc.onPress = com.poptropica.util.EventDelegate.create(this,this.onBtnPress,mc);
   }
   function clearBtnInteractions(mc)
   {
      delete mc.onRollOver;
      delete mc.onRollOut;
      delete mc.onPress;
   }
   function init()
   {
      _root.useArrow();
      this._btnNames = ["Up","Right","Down","Left"];
      var _loc3_ = 0;
      var _loc4_;
      while(_loc3_ < 4)
      {
         _loc4_ = this._asset.controller["btn" + this._btnNames[_loc3_]];
         _loc4_.onRelease = com.poptropica.util.EventDelegate.create(this,this.onDirBtnRelease,this._btnNames[_loc3_]);
         this.setBtnInteractions(_loc4_);
         _loc3_ = _loc3_ + 1;
      }
      _loc3_ = 0;
      var _loc5_;
      while(_loc3_ < 4)
      {
         _loc5_ = this._asset["icon" + this._iconNames[_loc3_]];
         _loc5_._visible = false;
         _loc3_ = _loc3_ + 1;
      }
      this._asset.btnStart.onRelease = com.poptropica.util.EventDelegate.create(this,this.onBtnStartPress);
      this._asset.btnClose.onRelease = com.poptropica.util.EventDelegate.create(this,this.onCloseBtnPress);
      this._asset.btnCancel._visible = false;
      this._choices = [0,0,0];
      this._choiceNumMax = [2,1,1];
      this.setActiveAttribute(0);
      this._making = false;
   }
   function draw()
   {
      var _loc2_ = 0;
      var _loc3_;
      while(_loc2_ < 3)
      {
         _loc3_ = this._asset["attribute" + _loc2_];
         _loc3_.gotoAndStop(this._choices[_loc2_] + 1);
         _loc2_ = _loc2_ + 1;
      }
   }
   function setActiveAttribute(n)
   {
      this._activeAttribute = n;
      var _loc2_ = 0;
      var _loc3_;
      while(_loc2_ < 3)
      {
         _loc3_ = this._asset["choice" + _loc2_ + "Title"];
         if(_loc2_ == this._activeAttribute)
         {
            _loc3_._visible = true;
         }
         else
         {
            _loc3_._visible = false;
         }
         _loc2_ = _loc2_ + 1;
      }
   }
   function onBtnRollOver(mc)
   {
      this._asset.controller.hint._visible = false;
      mc.gotoAndStop(2);
   }
   function onBtnRollOut(mc)
   {
      mc.gotoAndStop(1);
   }
   function onBtnPress(mc)
   {
      mc.gotoAndStop(3);
   }
   function onDirBtnRelease(dir)
   {
      if(this._making)
      {
         return undefined;
      }
      var _loc2_ = this._asset.controller["btn" + dir];
      _loc2_.gotoAndStop(1);
      switch(dir)
      {
         case "Up":
            switch(this._activeAttribute)
            {
               case 0:
                  this.setActiveAttribute(2);
                  break;
               case 1:
                  this.setActiveAttribute(0);
                  break;
               case 2:
                  this.setActiveAttribute(1);
            }
            break;
         case "Down":
            switch(this._activeAttribute)
            {
               case 0:
                  this.setActiveAttribute(1);
                  break;
               case 1:
                  this.setActiveAttribute(2);
                  break;
               case 2:
                  this.setActiveAttribute(0);
            }
            break;
         case "Left":
            switch(this._activeAttribute)
            {
               case 0:
                  this.changeChoice(this._activeAttribute,-1);
                  break;
               case 1:
                  this.changeChoice(this._activeAttribute,-1);
                  break;
               case 2:
                  this.changeChoice(this._activeAttribute,-1);
            }
            break;
         case "Right":
            switch(this._activeAttribute)
            {
               case 0:
                  this.changeChoice(this._activeAttribute,1);
                  break;
               case 1:
                  this.changeChoice(this._activeAttribute,1);
                  break;
               case 2:
                  this.changeChoice(this._activeAttribute,1);
            }
         default:
            return;
      }
   }
   function changeChoice(attributeNum, dir)
   {
      var _loc2_ = this._choices[attributeNum];
      _loc2_ += dir;
      if(_loc2_ < 0)
      {
         _loc2_ = this._choiceNumMax[attributeNum];
      }
      if(_loc2_ > this._choiceNumMax[attributeNum])
      {
         _loc2_ = 0;
      }
      this._choices[attributeNum] = _loc2_;
      this.draw();
   }
   function xx()
   {
      var _loc2_ = this._activeAttribute + 1;
      if(_loc2_ == 3)
      {
         _loc2_ = 0;
      }
      this.setActiveAttribute(_loc2_);
   }
   function update()
   {
      var _loc3_;
      if(this._making)
      {
         if(this._asset.iconThread._currentframe == this._asset.iconThread._totalframes)
         {
            this._asset.iconBell._visible = true;
            this._asset.iconBell.play();
            this._asset.iconNeedle._visible = false;
         }
         else if(this._asset.iconThread._currentframe == this._asset.iconThread._totalframes - 30)
         {
            this._asset.iconClock._visible = true;
            this._asset.iconClock.play();
         }
         if(Math.random() < 0.2)
         {
            this.makeThread();
         }
         if(this._asset.iconBell._currentframe == this._asset.iconBell._totalframes)
         {
            this._making = false;
            this._asset.btnStart._visible = true;
            this.resetIcons();
            this._asset.iconBell._visible = true;
            switch(this._asset.attribute0._currentframe)
            {
               case 1:
                  this.styleString = "fedora";
                  this.avatarPart = "facial";
                  break;
               case 2:
                  this.styleString = "tophat";
                  this.avatarPart = "hair";
                  break;
               case 3:
                  this.styleString = "baseball";
                  this.avatarPart = "facial";
            }
            switch(this._asset.attribute1._currentframe)
            {
               case 1:
                  this.colorwayString = "_pop";
                  break;
               case 2:
                  this.colorwayString = "";
            }
            switch(this._asset.attribute2._currentframe)
            {
               case 1:
                  this.logoString = "";
                  break;
               case 2:
                  this.logoString = "_nologo";
            }
            _loc3_ = this.styleString + this.colorwayString + this.logoString;
            _root.camera.scene.gScene.placeHat(this.avatarPart,_loc3_);
         }
      }
   }
   function makeThread()
   {
      var _loc2_ = this._asset.threadContainer.attachMovie("threadAsset","thread" + this._asset.threadContainer.getNextHighestDepth(),this._asset.threadContainer.getNextHighestDepth());
      _loc2_._x = Math.random() * 640 - 100;
      var _loc3_ = Math.floor(Math.random() * 3 + 1);
      _loc2_.gotoAndStop(_loc3_);
      _loc2_.deltaY = 3 + Math.random() * 4;
      _loc2_.deltaX = -0.5 + Math.random() * 3;
      _loc2_.deltaRot = 2 - Math.random() * 4;
      _loc2_.mask._x = Math.random() * 120 - 20;
      _loc2_.mask._xscale = _loc2_.mask._yscale = 85 + Math.random() * 30;
      _loc2_.onEnterFrame = function()
      {
         this._y += this.deltaY;
         this._x += this.deltaX;
         this._rotation += this.deltaRot;
         this.deltaX += 0.03 - Math.random() * 0.06;
      };
   }
   function onBtnStartPress()
   {
      delete this._asset.btnStart.onRelease;
      this._asset.btnStart._alpha = 75;
      this._making = true;
      this._asset.iconBell._visible = false;
      this._asset.iconNeedle._visible = true;
      this._asset.iconNeedle.play();
      this._asset.iconThread._visible = true;
      this._asset.iconThread.play();
   }
   function onCancelBtnPress()
   {
      this.resetIcons();
   }
   function resetIcons()
   {
      this._making = false;
      var _loc2_ = 0;
      var _loc3_;
      while(_loc2_ < 4)
      {
         _loc3_ = this._asset["icon" + this._iconNames[_loc2_]];
         _loc3_._visible = false;
         _loc3_.gotoAndStop(1);
         _loc2_ = _loc2_ + 1;
      }
   }
   function onCloseBtnPress()
   {
   }
}

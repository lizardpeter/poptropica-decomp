class code.PhotoChar extends MovieClip
{
   var loadingFinished = false;
   var LOAD_PATH = "";
   var charLoadAssets = ["avatar_head.swf", "avatar_body.swf"];
   var charLoadTargets = ["head", "body"];
   var numItemsLoaded = 0;
   function PhotoChar()
   {
      super();
      code.PhotoChar.__instance = this;
   }
   function loadCharacter(load_path)
   {
      if(load_path)
      {
         this.LOAD_PATH = load_path;
      }
      var _loc3_ = new MovieClipLoader();
      var _loc2_ = new Object();
      _loc3_.loadClip(this.LOAD_PATH + this.charLoadAssets[this.numItemsLoaded], this.avatar[this.charLoadTargets[this.numItemsLoaded]]);
      _loc2_.onLoadInit = function()
      {
         code.PhotoChar.__instance.itemLoaded();
      };
      _loc3_.addListener(_loc2_);
   }
   function itemLoaded()
   {
      this.numItemsLoaded++;
      if(this.numItemsLoaded >= this.charLoadAssets.length)
      {
         code.PhotoChar.__instance.my_int = setInterval(this.loadComplete, 100);
      }
      else
      {
         this.loadCharacter();
      }
   }
   function loadComplete()
   {
      clearInterval(code.PhotoChar.__instance.my_int);
      code.PhotoChar.__instance.loadingFinished = true;
      code.PhotoChar.__instance.avatar.lookPoint._visible = false;
      delete code.PhotoChar.__instance.avatar.head.eyes.pupils.onEnterFrame;
      delete code.PhotoChar.__instance.avatar.head.eyes.pupils.pupil1.onEnterFrame;
      delete code.PhotoChar.__instance.avatar.head.eyes.pupils.pupil2.onEnterFrame;
      if(code.PhotoChar.__instance._parent._parent.lookString == null || code.PhotoChar.__instance._parent._parent.lookString == "")
      {
         code.PhotoChar.__instance.avatar.createRandomParts();
      }
      else
      {
         _loc5_ = code.PhotoChar.__instance._parent._parent.lookString;
         code.PhotoChar.__instance.avatar.setLook(_loc5_.split(","));
      }
      var _loc4_ = code.PhotoChar.__instance._parent._parent.artistString;
      if(_loc4_ != "")
      {
         _loc2_ = code.PhotoChar.__instance.avatar.getLook().split(",");
         _loc1_ = _loc4_;
         for(_loc3_ = 0; _loc3_ < _loc1_.length; _loc3_++)
         {
            if(_loc1_[_loc3_] != "" && _loc1_[_loc3_] != null && _loc1_[_loc3_])
            {
               switch(_loc3_)
               {
                  case 0:
                     _loc2_[0] = _loc1_[0];
                     break;
                  case 1:
                     break;
                  case 2:
                     _loc2_[1] = _loc1_[2];
                     break;
                  case 3:
                     _loc2_[2] = _loc1_[3];
                     break;
                  case 4:
                     if(_loc1_[4] == "angryclosed")
                     {
                        _loc2_[5] = "angry";
                        code.PhotoChar.__instance.isAngryClosed = true;
                     }
                     else
                     {
                        _loc2_[5] = _loc1_[4];
                     }
                     break;
                  case 5:
                     _loc2_[11] = _loc1_[5];
                     break;
                  case 6:
                     _loc2_[6] = _loc1_[6];
                     break;
                  case 7:
                     _loc2_[14] = _loc1_[7];
                     break;
                  case 8:
                     _loc2_[10] = _loc1_[8];
                     break;
                  case 9:
                     _loc2_[9] = _loc1_[9];
                     break;
                  case 10:
                     _loc2_[7] = _loc1_[10];
                     break;
                  case 11:
                     _loc2_[13] = _loc1_[11];
                     break;
                  case 12:
                     _loc2_[12] = _loc1_[12];
                     break;
                  case 13:
                     _loc2_[15] = _loc1_[13];
                     break;
                  case 14:
                     _loc2_[16] = _loc1_[14];
                     break;
               }
            }
         }
         code.PhotoChar.__instance.avatar.setLook(_loc2_);
      }
      code.PhotoChar.__instance.avatar.setParts();
      code.PhotoChar.__instance.my_int = setInterval(code.PhotoChar.__instance, "runphoto", 100);
   }
   function runphoto()
   {
      if(code.PhotoChar.__instance.avatar.partsLoading <= 0)
      {
         clearInterval(code.PhotoChar.__instance.my_int);
         this.TrackLookPoint();
      }
   }
   function TrackLookPoint()
   {
      var _loc2_ = new flash.geom.Point(this.avatar.lookPoint._x - this.avatar.head._x - this.avatar.head.eyes._x - this.avatar.head.eyes.pupils._x, this.avatar.lookPoint._y - this.avatar.head._y - this.avatar.head.eyes._y - this.avatar.head.eyes.pupils._y);
      var _loc3_ = Math.atan((_loc2_.y - this.avatar.head.eyes.pupils.pupil1._y) / (_loc2_.x - this.avatar.head.eyes.pupils.pupil1._x));
      var _loc4_ = 180 * _loc3_ / 3.141592653589793;
      if(_loc2_.x - this.avatar.head.eyes.pupils.pupil1._x >= 0)
      {
         _loc3_ += 3.141592653589793;
         _loc4_ += 180;
      }
      this.avatar.head.eyes.pupils.pupil1._rotation = _loc4_;
      var _loc6_ = Math.atan((_loc2_.y - this.avatar.head.eyes.pupils.pupil2._y) / (_loc2_.x - this.avatar.head.eyes.pupils.pupil2._x));
      var _loc5_ = 180 * _loc6_ / 3.141592653589793;
      if(_loc2_.x - this.avatar.head.eyes.pupils.pupil2._x >= 0)
      {
         _loc5_ += 180;
      }
      this.avatar.head.eyes.pupils.pupil2._rotation = _loc5_;
      switch(this.avatar.head.eyes._currentframe)
      {
         case 19:
         case 20:
         case 21:
         case 22:
            this.avatar.meanEyes();
            this.avatar.head.eyes.gotoAndStop(1);
         case 1:
         case 2:
            this.avatar.head.eyes.eyelids._y = this.avatar.head.eyes.pupils.pupil1._y - 10 * Math.sin(_loc3_) - 65;
            this.avatar.head.eyelashes._y = this.avatar.head.eyes.pupils.pupil1._y - 10 * Math.sin(_loc3_) - 32;
            if(Math.sin(_loc3_) > 0)
            {
               this.avatar.head.eyes.eyelids._rotation = -4 * Math.sin(_loc3_);
            }
            else
            {
               this.avatar.head.eyes.eyelids._rotation = 0;
            }
            break;
         case 3:
            this.avatar.head.eyes.eyelids._y = -100;
            break;
         default:
            this.avatar.head.eyes.eyelids._y = -32;
            break;
      }
      if(code.PhotoChar.__instance.isAngryClosed)
      {
         trace("ac");
         this.avatar.head.eyes.gotoAndStop(19);
         this.avatar.head.eyes.eyelids._y = -32;
      }
      code.PhotoChar.__instance.colorArmsLegs();
      code.PhotoChar.__instance.my_int = setInterval(code.PhotoChar.__instance, "eyeTrackingComplete", 100);
   }
   function eyeTrackingComplete()
   {
      clearInterval(code.PhotoChar.__instance.my_int);
      code.PhotoChar.__instance._parent._parent.RunPhoto();
   }
   function colorArmsLegs()
   {
      code.PhotoChar.__instance.avatar.setColors();
      var _loc1_ = code.PhotoChar.__instance.avatar.skinColor;
      var _loc12_ = code.PhotoChar.__instance.avatar.lineColor.toString(16);
      var _loc2_ = code.PhotoChar.__instance.avatar.pantsColor.toString(16);
      var _loc10_ = new Color(code.PhotoChar.__instance.avatar.mlimb_arm1);
      var _loc11_ = new Color(code.PhotoChar.__instance.avatar.mlimb_arm2);
      var _loc6_ = new Color(code.PhotoChar.__instance.avatar.hand1);
      var _loc8_ = new Color(code.PhotoChar.__instance.avatar.hand2);
      _loc10_.setRGB(Number(_loc1_));
      _loc11_.setRGB(Number(_loc1_));
      _loc6_.setRGB(Number(_loc1_));
      _loc8_.setRGB(Number(_loc1_));
      var _loc5_ = new Color(code.PhotoChar.__instance.avatar.body.pants);
      var _loc4_ = new Color(code.PhotoChar.__instance.avatar.mlimb_leg1);
      var _loc3_ = new Color(code.PhotoChar.__instance.avatar.mlimb_leg2);
      var _loc9_ = new Color(code.PhotoChar.__instance.avatar.foot1);
      var _loc7_ = new Color(code.PhotoChar.__instance.avatar.foot2);
      if(code.PhotoChar.__instance.avatar.colorPants)
      {
         trace("Pantscolor: " + _loc2_);
         _loc5_.setRGB(Number("0x" + _loc2_));
         _loc4_.setRGB(Number("0x" + _loc2_));
         _loc3_.setRGB(Number("0x" + _loc2_));
      }
      else
      {
         _loc4_.setRGB(Number(_loc1_));
         _loc3_.setRGB(Number(_loc1_));
      }
      _loc9_.setRGB(Number(_loc1_));
      _loc7_.setRGB(Number(_loc1_));
   }
}

class Entity extends MovieClip
{
   var hitTime;
   var vectorArt;
   static var Char;
   static var CharLoop;
   static var CurHit;
   static var CurScene;
   static var Grid;
   static var HeldClip;
   static var DEG_PER_RAD = 57.29577951308232;
   static var RAD_PER_DEG = 0.017453292519943295;
   function Entity()
   {
      super();
      this.doBitmap();
      this.hitTime = 0;
   }
   function init()
   {
   }
   function doBitmap()
   {
      var _loc2_ = this.vectorArt;
      if(_loc2_ == null)
      {
         return undefined;
      }
      var _loc4_ = new flash.display.BitmapData(_loc2_._width,_loc2_._height,true,0);
      _loc4_.draw(_loc2_);
      var _loc3_ = this.createEmptyMovieClip("bitClip",1);
      _loc3_._x = _loc2_._x;
      _loc3_._y = _loc2_._y;
      _loc3_.attachBitmap(_loc4_,1,null,true);
      _loc3_.swapDepths(_loc2_);
      _loc2_._visible = false;
      _loc2_.removeMovieClip();
   }
   function getMinX()
   {
      return this._x;
   }
   function getMaxX()
   {
      return this._x + this._width;
   }
   static function StopCharLoop()
   {
      if(Char.onEnterFrame != null)
      {
         CharLoop = Char.onEnterFrame;
         delete Char.onEnterFrame;
      }
   }
   static function ResumeCharLoop()
   {
      if(CharLoop != null)
      {
         Char.onEnterFrame = CharLoop;
      }
   }
   static function StartCarry(mc)
   {
      var avatar = Char.avatar;
      if(HeldClip != null)
      {
         HeldClip.doDrop();
      }
      if(avatar.usingCarry == true)
      {
         return false;
      }
      HeldClip = mc;
      mc.swapDepths(Char);
      var _loc2_ = avatar.getNextHighestDepth();
      delete avatar.hand1.onEnterFrame;
      avatar.hand1._visible = false;
      avatar.hand1._name = "tempHand1";
      var _loc1_ = avatar.tempHand1.duplicateMovieClip("hand1",_loc2_++);
      avatar.swing(_loc1_,avatar.arm1);
      avatar.follow(avatar.item,avatar.hand1,-4,-4,1.5,0.35);
      _loc1_._x = -56;
      _loc1_._y = -6;
      delete avatar.hand2.onEnterFrame;
      avatar.hand2._visible = false;
      avatar.hand2._name = "tempHand2";
      _loc1_ = avatar.tempHand2.duplicateMovieClip("hand2",_loc2_);
      avatar.swing(_loc1_,avatar.arm2);
      _loc1_._x = -60;
      _loc1_._y = -9;
      avatar.usingCarry = true;
      avatar.arm1.onEnterFrame = function()
      {
         avatar.hand1._x = avatar.arm1._x - 56;
         avatar.hand2._x = avatar.arm2._x - 60;
      };
      return true;
   }
   static function EndCarry()
   {
      if(HeldClip != null)
      {
         HeldClip.swapDepths(Char);
         HeldClip = null;
      }
      var _loc1_ = Char.avatar;
      delete _loc1_.arm1.onEnterFrame;
      var _loc2_ = _loc1_.hand1;
      _loc2_.removeMovieClip();
      _loc1_.tempHand1._name = "hand1";
      _loc1_.swing(_loc1_.hand1,_loc1_.arm1);
      _loc1_.follow(_loc1_.item,_loc1_.hand1,-4,-4,1.5,0.35);
      _loc2_ = _loc1_.hand2;
      _loc2_.removeMovieClip();
      _loc1_.tempHand2._name = "hand2";
      _loc1_.swing(_loc1_.hand2,_loc1_.arm2);
      _loc1_.hand1._visible = _loc1_.hand2._visible = true;
      _loc1_.usingCarry = false;
   }
}

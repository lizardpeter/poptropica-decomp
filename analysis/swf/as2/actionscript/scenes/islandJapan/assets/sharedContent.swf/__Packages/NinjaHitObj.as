class NinjaHitObj
{
   var cos;
   var hitClip;
   var hittable;
   var r;
   var sin;
   static var bgPress;
   static var bgRelease;
   static var char;
   static var curObj;
   static var enterSave;
   static var scene;
   static var RAD_PER_DEG = 0.017453292519943295;
   static var DEG_PER_RAD = 57.29577951308232;
   static var CHECK_DIST = 20;
   static var HIT_DIST = 4;
   function NinjaHitObj(hit)
   {
      var _loc3_ = hit._rotation * RAD_PER_DEG;
      this.sin = Math.sin(_loc3_);
      this.cos = Math.cos(_loc3_);
      var _loc4_;
      if(Math.abs(hit._rotation % 90) <= 2)
      {
         _loc4_ = Math.abs(hit._rotation);
         if(_loc4_ < 2 || Math.abs(_loc4_ - 180) <= 2)
         {
            this.r = hit._width / 2;
         }
         else
         {
            this.r = hit._height / 2;
         }
      }
      else
      {
         this.r = Math.sqrt(hit._height * hit._height + hit._width * hit._width) / 2;
      }
      this.hittable = true;
      var me = this;
      hit.ninjaUpdate = function()
      {
         me.updateFunc();
      };
      this.hitClip = hit;
   }
   function setPressFunc(f)
   {
      if(bgPress == null)
      {
         bgPress = scene.bg.onPress;
      }
      var me = this;
      scene.bg.onPress = function()
      {
         f.apply(me);
      };
   }
   function setReleaseFunc(f)
   {
      if(bgRelease == null)
      {
         bgRelease = scene.bg.onRelease;
      }
      var me = this;
      scene.bg.onRelease = function()
      {
         f.apply(me);
      };
   }
   function saveCharLoop()
   {
      if(char.onEnterFrame == null)
      {
         return undefined;
      }
      enterSave = char.onEnterFrame;
      char.onEnterFrame = null;
   }
   function resumeCharLoop()
   {
      if(bgRelease != null)
      {
         scene.bg.onRelease = bgRelease;
      }
      if(bgPress != null)
      {
         scene.bg.onPress = bgPress;
      }
      if(enterSave == null)
      {
         return undefined;
      }
      char.onEnterFrame = enterSave;
      enterSave = null;
   }
   function get _x()
   {
      return this.hitClip._x;
   }
   function get _y()
   {
      return this.hitClip._y;
   }
   function get _width()
   {
      return this.hitClip._width;
   }
   function get _height()
   {
      return this.hitClip._height;
   }
}

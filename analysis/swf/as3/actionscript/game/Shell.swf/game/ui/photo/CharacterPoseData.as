package game.ui.photo
{
   import flash.display.DisplayObject;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.utils.Dictionary;
   
   public class CharacterPoseData
   {
      
      public static const DEBUG:Boolean = false;
      
      public var limbsDrawnOn:Boolean;
      
      public var lookTarget:DisplayObject;
      
      public var container:DisplayObjectContainer;
      
      public var mouthState:String;
      
      public var eyeState:String;
      
      private var _partData:Dictionary;
      
      public const MOUTH:String = "mouth_";
      
      public const EYES:String = "eyes_";
      
      public const MANUALLY_DRAWN_LIMBS:String = "mlimb_";
      
      public const LOOK_POINT:String = "lookPoint";
      
      public const PART_ORDER:Vector.<String> = new <String>["pack","hair","arm2","hand2","leg2","foot2","leg1","foot1","arm1","hand1","item","body","neck","head"];
      
      public function CharacterPoseData(param1:DisplayObjectContainer, param2:Boolean = true)
      {
         super();
         this.limbsDrawnOn = param2;
         this.container = param1;
         if(param1.hasOwnProperty("lookPoint"))
         {
            lookTarget = param1["lookPoint"];
            lookTarget.visible = false;
         }
         setUpPartData(param1);
      }
      
      private function setUpPartData(param1:DisplayObjectContainer) : void
      {
         var _loc5_:int = 0;
         var _loc3_:String = null;
         var _loc6_:String = null;
         var _loc2_:Boolean = false;
         var _loc7_:MovieClip = null;
         var _loc4_:int = 0;
         var _loc8_:DisplayObject = null;
         _partData = new Dictionary();
         _loc5_ = 0;
         while(_loc5_ < PART_ORDER.length)
         {
            _loc3_ = PART_ORDER[_loc5_];
            _loc6_ = _loc3_;
            _loc2_ = false;
            if(_loc3_.indexOf("arm") == 0 || _loc3_.indexOf("leg") == 0)
            {
               if(param1.hasOwnProperty("mlimb_" + _loc3_))
               {
                  _loc6_ = "mlimb_" + _loc3_;
               }
               _loc2_ = true;
            }
            _loc7_ = param1[_loc6_];
            setPart(_loc3_,_loc7_,_loc2_);
            if(_loc3_ == "head")
            {
               _loc4_ = 0;
               while(_loc4_ < _loc7_.numChildren)
               {
                  _loc8_ = _loc7_.getChildAt(_loc4_);
                  if(_loc8_ is MovieClip)
                  {
                     if(_loc8_.name.indexOf("mouth_") == 0)
                     {
                        if(_loc8_.name.length > "mouth_".length)
                        {
                           mouthState = _loc8_.name.substr("mouth_".length);
                        }
                     }
                     else if(_loc8_.name.indexOf("eyes_") == 0)
                     {
                        if(_loc8_.name.length > "eyes_".length)
                        {
                           eyeState = _loc8_.name.substr("eyes_".length);
                        }
                     }
                  }
                  _loc4_++;
               }
            }
            if(!_loc2_)
            {
               param1.removeChild(_loc7_);
            }
            _loc5_++;
         }
      }
      
      public function setPart(param1:String, param2:DisplayObjectContainer, param3:Boolean) : void
      {
         _partData[param1] = new PartPoseData(param2,param3);
      }
      
      public function getPart(param1:String) : PartPoseData
      {
         return _partData[param1] as PartPoseData;
      }
      
      public function get partData() : Dictionary
      {
         return _partData;
      }
   }
}


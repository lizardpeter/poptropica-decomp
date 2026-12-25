package game.data.ui
{
   import com.greensock.easing.Strong;
   import flash.geom.Point;
   import game.util.Utils;
   
   public class TransitionData
   {
      
      public var startPos:Point;
      
      public var endPos:Point;
      
      public var customTweenObject:Object;
      
      public var startAlpha:Number = 1;
      
      public var endAlpha:Number = 1;
      
      public var startScale:Number = 1;
      
      public var endScale:Number = 1;
      
      public var ease:Function;
      
      public var duration:Number = 1;
      
      public function TransitionData()
      {
         super();
         startPos = new Point();
         endPos = new Point();
         this.ease = Strong.easeOut;
      }
      
      public static function instanceFromIntializer(param1:Object) : TransitionData
      {
         return Utils.overlayObjectProperties(param1,new TransitionData()) as TransitionData;
      }
      
      public function init(param1:int = 0, param2:int = 0, param3:int = 0, param4:int = 0, param5:Function = null, param6:Number = 1, param7:Number = 1, param8:Number = 1, param9:Number = 1) : void
      {
         this.startPos.x = param1;
         this.startPos.y = param2;
         this.endPos.x = param3;
         this.endPos.y = param4;
         this.ease = param5;
         this.startAlpha = param6;
         this.endAlpha = param7;
         this.startScale = param8;
         this.endScale = param9;
      }
      
      public function clone() : TransitionData
      {
         var _loc1_:TransitionData = new TransitionData();
         _loc1_.init(startPos.x,startPos.y,endPos.x,endPos.y,ease,startAlpha,endAlpha,startScale,endScale);
         _loc1_.duration = duration;
         return _loc1_;
      }
      
      public function duplicateSwitch(param1:Function = null) : TransitionData
      {
         if(param1 == null)
         {
            param1 = this.ease;
         }
         var _loc2_:TransitionData = new TransitionData();
         _loc2_.startPos.x = endPos.x;
         _loc2_.startPos.y = endPos.y;
         _loc2_.endPos.x = startPos.x;
         _loc2_.endPos.y = startPos.y;
         _loc2_.ease = param1;
         _loc2_.duration = duration;
         _loc2_.startAlpha = endAlpha;
         _loc2_.endAlpha = startAlpha;
         _loc2_.endScale = startScale;
         _loc2_.startScale = endScale;
         return _loc2_;
      }
   }
}


package game.components.motion
{
   import ash.core.Component;
   import ash.core.Entity;
   import engine.components.Motion;
   import org.osflash.signals.Signal;
   
   public class MotionThreshold extends Component
   {
      
      public var entered:Signal;
      
      public var exitted:Signal;
      
      public var isInside:Boolean = false;
      
      public var operator:String = "";
      
      public var property:String = "";
      
      public var target:Motion;
      
      public var threshold:Number;
      
      public var axisValue:String;
      
      public var offset:Number;
      
      public var _firstCheck:Boolean = true;
      
      public function MotionThreshold(param1:String = "", param2:String = "", param3:Entity = null, param4:Number = 0)
      {
         super();
         this.property = param1;
         this.operator = param2;
         this.offset = param4;
         if(param3)
         {
            this.target = param3.get(Motion);
         }
         entered = new Signal();
         exitted = new Signal();
      }
   }
}


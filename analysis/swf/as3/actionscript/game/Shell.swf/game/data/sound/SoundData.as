package game.data.sound
{
   public class SoundData
   {
      
      public var type:String;
      
      public var asset:*;
      
      public var event:String;
      
      public var triggeredByEvent:String;
      
      public var action:String;
      
      public var id:String;
      
      public var loop:Boolean;
      
      public var fade:Boolean;
      
      public var exclusiveType:Boolean;
      
      public var exclusive:Boolean;
      
      public var allowOverlap:Boolean;
      
      public var modifiers:Array;
      
      public var baseVolume:Number = 1;
      
      public var absoluteUrl:Boolean;
      
      public function SoundData(param1:* = null, param2:Array = null)
      {
         super();
         if(param1)
         {
            this.asset = param1;
         }
         if(param2)
         {
            this.modifiers = param2;
         }
      }
   }
}


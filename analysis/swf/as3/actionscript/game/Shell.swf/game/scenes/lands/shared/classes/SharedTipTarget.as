package game.scenes.lands.shared.classes
{
   import flash.display.DisplayObjectContainer;
   
   public class SharedTipTarget
   {
      
      public var tipType:String;
      
      public var tipText:String;
      
      public var clip:DisplayObjectContainer;
      
      public var rollOverFrame:int = 0;
      
      public var offsetX:int = 0;
      
      public var offsetY:int = 0;
      
      public function SharedTipTarget(clip:DisplayObjectContainer = null, type:String = null, text:String = null)
      {
         super();
         this.clip = clip;
         this.tipType = type;
         this.tipText = text;
      }
   }
}


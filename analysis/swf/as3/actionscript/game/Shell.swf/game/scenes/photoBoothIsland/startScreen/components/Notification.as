package game.scenes.photoBoothIsland.startScreen.components
{
   import ash.core.Component;
   
   public class Notification extends Component
   {
      
      public const VISIBLE_STATE:int = 0;
      
      public const INVISIBLE_STATE:int = 1;
      
      public const FADE_IN_STATE:int = 2;
      
      public const FADE_OUT_STATE:int = 3;
      
      public var string:String;
      
      public var strings:Array = [];
      
      public var index:int = 0;
      
      public var visibleTime:Number = 5;
      
      public var invisibleTime:Number = 0.5;
      
      public var fadeInRate:Number = 1;
      
      public var fadeOutRate:Number = 1;
      
      public var elapsedTime:Number = 0;
      
      public var state:int = 0;
      
      public function Notification()
      {
         super();
      }
   }
}


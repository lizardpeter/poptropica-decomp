package game.components.ui
{
   import ash.core.Component;
   
   public class ProgressBar extends Component
   {
      
      public var percent:Number = 0;
      
      public var scaleRate:Number = 0.01;
      
      public var barAsset:String = "bar";
      
      public var barMaxScaleX:Number;
      
      public var range:Number = 1;
      
      public var hideWhenInactive:Boolean = true;
      
      public var hideWait:Number = 2;
      
      public var hideWaitTime:Number = 0;
      
      public var reset:Boolean = false;
      
      public var sourceComponent:*;
      
      public var sourceProperty:String;
      
      public function ProgressBar()
      {
         super();
      }
   }
}


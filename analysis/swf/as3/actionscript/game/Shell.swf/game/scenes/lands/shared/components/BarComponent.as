package game.scenes.lands.shared.components
{
   import ash.core.Component;
   import flash.display.DisplayObject;
   
   public class BarComponent extends Component
   {
      
      public var barClip:DisplayObject;
      
      public var scaleRate:Number = 1;
      
      public var dataObj:*;
      
      public var curProp:String;
      
      public var maxProp:String;
      
      public var maxValue:Number;
      
      public function BarComponent(bar_clip:DisplayObject, obj:*, curValueProp:String, maxValue:Number)
      {
         super();
         this.barClip = bar_clip;
         this.dataObj = obj;
         this.curProp = curValueProp;
         this.maxValue = maxValue;
      }
   }
}


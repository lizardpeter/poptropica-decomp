package game.scenes.virusHunter.heart.components
{
   import ash.core.Component;
   import flash.display.MovieClip;
   
   public class Arrhythmia extends Component
   {
      
      public static const BROKEN:int = 1;
      
      public static const REPAIRING:int = 2;
      
      public static const FIXED:int = 3;
      
      public var anim:MovieClip;
      
      public var timer:Number;
      
      public var state:int = 1;
      
      public var muscle:MovieClip;
      
      public var nerve1:MovieClip;
      
      public var nerve2:MovieClip;
      
      public var nerve1Base:Number;
      
      public var nerve2Base:Number;
      
      public function Arrhythmia(clip:MovieClip)
      {
         super();
         this.anim = clip;
      }
   }
}


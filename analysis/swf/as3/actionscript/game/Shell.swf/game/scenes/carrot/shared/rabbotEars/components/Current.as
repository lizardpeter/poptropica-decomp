package game.scenes.carrot.shared.rabbotEars.components
{
   import ash.core.Component;
   
   public class Current extends Component
   {
      
      public var minWidth:Number;
      
      public var maxWidth:Number;
      
      public var curWidth:Number;
      
      public var maxHeight:Number;
      
      public var segments:Number;
      
      public var baseY:Number;
      
      public var steps:Number;
      
      public var maxOffset:Number;
      
      public var mid:Number;
      
      public var space:Number;
      
      public var hStep:Number;
      
      public var wStep:Number;
      
      public var thickness:int;
      
      public var color:uint;
      
      public var alpha:Number;
      
      public function Current(minimumWidth:Number, maximumWidth:Number, maximumHeight:Number, numSegments:Number, rootY:Number, numSteps:Number, maximumOffset:Number, thickness:Number = 1, color:uint = 0)
      {
         super();
         this.minWidth = minimumWidth;
         this.maxWidth = maximumWidth;
         this.curWidth = minimumWidth;
         this.maxHeight = maximumHeight;
         this.segments = numSegments;
         this.baseY = rootY;
         this.steps = numSteps;
         this.maxOffset = maximumOffset;
         this.mid = numSegments / 2;
         this.space = minimumWidth / numSegments;
         this.hStep = maximumHeight / numSteps;
         this.wStep = (maximumWidth - minimumWidth) / numSteps;
         if(thickness < 0)
         {
            this.thickness = 0;
         }
         else if(thickness > 255)
         {
            this.thickness = 255;
         }
         else
         {
            this.thickness = thickness;
         }
         this.color = color;
      }
   }
}


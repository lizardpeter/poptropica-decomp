package game.components.hit
{
   import ash.core.Component;
   
   public class Water extends Component
   {
      
      public var splashColor1:uint;
      
      public var splashColor2:uint;
      
      public var density:Number = 1;
      
      public var viscosity:Number = 0.95;
      
      public var sceneWide:Boolean = false;
      
      public function Water()
      {
         super();
      }
   }
}


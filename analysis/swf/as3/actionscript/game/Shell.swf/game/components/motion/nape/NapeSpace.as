package game.components.motion.nape
{
   import ash.core.Component;
   import nape.space.Space;
   import nape.util.Debug;
   
   public class NapeSpace extends Component
   {
      
      public var space:Space;
      
      public var debug:Debug;
      
      public function NapeSpace(param1:Space, param2:Debug = null)
      {
         super();
         this.space = param1;
         this.debug = param2;
      }
   }
}


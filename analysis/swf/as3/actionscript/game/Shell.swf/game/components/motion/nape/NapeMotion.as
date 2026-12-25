package game.components.motion.nape
{
   import ash.core.Component;
   import nape.phys.Body;
   
   public class NapeMotion extends Component
   {
      
      public var body:Body;
      
      public function NapeMotion(param1:Body)
      {
         super();
         this.body = param1;
      }
   }
}


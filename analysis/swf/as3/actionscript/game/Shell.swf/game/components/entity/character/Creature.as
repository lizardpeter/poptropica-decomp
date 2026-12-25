package game.components.entity.character
{
   import ash.core.Component;
   
   public class Creature extends Component
   {
      
      public static var APE:String = "ape";
      
      public static var BIPED:String = "biped";
      
      public static var CREATURE:String = "creature";
      
      public var variant:String;
      
      public function Creature(param1:String = null)
      {
         super();
         this.variant = param1 == null ? CREATURE : param1;
      }
   }
}


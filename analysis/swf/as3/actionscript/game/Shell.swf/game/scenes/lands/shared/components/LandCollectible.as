package game.scenes.lands.shared.components
{
   import ash.core.Component;
   import game.scenes.lands.shared.classes.CollectibleResource;
   
   public class LandCollectible extends Component
   {
      
      public var type:CollectibleResource;
      
      public var amount:int;
      
      public function LandCollectible(type:CollectibleResource, amt:int)
      {
         super();
         this.type = type;
         this.amount = amt;
      }
   }
}


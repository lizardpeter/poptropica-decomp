package game.scenes.virusHunter.day2Heart.components
{
   import ash.core.Component;
   import ash.core.Entity;
   
   public class WormMass extends Component
   {
      
      public static const IDLE_STATE:String = "idle_state";
      
      public static const EXPAND_STATE:String = "expand_state";
      
      public static const CONTRACT_STATE:String = "contract_state";
      
      public var boss:Entity;
      
      public var wormBoss:WormBoss;
      
      public var state:String;
      
      public function WormMass(boss:Entity, wormBoss:WormBoss)
      {
         super();
         this.boss = boss;
         this.wormBoss = wormBoss;
         this.state = "idle_state";
      }
   }
}


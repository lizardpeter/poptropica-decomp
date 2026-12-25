package game.scenes.virusHunter.lungs.components
{
   import ash.core.Component;
   import ash.core.Entity;
   import game.util.Utils;
   
   public class BossBody extends Component
   {
      
      public var boss:Entity;
      
      public var elapsedTime:Number;
      
      public var waitTime:Number;
      
      public function BossBody(boss:Entity)
      {
         super();
         this.boss = boss;
         this.elapsedTime = 0;
         this.waitTime = Utils.randNumInRange(5,10);
      }
   }
}


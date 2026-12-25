package game.scenes.mocktropica.robotBossBattle.components
{
   import ash.core.Component;
   
   public class ZDepthScale extends Component
   {
      
      public var focus:Number;
      
      public function ZDepthScale(focus_z:Number = -100)
      {
         super();
         this.focus = focus_z;
      }
   }
}


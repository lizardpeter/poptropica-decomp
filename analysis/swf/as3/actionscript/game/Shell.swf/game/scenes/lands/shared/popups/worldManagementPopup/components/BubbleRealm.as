package game.scenes.lands.shared.popups.worldManagementPopup.components
{
   import ash.core.Component;
   
   public class BubbleRealm extends Component
   {
      
      public var vx:Number;
      
      public var vy:Number;
      
      public function BubbleRealm(_vx:Number, _vy:Number)
      {
         super();
         vx = _vx;
         vy = _vy;
      }
   }
}


package game.systems.dragAndDrop
{
   import ash.core.Component;
   import org.flintparticles.twoD.zones.RectangleZone;
   
   public class Drop extends Component
   {
      
      public var dropZone:RectangleZone;
      
      public var refundable:Boolean;
      
      public var hideContents:Boolean;
      
      public var rejectInvalidIds:Boolean;
      
      public var enabled:Boolean;
      
      public function Drop(param1:Boolean = true, param2:Boolean = false, param3:RectangleZone = null, param4:Boolean = true)
      {
         super();
         if(param3 == null)
         {
            param3 = new RectangleZone();
         }
         this.refundable = param1;
         this.hideContents = param2;
         this.dropZone = param3;
         this.rejectInvalidIds = param4;
         enabled = true;
      }
   }
}


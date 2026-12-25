package game.components.hit
{
   import ash.core.Component;
   import ash.core.Entity;
   import org.osflash.signals.Signal;
   
   public class HitTest extends Component
   {
      
      public var hit:Boolean;
      
      public var onEnter:Signal;
      
      public var onExit:Signal;
      
      public var hitIds:Vector.<String>;
      
      public function HitTest(param1:Function = null, param2:Boolean = false, param3:Function = null, param4:Boolean = false)
      {
         super();
         onEnter = new Signal(Entity,String);
         onExit = new Signal(Entity,String);
         hitIds = new Vector.<String>();
         if(param1 != null)
         {
            if(param2)
            {
               onEnter.addOnce(param1);
            }
            else
            {
               onEnter.add(param1);
            }
         }
         if(param3 != null)
         {
            if(param4)
            {
               onExit.addOnce(param3);
            }
            else
            {
               onExit.add(param3);
            }
         }
      }
      
      public function isHitting(param1:String) : Boolean
      {
         if(hitIds.indexOf(param1) == -1)
         {
            return false;
         }
         return true;
      }
   }
}


package game.components.entity.character
{
   import ash.core.Component;
   import ash.core.Entity;
   import engine.components.Display;
   import engine.components.Id;
   import flash.utils.Dictionary;
   import game.components.entity.Sleep;
   import game.components.entity.character.part.Part;
   import game.data.animation.entity.RigData;
   import org.osflash.signals.Signal;
   
   public class Rig extends Component
   {
      
      public var data:RigData;
      
      public var parts:Dictionary;
      
      public var joints:Dictionary;
      
      public var type:String;
      
      public var path:String;
      
      public var partNames:Vector.<String>;
      
      public var partsLoadingComplete:Signal;
      
      public function Rig()
      {
         super();
         parts = new Dictionary(true);
         joints = new Dictionary(true);
         partNames = new Vector.<String>();
         partsLoadingComplete = new Signal();
      }
      
      override public function destroy() : void
      {
         parts = null;
         joints = null;
         partNames = null;
         super.destroy();
      }
      
      public function addJoint(param1:Entity) : void
      {
         joints[param1.get(Id).id] = param1;
      }
      
      public function getJoint(param1:String) : Entity
      {
         var _loc2_:Entity = Entity(joints["joint_" + param1]);
         if(_loc2_ != null)
         {
            return _loc2_;
         }
         return null;
      }
      
      public function jointsSleeping(param1:Boolean = true) : void
      {
         var _loc2_:Sleep = null;
         for each(var _loc3_:Entity in joints)
         {
            _loc2_ = _loc3_.get(Sleep);
            if(_loc2_)
            {
               _loc2_.sleeping = param1;
            }
         }
      }
      
      public function removeSleep() : void
      {
         for each(var _loc1_:Entity in joints)
         {
            _loc1_.remove(Sleep);
         }
      }
      
      public function addPart(param1:Entity) : void
      {
         var _loc2_:Part = param1.get(Part) as Part;
         parts[_loc2_.id] = param1;
         partNames.push(_loc2_.id);
      }
      
      public function getPart(param1:String) : Entity
      {
         return parts[param1] as Entity;
      }
      
      public function getDisplay(param1:String) : Display
      {
         var _loc2_:Display = null;
         var _loc3_:Entity = getPart(param1);
         if(_loc3_ != null)
         {
            _loc2_ = Display(_loc3_.get(Display));
            if(_loc2_ != null)
            {
               return _loc2_;
            }
         }
         return null;
      }
      
      public function partsSleeping(param1:Boolean = true) : void
      {
         for each(var _loc2_:Entity in parts)
         {
            Sleep(_loc2_.get(Sleep)).sleeping = param1;
            Sleep(_loc2_.get(Sleep)).ignoreOffscreenSleep = param1;
         }
      }
   }
}


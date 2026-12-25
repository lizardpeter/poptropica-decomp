package game.scenes.lands.shared.classes
{
   import flash.utils.Dictionary;
   import org.osflash.signals.Signal;
   
   public class LandInventory
   {
      
      private var resources:Dictionary;
      
      public var onUpdate:Signal;
      
      public function LandInventory(resourceTypes:Dictionary = null)
      {
         var poptanium:CollectibleResource = null;
         var type:ResourceType = null;
         super();
         if(resourceTypes != null)
         {
            this.resources = resourceTypes;
         }
         else
         {
            this.resources = new Dictionary();
            poptanium = new CollectibleResource();
            poptanium.name = "Poptanium";
            poptanium.type = "poptanium";
            poptanium.swf = poptanium.type + ".swf";
            this.resources[poptanium.type] = poptanium;
            type = new ResourceType();
            type.name = "Experience";
            type.type = "experience";
            this.resources[type.type] = type;
         }
         this.onUpdate = new Signal(ResourceType);
      }
      
      public function getResourceCount(resource:String) : int
      {
         return (this.resources[resource] as ResourceType).count;
      }
      
      public function collectResource(type:ResourceType, amt:int) : int
      {
         type.count += amt;
         this.onUpdate.dispatch(type);
         return type.count;
      }
      
      public function useResource(type:ResourceType, amt:int) : void
      {
         type.count -= amt;
         this.onUpdate.dispatch(type);
      }
      
      public function addResource(resource:String, amount:int) : void
      {
         var type:ResourceType = this.resources[resource] as ResourceType;
         type.count += amount;
         this.onUpdate.dispatch(type);
      }
      
      public function getResource(typeString:String) : ResourceType
      {
         return this.resources[typeString];
      }
      
      public function getResources() : Dictionary
      {
         return this.resources;
      }
   }
}


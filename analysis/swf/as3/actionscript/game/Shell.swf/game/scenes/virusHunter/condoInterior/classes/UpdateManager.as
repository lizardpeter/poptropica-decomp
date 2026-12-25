package game.scenes.virusHunter.condoInterior.classes
{
   import ash.core.Entity;
   import engine.group.Group;
   import flash.utils.Dictionary;
   import game.scenes.virusHunter.condoInterior.components.SimpleUpdater;
   import game.scenes.virusHunter.condoInterior.systems.SimpleUpdateSystem;
   
   public class UpdateManager
   {
      
      private var group:Group;
      
      private var entities:Dictionary;
      
      private var updates:Dictionary;
      
      public function UpdateManager(group:Group)
      {
         super();
         this.group = group;
         if(group.getSystem(SimpleUpdateSystem) == null)
         {
            group.addSystem(new SimpleUpdateSystem(),2);
         }
         updates = new Dictionary();
         entities = new Dictionary();
      }
      
      public function addUpdate(func:Function) : void
      {
         var updater:SimpleUpdater = null;
         var e:Entity = entities[func];
         if(e != null)
         {
            updater = e.get(SimpleUpdater);
            if(updater != null)
            {
               updater.update = func;
            }
            else
            {
               updater = updates[func];
               if(updater != null)
               {
                  updater.update = func;
               }
               else
               {
                  updater = new SimpleUpdater(func);
               }
               e.add(updater);
            }
         }
         else
         {
            e = new Entity();
            updater = new SimpleUpdater(func);
            e.add(updater);
            group.addEntity(e);
            entities[func] = e;
         }
      }
      
      public function removeUpdate(func:Function, removeEntity:Boolean = false) : void
      {
         var e:Entity = entities[func];
         if(e == null)
         {
            return;
         }
         var updater:SimpleUpdater = e.get(SimpleUpdater);
         if(updater != null)
         {
            e.remove(SimpleUpdater);
            if(!removeEntity)
            {
               updates[func] = updater;
            }
         }
         if(removeEntity)
         {
            delete entities[func];
            delete updates[func];
            this.group.removeEntity(e);
         }
      }
      
      public function getUpdater(func:Function) : SimpleUpdater
      {
         var e:Entity = updates[func];
         if(e == null)
         {
            return null;
         }
         return e.get(SimpleUpdater);
      }
      
      public function destroy() : void
      {
         for each(var e:Entity in entities)
         {
            this.group.removeEntity(e);
            e.remove(SimpleUpdater);
         }
         entities = null;
         updates = null;
      }
   }
}


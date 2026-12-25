package engine.group
{
   import ash.core.Engine;
   import ash.core.Entity;
   import ash.core.System;
   import engine.ShellApi;
   import engine.managers.GroupManager;
   import engine.util.Command;
   import game.ui.elements.UIElement;
   import org.osflash.signals.Signal;
   
   public class Group
   {
      
      public static const INCLUDE_CHILDREN:Boolean = true;
      
      public static const DONT_INCLUDE_CHILDREN:Boolean = false;
      
      public static const WAIT:Boolean = true;
      
      public static const DONT_WAIT:Boolean = false;
      
      public var ready:Signal;
      
      public var removed:Signal;
      
      public var id:String;
      
      public var children:Vector.<Group>;
      
      public var parent:Group;
      
      public var systemManager:Engine;
      
      public var removalPending:Boolean = false;
      
      [Inject]
      public var groupManager:GroupManager;
      
      [Inject]
      public var shellApi:ShellApi;
      
      private var _isReady:Boolean = false;
      
      private var _paused:Boolean = false;
      
      private var _groupEntity:Entity;
      
      public function Group()
      {
         super();
         ready = new Signal(Group);
         removed = new Signal(Group);
      }
      
      public function destroy() : void
      {
         removed.dispatch(this);
         ready.removeAll();
         removed.removeAll();
         ready = null;
         removed = null;
         _groupEntity = null;
      }
      
      protected function groupReady() : void
      {
         _isReady = true;
         this.ready.dispatch(this);
      }
      
      public function added() : void
      {
      }
      
      public function pause(param1:Boolean = true, param2:Boolean = false) : void
      {
         var _loc3_:uint = 0;
         if(param2)
         {
            this.systemManager.updateComplete.addOnce(Command.create(pause,param1,false));
            return;
         }
         _paused = true;
         if(param1 && this.children)
         {
            _loc3_ = 0;
            while(_loc3_ < this.children.length)
            {
               Group(this.children[_loc3_]).pause(true,false);
               _loc3_++;
            }
         }
      }
      
      public function unpause(param1:Boolean = true, param2:Boolean = false) : void
      {
         var _loc3_:uint = 0;
         if(param2)
         {
            this.systemManager.updateComplete.addOnce(Command.create(unpause,param1,false));
            return;
         }
         _paused = false;
         if(param1 && this.children)
         {
            _loc3_ = 0;
            while(_loc3_ < this.children.length)
            {
               Group(this.children[_loc3_]).unpause(true,false);
               _loc3_++;
            }
         }
      }
      
      public function get paused() : Boolean
      {
         return _paused;
      }
      
      public function add() : void
      {
         this.groupManager.add(this);
      }
      
      public function remove() : void
      {
         this.groupManager.remove(this);
      }
      
      public function addChildGroup(param1:Group) : Group
      {
         this.groupManager.add(param1,this,this.systemManager);
         return param1;
      }
      
      public function addEntity(param1:Entity, param2:Boolean = false) : void
      {
         if(param2)
         {
            this.systemManager.updateComplete.addOnce(Command.create(this.groupManager.addEntity,param1,this,this.systemManager));
         }
         else
         {
            this.groupManager.addEntity(param1,this,this.systemManager);
         }
      }
      
      public function addElement(param1:UIElement) : void
      {
         this.groupManager.addElement(param1,this);
      }
      
      public function addSystem(param1:System, param2:uint = 0) : System
      {
         this.groupManager.addSystem(param1,param2,this,this.systemManager);
         return param1;
      }
      
      public function hasSystem(param1:Class) : Boolean
      {
         return this.groupManager.hasSystem(param1,this);
      }
      
      public function removeGroup(param1:Group, param2:Boolean = false) : void
      {
         if(param2)
         {
            this.systemManager.updateComplete.addOnce(Command.create(this.groupManager.remove,param1,this.systemManager));
         }
         else
         {
            this.groupManager.remove(param1,this.systemManager);
         }
      }
      
      public function removeEntity(param1:Entity, param2:Boolean = false) : void
      {
         if(param1)
         {
            if(param2)
            {
               this.systemManager.updateComplete.addOnce(Command.create(this.groupManager.removeEntity,param1,this,this.systemManager));
            }
            else
            {
               this.groupManager.removeEntity(param1,this,this.systemManager);
            }
         }
         else
         {
            trace("Error :: Group :: removeEntity : Cannot remove a null entity!");
         }
      }
      
      public function removeElement(param1:UIElement) : void
      {
         this.groupManager.removeElement(param1,this);
      }
      
      public function removeSystem(param1:System, param2:Boolean = false) : void
      {
         if(param2)
         {
            this.systemManager.updateComplete.addOnce(Command.create(this.groupManager.removeSystem,param1,this,this.systemManager));
         }
         else
         {
            this.groupManager.removeSystem(param1,this,this.systemManager);
         }
      }
      
      public function removeSystemByClass(param1:Class, param2:Boolean = false) : void
      {
         var _loc3_:System = this.getSystem(param1);
         if(_loc3_)
         {
            removeSystem(_loc3_,param2);
         }
      }
      
      public function getSystem(param1:Class) : System
      {
         return this.groupManager.getSystem(param1,this.systemManager);
      }
      
      public function getEntityById(param1:String, param2:Entity = null) : Entity
      {
         return this.groupManager.getEntityById(param1,this,param2);
      }
      
      public function getGroupById(param1:String, param2:Group = null) : Group
      {
         return this.groupManager.getGroupById(param1,param2);
      }
      
      public function get groupEntity() : Entity
      {
         if(!_groupEntity)
         {
            _groupEntity = new Entity();
            addEntity(_groupEntity);
         }
         return _groupEntity;
      }
      
      public function getGroupEntityComponent(param1:Class) : *
      {
         if(!_groupEntity)
         {
            _groupEntity = new Entity();
            addEntity(_groupEntity);
         }
         var _loc2_:* = _groupEntity.get(param1);
         if(!_loc2_)
         {
            _loc2_ = new param1();
            _groupEntity.add(_loc2_);
         }
         return _loc2_;
      }
      
      public function get isReady() : Boolean
      {
         return _isReady;
      }
   }
}


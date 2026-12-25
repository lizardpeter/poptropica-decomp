package engine.managers
{
   import ash.core.Engine;
   import ash.core.Entity;
   import ash.core.System;
   import engine.Manager;
   import engine.components.Id;
   import engine.components.OwningGroup;
   import engine.group.DisplayGroup;
   import engine.group.Group;
   import engine.util.Command;
   import flash.utils.Dictionary;
   import game.components.entity.Children;
   import game.components.entity.Parent;
   import game.ui.elements.UIElement;
   import game.util.ClassUtils;
   import game.util.EntityUtils;
   import org.as3commons.collections.LinkedList;
   import org.as3commons.collections.framework.ILinkedListIterator;
   
   public class GroupManager extends Manager
   {
      
      public var defaultGroup:Group;
      
      private var _systemManager:Engine;
      
      private var _systems:Dictionary = new Dictionary(true);
      
      private var _entities:Dictionary = new Dictionary(true);
      
      private var _groups:Dictionary = new Dictionary(true);
      
      private var _elements:Dictionary = new Dictionary(true);
      
      public function GroupManager(param1:Engine)
      {
         super();
         _systemManager = param1;
      }
      
      public function removeAll(param1:Engine = null) : void
      {
         if(param1 == null)
         {
            param1 = _systemManager;
         }
         for each(var _loc2_:Group in _groups)
         {
            if(_loc2_ != null)
            {
               remove(_loc2_);
            }
         }
         param1.removeAllEntities();
         param1.removeAllSystems();
         _systems = null;
         _entities = null;
         _groups = null;
         _elements = null;
      }
      
      public function init() : void
      {
         _systems = new Dictionary(true);
         _entities = new Dictionary(true);
         _groups = new Dictionary(true);
         _elements = new Dictionary(true);
      }
      
      public function resize(param1:Number, param2:Number) : void
      {
         for each(var _loc3_:Group in _groups)
         {
            if(_loc3_ is DisplayGroup)
            {
               DisplayGroup(_loc3_).resize(param1,param2);
            }
         }
      }
      
      public function create(param1:Class, param2:Group = null, param3:Engine = null) : Group
      {
         var _loc4_:Group = new param1();
         this.add(_loc4_,param2,param3);
         return _loc4_;
      }
      
      public function add(param1:Group, param2:Group = null, param3:Engine = null) : void
      {
         if(_groups == null)
         {
            init();
         }
         if(_groups[param1] == null)
         {
            this.shellApi.injector.injectInto(param1);
            _systems[param1] = new LinkedList();
            _entities[param1] = new LinkedList();
            _elements[param1] = new LinkedList();
            _groups[param1] = param1;
            if(param2 != null)
            {
               if(param2.children == null)
               {
                  param2.children = new Vector.<Group>();
               }
               param2.children.push(param1);
               param1.parent = param2;
            }
            if(param3 == null)
            {
               param3 = getSystemManager(param2);
            }
            param1.systemManager = param3;
            param1.groupManager = this;
            if(param1 is DisplayGroup)
            {
               if(DisplayGroup(param1).container != null)
               {
                  DisplayGroup(param1).init(DisplayGroup(param1).container);
               }
            }
            param1.added();
         }
         else
         {
            trace("Error :: GroupManager :: " + param1 + " has already been added.");
         }
      }
      
      public function remove(param1:Group, param2:Engine = null) : void
      {
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc5_:uint = 0;
         if(param1 != null)
         {
            this.shellApi.injector.destroyInstance(param1);
            param1.removalPending = true;
            if(param2 == null)
            {
               param2 = getSystemManager(param1);
            }
            if(param1.children != null)
            {
               _loc3_ = int(param1.children.length);
               _loc4_ = _loc3_ - 1;
               while(_loc4_ > -1)
               {
                  remove(param1.children[_loc4_],param2);
                  _loc4_--;
               }
            }
            if(param1.parent != null)
            {
               if(param1.parent.children != null)
               {
                  _loc5_ = param1.parent.children.indexOf(param1);
                  param1.parent.children.splice(_loc5_,1);
               }
            }
            if(param1.removed != null)
            {
               param1.removed.addOnce(Command.create(removeReady,param2));
            }
            else
            {
               trace("Error :: GroupManager :: Group \'removed\' signal is null...attempting to remove group immediately");
               if(param1.hasOwnProperty("adVideoArray"))
               {
                  return;
               }
               removeReady(param1,param2);
            }
            if(param2.updating)
            {
               param2.updateComplete.addOnce(param1.destroy);
            }
            else
            {
               param1.destroy();
            }
         }
      }
      
      public function getSystem(param1:Class, param2:Engine = null) : System
      {
         if(param2 == null)
         {
            param2 = _systemManager;
         }
         return param2.getSystem(param1);
      }
      
      public function hasSystem(param1:Class, param2:Group) : Boolean
      {
         var _loc3_:Class = ClassUtils.getClassByObject(param1);
         var _loc4_:System = param2.systemManager.getSystem(_loc3_);
         return LinkedList(_systems[param2]).has(_loc4_);
      }
      
      public function addSystem(param1:System, param2:int = 0, param3:Group = null, param4:Engine = null) : System
      {
         if(param3 == null)
         {
            param3 = defaultGroup;
         }
         if(param4 == null)
         {
            param4 = getSystemManager(param3);
         }
         var _loc6_:Class = ClassUtils.getClassByObject(param1);
         var _loc5_:System = param4.getSystem(_loc6_);
         if(_loc5_ == null)
         {
            this.shellApi.injector.injectInto(param1);
            param1.group = param3;
            param1.systemManager = param4;
            if(param2 > 0)
            {
               param4.addSystem(param1,param2);
            }
            else
            {
               param4.addSystem(param1,param1._defaultPriority);
            }
         }
         else
         {
            param1 = _loc5_;
         }
         if(!LinkedList(_systems[param3]).has(param1))
         {
            LinkedList(_systems[param3]).add(param1);
         }
         return param1;
      }
      
      public function addEntity(param1:Entity, param2:Group = null, param3:Engine = null) : void
      {
         if(param2 == null)
         {
            param2 = defaultGroup;
         }
         if(param3 == null)
         {
            param3 = getSystemManager(param2);
         }
         param1.group = param2;
         param1.add(new OwningGroup(param2));
         param3.addEntity(param1);
         LinkedList(_entities[param2]).add(param1);
      }
      
      public function removeSystem(param1:System, param2:Group = null, param3:Engine = null) : void
      {
         var _loc4_:LinkedList = null;
         if(param2 == null)
         {
            param2 = defaultGroup;
         }
         if(param3 == null)
         {
            param3 = getSystemManager(param2);
         }
         LinkedList(_systems[param2]).remove(param1);
         param3.removeSystem(param1);
         for each(var _loc5_:Group in _groups)
         {
            _loc4_ = _systems[_loc5_];
            _loc4_.remove(param1);
         }
         param1.group = null;
      }
      
      public function removeEntity(param1:Entity, param2:Group = null, param3:Engine = null) : void
      {
         var _loc6_:int = 0;
         var _loc8_:int = 0;
         var _loc4_:Children = null;
         if(param1 == null)
         {
            return;
         }
         if(param2 == null)
         {
            param2 = getOwningGroup(param1);
         }
         if(param3 == null)
         {
            param3 = getSystemManager(param2);
         }
         var _loc7_:Children = param1.get(Children);
         var _loc5_:Parent = param1.get(Parent);
         if(_loc7_ != null)
         {
            _loc6_ = int(_loc7_.children.length);
            _loc8_ = _loc6_ - 1;
            while(_loc8_ > -1)
            {
               removeEntity(_loc7_.children[_loc8_],param2,param3);
               _loc8_--;
            }
         }
         if(_loc5_ != null)
         {
            _loc4_ = _loc5_.parent.get(Children);
            if(_loc4_ != null)
            {
               _loc6_ = int(_loc4_.children.length);
               _loc8_ = _loc6_ - 1;
               while(_loc8_ > -1)
               {
                  if(_loc4_.children[_loc8_] == param1)
                  {
                     _loc4_.children.splice(_loc8_,1);
                     break;
                  }
                  _loc8_--;
               }
            }
         }
         LinkedList(_entities[param2]).remove(param1);
         param3.removeEntity(param1);
         param1.group = null;
      }
      
      public function addElement(param1:UIElement, param2:Group) : void
      {
         LinkedList(_elements[param2]).add(param1);
      }
      
      public function removeElement(param1:UIElement, param2:Group) : void
      {
         if(param1 != null)
         {
            UIElement(param1).destroy();
         }
         LinkedList(_elements[param2]).remove(param1);
      }
      
      public function removeAllElements(param1:Group) : void
      {
         var _loc3_:LinkedList = _elements[param1];
         var _loc2_:ILinkedListIterator = _loc3_.iterator() as ILinkedListIterator;
         while(_loc2_.hasNext())
         {
            removeElement(UIElement(_loc2_.next()),param1);
         }
         delete _elements[param1];
      }
      
      public function removeAllSystems(param1:Group = null, param2:Engine = null) : void
      {
         var _loc3_:ILinkedListIterator = null;
         var _loc4_:System = null;
         if(param1 == null)
         {
            param1 = defaultGroup;
         }
         if(param2 == null)
         {
            param2 = getSystemManager(param1);
         }
         var _loc5_:LinkedList = _systems[param1];
         if(_loc5_ != null)
         {
            _loc3_ = _loc5_.iterator() as ILinkedListIterator;
            while(_loc3_.hasNext())
            {
               _loc4_ = System(_loc3_.next());
               if(!isSystemInUse(_loc4_,param1))
               {
                  removeSystem(_loc4_,param1,param2);
               }
            }
            _loc3_ = null;
         }
         delete _systems[param1];
      }
      
      public function removeAllEntities(param1:Group = null, param2:Engine = null) : void
      {
         if(param1 == null)
         {
            param1 = defaultGroup;
         }
         if(param2 == null)
         {
            param2 = getSystemManager(param1);
         }
         var _loc4_:LinkedList = _entities[param1];
         var _loc3_:ILinkedListIterator = _loc4_.iterator() as ILinkedListIterator;
         while(_loc3_.hasNext())
         {
            removeEntity(Entity(_loc3_.next()),param1,param2);
         }
         _loc3_.remove();
         delete _entities[param1];
      }
      
      public function getEntityById(param1:String, param2:Group = null, param3:Entity = null) : Entity
      {
         var _loc6_:LinkedList = null;
         var _loc4_:ILinkedListIterator = null;
         var _loc7_:Object = null;
         var _loc5_:Id = null;
         if(param3)
         {
            return EntityUtils.getChildById(param3,param1);
         }
         if(param2 == null)
         {
            param2 = getOwningGroup(param3);
         }
         _loc6_ = _entities[param2];
         if(_loc6_ == null)
         {
            return null;
         }
         _loc4_ = _loc6_.iterator() as ILinkedListIterator;
         while(_loc4_.hasNext())
         {
            _loc7_ = _loc4_.next();
            _loc5_ = Entity(_loc7_).get(Id);
            if(_loc5_ != null)
            {
               if(_loc5_.id == param1)
               {
                  return Entity(_loc7_);
               }
            }
         }
         return null;
      }
      
      public function getChildComponents(param1:Entity, param2:*) : Array
      {
         var _loc3_:* = undefined;
         var _loc7_:Entity = null;
         var _loc6_:uint = 0;
         var _loc4_:Array = [];
         var _loc5_:Children = param1.get(Children);
         if(_loc5_ != null)
         {
            _loc6_ = 0;
            while(_loc6_ < _loc5_.children.length)
            {
               _loc7_ = _loc5_.children[_loc6_];
               _loc3_ = _loc7_.get(param2);
               if(_loc3_ != null)
               {
                  _loc4_.push(_loc3_);
               }
               _loc6_++;
            }
         }
         return _loc4_;
      }
      
      public function getGroupById(param1:String, param2:Group = null) : Group
      {
         for each(var _loc3_:Group in _groups)
         {
            if(_loc3_.id == param1)
            {
               if(param2 == null || isParent(_loc3_,param2) && !_loc3_.removalPending)
               {
                  return _loc3_;
               }
            }
         }
         return null;
      }
      
      public function hasGroup(param1:Group) : Boolean
      {
         for each(var _loc2_:Group in _groups)
         {
            if(_loc2_ == param1)
            {
               return true;
            }
         }
         return false;
      }
      
      public function isParent(param1:Group, param2:Group) : Boolean
      {
         if(param1.parent == param2)
         {
            return true;
         }
         if(param1.parent != null)
         {
            return isParent(param1.parent,param2);
         }
         return false;
      }
      
      override protected function destroy() : void
      {
         removeAll();
         super.destroy();
      }
      
      private function getOwningGroup(param1:Entity = null) : Group
      {
         if(param1 != null)
         {
            if(param1.group != null)
            {
               return param1.group;
            }
         }
         return defaultGroup;
      }
      
      private function getSystemManager(param1:Group) : Engine
      {
         if(param1 != null)
         {
            if(param1.systemManager != null)
            {
               return param1.systemManager;
            }
         }
         return _systemManager;
      }
      
      private function isSystemInUse(param1:System, param2:Group) : Boolean
      {
         var _loc4_:LinkedList = null;
         var _loc3_:ILinkedListIterator = null;
         var _loc6_:System = null;
         for each(var _loc5_:Group in _groups)
         {
            if(_loc5_ != param2)
            {
               _loc4_ = _systems[_loc5_];
               _loc3_ = _loc4_.iterator() as ILinkedListIterator;
               while(_loc3_.hasNext())
               {
                  _loc6_ = System(_loc3_.next());
                  if(_loc6_ == param1)
                  {
                     _loc3_ = null;
                     return true;
                  }
               }
            }
         }
         return false;
      }
      
      private function removeReady(param1:Group, param2:Engine) : void
      {
         if(param1 == defaultGroup)
         {
            this.defaultGroup = null;
         }
         if(param2 == null)
         {
            param2 = _systemManager;
         }
         removeAllSystems(param1,param2);
         removeAllEntities(param1,param2);
         removeAllElements(param1);
         delete _groups[param1];
         trace("GroupManager :: Group Removed : " + param1);
      }
      
      public function get systemManager() : Engine
      {
         return this._systemManager;
      }
   }
}


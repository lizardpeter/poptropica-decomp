class entity.EntityManager
{
   var _base;
   var _container;
   var _entities;
   var _eventManager;
   function EntityManager(container, base)
   {
      this._container = container;
      this._base = base;
      this._entities = new GroupManager();
      this._eventManager = new EventManager();
      mx.events.EventDispatcher.initialize(this);
   }
   function destroy()
   {
      this._eventManager.destroy();
      this._eventManager = null;
      this._container = null;
      this._base = null;
      this._entities.applyToAll("destroy");
      this._entities.deleteAllElements();
      this._entities = null;
   }
   function add(entity)
   {
      entity.id = this._entities.addElement(entity);
      return Number(entity.id);
   }
   function remove(entity)
   {
      this._entities.removeElement(entity.id,0);
      this._eventManager.removeAll(entity,entity.id);
      entity.destroy();
   }
   function applyToAll(method, args)
   {
      this._entities.applyToAll(method,args);
   }
   function getAll()
   {
      return this._entities.getAllElements();
   }
   function getByID(id)
   {
      return this._entities.getElementByID(id,0);
   }
   function setElementsPropertyValue(property, value)
   {
      this._entities.setElementsPropertyValue(0,property,value);
   }
   function removeAll()
   {
      var _loc3_ = this._entities.getAllElements();
      var _loc2_ = 0;
      while(_loc2_ < _loc3_.length)
      {
         this.remove(_loc3_[_loc2_]);
         _loc2_ = _loc2_ + 1;
      }
      this._entities.deleteAllElements();
   }
   function get container()
   {
      return this._container;
   }
   function get base()
   {
      return this._base;
   }
   function get entities()
   {
      return this._entities;
   }
   function get eventManager()
   {
      return this._eventManager;
   }
}

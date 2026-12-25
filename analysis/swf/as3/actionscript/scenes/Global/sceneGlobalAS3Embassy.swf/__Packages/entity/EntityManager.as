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
   function getElementsWithPropertyValue(property, value)
   {
      return this._entities.getElementsWithPropertyValue(0,property,value);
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
   function allocate(template, total)
   {
      var _loc4_;
      var _loc3_ = arguments.slice(2);
      var _loc7_ = new Array();
      var _loc6_ = 0;
      while(_loc6_ < total)
      {
         switch(_loc3_.length)
         {
            case 0:
               _loc4_ = new template();
               break;
            case 1:
               _loc4_ = new template(_loc3_[0]);
               break;
            case 2:
               _loc4_ = new template(_loc3_[0],_loc3_[1]);
               break;
            case 3:
               _loc4_ = new template(_loc3_[0],_loc3_[1],_loc3_[2]);
               break;
            case 4:
               _loc4_ = new template(_loc3_[0],_loc3_[1],_loc3_[2],_loc3_[3]);
               break;
            case 5:
               _loc4_ = new template(_loc3_[0],_loc3_[1],_loc3_[2],_loc3_[3],_loc3_[4]);
               break;
            case 6:
               _loc4_ = new template(_loc3_[0],_loc3_[1],_loc3_[2],_loc3_[3],_loc3_[4],_loc3_[5]);
         }
         _loc7_.push(_loc4_);
         this.add(_loc4_);
         _loc6_ = _loc6_ + 1;
      }
      return _loc7_;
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
   function get total()
   {
      return this._entities.getTotalGroupElements(0);
   }
}

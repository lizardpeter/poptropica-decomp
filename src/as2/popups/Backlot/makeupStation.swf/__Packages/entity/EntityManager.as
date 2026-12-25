class entity.EntityManager
{
   function EntityManager(container, base) /*: 4 3 2 */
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
      entity.__set__id(this._entities.addElement(entity));
      return Number(entity.__get__id());
   }
   function remove(entity)
   {
      this._entities.removeElement(entity.__get__id(), 0);
      this._eventManager.removeAll(entity, entity.__get__id());
      entity.destroy();
   }
   function applyToAll(method, args) /*: 4 3 2 */
   {
      this._entities.applyToAll(method, args);
   }
   function getAll()
   {
      return this._entities.getAllElements();
   }
   function getByID(id)
   {
      return this._entities.getElementByID(id, 0);
   }
   function setElementsPropertyValue(property, value) /*: 4 3 2 */
   {
      this._entities.setElementsPropertyValue(0, property, value);
   }
   function getElementsWithPropertyValue(property, value) /*: 4 3 2 */
   {
      return this._entities.getElementsWithPropertyValue(0, property, value);
   }
   function removeAll()
   {
      var _loc3_ = this._entities.getAllElements();
      for(var _loc2_ = 0; _loc2_ < _loc3_.length; _loc2_++)
      {
         this.remove(_loc3_[_loc2_]);
      }
      this._entities.deleteAllElements();
   }
   function allocate(template, total)
   {
      var _loc4_ = undefined;
      var _loc3_ = arguments.slice(2);
      var _loc7_ = new Array();
      for(var _loc6_ = 0; _loc6_ < total; _loc6_++)
      {
         switch(_loc3_.length)
         {
            case 0:
               _loc4_ = new template[undefined]();
               break;
            case 1:
               _loc4_ = new template[undefined](_loc3_[0]);
               break;
            case 2:
               _loc4_ = new template[undefined](_loc3_[0], _loc3_[1]);
               break;
            case 3:
               _loc4_ = new template[undefined](_loc3_[0], _loc3_[1], _loc3_[2]);
               break;
            case 4:
               _loc4_ = new template[undefined](_loc3_[0], _loc3_[1], _loc3_[2], _loc3_[3]);
               break;
            case 5:
               _loc4_ = new template[undefined](_loc3_[0], _loc3_[1], _loc3_[2], _loc3_[3], _loc3_[4]);
               break;
            case 6:
               _loc4_ = new template[undefined](_loc3_[0], _loc3_[1], _loc3_[2], _loc3_[3], _loc3_[4], _loc3_[5]);
               break;
         }
         _loc7_.push(_loc4_);
         this.add(_loc4_);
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

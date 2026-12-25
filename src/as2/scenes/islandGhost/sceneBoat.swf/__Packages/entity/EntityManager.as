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
   function removeAll()
   {
      var _loc3_ = this._entities.getAllElements();
      for(var _loc2_ = 0; _loc2_ < _loc3_.length; _loc2_++)
      {
         this.remove(_loc3_[_loc2_]);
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

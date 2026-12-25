class entity.Entity
{
   var _id;
   var _type;
   var _x;
   var _y;
   var _active = true;
   function Entity(x, y)
   {
      this._x = x;
      this._y = y;
   }
   function destroy()
   {
   }
   function get active()
   {
      return this._active;
   }
   function set active(active)
   {
      this._active = active;
   }
   function get x()
   {
      return this._x;
   }
   function set x(x)
   {
      this._x = x;
   }
   function get y()
   {
      return this._y;
   }
   function set y(y)
   {
      this._y = y;
   }
   function get type()
   {
      return this._type;
   }
   function set type(type)
   {
      this._type = type;
   }
   function get id()
   {
      return this._id;
   }
   function set id(id)
   {
      this._id = id;
   }
}

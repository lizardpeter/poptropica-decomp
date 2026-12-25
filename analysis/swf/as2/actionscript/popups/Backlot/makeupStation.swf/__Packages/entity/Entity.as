class entity.Entity
{
   var _id;
   var _x;
   var _y;
   function Entity(x, y)
   {
      this._x = x;
      this._y = y;
   }
   function destroy()
   {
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
   function get id()
   {
      return this._id;
   }
   function set id(id)
   {
      this._id = id;
   }
}

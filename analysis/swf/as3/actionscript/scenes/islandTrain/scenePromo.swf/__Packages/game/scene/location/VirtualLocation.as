class game.scene.location.VirtualLocation implements game.scene.location.ILocation
{
   var _id;
   var _type;
   var _x;
   var _y;
   function VirtualLocation()
   {
   }
   function get type()
   {
      return this._type;
   }
   function set type(type)
   {
      this._type = type;
   }
   function get x()
   {
      return this._x;
   }
   function get y()
   {
      return this._y;
   }
   function set x(x)
   {
      this._x = x;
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

class game.scene.location.Location implements game.scene.location.ILocation
{
   var _animationClip;
   var _clip;
   var _id;
   var _label;
   var _name;
   var _type;
   function Location(clip)
   {
      this._clip = clip;
      mx.events.EventDispatcher.initialize(this);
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
      return this._clip._x;
   }
   function get y()
   {
      return this._clip._y;
   }
   function set x(x)
   {
      this._clip._x = x;
   }
   function set y(y)
   {
      this._clip._y = y;
   }
   function get id()
   {
      return this._id;
   }
   function set id(id)
   {
      this._id = id;
   }
   function get name()
   {
      return this._name;
   }
   function set name(name)
   {
      this._name = name;
   }
   function get label()
   {
      return this._label;
   }
   function set label(label)
   {
      this._label = label;
   }
   function get animationClip()
   {
      return this._animationClip;
   }
   function set animationClip(clip)
   {
      this._animationClip = clip;
   }
}

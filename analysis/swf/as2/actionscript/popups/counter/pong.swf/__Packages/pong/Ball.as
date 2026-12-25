class pong.Ball extends MovieClip
{
   var _bonus = false;
   function Ball()
   {
      super();
   }
   function get bonus()
   {
      return this._bonus;
   }
   function set bonus(value)
   {
      this._bonus = value;
   }
}

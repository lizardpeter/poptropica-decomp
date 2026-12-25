class Helicopter extends MovieClip
{
   var heli;
   function Helicopter()
   {
      super();
   }
   function init(h)
   {
      this.heli = h;
   }
   function onRollOver()
   {
      _root.useArrow();
   }
   function onPress()
   {
      this.play();
      this.heli.play();
   }
}

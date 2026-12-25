class PlayOnPress extends MovieClip
{
   function PlayOnPress()
   {
      super();
   }
   function onRollOver()
   {
      _root.useArrow();
   }
   function onPress()
   {
      this.play();
   }
}

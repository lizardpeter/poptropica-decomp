class character.Contestant extends entity.character.Character
{
   function Contestant(clip)
   {
      super(clip);
   }
   function setup()
   {
      super.setup();
      super.__get__clip().createBackPlayer();
      delete this.__get__clip().onRollOver;
      delete this.__get__clip().onPress;
   }
}

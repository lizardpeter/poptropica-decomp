class character.Contestant extends entity.character.Character
{
   var clip;
   function Contestant(clip)
   {
      super(clip);
   }
   function setup()
   {
      super.setup();
      super.clip.createBackPlayer();
      delete this.clip.onRollOver;
      delete this.clip.onPress;
   }
}

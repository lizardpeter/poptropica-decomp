class entity.character.Player extends entity.character.Character
{
   function Player(clip)
   {
      super(clip);
   }
   function setup()
   {
      super.setup();
      super.clip.createBackPlayer();
      super.syncLookFromAvatar();
   }
}

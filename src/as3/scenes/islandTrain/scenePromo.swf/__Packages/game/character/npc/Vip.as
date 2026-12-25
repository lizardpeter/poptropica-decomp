class game.character.npc.Vip extends game.character.npc.Guest
{
   function Vip(clip)
   {
      super(clip);
      super.__set__type(game.character.CharacterType.VIP);
   }
   function setup()
   {
      super.setup();
   }
   function get reward()
   {
      return this._reward;
   }
   function set reward(reward)
   {
      this._reward = reward;
   }
   function get vipType()
   {
      return this._vipType;
   }
   function set vipType(vipType)
   {
      this._vipType = vipType;
   }
}

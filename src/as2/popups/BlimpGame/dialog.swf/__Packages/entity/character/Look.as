class entity.character.Look
{
   function Look(look, npcFormat) /*: 4 3 2 */
   {
      this._look = look;
      this._npcFormat = npcFormat;
   }
   function get fullLook()
   {
      return this._look;
   }
   function set fullLook(look)
   {
      this._look = look;
   }
   function get npcFormat()
   {
      return this._npcFormat;
   }
}

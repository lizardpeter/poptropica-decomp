class ClueResponse extends ClueObject
{
   function ClueResponse(char, seqList)
   {
      super();
      this.npc = char;
      this.sequence = seqList;
   }
   function getSequence()
   {
      return this.sequence;
   }
}

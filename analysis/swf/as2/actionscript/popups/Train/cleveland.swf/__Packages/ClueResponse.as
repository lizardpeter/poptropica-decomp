class ClueResponse extends ClueObject
{
   var npc;
   var sequence;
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

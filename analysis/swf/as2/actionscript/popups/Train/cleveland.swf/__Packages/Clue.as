class Clue extends ClueObject
{
   var clueId;
   var clueName;
   var clueState;
   var displayName;
   var graphic;
   var responses;
   static var CLUE_DEFAULT = "default";
   static var CLUE_PLAYER = "player";
   static var CLUE_UNKNOWN = 0;
   static var CLUE_FOUND = 1;
   static var CLUE_ACTIVE = 2;
   function Clue(attrs, resps)
   {
      super();
      this.clueState = CLUE_UNKNOWN;
      this.clueId = Number(attrs.id);
      this.clueName = attrs.name;
      this.displayName = attrs.displayName;
      this.graphic = attrs.graphic;
      this.responses = resps;
   }
   function getResponse(npc)
   {
      if(this.responses[npc] != null)
      {
         return this.responses[npc];
      }
      if(this.responses[CLUE_DEFAULT] != null)
      {
         return this.responses[CLUE_DEFAULT];
      }
      return this.responses[CLUE_PLAYER];
   }
   function getResponses()
   {
      return this.responses;
   }
   function getGraphic()
   {
      return this.graphic;
   }
   function getName()
   {
      return this.clueName;
   }
   function getDisplayName()
   {
      return this.displayName;
   }
   function getID()
   {
      return this.clueId;
   }
   function isActive()
   {
      return (this.clueState & CLUE_ACTIVE) != 0;
   }
   function isFound()
   {
      return (this.clueState & CLUE_FOUND) != 0;
   }
   function getState()
   {
      return this.clueState;
   }
   function setState(code)
   {
      this.clueState |= code;
   }
   function clearState(code)
   {
      this.clueState &= ~code;
   }
}

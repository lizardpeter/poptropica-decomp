class ClueParser
{
   static var CLUE_NODE = "Clue";
   static var RESPONSE_NODE = "Response";
   static var ACTION_NODE = "Action";
   static var SAY_NODE = "SayText";
   function ClueParser(clueObject)
   {
      this.clues = clueObject;
   }
   function doParse(xmlRoot)
   {
      var _loc2_ = undefined;
      var _loc3_ = undefined;
      this.clues.length = xmlRoot.childNodes.length;
      for(_loc2_ = xmlRoot.firstChild; _loc2_ != null; _loc2_ = _loc2_.nextSibling)
      {
         _loc3_ = _loc2_.nodeName;
         if(_loc3_ == ClueParser.CLUE_NODE)
         {
            this.clues[Number(_loc2_.attributes.id)] = this.parseClue(_loc2_);
         }
      }
   }
   function parseClue(clueNode)
   {
      var _loc3_ = {};
      for(var _loc2_ = clueNode.firstChild; _loc2_ != null; _loc2_ = _loc2_.nextSibling)
      {
         if(_loc2_.nodeName == ClueParser.RESPONSE_NODE)
         {
            _loc3_[_loc2_.attributes.npc] = this.parseResponse(_loc2_);
         }
      }
      return new Clue(clueNode.attributes, _loc3_);
   }
   function parseResponse(responseNode)
   {
      var _loc3_ = [];
      for(var _loc2_ = responseNode.firstChild; _loc2_ != null; _loc2_ = _loc2_.nextSibling)
      {
         if(_loc2_.nodeName == ClueParser.ACTION_NODE)
         {
            _loc3_.push(this.parseAction(_loc2_));
         }
         else if(_loc2_.nodeName == ClueParser.SAY_NODE)
         {
            _loc3_.push(this.parseSay(_loc2_));
         }
      }
      return new ClueResponse(responseNode.attributes.npc, _loc3_);
   }
   function parseAction(n)
   {
      return new Action(n.attributes.type, n.attributes.data);
   }
   function parseSay(n)
   {
      return new SayText(n.attributes.type, MyXML.GetNodeText(n));
   }
}

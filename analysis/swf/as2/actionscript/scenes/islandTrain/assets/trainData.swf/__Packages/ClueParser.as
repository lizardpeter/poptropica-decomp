class ClueParser
{
   var clues;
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
      var _loc2_;
      var _loc3_;
      this.clues.length = xmlRoot.childNodes.length;
      _loc2_ = xmlRoot.firstChild;
      while(_loc2_ != null)
      {
         _loc3_ = _loc2_.nodeName;
         if(_loc3_ == CLUE_NODE)
         {
            this.clues[Number(_loc2_.attributes.id)] = this.parseClue(_loc2_);
         }
         _loc2_ = _loc2_.nextSibling;
      }
   }
   function parseClue(clueNode)
   {
      var _loc3_ = {};
      var _loc2_ = clueNode.firstChild;
      while(_loc2_ != null)
      {
         if(_loc2_.nodeName == RESPONSE_NODE)
         {
            _loc3_[_loc2_.attributes.npc] = this.parseResponse(_loc2_);
         }
         _loc2_ = _loc2_.nextSibling;
      }
      return new Clue(clueNode.attributes,_loc3_);
   }
   function parseResponse(responseNode)
   {
      var _loc3_ = [];
      var _loc2_ = responseNode.firstChild;
      while(_loc2_ != null)
      {
         if(_loc2_.nodeName == ACTION_NODE)
         {
            _loc3_.push(this.parseAction(_loc2_));
         }
         else if(_loc2_.nodeName == SAY_NODE)
         {
            _loc3_.push(this.parseSay(_loc2_));
         }
         _loc2_ = _loc2_.nextSibling;
      }
      return new ClueResponse(responseNode.attributes.npc,_loc3_);
   }
   function parseAction(n)
   {
      return new Action(n.attributes.type,n.attributes.data);
   }
   function parseSay(n)
   {
      return new SayText(n.attributes.type,MyXML.GetNodeText(n));
   }
}

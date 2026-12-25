class QuizData
{
   var categories;
   var client;
   var finals;
   var xmlRoot;
   static var DATA_URL = "./scenes/islandGameShow/assets/trivia_noItalics.xml";
   function QuizData(user)
   {
      this.client = user;
      this.xmlRoot = new MyXML(this,this.xmlReady);
   }
   function loadData()
   {
      this.xmlRoot.load(DATA_URL);
   }
   function xmlReady(success)
   {
      if(success == false)
      {
         _root.trc("could not load xml");
         return undefined;
      }
      this.parseXML();
   }
   function parseXML()
   {
      var _loc3_ = this.xmlRoot.firstChild;
      this.categories = [];
      this.finals = [];
      var _loc2_ = _loc3_.firstChild;
      while(_loc2_ != null)
      {
         if(_loc2_.nodeName == "Category")
         {
            this.categories.push(this.parseCategory(_loc2_,false));
         }
         else if(_loc2_.nodeName == "FinalCategory")
         {
            this.finals.push(this.parseCategory(_loc2_,true));
         }
         _loc2_ = _loc2_.nextSibling;
      }
      this.client.quizReady(this.categories,this.finals);
   }
   function getCategories()
   {
      return this.categories;
   }
   function getFinals()
   {
      return this.finals;
   }
   function parseCategory(catNode, isFinal)
   {
      var _loc3_ = [];
      var _loc2_ = catNode.firstChild;
      while(_loc2_ != null)
      {
         _loc3_.push(this.parseQuestion(_loc2_));
         _loc2_ = _loc2_.nextSibling;
      }
      if(isFinal == false)
      {
         return new Category(catNode.attributes.name,_loc3_);
      }
      return new FinalCategory(catNode.attributes.name,_loc3_);
   }
   function parseQuestion(qNode)
   {
      var _loc2_ = new Question();
      var _loc3_ = [];
      if(qNode.attributes.difficulty != null)
      {
         _loc2_.difficulty = Number(qNode.attributes.difficulty);
      }
      if(qNode.attributes.noshuffle == "true")
      {
         _loc2_.noShuffle = true;
      }
      else
      {
         _loc2_.noShuffle = false;
      }
      var _loc1_ = qNode.firstChild;
      while(_loc1_ != null)
      {
         if(_loc1_.nodeName == "Prompt")
         {
            _loc2_.prompt = MyXML.GetNodeText(_loc1_);
         }
         else if(_loc1_.nodeName == "Response")
         {
            _loc3_.push(new Response(MyXML.GetNodeText(_loc1_),Boolean(_loc1_.attributes.answer)));
         }
         _loc1_ = _loc1_.nextSibling;
      }
      _loc2_.responses = _loc3_;
      return _loc2_;
   }
}

class quiz.QuizData
{
   var _questions;
   var _xmlLoader;
   var dispatchEvent;
   var _path = "scenes/islandGameShow/assets/trivia_noItalics.xml";
   function QuizData()
   {
      this._xmlLoader = new quiz.XmlLoader();
      this._xmlLoader.addEventListener("Loaded",Delegate.create(this,this.loaded));
      this._questions = new Array();
      mx.events.EventDispatcher.initialize(this);
   }
   function load()
   {
      this._xmlLoader.load(this._path);
   }
   function loaded(event)
   {
      this.parse();
      this.dispatchEvent({type:"Loaded"});
   }
   function parse()
   {
      var _loc5_ = this._xmlLoader.xml;
      var _loc2_ = _loc5_.firstChild.childNodes;
      var _loc3_;
      for(var _loc4_ in _loc2_)
      {
         _loc3_ = _loc2_[_loc4_];
         this.addCategory(_loc3_);
      }
   }
   function addCategory(category)
   {
      var _loc6_ = category.childNodes;
      var _loc3_;
      var _loc4_;
      var _loc5_;
      var _loc2_;
      for(var _loc8_ in _loc6_)
      {
         _loc3_ = _loc6_[_loc8_].childNodes;
         _loc4_ = new quiz.Question(_loc3_[0].firstChild.nodeValue,category.attributes.name,_loc6_[_loc8_].attributes.difficulty);
         if(category.nodeName == "FinalCategory")
         {
            _loc4_.final = true;
         }
         _loc2_ = 1;
         while(_loc2_ < _loc3_.length)
         {
            _loc5_ = new quiz.Answer(_loc3_[_loc2_].firstChild.nodeValue,_loc3_[_loc2_].attributes.answer);
            _loc4_.addAnswer(_loc5_);
            _loc2_ = _loc2_ + 1;
         }
         this._questions.push(_loc4_);
      }
   }
   function get questions()
   {
      return this._questions;
   }
}

class quiz.QuizData
{
   var _path = "scenes/islandGameShow/assets/trivia_noItalics.xml";
   function QuizData()
   {
      this._xmlLoader = new quiz.XmlLoader();
      this._xmlLoader.addEventListener("Loaded", Delegate.create(this, this.loaded));
      this._questions = new Array();
      mx.events.EventDispatcher.initialize(this);
   }
   function load()
   {
      this._xmlLoader.load(this._path);
   }
   function loaded(event) /*: 3 0 */
   {
      this.parse();
      this.dispatchEvent({type: "Loaded"});
   }
   function parse()
   {
      var _loc5_ = this._xmlLoader.__get__xml();
      var _loc2_ = _loc5_.firstChild.childNodes;
      var _loc3_ = undefined;
      for(var _loc4_ in _loc2_)
      {
         _loc3_ = _loc2_[_loc4_];
         this.addCategory(_loc3_);
      }
   }
   function addCategory(category)
   {
      var _loc6_ = category.childNodes;
      var _loc3_ = undefined;
      var _loc4_ = undefined;
      var _loc5_ = undefined;
      for(var _loc8_ in _loc6_)
      {
         _loc3_ = _loc6_[_loc8_].childNodes;
         _loc4_ = new quiz.Question(_loc3_[0].firstChild.nodeValue, category.attributes.name, _loc6_[_loc8_].attributes.difficulty);
         if(category.nodeName == "FinalCategory")
         {
            _loc4_.__set__final(true);
         }
         for(_loc2_ = 1; _loc2_ < _loc3_.length; _loc2_++)
         {
            _loc5_ = new quiz.Answer(_loc3_[_loc2_].firstChild.nodeValue, _loc3_[_loc2_].attributes.answer);
            _loc4_.addAnswer(_loc5_);
         }
         this._questions.push(_loc4_);
      }
   }
   function get questions()
   {
      return this._questions;
   }
}

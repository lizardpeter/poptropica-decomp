class ErrorOutput
{
   function ErrorOutput()
   {
   }
   static function displayError(parentContainer, errorText)
   {
      var _loc2_ = new TextFormat(null, 18, 16777215);
      var _loc1_ = parentContainer.createTextField("errorTF", parentContainer.getNextHighestDepth(), 0, 0, 670, 340);
      _loc1_.setNewTextFormat(_loc2_);
      _loc1_.wordWrap = true;
      _loc1_.text = errorText;
   }
}

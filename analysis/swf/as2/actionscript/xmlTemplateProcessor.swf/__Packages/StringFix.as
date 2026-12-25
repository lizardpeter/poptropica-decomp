class StringFix
{
   function StringFix()
   {
   }
   static function fixString(stringToFilter)
   {
      stringToFilter = stringToFilter.split("&quot;").join("\"");
      stringToFilter = stringToFilter.split("&apos;").join("\'");
      stringToFilter = stringToFilter.split("&amp;").join("&");
      stringToFilter = stringToFilter.split("[PARAGRAPH_BREAK]").join("\n\n");
      stringToFilter = stringToFilter.split("[LINE_BREAK]").join("\n");
      return stringToFilter;
   }
   static function convertToArray(stringToFilter)
   {
      var _loc2_ = stringToFilter.split(",");
      var _loc1_ = 0;
      while(_loc1_ < _loc2_.length)
      {
         _loc2_[_loc1_] = fixString(_loc2_[_loc1_]);
         _loc1_ = _loc1_ + 1;
      }
      return _loc2_;
   }
}

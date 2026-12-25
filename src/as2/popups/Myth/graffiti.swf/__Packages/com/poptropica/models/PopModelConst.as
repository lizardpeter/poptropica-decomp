class com.poptropica.models.PopModelConst
{
   static var _gameplayWidth = 640;
   static var _gameplayHeight = 480;
   function PopModelConst()
   {
   }
   static function get gameplayWidth()
   {
      return com.poptropica.models.PopModelConst._gameplayWidth;
   }
   static function get gameplayHeight()
   {
      return com.poptropica.models.PopModelConst._gameplayHeight;
   }
   static function set gameplayWidth(w)
   {
      com.poptropica.models.PopModelConst._gameplayWidth = w;
   }
   static function set gameplayHeight(h)
   {
      com.poptropica.models.PopModelConst._gameplayHeight = h;
   }
   static function set state(h)
   {
      com.poptropica.models.PopModelConst._state = h;
   }
   static function get state()
   {
      return com.poptropica.models.PopModelConst._state;
   }
   static function set island(h)
   {
      com.poptropica.models.PopModelConst._island = h;
   }
   static function get island()
   {
      return com.poptropica.models.PopModelConst._island;
   }
   static function set roomName(h)
   {
      com.poptropica.models.PopModelConst._roomName = h;
   }
   static function get roomName()
   {
      return com.poptropica.models.PopModelConst._roomName;
   }
   static function set dbID(h)
   {
      com.poptropica.models.PopModelConst._dbID = h;
   }
   static function get dbID()
   {
      return com.poptropica.models.PopModelConst._dbID;
   }
   static function set prefix(h)
   {
      com.poptropica.models.PopModelConst._prefix = h;
   }
   static function get prefix()
   {
      return com.poptropica.models.PopModelConst._prefix;
   }
   static function set poptropicaUser(h)
   {
      com.poptropica.models.PopModelConst._poptropicaUser = h;
   }
   static function get poptropicaUser()
   {
      return com.poptropica.models.PopModelConst._poptropicaUser;
   }
}

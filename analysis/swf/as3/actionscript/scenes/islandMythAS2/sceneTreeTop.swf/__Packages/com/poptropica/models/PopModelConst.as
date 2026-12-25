class com.poptropica.models.PopModelConst
{
   static var _dbID;
   static var _island;
   static var _poptropicaUser;
   static var _prefix;
   static var _roomName;
   static var _state;
   static var _gameplayWidth = 640;
   static var _gameplayHeight = 480;
   function PopModelConst()
   {
   }
   static function get gameplayWidth()
   {
      return _gameplayWidth;
   }
   static function get gameplayHeight()
   {
      return _gameplayHeight;
   }
   static function set gameplayWidth(w)
   {
      _gameplayWidth = w;
   }
   static function set gameplayHeight(h)
   {
      _gameplayHeight = h;
   }
   static function set state(h)
   {
      _state = h;
   }
   static function get state()
   {
      return _state;
   }
   static function set island(h)
   {
      _island = h;
   }
   static function get island()
   {
      return _island;
   }
   static function set roomName(h)
   {
      _roomName = h;
   }
   static function get roomName()
   {
      return _roomName;
   }
   static function set dbID(h)
   {
      _dbID = h;
   }
   static function get dbID()
   {
      return _dbID;
   }
   static function set prefix(h)
   {
      _prefix = h;
   }
   static function get prefix()
   {
      return _prefix;
   }
   static function set poptropicaUser(h)
   {
      _poptropicaUser = h;
   }
   static function get poptropicaUser()
   {
      return _poptropicaUser;
   }
}

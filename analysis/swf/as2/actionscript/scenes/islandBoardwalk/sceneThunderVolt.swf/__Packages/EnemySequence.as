class EnemySequence
{
   var _sequence;
   var _wave = 0;
   var _index = 0;
   function EnemySequence()
   {
      this._sequence = new Array();
   }
   function next()
   {
      var _loc2_ = this._sequence[this._wave][this._index];
      if(_loc2_ == undefined)
      {
         return null;
      }
      this._index = this._index + 1;
      return _loc2_;
   }
   function add(wave, group)
   {
      if(this._sequence[wave] == undefined)
      {
         this._sequence[wave] = new Array();
      }
      this._sequence[wave].push(group);
   }
   function set wave(wave)
   {
      this._wave = wave;
      this._index = 0;
   }
}

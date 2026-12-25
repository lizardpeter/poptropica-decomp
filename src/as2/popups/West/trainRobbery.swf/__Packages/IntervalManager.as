class IntervalManager
{
   static var intervalIDs = new Object();
   function IntervalManager()
   {
   }
   static function setInterval(name, path, functionName, interval, args)
   {
      if(IntervalManager.intervalIDs[name] != undefined)
      {
         IntervalManager.clearInterval(name);
      }
      IntervalManager.intervalIDs[name] = _global.setInterval(path, functionName, interval, args);
   }
   static function setTimeout(name, path, functionName, interval, args)
   {
      if(IntervalManager.intervalIDs[name] != undefined)
      {
         IntervalManager.clearInterval(name);
      }
      IntervalManager.intervalIDs[name] = _global.setTimeout(path, functionName, interval, args);
   }
   static function clearInterval(name)
   {
      _global.clearInterval(IntervalManager.intervalIDs[name]);
      delete IntervalManager.intervalIDs[name];
   }
}

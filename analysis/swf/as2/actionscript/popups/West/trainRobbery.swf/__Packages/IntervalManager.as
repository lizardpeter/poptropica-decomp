class IntervalManager
{
   static var intervalIDs = new Object();
   function IntervalManager()
   {
   }
   static function setInterval(name, path, functionName, interval, args)
   {
      if(intervalIDs[name] != undefined)
      {
         clearInterval(name);
      }
      intervalIDs[name] = _global.setInterval(path,functionName,interval,args);
   }
   static function setTimeout(name, path, functionName, interval, args)
   {
      if(intervalIDs[name] != undefined)
      {
         clearInterval(name);
      }
      intervalIDs[name] = _global.setTimeout(path,functionName,interval,args);
   }
   static function clearInterval(name)
   {
      _global.clearInterval(intervalIDs[name]);
      delete intervalIDs[name];
   }
}

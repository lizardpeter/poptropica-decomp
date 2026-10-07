// Reconstructed from original AVM1 bytecode in char.swf.
// These functions run in the avatar/player runtime context.
// Semantic reconstruction: persistent schema and state transitions are recovered.
// Original source layout, helper factoring, and network callback names may differ.

function ensureIslandArray(root:Object, island:String):Array {
    if (root[island] == undefined) {
        root[island] = new Array();
    }
    return root[island];
}

function checkItem(item:Number, island:String):Boolean {
    if (island == undefined) {
        island = _root.island;
    }

    var inventory:Object = FunBrain_so.data.inventory;
    if (inventory == undefined || inventory[island] == undefined) {
        return false;
    }

    var items:Array = inventory[island];
    for (var i:Number = 0; i < items.length; ++i) {
        if (items[i] == item) {
            return true;
        }
    }
    return false;
}

function getItem(item:Number, island:String, onlyLocal:Boolean):Void {
    if (island == undefined) {
        island = _root.island;
    }

    if (FunBrain_so.data.inventory == undefined) {
        FunBrain_so.data.inventory = new Object();
    }

    var items:Array = ensureIslandArray(FunBrain_so.data.inventory, island);
    if (!checkItem(item, island)) {
        items.push(item);
    }

    FunBrain_so.flush();

    // The retail client mirrors acquisition to the legacy PHP service when
    // account-backed state is active. onlyLocal suppresses that mirror.
    if (!onlyLocal && _root.registered) {
        // Recovered service family includes /add_item.php and item-description
        // retrieval. Exact request construction remains in the network layer.
        mirrorAddedItemToServer(item, island);
    }

    // Medallions are normal inventory items with an additional completion
    // side effect. For Early Poptropica this comparison is item == 1001.
    if (item == getIslandMedallionID(island)) {
        sendFinishedIsland(island);

        if (FunBrain_so.data.islandCompletions == undefined) {
            FunBrain_so.data.islandCompletions = new Object();
        }
        if (FunBrain_so.data.islandCompletions[island] == undefined) {
            FunBrain_so.data.islandCompletions[island] = 0;
        }

        FunBrain_so.data.islandCompletions[island] += 1;
        FunBrain_so.flush();
    }
}

function deleteItem(item:Number, island:String):Void {
    if (island == undefined) {
        island = _root.island;
    }

    if (FunBrain_so.data.inventory != undefined &&
        FunBrain_so.data.inventory[island] != undefined) {
        var items:Array = FunBrain_so.data.inventory[island];
        for (var i:Number = items.length - 1; i >= 0; --i) {
            if (items[i] == item) {
                items.splice(i, 1);
                break;
            }
        }
    }

    if (FunBrain_so.data.removedItems == undefined) {
        FunBrain_so.data.removedItems = new Object();
    }

    var removed:Array = ensureIslandArray(FunBrain_so.data.removedItems, island);
    removed.push(item);
    FunBrain_so.flush();

    if (_root.registered) {
        // Retail mirror: /remove_item.php
        mirrorRemovedItemToServer(item, island);
    }
}

function checkEvent(eventName:String, island:String):Boolean {
    if (island == undefined) {
        island = _root.island;
    }

    var completed:Object = FunBrain_so.data.completedEvents;
    if (completed == undefined || completed[island] == undefined) {
        return false;
    }

    var events:Array = completed[island];
    for (var i:Number = 0; i < events.length; ++i) {
        if (events[i] == eventName) {
            return true;
        }
    }
    return false;
}

function completeEvent(
    eventName:String,
    island:String,
    callback:Function
):Void {
    if (island == undefined) {
        island = _root.island;
    }

    // The retail path is idempotent.
    if (checkEvent(eventName, island)) {
        if (callback != undefined) {
            callback();
        }
        return;
    }

    if (FunBrain_so.data.completedEvents == undefined) {
        FunBrain_so.data.completedEvents = new Object();
    }

    var events:Array =
        ensureIslandArray(FunBrain_so.data.completedEvents, island);
    events.push(eventName);
    FunBrain_so.flush();

    if (_root.registered) {
        // Retail mirror: /save_event.php
        mirrorCompletedEventToServer(eventName, island, callback);
    } else if (callback != undefined) {
        callback();
    }
}

function hideObtainedItems():Void {
    var island:String = _root.island;
    var hidden:Object = new Object();

    if (FunBrain_so.data.inventory != undefined &&
        FunBrain_so.data.inventory[island] != undefined) {
        var owned:Array = FunBrain_so.data.inventory[island];
        for (var i:Number = 0; i < owned.length; ++i) {
            hidden[owned[i]] = true;
        }
    }

    if (FunBrain_so.data.removedItems != undefined &&
        FunBrain_so.data.removedItems[island] != undefined) {
        var removed:Array = FunBrain_so.data.removedItems[island];
        for (var j:Number = 0; j < removed.length; ++j) {
            hidden[removed[j]] = true;
        }
    }

    for (var key:String in hidden) {
        var item:Number = Number(key);

        // Both naming conventions occur in preserved scene SWFs.
        var clip:MovieClip = _root.camera.scene["_item" + item];
        if (clip == undefined) {
            clip = _root.camera.scene["item" + item];
        }

        if (clip != undefined) {
            clip._visible = false;
            clip.id = undefined;
            clip.removeMovieClip();
        }
    }
}

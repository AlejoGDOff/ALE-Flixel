package ale.flx.system.assets;

typedef AleAssetsConfig<T> = {
    ?suffix:String,
    ?prefix:String,
    ?check:Bool,
    ?cache:Map<String, AleAssetsCache<T>>,
    ?forceCleaning:Bool,
    get:String -> Null<Array<Dynamic>> -> T
}
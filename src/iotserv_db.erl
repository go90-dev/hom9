-module(iotserv_db).
-export([init/0, add/5, delete/1, change/2, lookup/1]).

init() ->
    ets:new(iotserv_ets, [set, named_table, public]),
    try
        {ok, Config} = file:read_file("config/config.json"),
        #{<<"dets_path">> := DetsPath} = jsx:decode(Config, [return_maps]),
        FilePath = binary_to_list(DetsPath),
        filelib:ensure_dir(FilePath),
        dets:open_file(iotserv_dets, [{file, FilePath}, {type, set}])
    catch
        _:_ -> ok
    end,
    ok.

add(Id, Name, Address, Temp, Indicators) ->
    Device = #{id => Id, name => Name, address => Address,
               temperature => Temp, indicators => Indicators},
    ets:insert(iotserv_ets, {Id, Device}),
    try
        dets:insert(iotserv_dets, {Id, Device})
    catch
        _:_ -> ok
    end,
    ok.

delete(Id) ->
    ets:delete(iotserv_ets, Id),
    try
        dets:delete(iotserv_dets, Id)
    catch
        _:_ -> ok
    end,
    ok.

change(Id, Updates) ->
    case ets:lookup(iotserv_ets, Id) of
        [{Id, Device}] ->
            NewDevice = maps:merge(Device, maps:from_list(Updates)),
            ets:insert(iotserv_ets, {Id, NewDevice}),
            try
                dets:insert(iotserv_dets, {Id, NewDevice})
            catch
                _:_ -> ok
            end,
            ok;
        [] -> 
            {error, not_found}
    end.

lookup(Id) ->
    case ets:lookup(iotserv_ets, Id) of
        [{Id, Device}] -> 
            {ok, Device};
        [] -> 
            {error, not_found}
    end.

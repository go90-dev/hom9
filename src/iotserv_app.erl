-module(iotserv_app).
-behaviour(application).
-export([start/2, stop/1]).

start(_StartType, _StartArgs) ->
    {ok, Config} = file:read_file("config/config.json"),
    io:format("Starting iotserv with config: ~p~n", [Config]),
    iotserv_sup:start_link().

stop(_State) ->
    ok.

-module(iotserv).
-behaviour(gen_server).
-export([start_link/0, add/5, delete/1, change/2, lookup/1]).
-export([init/1, handle_call/3, handle_cast/2, handle_info/2, terminate/2, code_change/3]).

start_link() ->
    gen_server:start_link({local, ?MODULE}, ?MODULE, [], []).

add(Id, Name, Address, Temp, Indicators) ->
    gen_server:call(?MODULE, {add, Id, Name, Address, Temp, Indicators}).

delete(Id) ->
    gen_server:call(?MODULE, {delete, Id}).

change(Id, Updates) ->
    gen_server:call(?MODULE, {change, Id, Updates}).

lookup(Id) ->
    gen_server:call(?MODULE, {lookup, Id}).

init([]) ->
    iotserv_db:init(),
    {ok, #{}}.

handle_call({add, Id, Name, Address, Temp, Indicators}, _From, State) ->
    iotserv_db:add(Id, Name, Address, Temp, Indicators),
    {reply, ok, State};
handle_call({delete, Id}, _From, State) ->
    iotserv_db:delete(Id),
    {reply, ok, State};
handle_call({change, Id, Updates}, _From, State) ->
    Reply = iotserv_db:change(Id, Updates),
    {reply, Reply, State};
handle_call({lookup, Id}, _From, State) ->
    Reply = iotserv_db:lookup(Id),
    {reply, Reply, State};
handle_call(_Request, _From, State) ->
    {reply, ok, State}.

handle_cast(_Msg, State) ->
    {noreply, State}.

handle_info(_Info, State) ->
    {noreply, State}.

terminate(_Reason, _State) ->
    dets:close(iotserv_dets),
    ok.

code_change(_OldVsn, State, _Extra) ->
    {ok, State}.

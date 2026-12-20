# gql/app.coffee
# @goldfiction @20261218
# ----

# jigs for dummy v0.1
n=null; u=undefined; l=console.log; le=console.error; lt=console.trace; q=require;
defaultCB=(e,r) -> if e then le e  # this is a default universal callback Jerish always wanted

# handle email
gqemail=q "gqemail"
email=gqemail._emailit
getFrom=() -> try q("./user.js")._from catch e then {}
gqemail._setServer _f=getFrom()

# @a
@a={}
@a.default=@a
module.exports=@a

#---
# l2 : try to log message and also send a copy to _f.user if available
# please populate user.js from user.default.js at your leisure
# input:
#   [msg]: message to log
#   [cb]: callback
l2=(msg=n,cb=defaultCB)-> 
  l msg; try email({text:msg,to:_f.to},cb) catch e then

# a.log
# input:
#   [msg]: either message to log or error message object with support for error.stack printing
#   [o]: no use
#   [cb]: callback supported
# output:
#   always sync return msg
#   always async callback e,msg
@a.l=(msg=n,o={},cb=n)->
  if !msg
    if cb then return cb "no message" else return msg
  if msg.stack then l2 msg.stack else l2 msg
  if cb then return cb n,msg else return msg

#eof
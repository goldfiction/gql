q=require  # use this to reference q

a=q './app.coffee'  # use this line to reference app
t=q 'gqtest'  # use this line to reference gqtest
x=q("child_process").exec

f=t.it  # this is done
xf=t.xit
g=t.doRun  # this is doRun

n=null
l=console.log

t.staging.beforeAll=(f)->
  x "npm install  --prefer-offline  --no-audit  --openssl-legacy-provider  --require coffeescript/register  --no-bin-links",(e,sto,ste) -> f e
    #  --prefer-offline  --no-audit  cause npm install to be fast when nothing new needs to be installed
    #  --require coffeescript/register  makes script capable to run .coffee script without precompiling
    #  --no-bin-links  makes script not install binary references, so it can be ran in docker environment

# dummy test for code integrity
f "should be able to run",(f)->
  f n  # f n is same as f(null)

f "test some function related to error messaging",(f)->
  try
    ddd
  catch e
    # this line prints error
    l e
    # this line prints stack trace
    l e.stack
    # this line prints error.message
    l e.message
    # this line output Trace without yielding an error
    console.trace 'Current execution path'
  f n

f "should be able to log null",(f)->
  try a.l n catch e then f e
  f n

xf "should be able to get a.b",(f)->
  f !(a.b=="abc")  # use this to done(falsey); done is ok when it is done(false) and yield error when it is done(true)

xf "should be able to fail a.b",(f)->
  f !(a.b!="abcd")  # use this to done(falsey); done is ok when it is done(false) and yield error when it is done(true)

f "should be able to log msg",(f)->
  a.l "abc"
  f n

g n,(e,r)->    # use this to doRun
  #r.result.fail==0&&a.run()
# this one liner first install npm install
# then test g(null)
# then run a.run() when no error returned from any f tests
# this way, a.run() is ran automatically when npm install and all tests passed
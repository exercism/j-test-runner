require'convert/json general/unittest'

NB. `file_config`:
NB. make the solution path absolute
NB. override ignore flags
NB. append the code who will collect the test information during execution 
file_config=: monad define
  tp  =. '[a-zA-Z0-9[-]*]*[.]ijs'&(jcwdpath rxapply)
  ti  =. '_ignore ?=: ?[1-9]*'&(('\d+' ; '0')&rxrplc rxapply)
  info=. ,&{{)n
before_each=: monad define
  eo__=: eo__ ,<y
)
after_each=: monad define
  (y,'_Description__')=: Description
  (y,'_Code__')=: ('(Description=:.+\n|Task=:.+\n)';'') rxrplc 5!:5 <'test_', y
  (y,'_Task__')=: (Task"_ :: '') y
  erase 'Description Task'
)
}}

  info@ti@tp y
)

NB. each line starting with `|` is additional information for the test result above
NB. `cut` drops the blank lines unittest prints at the end and around errors
NB. The result is a list with one box per test, or a single box for a suite error
format_results=:{{
  (<;.1~ '|' ~: {.@>) }. LF cut y
}}


report=: {{
  td =. 0 {:: ;:@:>@:{. y
  tn =. (td,'_Description')~ "_
  tc =. (td,'_Code')~ "_
  tt =. (td,'_Task')~ "_
  tfm=.  dtb@:(LF&joinstring@:}:@}.)
  tem=.  dtb@:(LF&joinstring@:}:)

  NB. dt Drops the taks_id for practice exercises
  dt     =. }:"1^:(-. concept)
  success=. dt@:((;:'status name test_code task_id') ,: 'pass' ; tn ; tc ; tt)
  failure=. dt@:((;:'status name message test_code task_id') ,: 'fail' ; tn ; tfm ; tc ; tt)
  error  =. (;:'status message') ,: 'error' ; tem
  
  (failure`error@.(('Suite Error:';'Test Error:')e.~{.))`success@.(1=#) y
}}

status=: 'fail'"_`{.@.(1=#)@~.@:(1 0&{:: S: 1)


main=: monad define
  'slug indir outdir'=. _3{.ARGV                                                       
  indir =. jpathsep abspath indir
  outdir=. jpathsep abspath outdir
  temp_path=. jpath '~temp/test.ijs'
  features=. < (<'tests') ,: < ;:'results_per_test task_ids' 


  1!:44 indir
  tests=. freads 'test.ijs'  


  NB. only concept exercises should have `Task`
  concept=: 'Task=:' +./@:E. tests


  NB. TODO: find a simplified way obtain the test order
  NB. `eo` each test name is recorded when the test is executed
  NB. `fo` the test names as they appear in the file
  NB. `test_sort` uses both to put the results back in file order
  eo=: ''
  fo=: 5&}.each ('test_.*_test_\d+') rxall tests
  test_sort=:{{ y /: u i."_ 0 v }}
  
  
  (<temp_path) 1!:2~ file_config tests
  results=. format_results unittest temp_path   NB. run the test and group the results
  results=. report each results
  
  write_output=. (< outdir,'/results.json') 1!:2~ enc_json@:|: 
  if. 'error' -: s=. status results do. 
    output=. (;:'features status message') ,. features , (0;1) {:: results
    write_output output
    exit 1
  else.
    output=. (;:'features status tests') ,. features , s ; < fo test_sort eo results
    write_output output
    exit 0
  end.
)

main ''

load 'lasagna.ijs'


expected_bake_time_test_01_ignore=: 0
test_expected_bake_time_test_01  =: monad define
  Description=: 'Store the expected baking time: the expected baking time'
  Task=: 1

  expected=. 40
  assert expected -: expected_bake_time
)

remaining_time_test_01_ignore=: 1 NB. Change this value to 0 to run this test
test_remaining_time_test_01  =: monad define
  Description=: 'Calculate the time that is left: after 30 minutes'
  Task=: 2

  elapsed =. 30
  expected=. 10
  assert expected -: remaining_time elapsed
)

remaining_time_test_02_ignore=: 1 NB. Change this value to 0 to run this test
test_remaining_time_test_02  =: monad define
  Description=: 'Calculate the time that is left: after 40 minutes'
  Task=: 2

  elapsed =. 40
  expected=. 0
  assert expected -: remaining_time elapsed
)

remaining_time_test_03_ignore=: 1 NB. Change this value to 0 to run this test
test_remaining_time_test_03  =: monad define
  Description=: 'Calculate the time that is left: after 15 minutes'
  Task=: 2

  elapsed =. 15
  expected=. 25
  assert expected -: remaining_time elapsed
)

preparation_time_test_01_ignore=: 1 NB. Change this value to 0 to run this test
test_preparation_time_test_01  =: monad define
  Description=: 'Calculate the preparation time: three layers'
  Task=: 3

  layers  =. 3
  expected=. 6
  assert expected -: preparation_time layers
)

preparation_time_test_02_ignore=: 1 NB. Change this value to 0 to run this test
test_preparation_time_test_02  =: monad define
  Description=: 'Calculate the preparation time: one layer'
  Task=: 3

  layers  =. 1
  expected=. 2
  assert expected -: preparation_time layers
)

total_time_test_01_ignore=: 1 NB. Change this value to 0 to run this test
test_total_time_test_01  =: monad define
  Description=: 'Calculate the total working time: three layers, 20 minutes in the oven'
  Task=: 4

  layers  =. 3
  elapsed =. 20
  expected=. 26
  assert expected -: layers total_time elapsed
)

total_time_test_02_ignore=: 1 NB. Change this value to 0 to run this test
test_total_time_test_02  =: monad define
  Description=: 'Calculate the total working time: one layer, 30 minutes in the oven'
  Task=: 4

  layers  =. 1
  elapsed =. 30
  expected=. 32
  assert expected -: layers total_time elapsed
)

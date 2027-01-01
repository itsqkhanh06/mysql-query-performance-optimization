function thread_init()
  driver = sysbench.sql.driver()
  db = driver:connect()
end
function event()
  local category = sysbench.rand.uniform(1, 999)
  db:query("SELECT COUNT(*), SUM(amount) FROM bench_records WHERE category_id=" .. category)
end
function thread_done()
  db:disconnect()
end

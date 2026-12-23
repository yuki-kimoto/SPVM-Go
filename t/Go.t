use Test::More;

use strict;
use warnings;
use lib 't/lib';

use SPVM 'TestCase::Go';

use SPVM 'Go';
use SPVM::Go;

use Time::HiRes;

my $api = SPVM::api();

my $start_memory_blocks_count = $api->get_memory_blocks_count;

ok(SPVM::TestCase::Go->go_minimal);

ok(SPVM::TestCase::Go->go_basic);

ok(SPVM::TestCase::Go->go_die);

ok(SPVM::TestCase::Go->go_extra);

# sleep
{
  my $start = Time::HiRes::time;
  
  ok(SPVM::TestCase::Go->sleep);
  
  my $end = Time::HiRes::time;
  
  my $proc_time = $end - $start;
  
  warn("[Test Output]Proc time:$proc_time");
  
  ok($proc_time > 1.45 && $proc_time < 1.65);
}

ok(SPVM::TestCase::Go->thread_exception);

ok(SPVM::TestCase::Go->multi_top_goroutines);

ok(SPVM::TestCase::Go->start);

ok(SPVM::TestCase::Go->exception);

ok(SPVM::TestCase::Go->factory_wrappers);

# Version
{
  my $version_string = $api->get_version_string("Go");
  is($SPVM::Go::VERSION, $version_string);
}

$api->destroy_runtime_permanent_vars;

my $end_memory_blocks_count = $api->get_memory_blocks_count;
is($end_memory_blocks_count, $start_memory_blocks_count);

done_testing;

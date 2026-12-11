use Test::More;

use strict;
use warnings;
use lib 't/lib';

use SPVM 'TestCase::Go::Schedule';

my $api = SPVM::api();

my $start_memory_blocks_count = $api->get_memory_blocks_count;

ok(SPVM::TestCase::Go::Schedule->new_schedule);

ok(SPVM::TestCase::Go::Schedule->add_and_run);

ok(SPVM::TestCase::Go::Schedule->disable_and_enable);

ok(SPVM::TestCase::Go::Schedule->enable_without_disabled);

ok(SPVM::TestCase::Go::Schedule->rerun_after_finish);

ok(SPVM::TestCase::Go::Schedule->die_in_goroutine);

ok(SPVM::TestCase::Go::Schedule->run_from_non_main_thread_exception);

$api->destroy_runtime_permanent_vars;

my $end_memory_blocks_count = $api->get_memory_blocks_count;
is($end_memory_blocks_count, $start_memory_blocks_count);

done_testing;

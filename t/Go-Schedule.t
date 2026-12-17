use Test::More;

use strict;
use warnings;
use lib 't/lib';

use SPVM 'TestCase::Go::Schedule';

my $api = SPVM::api();

my $start_memory_blocks_count = $api->get_memory_blocks_count;

ok(SPVM::TestCase::Go::Schedule->new_schedule);

ok(SPVM::TestCase::Go::Schedule->disable_and_enable);

ok(SPVM::TestCase::Go::Schedule->enable_without_disabled);

ok(SPVM::TestCase::Go::Schedule->die_in_goroutine);

$api->destroy_runtime_permanent_vars;

my $end_memory_blocks_count = $api->get_memory_blocks_count;
is($end_memory_blocks_count, $start_memory_blocks_count);

done_testing;

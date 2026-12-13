use Test::More;

use strict;
use warnings;
use lib 't/lib';

use SPVM 'TestCase::Go::WaitGroup';

my $api = SPVM::api();

my $start_memory_blocks_count = $api->get_memory_blocks_count();

ok(SPVM::TestCase::Go::WaitGroup->new);

ok(SPVM::TestCase::Go::WaitGroup->add);

ok(SPVM::TestCase::Go::WaitGroup->done);

ok(SPVM::TestCase::Go::WaitGroup->wait);

ok(SPVM::TestCase::Go::WaitGroup->reuse_wait_group);

$api->destroy_runtime_permanent_vars;

my $end_memory_blocks_count = $api->get_memory_blocks_count();
is($end_memory_blocks_count, $start_memory_blocks_count);

done_testing;

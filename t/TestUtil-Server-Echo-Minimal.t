use Test::More;

use strict;
use warnings;
use lib 't/lib';

use SPVM 'TestCase::TestUtil::Server::Echo::Minimal';

my $api = SPVM::api();

my $start_memory_blocks_count = $api->get_memory_blocks_count;

$api->enable_record_object;

# TODO
# ok(SPVM::TestCase::TestUtil::Server::Echo::Minimal->echo_and_stop_on_nul);

$api->destroy_runtime_permanent_vars;

my $end_memory_blocks_count = $api->get_memory_blocks_count;
is($end_memory_blocks_count, $start_memory_blocks_count);

# warn $api->dump_recorded_objects;

done_testing;

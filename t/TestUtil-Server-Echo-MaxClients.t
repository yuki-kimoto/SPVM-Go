use Test::More;

use strict;
use warnings;
use lib 't/lib';

use SPVM 'TestCase::TestUtil::Server::Echo::MaxClients';

my $api = SPVM::api();

my $start_memory_blocks_count = $api->get_memory_blocks_count;

$api->enable_record_object;

ok(SPVM::TestCase::TestUtil::Server::Echo::MaxClients->max_clients_enforces_concurrency_and_releases);
ok(SPVM::TestCase::TestUtil::Server::Echo::MaxClients->max_clients_unlimited_when_unset_or_zero);

$api->destroy_runtime_permanent_vars;

my $end_memory_blocks_count = $api->get_memory_blocks_count;
is($end_memory_blocks_count, $start_memory_blocks_count);

# warn $api->dump_recorded_objects;

done_testing;

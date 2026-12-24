use Test::More;

use strict;
use warnings;
use lib 't/lib';

use SPVM 'TestCase::TestUtil::Server::Echo::Minimal';

my $api = SPVM::api();

my $start_memory_blocks_count = $api->get_memory_blocks_count;

$api->enable_record_object;

ok(SPVM::TestCase::TestUtil::Server::Echo::Minimal->echo_and_stop_on_nul);
ok(SPVM::TestCase::TestUtil::Server::Echo::Minimal->echo_multiple_chunks);
ok(SPVM::TestCase::TestUtil::Server::Echo::Minimal->echo_nul_at_start);
ok(SPVM::TestCase::TestUtil::Server::Echo::Minimal->echo_with_trailing_data_after_nul);
ok(SPVM::TestCase::TestUtil::Server::Echo::Minimal->concurrent_clients);
ok(SPVM::TestCase::TestUtil::Server::Echo::Minimal->client_disconnect_econnreset);
ok(SPVM::TestCase::TestUtil::Server::Echo::Minimal->close_while_accept_waiting);
ok(SPVM::TestCase::TestUtil::Server::Echo::Minimal->close_after_server_weak_ref);
ok(SPVM::TestCase::TestUtil::Server::Echo::Minimal->inactivity_timeout_disconnect);
ok(SPVM::TestCase::TestUtil::Server::Echo::Minimal->inactivity_timeout_reset_on_activity);

$api->destroy_runtime_permanent_vars;

my $end_memory_blocks_count = $api->get_memory_blocks_count;
is($end_memory_blocks_count, $start_memory_blocks_count);

# warn $api->dump_recorded_objects;

done_testing;

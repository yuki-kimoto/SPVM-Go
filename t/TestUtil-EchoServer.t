use Test::More;

use strict;
use warnings;
use lib 't/lib';

use SPVM 'TestCase::TestUtil::EchoServer';

my $api = SPVM::api();

my $start_memory_blocks_count = $api->get_memory_blocks_count;

$api->enable_record_object;

=pod TODO linux ok

ok(SPVM::TestCase::TestUtil::EchoServer->basic);

ok(SPVM::TestCase::TestUtil::EchoServer->large_message);

ok(SPVM::TestCase::TestUtil::EchoServer->nul_termination);

ok(SPVM::TestCase::TestUtil::EchoServer->client_eof);

ok(SPVM::TestCase::TestUtil::EchoServer->inactivity_timeout);

ok(SPVM::TestCase::TestUtil::EchoServer->invalid_options);

=cut

=pod TODO

ok(SPVM::TestCase::TestUtil::EchoServer->close_and_destroy);

ok(SPVM::TestCase::TestUtil::EchoServer->concurrent_and_max_clients);

=cut

$api->destroy_runtime_permanent_vars;

my $end_memory_blocks_count = $api->get_memory_blocks_count;
is($end_memory_blocks_count, $start_memory_blocks_count);

# warn $api->dump_recorded_objects;

done_testing;

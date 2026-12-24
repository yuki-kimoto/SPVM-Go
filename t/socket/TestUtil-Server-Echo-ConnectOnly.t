use Test::More;

use strict;
use warnings;
use lib 't/lib';

use SPVM 'TestCase::TestUtil::Server::Echo::ConnectOnly';

my $api = SPVM::api();

my $start_memory_blocks_count = $api->get_memory_blocks_count;

$api->enable_record_object;

ok(SPVM::TestCase::TestUtil::Server::Echo::ConnectOnly->basic);

ok(SPVM::TestCase::TestUtil::Server::Echo::ConnectOnly->new_only);

ok(SPVM::TestCase::TestUtil::Server::Echo::ConnectOnly->new_and_close_only);

ok(SPVM::TestCase::TestUtil::Server::Echo::ConnectOnly->one_connect_close_client_first_close_server_second);

ok(SPVM::TestCase::TestUtil::Server::Echo::ConnectOnly->one_connect_close_server_first_close_client_second);

ok(SPVM::TestCase::TestUtil::Server::Echo::ConnectOnly->one_connect_close_server);

ok(SPVM::TestCase::TestUtil::Server::Echo::ConnectOnly->one_connect_close_client);

$api->destroy_runtime_permanent_vars;

my $end_memory_blocks_count = $api->get_memory_blocks_count;
is($end_memory_blocks_count, $start_memory_blocks_count);

# warn $api->dump_recorded_objects;

done_testing;

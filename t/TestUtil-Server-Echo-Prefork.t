use Test::More;

use strict;
use warnings;
use lib 't/lib';

BEGIN {
  unless ($^O eq 'linux') {
    plan skip_all => 'This test is only for Linux';
  }
}

use SPVM 'TestCase::TestUtil::Server::Echo::Prefork';

my $api = SPVM::api();

my $start_memory_blocks_count = $api->get_memory_blocks_count;

$api->enable_record_object;

ok(SPVM::TestCase::TestUtil::Server::Echo::Prefork->default_workers_and_server_composition);
ok(SPVM::TestCase::TestUtil::Server::Echo::Prefork->echo_roundtrip_across_workers);
ok(SPVM::TestCase::TestUtil::Server::Echo::Prefork->echo_roundtrip_concurrent_16);

$api->destroy_runtime_permanent_vars;

my $end_memory_blocks_count = $api->get_memory_blocks_count;
is($end_memory_blocks_count, $start_memory_blocks_count);

# warn $api->dump_recorded_objects;

done_testing;

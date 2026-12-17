use Test::More;

use strict;
use warnings;
use lib 't/lib';

use SPVM 'TestCase::TestUtil::Server::Connect::Minimal';

my $api = SPVM::api();

my $start_memory_blocks_count = $api->get_memory_blocks_count;

$api->enable_record_object;

ok(SPVM::TestCase::TestUtil::Server::Connect::Minimal->basic);
ok(SPVM::TestCase::TestUtil::Server::Connect::Minimal->new_only);
ok(SPVM::TestCase::TestUtil::Server::Connect::Minimal->new_and_close_only);

$api->destroy_runtime_permanent_vars;

my $end_memory_blocks_count = $api->get_memory_blocks_count;
is($end_memory_blocks_count, $start_memory_blocks_count);

# warn $api->dump_recorded_objects;

done_testing;

use Test::More;

use strict;
use warnings;
use lib 't/lib';

use SPVM 'TestCase::Go::Channel';

my $api = SPVM::api();

my $start_memory_blocks_count = $api->get_memory_blocks_count;

# $api->enable_record_object;

ok(SPVM::TestCase::Go::Channel->unbuffered_minimal);

ok(SPVM::TestCase::Go::Channel->unbuffered);

ok(SPVM::TestCase::Go::Channel->buffered_minimal);

ok(SPVM::TestCase::Go::Channel->buffered);

ok(SPVM::TestCase::Go::Channel->cap);

ok(SPVM::TestCase::Go::Channel->len);

ok(SPVM::TestCase::Go::Channel->close);

ok(SPVM::TestCase::Go::Channel->extra);

ok(SPVM::TestCase::Go::Channel->issues8);

ok(SPVM::TestCase::Go::Channel->write);

ok(SPVM::TestCase::Go::Channel->read_non_blocking);

ok(SPVM::TestCase::Go::Channel->write_non_blocking);

ok(SPVM::TestCase::Go::Channel->extra2);

$api->destroy_runtime_permanent_vars;

my $end_memory_blocks_count = $api->get_memory_blocks_count;
is($end_memory_blocks_count, $start_memory_blocks_count);

# warn $api->dump_recorded_objects;

done_testing;

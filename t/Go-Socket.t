use Test::More;

use strict;
use warnings;
use lib 't/lib';

use SPVM 'TestCase::Go::Socket';

my $api = SPVM::api();

my $start_memory_blocks_count = $api->get_memory_blocks_count;

ok(SPVM::TestCase::Go::Socket->close_check_accept_wakeup);

ok(SPVM::TestCase::Go::Socket->udp_read_write_to);

ok(SPVM::TestCase::Go::Socket->connect_accept_basic);

ok(SPVM::TestCase::Go::Socket->connect_accept_concurrent);

ok(SPVM::TestCase::Go::Socket->accept);

ok(SPVM::TestCase::Go::Socket->accept_cancel);

ok(SPVM::TestCase::Go::Socket->accept_timeout);

ok(SPVM::TestCase::Go::Socket->connect_cancel);

ok(SPVM::TestCase::Go::Socket->connect_timeout);

ok(SPVM::TestCase::Go::Socket->connect_refused);

ok(SPVM::TestCase::Go::Socket->basic_tcp);

ok(SPVM::TestCase::Go::Socket->timeout_tcp);

ok(SPVM::TestCase::Go::Socket->duplex);

ok(SPVM::TestCase::Go::Socket->duplex_backpressure);

ok(SPVM::TestCase::Go::Socket->shutdown_wr_eof);

ok(SPVM::TestCase::Go::Socket->read_timeout);

ok(SPVM::TestCase::Go::Socket->read_cancel);

ok(SPVM::TestCase::Go::Socket->write_timeout);

ok(SPVM::TestCase::Go::Socket->write_cancel);

$api->destroy_runtime_permanent_vars;

my $end_memory_blocks_count = $api->get_memory_blocks_count;
is($end_memory_blocks_count, $start_memory_blocks_count);

done_testing;

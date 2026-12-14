use Test::More;

use strict;
use warnings;
use lib 't/lib';

use SPVM 'TestCase::Go::Timer';

my $api = SPVM::api();

my $start_memory_blocks_count = $api->get_memory_blocks_count;

ok(SPVM::TestCase::Go::Timer->sleep);
ok(SPVM::TestCase::Go::Timer->sleep_sec);
ok(SPVM::TestCase::Go::Timer->new_timer);
ok(SPVM::TestCase::Go::Timer->new_timer_sec);
ok(SPVM::TestCase::Go::Timer->reset);
ok(SPVM::TestCase::Go::Timer->reset_sec);
ok(SPVM::TestCase::Go::Timer->stop);
ok(SPVM::TestCase::Go::Timer->close);
ok(SPVM::TestCase::Go::Timer->destroy);

$api->destroy_runtime_permanent_vars;

my $end_memory_blocks_count = $api->get_memory_blocks_count;
is($end_memory_blocks_count, $start_memory_blocks_count);

done_testing;

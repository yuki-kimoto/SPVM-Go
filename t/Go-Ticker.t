use Test::More;

use strict;
use warnings;
use lib 't/lib';

use SPVM 'TestCase::Go::Ticker';

my $api = SPVM::api();

my $start_memory_blocks_count =$api->get_memory_blocks_count;

ok(SPVM::TestCase::Go::Ticker->new);

ok(SPVM::TestCase::Go::Ticker->new_ticker);

ok(SPVM::TestCase::Go::Ticker->new_ticker_sec);

ok(SPVM::TestCase::Go::Ticker->c);

ok(SPVM::TestCase::Go::Ticker->reset);

ok(SPVM::TestCase::Go::Ticker->reset_sec);

ok(SPVM::TestCase::Go::Ticker->stop);

ok(SPVM::TestCase::Go::Ticker->close);

$api->destroy_runtime_permanent_vars;

my $end_memory_blocks_count =$api->get_memory_blocks_count;
is($end_memory_blocks_count,$start_memory_blocks_count);

done_testing;

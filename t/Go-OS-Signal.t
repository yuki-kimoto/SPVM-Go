use Test::More;

use strict;
use warnings;
use lib 't/lib';

use SPVM 'TestCase::Go::OS::Signal';

if ($^O eq 'MSWin32') {
  plan skip_all => 'Signal tests cannot be performed using raise on Windows';
}

my $api = SPVM::api();

my $start_memory_blocks_count = $api->get_memory_blocks_count;

ok(SPVM::TestCase::Go::OS::Signal->minimal);

ok(SPVM::TestCase::Go::OS::Signal->multi_channles);

ok(SPVM::TestCase::Go::OS::Signal->multi_signals);

ok(SPVM::TestCase::Go::OS::Signal->duplicated_signals);

ok(SPVM::TestCase::Go::OS::Signal->ignore);

ok(SPVM::TestCase::Go::OS::Signal->stop);

ok(SPVM::TestCase::Go::OS::Signal->extra);

$api->destroy_runtime_permanent_vars;

my $end_memory_blocks_count = $api->get_memory_blocks_count;
is($end_memory_blocks_count, $start_memory_blocks_count);

done_testing;

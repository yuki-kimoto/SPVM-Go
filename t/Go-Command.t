use Test::More;

use strict;
use warnings;
use lib 't/lib';

use SPVM 'TestCase::Go::Command';

my $api = SPVM::api();

my $start_memory_blocks_count = $api->get_memory_blocks_count;

ok(SPVM::TestCase::Go::Command->basic);

ok(SPVM::TestCase::Go::Command->context_done);

ok(SPVM::TestCase::Go::Command->context_deadline);

ok(SPVM::TestCase::Go::Command->context_extra);

ok(SPVM::TestCase::Go::Command->stdout);

ok(SPVM::TestCase::Go::Command->stderr);

ok(SPVM::TestCase::Go::Command->extra_files);

ok(SPVM::TestCase::Go::Command->env);

ok(SPVM::TestCase::Go::Command->new_file);

ok(SPVM::TestCase::Go::Command->stdin);

ok(SPVM::TestCase::Go::Command->pipe_extra);

$api->destroy_runtime_permanent_vars;

my $end_memory_blocks_count = $api->get_memory_blocks_count;
is($end_memory_blocks_count, $start_memory_blocks_count);

done_testing;

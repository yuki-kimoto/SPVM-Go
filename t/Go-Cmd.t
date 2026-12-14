use Test::More;

use strict;
use warnings;
use lib 't/lib';

use SPVM 'TestCase::Go::Cmd';

my $api = SPVM::api();

my $start_memory_blocks_count = $api->get_memory_blocks_count;

ok(SPVM::TestCase::Go::Cmd->basic);

ok(SPVM::TestCase::Go::Cmd->context_done);

ok(SPVM::TestCase::Go::Cmd->context_deadline);

ok(SPVM::TestCase::Go::Cmd->context_extra);

ok(SPVM::TestCase::Go::Cmd->stdout);

ok(SPVM::TestCase::Go::Cmd->stderr);

ok(SPVM::TestCase::Go::Cmd->extra_files);

ok(SPVM::TestCase::Go::Cmd->env);

ok(SPVM::TestCase::Go::Cmd->new_file);

ok(SPVM::TestCase::Go::Cmd->stdin);

ok(SPVM::TestCase::Go::Cmd->pipe_extra);

$api->destroy_runtime_permanent_vars;

my $end_memory_blocks_count = $api->get_memory_blocks_count;
is($end_memory_blocks_count, $start_memory_blocks_count);

done_testing;

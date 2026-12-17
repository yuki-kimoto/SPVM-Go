package SPVM::Go::Schedule;

1;

=head1 Name

SPVM::Go::Schedule - Goroutine Scheduler

=head1 Description

Go::Schedule class in L<SPVM> is a goroutine scheduler.

=head1 Usage

  my $schedule = Go->schedule;
  
  $schedule->run;

=head1 Fields

=head2 uv_loop

C<has uv_loop : ro L<UV::Loop|SPVM::UV::Loop>;>

An event loop.

=head2 started

C<has started : ro byte;>

A boolean value indicating whether the scheduler has started.

=head1 Instance Methods

=head2 add_goroutine

C<method add_goroutine : void ($task : L<Callback|SPVM::Callback>, $caller_info : L<CallerInfo|SPVM::CallerInfo>);>

Creates a new goroutine with $task and $caller_info, sets C<main_goroutine> as its return target when finished, and adds it to C<enabled_goroutines>.

=head2 enable_goroutine

C<method enable_goroutine : void ($goroutine : L<Go::Goroutine|SPVM::Go::Goroutine>);>

Enables $goroutine, removes it from C<disabled_goroutines_h>, and pushes it to C<enabled_goroutines>.

=head2 disable_current_goroutine

C<method disable_current_goroutine : L<Go::Goroutine|SPVM::Go::Goroutine> ();>

Disables the current goroutine and returns it. If C<current_goroutine> is not set, creates a no-op goroutine and adds it to C<enabled_goroutines> first. Returns C<undef> if no coroutine is currently executing.

=head2 run

C<method run : void ();>

B<Deprecated.> This method will be removed in the future. Use L</start> (C<Go#start>) instead.

Calls L</schedule> if the scheduler has already started, or calls L</start> otherwise.

=head2 schedule

C<method schedule : void ();>

Transfers control from the current goroutine back to C<main_goroutine> if a current goroutine exists.

Exceptions:

This method must be called from the main thread. Otherwise an exception is thrown.

=head2 start

C<method start : void ();>

Initializes an idle handle, schedules cleanup on scope exit, marks the scheduler as started, and runs the event loop.

Exceptions:

This method must be called from the main thread. Otherwise an exception is thrown.

=head1 Copyright & License

Copyright (c) 2023 Yuki Kimoto

MIT License

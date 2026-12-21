package SPVM::Go;

our $VERSION = "0.082";

1;

=encoding utf8

=head1 Name

SPVM::Go - Goroutines of The Go Programming Language

=head1 Description

The C<Go> class provides Go-style goroutines and channels in L<SPVM>.
You can start concurrency with C<Go-E<gt>start> and launch goroutines with C<Go-E<gt>go>.
It brings lightweight concurrent execution and channel communication to SPVM programs.

Channels let goroutines pass values safely without shared-memory headaches.
You can synchronize tasks using wait groups, select statements, contexts, and commands.
Timers, tickers, signals, and I/O primitives are also available through C<Go>.

All concurrency operations integrate with the scheduler and event loop under the hood.
Write your top-level concurrent flow inside a C<Go-E<gt>start> block.
It keeps asynchronous and goroutine-based code clean and straightforward in SPVM.

=head1 Usage

  use Go;

Goroutine:

  Go->start(method : int () {
    Go->go(method : void () {
      # Do something concurrently
    });
  });

Channel:

  Go->start(method : int () {
    my $ch = Go->make;
    
    Go->go([$ch : ] method : void () {
      $ch->write(1);
    });
    
    my $value = (int)$ch->read;
  });

Select:

  Go->start(method : int () {
    my $ch = Go->make(1);
    $ch->write(1);
    
    my $select = Go->new_select;
    $select->add_read($ch);
    my $result = $select->select;
  });

WaitGroup:

  Go->start(method : int () {
    my $wg = Go->new_wait_group(1);
    
    Go->go([$wg : ] method : void () {
      $wg->done;
    });
    
    $wg->wait;
  });

Command:

  Go->start(method : int () {
    my $cmd = Go->new_command(Go->bg, ["perl", "-e", "print 'Hello';"]);
    my $status = $cmd->run;
  });

Sleep:

  Go->start(method : int () {
    Go->sleep_sec(0.1);
  });

Timer:

  Go->start(method : int () {
    my $timer = Go->new_timer_sec(0.1);
    $timer->c->read;
    $timer->stop;
  });

Ticker:

  Go->start(method : int () {
    my $ticker = Go->new_ticker_sec(0.1);
    $ticker->c->read;
    $ticker->stop;
    $ticker->close;
  });

Signal:

  Go->start(method : int () {
    my $sig = Go->new_signal;
    my $ch = Go->make(1);
    $sig->notify($ch, SIGNAL_C->SIGTERM);
    Sys->kill(SIGNAL_C->SIGTERM, Sys->process_id);
    my $signal = $ch->read;
  });

=head1 Details

L<Go|SPVM::Go> class provides a runtime environment that implements Goroutines
and Channels, mimicking the behavior of the Go programming language.

Unlike standard polling-based implementations that consume CPU cycles while
waiting, this module leverages the high-performance event loop provided by
L<libuv|https://libuv.org/>.

=head2 Efficient Waiting via Event Loop

When a Goroutine performs an operation that requires waiting, such as:

=over 2

=item * Timer-based waiting (e.g., C<time.sleep>)

=item * I/O operations (e.g., reading/writing sockets)

=item * Channel communication (waiting for data or space)

=back

The scheduler does not use busy-waiting or idle-looping. Instead, it registers
the operation with the libuv event loop and suspends the Goroutine.

The event loop puts the process into a low-power wait state, consuming virtually
zero CPU resources while waiting for the OS to signal that the event is ready.
Once the event occurs (e.g., a timer expires, data arrives, or a channel becomes
ready), the event loop notifies the scheduler, which then resumes the Goroutine
efficiently.

This architecture ensures high scalability and low CPU usage, allowing for
thousands of concurrent Goroutines to coexist within a single SPVM process
without significant overhead.

=head1 Class Methods

=head2 schedule

C<static method schedule : L<Go::Schedule|SPVM::Go::Schedule> ();>

Returns the scheduler.

=head2 uv_loop

C<static method uv_loop : L<UV::Loop|SPVM::UV::Loop> ();>

Returns the event loop of the scheduler.

=head2 go

C<static method go : void ($task : L<Callback|SPVM::Callback>);>

Creates a goroutine.

=head2 gosched

C<static method gosched : void ();>

Suspends the current goroutine.

The control is transferred to the scheduler.

Exceptions:

This method must be called from the main thread. Otherwise an exception is thrown.

=head2 make

C<static method make : L<Go::Channel|SPVM::Go::Channel> ($capacity : int = 0);>

Creates a new L<Go::Channel|SPVM::Go::Channel> object given the buffer capacity C<$capacity>, and returns it.

Same as L<Go::Channel#make|SPVM::Go::Channel/make> method.

=head2 bg

C<static method bg : L<Go::Context|SPVM::Go::Context> ();>

Returns a non-nil, empty L<Go::Context|SPVM::Go::Context> that is never canceled, has no values, and has no deadline, acting as a shortcut for C<Go::Context-E<gt>background>.

=head2 todo

C<static method todo : L<Go::Context|SPVM::Go::Context> ();>

Returns a non-nil, empty L<Go::Context|SPVM::Go::Context> to be used when it is unclear which context to use or it is yet to be available, acting as a shortcut for C<Go::Context-E<gt>todo>.

=head2 new_select

C<static method new_select : L<Go::Select|SPVM::Go::Select> ($options : object[] = undef);>

Creates a new L<Go::Select|SPVM::Go::Select> object.

Same as L<Go::Select#new|SPVM::Go::Select/new> method.

=head2 new_wait_group

C<static method new_wait_group : L<Go::WaitGroup|SPVM::Go::WaitGroup> ($add : int = 0);>

Creates a new L<Go::WaitGroup|SPVM::Go::WaitGroup> object given the initial counter value $add.

=head2 new_command

C<static method new_command : L<Go::Cmd|SPVM::Go::Cmd> ($context : L<Go::Context|SPVM::Go::Context>, $command : string[]);>

Creates a new L<Go::Cmd|SPVM::Go::Cmd> object given the context $context and the command arguments $command.

=head2 sleep

C<static method sleep : void ($duration : L<Go::Duration_1l|SPVM::Go::Duration_1l>);>

Sleeps for the duration $duration.

This is simply the same as L<Go::Timer#sleep|SPVM::Go::Timer/sleep> method.

=head2 sleep_sec

C<static method sleep_sec : void ($seconds : double);>

Same as L</"sleep">, but sleeps for the seconds $seconds.

This is simply the same as L<Go::Timer#sleep_sec|SPVM::Go::Timer/sleep_sec> method.

=head2 new_timer

C<static method new_timer : L<Go::Timer|SPVM::Go::Timer> ($duration : L<Go::Duration_1l|SPVM::Go::Duration_1l>);>

Creates a new L<Go::Timer|SPVM::Go::Timer> object given the duration $duration.

This is simply the same as L<Go::Timer#new_timer|SPVM::Go::Timer/new_timer> method.

=head2 new_timer_sec

C<static method new_timer_sec : L<Go::Timer|SPVM::Go::Timer> ($seconds : double);>

Same as L</"new_timer">, but creates a timer given the seconds $seconds.

This is simply the same as L<Go::Timer#new_timer_sec|SPVM::Go::Timer/new_timer_sec> method.

=head2 new_ticker

C<static method new_ticker : L<Go::Ticker|SPVM::Go::Ticker> ($duration : L<Go::Duration_1l|SPVM::Go::Duration_1l>);>

Creates a new L<Go::Ticker|SPVM::Go::Ticker> object given the duration $duration.

This is simply the same as L<Go::Ticker#new_ticker|SPVM::Go::Ticker/new_ticker> method.

=head2 new_ticker_sec

C<static method new_ticker_sec : L<Go::Ticker|SPVM::Go::Ticker> ($seconds : double);>

Same as L</"new_ticker">, but creates a ticker given the seconds $seconds.

This is simply the same as L<Go::Ticker#new_ticker_sec|SPVM::Go::Ticker/new_ticker_sec> method.

=head2 new_poll

C<static method new_poll : L<Go::Poll|SPVM::Go::Poll> ($fd : int);>

Creates a new L<Go::Poll|SPVM::Go::Poll> object given the file descriptor C<$fd>.

This is simply the same as L<Go::Poll#new_poll|SPVM::Go::Poll/new_poll> method.

=head2 new_file

C<static method new_file : L<Go::File::Raw|SPVM::Go::File::Raw> ($fd : int);>

Creates a new L<Go::File::Raw|SPVM::Go::File::Raw> object given the file descriptor C<$fd>.

This is simply the same as L<Go::File::Raw#new_file|SPVM::Go::File::Raw/new_file> method.

=head2 new_socket

C<static method new_socket : L<Go::File::Socket|SPVM::Go::File::Socket> ($fd : int);>

Creates a new L<Go::File::Socket|SPVM::Go::File::Socket> object given the file descriptor C<$fd>.

This is simply the same as L<Go::File::Socket#new_socket|SPVM::Go::File::Socket/new_socket> method.

=head2 new_pipe_end

C<static method new_pipe_end : L<Go::File::Pipe|SPVM::Go::File::Pipe> ($fd : int);>

Creates a new L<Go::File::Pipe|SPVM::Go::File::Pipe> object for a pipe end given the file descriptor C<$fd>.

This is simply the same as L<Go::File::Pipe#new_pipe_end|SPVM::Go::File::Pipe/new_pipe_end> method.

=head2 prepare_pipe_end

C<static method prepare_pipe_end : L<Go::File::Pipe|SPVM::Go::File::Pipe> ();>

Prepares a new L<Go::File::Pipe|SPVM::Go::File::Pipe> object for a pipe end.

This is simply the same as L<Go::File::Pipe#prepare_pipe_end|SPVM::Go::File::Pipe/prepare_pipe_end> method.=head2 new_signal

C<static method new_signal : L<Go::Signal|SPVM::Go::Signal> ();>

Creates a new L<Go::Signal|SPVM::Go::Signal> object.

This is simply the same as L<Go::Signal#new|SPVM::Go::Signal/new> method.

=head2 new_duration

C<static method new_duration : L<Go::Duration_1l|SPVM::Go::Duration_1l> ($nsec : long = 0);>

Creates a new L<Go::Duration_1l|SPVM::Go::Duration_1l> object given the nanoseconds C<$nsec>.

This is simply the same as L<Go::Duration_1l#new|SPVM::Go::Duration_1l/new> method.

=head2 start

C<static method start : int ($start_cb : L<Go::Callback::Start|SPVM::Go::Callback::Start>);>

Starts the scheduler given the callback C<$start_cb>.

If the scheduler has already started, transfers to the scheduler.

Waits until the execution of C<$start_cb> finishes before returning. Returns the C<int> value returned by C<$start_cb>.

Exceptions:

The start callback C<$start_cb> must be defined. Otherwise an exception is thrown.

Rethrows any exception caught during C<$start_cb> execution with its original error ID.

Examples:

  # Nested Go->start calls are supported
  my $ret = Go->start(method : int () {
    my $inner_ret = Go->start(method : int () {
      return 1;
    });
    
    return $inner_ret + 1;
  });

=head1 Modules

=over 2

=item * L<Go::Channel|SPVM::Go::Channel>

=item * L<Go::Channel::Info|SPVM::Go::Channel::Info>

=item * L<Go::Channel::Wait|SPVM::Go::Channel::Wait>

=item * L<Go::Select|SPVM::Go::Select>

=item * L<Go::WaitGroup|SPVM::Go::WaitGroup>

=item * L<Go::Goroutine|SPVM::Go::Goroutine>

=item * L<Go::Schedule|SPVM::Go::Schedule>

=item * L<Go::Schedule::Callback::Finish|SPVM::Go::Schedule::Callback::Finish>

=item * L<Go::Context|SPVM::Go::Context>

=item * L<Go::Context::CancelCallback|SPVM::Go::Context::CancelCallback>

=item * L<Go::Context::Derived|SPVM::Go::Context::Derived>

=item * L<Go::Context::Error|SPVM::Go::Context::Error>

=item * L<Go::Context::Error::Canceled|SPVM::Go::Context::Error::Canceled>

=item * L<Go::Context::Error::DeadlineExceeded|SPVM::Go::Context::Error::DeadlineExceeded>

=item * L<Go::Context::Value|SPVM::Go::Context::Value>

=item * L<Go::Cmd|SPVM::Go::Cmd>

=item * L<Go::Timer|SPVM::Go::Timer>

=item * L<Go::Ticker|SPVM::Go::Ticker>

=item * L<Go::Time|SPVM::Go::Time>

=item * L<Go::Duration_1l|SPVM::Go::Duration_1l>

=item * L<Go::Poll|SPVM::Go::Poll>

=item * L<Go::File|SPVM::Go::File>

=item * L<Go::File::Raw|SPVM::Go::File::Raw>

=item * L<Go::File::Stream|SPVM::Go::File::Stream>

=item * L<Go::File::Pipe|SPVM::Go::File::Pipe>

=item * L<Go::File::TCP|SPVM::Go::File::TCP>

=item * L<Go::Signal|SPVM::Go::Signal>

=item * L<Go::Fsnotify|SPVM::Go::Fsnotify>

=item * L<Go::Fsnotify::Event|SPVM::Go::Fsnotify::Event>

=back

=head1 Repository

L<SPVM::Go - Github|https://github.com/yuki-kimoto/SPVM-Go>

=head1 See Also

=over 2

=item * L<The Go Programming Language|https://go.dev/> - SPVM::Go is a porting of goroutines.

=item * L<Coro> - SPVM::Go uses goroutines.

=back

=head1 Author

Yuki Kimoto C<kimoto.yuki@gmail.com>

=head1 Copyright & License

Copyright (c) 2023 Yuki Kimoto

MIT License

=cut

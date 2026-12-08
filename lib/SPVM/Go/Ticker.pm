=head1 Name

SPVM::Go::Ticker - Tickers in Go

=head1 Description

L<Go::Ticker|SPVM::Go::Ticker> class in L<SPVM> provides periodic tickers for channel-based time notifications.

When the ticker ticks, the current L<Go::Time|SPVM::Go::Time> is written to the channel if it is ready without blocking.

=head1 Usage

  use Go;
  use Go::Ticker;
  
  my $ticker = Go::Ticker->new_ticker_sec(1.0);
  my $time = $ticker->c->read;
  $ticker->stop;
  $ticker->close;

=head1 Class Methods

=head2 new

C<static method new : L<Go::Ticker|SPVM::Go::Ticker> ($options : object[] = undef);>

Creates a new L<Go::Ticker|SPVM::Go::Ticker> object given the options $options.

Options:

=over 2

=item * C<duration_nsec> : C<long>

The ticker duration in nanoseconds. This option is required.

=back

Exceptions:

The C<duration_nsec> option must be specified. Otherwise an exception is thrown.

=head2 new_ticker

C<static method new_ticker : L<Go::Ticker|SPVM::Go::Ticker> ($duration : L<Go::Duration_1l|SPVM::Go::Duration_1l>);>

Creates a new L<Go::Ticker|SPVM::Go::Ticker> object given the duration $duration.

=head2 new_ticker_sec

C<static method new_ticker_sec : L<Go::Ticker|SPVM::Go::Ticker> ($seconds : double);>

Same as L</"new_ticker">, but creates a ticker for the seconds $seconds.

=head1 Instance Methods

=head2 c

C<method c : L<Go::Channel|SPVM::Go::Channel> ();>

Returns the channel on which the tick L<Go::Time|SPVM::Go::Time> is sent. When the ticker ticks, the current L<Go::Time|SPVM::Go::Time> is written to this channel.

=head2 reset

C<method reset : void ($duration : L<Go::Duration_1l|SPVM::Go::Duration_1l>);>

Updates the ticker duration to $duration and starts the ticker. The notification channel C<c> is not replaced.

Exceptions:

The ticker is already closed. Otherwise an exception is thrown.

=head2 reset_sec

C<method reset_sec : void ($seconds : double);>

Same as L</"reset">, but resets the ticker for the seconds $seconds.

=head2 stop

C<method stop : void ();>

Stops the ticker if it is currently active.

=head2 close

C<method close : void ();>

Stops the ticker and closes the underlying libuv timer handle.

=head1 See Also

=over 2

=item * L<Go|SPVM::Go>

=item * L<Go::Timer|SPVM::Go::Timer>

=item * L<Go::Time|SPVM::Go::Time>

=item * L<Go::Duration_1l|SPVM::Go::Duration_1l>

=item * L<Go::Channel|SPVM::Go::Channel>

=back

=head1 Author

Yuki Kimoto C<kimoto.yuki@gmail.com>

=head1 Copyright & License

Copyright (c) 2026 Yuki Kimoto

MIT License

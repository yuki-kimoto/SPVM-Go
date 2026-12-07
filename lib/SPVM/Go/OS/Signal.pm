package SPVM::Go::OS::Signal;

1;

=head1 Name

SPVM::Go::OS::Signal - Signal Manipulation

=head1 Description

L<Go::OS::Signal|SPVM::Go::Signal> class in L<SPVM> provides a way to handle OS signals using L<Go::Channel|SPVM::Go::Channel> objects.

=head1 Usage

  use Go::OS::Signal;
  use Sys::Signal::Constant as SIGNAL_C;
  use Sys;
  
  my $sig = Go::OS::Signal->new;
  
  my $ch = Go->make(1);
  
  $sig->notify($ch, SIGNAL_C->SIGTERM);
  
  Sys->kill(SIGNAL_C->SIGTERM, Sys->process_id);
  
  my $signal = $ch->read;

=head1 Constructor Methods

=head2 new

C<static method new : L<Go::OS::Signal|SPVM::Go::Signal> ();>

Creates a new L<Go::OS::Signal|SPVM::Go::Signal> object. Dies if signal handling cannot be initialized.

=head1 Instance Methods

=head2 ignore

C<method ignore : void ($signal : int);>

Ignores C<$signal> and clears any channels registered for C<$signal>. Dies if C<$self> is closed.

See L<Sys::Signal::Constant|SPVM::Sys::Signal::Constant> for signal constants.

=head2 notify

C<method notify : void ($channel : L<Go::Channel|SPVM::Go::Channel>, $signal : int);>

Registers C<$channel> to receive C<$signal> when C<$signal> occurs. If C<$channel> cannot accept a value immediately, the notification is skipped without blocking. Duplicate registrations of the same channel for C<$signal> are ignored. Dies if C<$self> is closed or C<$channel> is not defined.

See L<Sys::Signal::Constant|SPVM::Sys::Signal::Constant> for signal constants.

=head2 stop

C<method stop : void ($channel : L<Go::Channel|SPVM::Go::Channel>, $signal : int);>

Stops sending C<$signal> to C<$channel>. The channel itself is not closed, and other channels registered for C<$signal> continue to receive notifications. Does nothing if C<$self> is closed or C<$channel> is not defined.

See L<Sys::Signal::Constant|SPVM::Sys::Signal::Constant> for signal constants.

=head2 reset

C<method reset : void ();>

Stops all signal notifications and clears all registered channels on C<$self>, allowing new notifications to be registered afterward. Does nothing if C<$self> is closed.

=head2 close

C<method close : void ();>

Calls L</"reset"> and closes C<$self> so no further signals are handled by this instance. Does nothing if C<$self> is already closed.

=head2 DESTROY

C<method DESTROY : void ();>

Destructor. Calls L</"close"> and waits for signal cleanup to finish.

=head1 Copyright & License

Copyright (c) 2026 Yuki Kimoto

MIT License

=cut

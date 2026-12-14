package SPVM::Go::Channel;

1;

=head1 Name

SPVM::Go::Channel - Channels

=head1 Description

Go::Channel class in L<SPVM> manipulates channels.

Channels provide synchronized communication and value passing between goroutines.
Unbuffered channels synchronize senders and receivers directly on each transfer,
while buffered channels store values up to a specified capacity before blocking.

=head1 Usage

  use Go;
  
  my $wg = Go->new_wait_group(1);
  
  Go->go([$wg : ] method : void () {
    Fn->defer([$wg : ] method : void () {
      $wg->done;
    });
    
    # A non-buffered channel
    my $ch = Go::Channel->make;
    
    # A buffered channel
    my $ch_buf = Go::Channel->make(3);
    
    Go->go([$ch : ] method : void () {
      $ch->write(1);
    });
    
    # Read channel
    my $ok = 0;
    my $value = $ch->read(\$ok);
  });
  
  $wg->wait;

=head1 Details

Channels must be operated within a scheduler managed by L<Go>.

Purely starting the scheduler uses C<Go-E<gt>gosched>, while using C<wait> is recommended because C<wait> can wake up the scheduler to run other ready goroutines.

=head1 Class Methods

=head2 make

C<static method make : Go::Channel ($capacity : int = 0);>

Creates a new L<Go::Channel|SPVM::Go::Channel> object with the buffer capacity $capacity.

Exceptions:

The C<$capacity> must be greater than or equal to 0.

=head1 Instance Methods

=head2 opened

C<method opened : int ();>

Checks if the channel is opened. Returns 1 if opened, or 0 if closed.

=head2 read

C<method read : object ($ok_ref : int* = undef);>

Reads a value from the channel. If the value is red from a closed channl, undef is returned.

If the channel is closed and any written values do not exist, the value referred by $ok_ref is set to 0, otherwise it is set to 1.

=head2 read_non_blocking

C<method read_non_blocking : L<Go::Channel::Info|SPVM::Go::Channel::Info> ();>

Performs a non-blocking read from the channel and returns a L<Go::Channel::Info|SPVM::Go::Channel::Info> object if a read succeeds, or C<undef> if the channel is not ready.

=head2 write

C<method write : void ($value : object);>

Writes a value to the channel. If the buffer is full, this method blocks until the value is red or there is free buffer space.

Exceptions:

If this channel is closed, an exception is thrown.

=head2 write_non_blocking

C<method write_non_blocking : L<Go::Channel::Info|SPVM::Go::Channel::Info> ($value : object = undef);>

Performs a non-blocking write of $value to the channel and returns a L<Go::Channel::Info|SPVM::Go::Channel::Info> object if a write succeeds, or C<undef> if the channel is not ready.

Exceptions:

If this channel is closed, an exception is thrown.

=head2 close

C<method close : void ();>

Closes the channel. A closed channel cannot be writen.

Exceptions:

If this channel is already closed, an exception is thrown.

=head2 cap

C<method cap : int ();>

Gets the buffer capacity of the channel.

=head2 len

C<method len : int ();>

Gets the length of the values in the buffer.

=head2 read_waits_length

C<method read_waits_length : int ();>

Gets the number of goroutines waiting to read from the channel.

=head2 write_waits_length

C<method write_waits_length : int ();>

Gets the number of goroutines waiting to write to the channel.

=head1 Copyright & License

Copyright (c) 2023 Yuki Kimoto

MIT License

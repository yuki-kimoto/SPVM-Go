=encoding utf8

=head1 Name

SPVM::Go::Poll - Non-Blocking I/O Polling for File Descriptors

=head1 Description

L<Go::Poll|SPVM::Go::Poll> class in L<SPVM> polls a file descriptor for readability or writability using L<UV::Handle::Poll|SPVM::UV::Handle::Poll> and supports cancellation via L<Go::Context|SPVM::Go::Context>.

=head1 Usage

  use Go;
  use Go::Poll;
  use Go::Context;
  
  Go->start(method : int () {
    my $fd = ...; # Non-negative file descriptor
    my $poll = Go::Poll->new({fd => $fd});
    $poll->read(Go->bg);
    $poll->close;
  });

=head1 Details

L<Go::Poll|SPVM::Go::Poll> wraps a C<libuv> poll handle on a file descriptor and suspends the calling goroutine until the descriptor becomes readable or writable, is closed, or the given L<Go::Context|SPVM::Go::Context> is canceled or reaches its deadline.

Closing the poll handle via L</close> or L</DESTROY> safely stops active polling and waits for the underlying C<libuv> close callback to finish.

=head1 Super Class

None.

=head1 Interfaces

None.

=head1 Enumerations

None.

=head1 Fields

=head2 fd

C<has fd : ro int;>

The file descriptor being polled, or C<-1> after closing.

=head2 opened

C<has opened : ro byte;>

Indicates whether the poll handle is currently open (C<1> if open, C<0> otherwise).

=head1 Class Methods

=head2 new

C<static method new : L<Go::Poll|SPVM::Go::Poll> ($options : object[] = undef);>

Creates a new L<Go::Poll|SPVM::Go::Poll> object with options.

Options:

=over 2

=item * C<fd> : int

The file descriptor to poll. This option is required and must be a non-negative integer.

=back

Exceptions:

The C<fd> option must be specified. Otherwise an exception is thrown.

The file descriptor C<$fd> must be a non-negative value. Otherwise an exception is thrown.

The C<libuv> event loop of L<Go|SPVM::Go> must be initialized. Otherwise an exception is thrown.

=head2 new_poll

C<static method new_poll : L<Go::Poll|SPVM::Go::Poll> ($fd : int);>

Shorthand for L</new> with C<{fd => $fd}>.

=head1 Instance Methods

=head2 read

C<method read : void ($context : L<Go::Context|SPVM::Go::Context>);>

Waits until the file descriptor becomes readable (C<UV_READABLE>) or C<$context> finishes.

Exceptions:

C<$context> must be defined. Otherwise an exception is thrown.

The poll must be open and not already being polled. Otherwise an exception is thrown.

Throws an exception if closed during polling, if C<$context> has an error (with the context's error ID and cause), or if C<libuv> reports a negative status code.

=head2 write

C<method write : void ($context : L<Go::Context|SPVM::Go::Context>);>

Waits until the file descriptor becomes writable (C<UV_WRITABLE>) or C<$context> finishes.

Exceptions:

Same as L</read>.

=head2 close

C<method close : void ();>

Closes the poll handle and any active stop channel if it is currently open. Calling C<close> multiple times is safe.

=head2 DESTROY

C<method DESTROY : void ();>

Calls L</close> and waits for the underlying C<libuv> handle close to complete.

=head1 Well Known Child Classes

None.

=head1 See Also

=over 2

=item * L<Go|SPVM::Go>

=item * L<Go::Context|SPVM::Go::Context>

=item * L<Go::Select|SPVM::Go::Select>

=item * L<UV::Handle::Poll|SPVM::UV::Handle::Poll>

=back

=head1 Repository

L<SPVM::Go - Github|https://github.com/yuki-kimoto/SPVM-Go>

=head1 Author

Yuki Kimoto C<kimoto.yuki@gmail.com>

=head1 Copyright & License

Copyright (c) 2026 Yuki Kimoto

MIT License

=cut

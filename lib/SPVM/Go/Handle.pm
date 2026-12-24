package SPVM::Go::Handle;

1;

=encoding utf8

=head1 Name

SPVM::Go::Handle - Base Class for File, Socket, and Pipe Handles

=head1 Description

L<Go::Handle|SPVM::Go::Handle> class in L<SPVM> is the base class for handle wrappers such as files, sockets, and pipe endpoints.

=head1 Details

L<Go::Handle|SPVM::Go::Handle> defines the common interface and fields shared by subclasses such as L<Go::File|SPVM::Go::File>, L<Go::Socket|SPVM::Go::Socket>, and L<Go::Pipe::End|SPVM::Go::Pipe::End>. Subclasses override C<opened>, C<read>, C<write>, L</"close">, and C<DESTROY> as needed.

=head2 File Descriptor Ownership and close Semantics

The caller is responsible for closing any file descriptor passed to this class or its subclasses. In these classes, L</"close"> means closing the libuv handle to remove it from event monitoring; it does not close the underlying OS file descriptor. You must not close the underlying file descriptor itself until after calling L</"close"> on these handle objects.

=head2 Non-blocking Prerequisites

For L<Go::Socket|SPVM::Go::Socket> and L<Go::Pipe::End|SPVM::Go::Pipe::End>, file descriptors are registered with libuv handles and must already be in non-blocking mode:

=over 2

=item * Sockets: set non-blocking mode with L<Sys::Socket::Util#set_blocking|SPVM::Sys::Socket::Util/"set_blocking"> with C<$blocking> set to C<0>.

=item * Pipes: create with L<Sys#pipepair|SPVM::Sys/"pipepair"> using C<$non_blocking> set to C<1>.

=back

=head2 Event Monitoring Only

L<Go::Socket|SPVM::Go::Socket> and L<Go::Pipe::End|SPVM::Go::Pipe::End> do not configure socket or descriptor state themselves (such as via C<setsockopt> or C<ioctl>); they focus purely on event monitoring. Likewise, L<Go::File|SPVM::Go::File> does not modify or configure its file descriptor either.

=head1 Fields

=head2 fd

C<has fd : ro int;>

A file descriptor. Initialized to C<-1> in L</"init">. Unlike Go's C<os.File.Fd>, which returns a Windows OS handle on Windows, this returns a UCRT file descriptor on Windows.

=head2 opened

C<has opened : virtual ro byte;>

Checks whether the handle is open.

Exceptions:

Throws an exception indicating that C<opened> is not implemented.

=head1 Instance Methods

=head2 read

C<method read : int ($context : L<Go::Context|SPVM::Go::Context>, $string : mutable string, $length : int = -1, $offset : int = 0);>

Reads bytes into C<$string> cooperatively with the goroutine scheduler and context C<$context>.

Exceptions:

Throws an exception indicating that C<read> is not implemented.

=head2 write

C<method write : int ($context : L<Go::Context|SPVM::Go::Context>, $string : string, $length : int = -1, $offset : int = 0);>

Writes bytes from C<$string> cooperatively with the goroutine scheduler and context C<$context>.

Exceptions:

Throws an exception indicating that C<write> is not implemented.

=head2 close

C<method close : void ();>

Closes the handle. The base implementation does nothing.

=head2 DESTROY

C<method DESTROY : void ();>

Destructor hook. The base implementation does nothing.

=head1 Well Known Child Classes

=over 2

=item * L<Go::File|SPVM::Go::File>

=item * L<Go::Socket|SPVM::Go::Socket>

=item * L<Go::Pipe::End|SPVM::Go::Pipe::End>

=back

=head1 See Also

=over 2

=item * L<Go|SPVM::Go>

=item * L<Go::Command|SPVM::Go::Command>

=item * L<Go::Context|SPVM::Go::Context>

=item * L<Go::Schedule|SPVM::Go::Schedule>

=back

=head1 Repository

L<SPVM::Go - Github|https://github.com/yuki-kimoto/SPVM-Go>

=head1 Author

Yuki Kimoto C<kimoto.yuki@gmail.com>

=head1 Copyright & License

Copyright (c) 2026 Yuki Kimoto

MIT License

=cut

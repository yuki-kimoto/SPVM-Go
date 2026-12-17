package SPVM::Go::File;



1;

=encoding utf8

=head1 Name

SPVM::Go::File - File, TCP, and Pipe Descriptor Wrapper

=head1 Description

Go::File class in L<SPVM> represents an operating system file descriptor, TCP socket, or pipe endpoint, similar to C<os.File> in the Go programming language.

=head1 Usage

  use Go;
  use Go::File;
  
  Go->start(method : int () {
    my $file = Go::File->new_pipe_end($fd);
    $file->write(Go->bg, "hello");
    $file->close;
  });

=head1 Details

L<Go::File|SPVM::Go::File> wraps file descriptors and libuv stream handles for standard I/O streams (C<$STDIN>, C<$STDOUT>, C<$STDERR>), existing file descriptors, TCP sockets, and pipe endpoints used with L<Go::Cmd|SPVM::Go::Cmd> and non-blocking I/O.

=head1 Class Variables

=head2 STDIN

C<our $STDIN : ro L<Go::File::Raw|SPVM::Go::File::Raw>;>

Standard input file wrapping file descriptor 0 with C<no_close> enabled.

=head2 STDOUT

C<our $STDOUT : ro L<Go::File::Raw|SPVM::Go::File::Raw>;>

Standard output file wrapping file descriptor 1 with C<no_close> enabled.

=head2 STDERR

C<our $STDERR : ro L<Go::File::Raw|SPVM::Go::File::Raw>;>

Standard error file wrapping file descriptor 2 with C<no_close> enabled.

=head1 Fields

=head2 fd

C<has fd : ro int;>

A file descriptor. Unlike Go's C<os.File.Fd>, which returns a Windows OS handle on Windows, this returns a UCRT file descriptor on Windows.

=head1 Class Methods

=head2 new_file

C<static method new_file : L<Go::File::Raw|SPVM::Go::File::Raw> ($fd : int);>

Creates a L<Go::File::Raw|SPVM::Go::File::Raw> object for a non-negative file descriptor C<$fd> with C<no_close> set to 1.

=head2 new_tcp

C<static method new_tcp : L<Go::File::Stream::TCP|SPVM::Go::File::Stream::TCP> ($fd : int);>

Duplicates a non-negative TCP socket file descriptor C<$fd>, initializes a L<UV::Handle::TCP|SPVM::UV::Handle::TCP> handle on the event loop, opens the duplicated descriptor, and returns a L<Go::File::Stream::TCP|SPVM::Go::File::Stream::TCP> object.

=head2 new_pipe_end

C<static method new_pipe_end : L<Go::File::Stream::Pipe|SPVM::Go::File::Stream::Pipe> ($fd : int);>

Duplicates a non-negative pipe file descriptor C<$fd>, initializes a L<UV::Handle::Pipe|SPVM::UV::Handle::Pipe> handle on the event loop, opens the duplicated descriptor, and returns a pipe-end L<Go::File::Stream::Pipe|SPVM::Go::File::Stream::Pipe> object.

=head2 prepare_pipe_end

C<static method prepare_pipe_end : L<Go::File::Stream::Pipe|SPVM::Go::File::Stream::Pipe> ();>

Creates a placeholder L<Go::File::Stream::Pipe|SPVM::Go::File::Stream::Pipe> object for a pipe endpoint before a file descriptor is attached.

=head1 Instance Methods

=head2 read

C<method read : int ($context : L<Go::Context|SPVM::Go::Context>, $string : mutable string, $length : int = -1, $offset : int = 0);>

Reads bytes from the stream into C<$string> cooperatively with the goroutine scheduler and context C<$context>.

=head2 write

C<method write : int ($context : L<Go::Context|SPVM::Go::Context>, $string : string, $length : int = -1, $offset : int = 0);>

Writes bytes from C<$string> to the stream cooperatively with the goroutine scheduler and context C<$context>.

=head2 close

C<method close : void ();>

Cancels any active operation, closes the libuv stream handle if present, and marks the file as closed unless C<no_close> is set.

=head2 DESTROY

C<method DESTROY : void ();>

Calls C<close> automatically when destroyed unless C<no_close> is set.

=head1 Well Known Child Classes

=over 2

=item * L<Go::File::Raw|SPVM::Go::File::Raw>

=item * L<Go::File::Stream|SPVM::Go::File::Stream>

=item * L<Go::File::Stream::Pipe|SPVM::Go::File::Stream::Pipe>

=item * L<Go::File::Stream::TCP|SPVM::Go::File::Stream::TCP>

=back

=head1 See Also

=over 2

=item * L<Go::Cmd|SPVM::Go::Cmd>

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

package SPVM::Go::Fsnotify;

1;

=encoding utf8

=head1 Name

SPVM::Go::Fsnotify - File System Watcher

=head1 Description

The L<Go::Fsnotify|SPVM::Go::Fsnotify> class in L<SPVM|SPVM> provides methods to watch file system changes and receive events through a L<Go::Channel|SPVM::Go::Channel>.

=head1 Usage

  use Go;
  use Go::Fsnotify;
  
  Go->start(method : int () {
    # Create a new watcher
    my $watcher = Go::Fsnotify->new;
    
    # Add a directory to watch
    $watcher->add("/path/to/dir");
    
    # Get events channel
    my $events_ch = $watcher->events;
    
    # Read events
    my $event = (Go::Fsnotify::Event)$events_ch->read;
    
    # Close the watcher
    $watcher->close;
  });

=head1 Class Methods

=head2 new

C<static method new : L<Go::Fsnotify|SPVM::Go::Fsnotify> ();>

Creates a new L<Go::Fsnotify|SPVM::Go::Fsnotify> watcher instance.

Exceptions:

Dies if the runtime environment for watching file system events is not initialized.

=head1 Instance Methods

=head2 add

C<method add : void ($dir : string);>

Adds a directory C<$dir> to watch for file system changes and sends detected L<Go::Fsnotify::Event|SPVM::Go::Fsnotify::Event> objects to the events channel. If C<$dir> is already being watched, does nothing.

Exceptions:

Dies if C<$dir> is not defined.

=head2 remove

C<method remove : void ($dir : string);>

Stops watching the directory C<$dir> and closes its file system event handle. Does nothing if C<$dir> is not defined or is not currently being watched.

=head2 events

C<method events : L<Go::Channel|SPVM::Go::Channel> ();>

Returns the L<Go::Channel|SPVM::Go::Channel> object used to receive L<Go::Fsnotify::Event|SPVM::Go::Fsnotify::Event> notifications.

=head2 close

C<method close : void ();>

Stops and closes all active file system event handles and closes the events channel.

=head2 DESTROY

C<method DESTROY : void ();>

Destructor. Closes the watcher and waits for resource cleanup to complete.

=head1 Repository

=head1 Author

Yuki Kimoto C<kimoto.yuki@gmail.com>

=head1 Copyright & License

Copyright (c) 2026 Yuki Kimoto

MIT License

=cut

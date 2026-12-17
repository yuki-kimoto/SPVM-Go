package SPVM::Go::WaitGroup;



1;

=head1 Name

SPVM::Go::WaitGroup - Waiting Count

=head1 Description

Go::WaitGroup class in L<SPVM> manipulates waiting count.

=head1 Usage

  use Go;
  use Go::WaitGroup;
  use Fn;
  
  Go->start(method : int () {
    my $wg = Go::WaitGroup->new;
    
    $wg->add(2);
    
    Go->go([$wg : ] method : void () {
      Fn->defer([$wg : ] method : void () {
        $wg->done;
      });
      
      # Do something
    });
    
    Go->go([$wg : ] method : void () {
      Fn->defer([$wg : ] method : void () {
        $wg->done;
      });
      
      # Do something
    });
    
    $wg->wait;
  });

=head1 Fields

=head2 count

C<has count : int;>

The count of waiting.

=head1 Class Methods

=head2 new

C<static method new : L<Go::WaitGroup|SPVM::Go::WaitGroup> ();>

Creates a new L<Go::WaitGroup|SPVM::Go::WaitGroup> object.

=head1 Instance Methods

=head2 add

C<method add : void ($delta : int);>

Adds $delta to the count of waiting.

This method is thread-safe.

Exceptions:

The count field must be greater than or equal to 0. Otherwise an exception is thrown.

=head2 done

C<method done : void ();>

Decrements the count of waiting.

The same as

  $wg->add(-1);

This method is thread-safe.

=head2 wait

C<method wait : void ();>

Waits until the count of waiting is 0.

=head1 Copyright & License

Copyright (c) 2023 Yuki Kimoto

MIT License


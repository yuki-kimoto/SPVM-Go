package SPVM::Go::Goroutine;

1;

=head1 Name

SPVM::Go::Goroutine - Goroutines

=head1 Description

L<Go::Goroutine|SPVM::Go::Goroutine> class in L<SPVM> represents a goroutine execution context.

=head1 Usage

  use Go::Goroutine;
  
  my $main_goroutine = Go::Goroutine->new_main_goroutine;
  
  my $goroutine = Go::Goroutine->new_goroutine(method : void () {
    # Do work
  }, $main_goroutine);
  
  Go::Goroutine->transfer($main_goroutine, $goroutine);

=head1 Details

L<Go::Goroutine|SPVM::Go::Goroutine> wraps a coroutine context and stack to execute a task and transfer execution control between goroutines.

=head1 Fields

=head2 task

C<has task : ro L<Callback|SPVM::Callback>;>

A callback task executed by the goroutine.

=head2 return_back_goroutine

C<has return_back_goroutine : ro L<Go::Goroutine|SPVM::Go::Goroutine>;>

A goroutine to which control is transferred when the task finishes.

=head2 finished

C<has finished : ro byte;>

Indicates whether the goroutine has finished execution.

=head2 disabled

C<has disabled : rw byte;>

Indicates whether the goroutine is disabled.

The write accessor is exposed for schedulers and should not be used by anyone other than scheduler implementers. Doing so may cause inconsistencies in internal behavior.

=head2 caller_info

C<has caller_info : rw L<CallerInfo|SPVM::CallerInfo>;>

Caller information associated with the goroutine.

=head1 Class Methods

=head2 new_goroutine

C<static method new_goroutine : L<Go::Goroutine|SPVM::Go::Goroutine> ($task : L<Callback|SPVM::Callback> = undef, $return_back_goroutine : L<Go::Goroutine|SPVM::Go::Goroutine> = undef);>

Creates a new L<Go::Goroutine|SPVM::Go::Goroutine> object given the task C<$task> and the return-back goroutine C<$return_back_goroutine>, and initializes it.

Exceptions:

C<$return_back_goroutine> must be defined. Otherwise an exception is thrown.

=head2 new_main_goroutine

C<static method new_main_goroutine : L<Go::Goroutine|SPVM::Go::Goroutine> ();>

Creates a new main L<Go::Goroutine|SPVM::Go::Goroutine> object and initializes it.

=head2 transfer

C<native static method transfer : void ($from : L<Go::Goroutine|SPVM::Go::Goroutine>, $to : L<Go::Goroutine|SPVM::Go::Goroutine>);>

Transfers execution control from the goroutine C<$from> to the goroutine C<$to>.

Exceptions:

C<$from> must be defined. Otherwise an exception is thrown.

C<$to> must be defined. Otherwise an exception is thrown.

=head1 Instance Methods

=head2 DESTROY

C<native method DESTROY : void ();>

Frees resources associated with the goroutine.

=head1 See Also

=over 2

=item * L<Go|SPVM::Go>

=item * L<Go::Schedule|SPVM::Go::Schedule>

=back

=head1 Author

Yuki Kimoto C<kimoto.yuki@gmail.com>

=head1 Copyright & License

Copyright (c) 2023 Yuki Kimoto

MIT License

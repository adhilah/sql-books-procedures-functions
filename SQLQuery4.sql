use bookDB;

--Create a simple stored procedure that retrieves all the book titles from your book database
go
create procedure allBooks
as 
begin
	select title from books
end;
go

exec allBooks;

--Create a stored procedure to get the books that written by specific author by passing author name as parameter
go
create procedure getBookWrittenBy
@author varchar(50)
as
begin
	select title from books
	where author = @author
end;
go

exec getBookWrittenBy @author = 'ramu';

--Create a function to return the no of books by specific author
go
create function dbo.countByAuthor(@author varchar(50))
returns int
as 
begin
	declare @c int;
	select @c = count(*)
	from books
	where author = @author;

	return @c;
end;
go

select dbo.countByAuthor('ramu') as total_books;

select * from books;
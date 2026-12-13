% Take customer input and store as fact

:- dynamic customer/3.   %define consistent customer structure

start :-
   
    write('Enter Customer Phone Number: '), read(PhoneNum),

    write('Enter Name: '), read(Name),

    write('Enter Address: '), read(Address),

    assertz(customer(PhoneNum, Name, Address)),

    write('Customer added successfully!'), nl.

% product(ID, Name, Category, Price, Stock)

product(1, laptop, electronics, 1500, 10).
product(2, phone, electronics, 800, 25).
product(3, headphones, electronics, 150, 50).
product(4, shoes, fashion, 120, 5).
product(5, tshirt, fashion, 40, 30).
product(6, watch, accessories, 200, 0).


%Print all products details (backtracking)

print_products :-
    write('** Wellcome To Smart Way Online Store**'),nl,nl,
    product(ID, Name,Category, Price, Stock),
    write('ID: '), write(ID),
    write(' | Name: '), write(Name),
    write(' | Category: '), write(Category),
    write(' | Price: '), write(Price),
    write(' | Stock: '), write(Stock), nl,
    fail.

% Check product availability
available(ProductID) :-
    product(ProductID, _, _, _, Stock),
    ( Stock > 0 ->
         write(' available')
    ;
       write('out_of_stock')
    ).

  
% Get product price Using Product ID
price(ProductID, Price) :-
    product(ProductID, _, _, Price, _),
    write(Price).
  


% Recommendation (Based on category)
recommend(Category) :-
    product(_, Name, Category, _, Stock),
    Stock > 0,
    write(Name), nl.

 %total price if customer purchased one product with defferent quantity
 %example-one or more laptops 

total_price(ProductID, Quantity, TotalPrice) :-
    product(ProductID, _, _, Price, Stock),
    Stock >= Quantity,
    TotalPrice is Price * Quantity.


total_two_products(ID1, Q1, ID2, Q2, Total) :-
    product(ID1, _, _, P1, _),
    product(ID2, _, _, P2, _),
    Total is (P1 * Q1) + (P2 * Q2).

total_three_products(ID1,Q1,ID2,Q2,ID3,Q3,Total) :-
    product(ID1,_,_,P1,_),
    product(ID2,_,_,P2,_),
    product(ID3,_,_,P3,_),
    Total is (P1*Q1) + (P2*Q2) + (P3*Q3).
total_four_products(ID1,Q1,ID2,Q2,ID3,Q3,ID4,Q4,Total) :-
    product(ID1,_,_,P1,_),
    product(ID2,_,_,P2,_),
    product(ID3,_,_,P3,_),
    product(ID4,_,_,P4,_),
    Total is (P1*Q1) + (P2*Q2) + (P3*Q3) + (P4*Q4).
total_five_products(ID1,Q1,ID2,Q2,ID3,Q3,ID4,Q4,ID5,Q5,Total) :-
    product(ID1,_,_,P1,_),
    product(ID2,_,_,P2,_),
    product(ID3,_,_,P3,_),
    product(ID4,_,_,P4,_),
    product(ID5,_,_,P5,_),
    Total is (P1*Q1) + (P2*Q2) + (P3*Q3) + (P4*Q4) + (P5*Q5).

%Apply 10% discount if total bill is greater than 10000

    final_bill(Total, Final) :-
    ( Total > 10000 ->
        Final is Total * 0.9   %paying 90% of the total price, because 10% is removed.
    ;
        Final = Total
    ).
% Base case
show_customers_rec([]).

%Recursive Rule: Show All Customers
% Recursive case
show_customers_rec([customer(Phone, Name, Address) | Tail]) :-
    write('Phone: '), write(Phone),
    write(' | Name: '), write(Name),
    write(' | Address: '), write(Address), nl,
    show_customers_rec(Tail).

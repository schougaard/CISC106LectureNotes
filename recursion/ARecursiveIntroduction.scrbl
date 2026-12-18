#lang scribble/manual

@title{A Recursive Introduction}

By Allan Schougaard, San Diego Mesa College.

This work is released into the public domain.

This is a gentle introduction to the concept and use of recursion.
Starting with simple ideas and ending in deeply recursive images.

@bold{Table of Contents}
@table-of-contents[]
@section{Recursion: A Magic Superpower}
"In order to understand recursion, you have to understand recursion..."
             
@italic{--Anybody who has ever worked with recursion}

You can begin to understand the concept of recursion by using the example of walking up stairs:
Suppose you are taking a staircase from the ground floor.
So you take steps one by one to go up, starting with taking the first step (literally).
You can reach the second step only when you have have taken the first step.
Similarly, to reach the third step, you have to get to the second step first, which requires you to take the first step.
With each next step, you are adding previous steps as a repeated sequence with a common difference between each step.
Put differently:

On ground floor + A step up ↦ On step 1

On step 1 + A step up ↦ On step 2

On step 2 + A step up ↦ On Step 3

And so on:

On step n + A step up ↦ On step n+1

So if we want to get to Step 4 all we have to do is to take a step up from Step 4-1 = Step 3.
How do you get to Step 3? Just take a step up from Step 3-1 = Step 2. And so on.
Note that in each situation we use the same process: Take A step up.

This is the basic idea of a recursive process.

(Inspired by: Recursive function. (2019, February 12). BYJUS.
@url{https://byjus.com/maths/recursive-function}.)


@subsection{Magic?}

Consider the following program:

@codeblock{
(define (count-down numb)
  (if (= numb 0)
      "Lift-off!"
      (string-append (number->string numb) " " (count-down (- numb 1)))
  )
)  
}

@italic{There are language constructs in the program that you may not have learned yet,
 but see if you can get an intuitive idea of what the program does.}

👉 What do you think @code{(count-down 10)} will return? Does the program even run?

What may have caught your attention is that inside of the definition of @code{count-down}
is a call to @code{count-down} itself.

On one hand, why should it be a problem? it is just like any other call to a function.
On the other hand, how can you use a function to define itself?
In other academic departments you may have heard that "you cannot define a term in terms of itself."

But - are we? @italic{really}?

Let us look a little closer. The call:

@codeblock{(count-down 10)}

evaluates to (simplified):

@codeblock{
  (if ...
      ...
      (string-append ... (count-down (- 10 1)))
  )
}

which evaluates to:

@codeblock{
  (if ...
      ...
      (string-append ... (count-down 9))
  )
}

so what is really happening is that @code{(count-down 10)} is defined in terms of @code{(count-down 9)}
which is not the same thing.

There is one issue left: If we keep going then @code{(count-down 10)} is defined in terms of @code{(count-down 9)}
which is defined in terms of @code{(count-down 8)} which is defined in terms of @code{(count-down 7)} which is defined in terms of @code{(count-down 6)}...

The issue is that the recursion (the count down) has to stop at some point, otherwise it will continue forever, and we would have created an infinite loop.
The solution is to have a stop criteria, what is know as a base case.
In this example, the program stops when the number is 0.

So the elements of creating a recursive function are:

@itemlist[#:style 'unordered
          @item{Find a simple case where the recursion can stop. We call this the @bold{base case}.}
          @item{State the problem is terms of smaller problems, a strategy known as "divide-and-conquer."
           In other words, use solutions to one or more smaller problems to @bold{compose} a bigger solution.
           We call this the @bold{recursive case}.}
          @item{Believe that the function works for smaller problems - @italic{have a leap-of-faith!}}
         ]

In practice, you do not have to belive in magic for recursion to work;
you can work it out by going through the substitutions yourself.

@subsection{Seeing Recursion}
Let us explore what recursion can look like in pictures.
What we are going to do is place increasingly smaller pictures on top of each others,
similar to a Matryoshka or nesting doll; see @url{https://en.wikipedia.org/wiki/Matryoshka_doll}.

@image[#:scale 0.5]{img/640px-Floral_matryoshka_set_2_smallest_doll_nested.jpg}
(BrokenSphere; Wikipidea)

We will start by "nesting" squares:
@codeblock{
(require 2htdp/image)
           
(define (nest iterations)
  (if (= iterations 1)
      ; Base case
      (square 25 "solid" "gray")
      ; Recursive case
      (above ; Composition
       (nest (- iterations 1))
       (square (* iterations 25) "outline" "gray")
      )
  )
)
}

👉 What does @code{(nest 5)} produce? Can you tell when the base case is evaluated?

Maybe that does not really look like nesting?

👉 Try @code{overlay}.

👉 Try @code{(overlay/align "left" "top" ... ...)}.

👉 What happens if you use @code{(overlay (rotate 15 ...) ...)}?

👉 What if you switch them around: @code{(rotate 15 (overlay ... ...))}?



@section{Recursion on Numbers}

Whole numbers, also known as integers, naturally lends themselves to recursion.

To help us along us along, here are some templates that we can use for recursion on numbers:

@codeblock{
(define (func numb)
  (if (= 0 numb)              ; stopping condition
      ...                     ; base case
      (... (func (- numb 1))) ; recursive case
  )
)
}

or:

@codeblock{
(define (func numb)
  (cond
    ((= numb 0) ...)                ; base cases
    ((= numb 1) ...)
    ((...) (... (func (- numb 1)))) ; recursive cases
    (else  (... (func (- numb 1))))
  )
)
}

@subsection{Factorial}

Factorial is a function that is used in statistics to calcalate how many different ways you can select elements from a collection;
see: @url{https://en.wikipedia.org/wiki/Factorial}.

Many of the definitions of factorial look like this:
@codeblock{
n! = n × (n-1) × (n-2) × ... × 2 × 1
}

This is a @italic{declarative} definition, or a @italic{what-is} defintion,
but it does not really tell us how to calculate factorial. What does the text even mean?

@codeblock{
5! = 5 × (5-1) × (5-2) × ... × 2 × 1 = 120 ?
2! = 2 × (2-1) × (2-2) × ... × 2 × 1 = 0 ?
}

What do the ellipsis actually mean? How am I to interpret this?
It may be fine for humans (and mathematicians) because we are superb at finding meaning in everything
(even when there is none).
But for a computer we need different kind of definition, one that describes @italic{how to} calculate the function.
In other words, we need an @italic{imperative} definition.

Here is an imperative or how-to definition:
@codeblock{
0! = 1
n! = n × (n-1)!, if n>0
}

Let us calculate 2!:

@codeblock{
2! = 2 × (2-1)! = 2 × 1! =
     2 × (1 × (1 - 1)!) =
     2 × 1 × 0! =
     2 × 1 × 1 = 2
}

👉 Can you tell where each of the rules of the definition is being used?

You might have noticed that the how-to definition is recursive?
And we can translate it into a Lisp function:
@codeblock{
(define (factorial numb)
  (if (= 0 numb)
      1
      (* numb (factorial (- numb 1)))
  )
)
}

👉 Test the function: Does it work for 3? does it work for -3? Try calcuating for 10,000

@subsection{Fibonacci Numbers}

The Fibonacci numbers originates out of trying to calculate
how many rabbits come out of a single pair after a given number of generations,
but is found many places in nature and is related to the golden ratio;
see @url{https://www.imaginationstationtoledo.org/about/blog/the-fibonacci-sequence} and
@url{https://www.youtube.com/watch?v=SjSHVDfXHQ4} (they are a little magical).

The how-to definition is:
@codeblock{
fibonacci(0) = 0
fibonacci(1) = 1
fibonacci(n) = fibonacci(n-1) + fibinacci(n-2) if n>1
}

The complication is that the base case consists of two rules.
We could do this with nested @code{if}-expressions, but it is easier to use a @code{cond}:
@codeblock{
(define (fibonacci numb)
  (cond
    ((= numb 0) 0)
    ((= numb 1) 1)
    (else (+ (fibonacci (- numb 1)) (fibonacci (- numb 2))))
  )
)
}

👉 Try finding the Fibonacci number for 3? and 30? 35?


@subsection{Compound Interest}
Compound interest is what banks use to calculate how much they are going to pay you to lend your money,
or how much you have to pay to lend their money.

Let us look at an example: If you deposit $100 into a bank account at the beginning of a year
and the account carries a 10% interest rate, then at the end of the year the bank will pay you
$10 which means you have $110 in your account at the end of the year. If we leave the money in the account,
then at the start of the next year we have $110 in our account, and the bank will give us 10% for our service.
But since we have $110, 10% is now $11, which means that at the end of that year, we have $121.
And so on. Sometimes this is called "interest on interest."
See @url{https://www.investopedia.com/terms/c/compoundinterest.asp}.

Let us see how we can use recursion to calculate compound interest:
If we have $100 in the account at the beginning of the year, then we have $100 when no periods have passed.
So:

@codeblock{
(define (calculate-end-balance start-balance periods interest-rate)
  (if (= periods 0)
      start-balance
      ...
  )
)
}

After the first year we receive some interest which is added to the balance:

@codeblock{
ending-balance = starting-balance + interest
               = starting-balance + starting-balance × interest-rate/100
}

Let us make that a little simpler:

@codeblock{
ending-balance = starting-balance × (1 + interest-rate/100)
}

Translated into Lisp:

@codeblock{
(define (calculate-end-balance start-balance periods interest-rate)
  (if (= periods 0)
      start-balance
      (* start-balance (+ 1 (/ interest-rate 100)))
  )
)
}

This only works for the first year (one period).

Here is the corner-stone of this case:
The starting balance of a year is the ending balance of the prevous year.
The previous year starts at: @code{periods - 1}.
So we can calculate the new start balance with a leap-of-faith:

@codeblock{
(calculate-end-balance start-balance (- periods 1) interest-rate)
}

All in all, we have:

@codeblock{
(define (calculate-end-balance start-balance periods interest-rate)
  (if (= periods 0)
      start-balance
      (* (calculate-end-balance start-balance (- periods 1) interest-rate)
         (+ 1 (/ interest-rate 100))
      )
  )
)
}

👉 Test the function: Does it work for all of the examples we calculated above?

👉 How long does it take to double your money with 10% interest rate?

@section{Recursion on Strings}

@subsection{Reversing a String}

Let us use our knowledge of recursion to see how we can solve a problem using a String.
We would like to make a function that reverses a String, meaning spell a word backwards:
@codeblock{
(backwards "He") -> "eH"
(backwards "Racecar") -> "racecaR"
}

Let us start by making some observations: What are the simplest examples we can come up with?
Well, the shorter the String, the less work we have to do. So:
@codeblock{
(backwards "a") -> "a"
(backwards "z") -> "z"
}

Can we create something shorter? Yes, the String with no characters, the empty String:
@codeblock{
(backwards "") -> ""
}

In all of these cases, the return value is the same as the input value,
so we do not need to do any processing.
We can program that directly:
@codeblock{
(define (backwards word)
  word
)
}

This only works for Strings of length 0 or 1.
When we include the condition for when we can use this simple implementation, we have:
@codeblock{
(define (backwards word)
  (if (<= (string-length word) 1)
          word
          ...
  )
)
}
Let us look at something a little more involved: What if the word has two characters?

@codeblock{
(backwards "ab") -> "ba"
}

The observation to make here is that the first letter becomes the last letter,
and the last letter becomes the first letter.

Let us make functions for that:
@codeblock{
(define (first-letter word)
   (string-ith word 0)
)

(define (last-letter word)
   (string-ith word (- (string-length word) 1))
)
}

Using these functions, we have:

@codeblock{
(define (backwards word)
  (if (<= (string-length word) 1)
          word
          (string-append
              (last-letter word)
              (first-letter word)
          )
  )
)
}

Now we have to look at longer Strings. Let us look at three letters:

@codeblock{
(backwards "abc") -> "cba"
}

It is still true that the first letter becomes the last, and the last letter becomes the first.
Our current implementation returns:

@codeblock{
(backwards "abc") -> "ca"
}

so we are losing a letter. The problem is that we are only including the first letter, not all the letters after the first letter.

Let us make a function for that:
@codeblock{
(define (rest-letters word)
   ; Exclude the 0th letter
   (substring word 1 (string-length word))
)
}

So now we can do:

@codeblock{
(define (backwards word)
  (if (<= (string-length word) 1)
          word
          (string-append (rest-letters word)
                         (first-letter word)
          )
  )
)
}

which gives us:

@codeblock{
(backwards "abc") -> "bca"
}

All the letters are there, but the first letters are not in the right order.

👉 What order are they in? What order do we want them in? Do we have a function that can get them in the desired order? (leap-of-faith)

All we need is a recursive call:

@codeblock{
(define (backwards word)
  (if (<= (string-length word) 1)
          word
          (string-append (backwards (rest-letters word))
                         (first-letter word)
          )
  )
)
}

which gives us:
@codeblock{
(backwards "abc") -> "cba"
(backwards "abcd") -> "dcba"
}

👉 Can you convince yourself that this works for strings of any length?

There were two tricks we used to implement this function:

@itemlist[#:style 'unordered
          @item{Find the simplest or smallest examples and use them as starting point.
           These are the @italic{base cases} and is used to stop the recursion.
          In this case it is the Strings with zero or one character.}
          @item{Find a way to break down the problem into smaller problems
           that we can call on the function to handle and then combine (compose) the results into a full solution.
          This is the @italic{recursive case}.
          In this function the composition is @code{string-append.}}
]

The recursion works because each time we call the function recursively we make steps towards termination
because each time the String becomes shorter.

@section{Recursion with Images}

To use recursion with images we have to use different operators than with numbers.
With numbers we have used + and *, with Strings @code{string-append}, but with images we have to use combinators,
such as @code{above}, @code{beside}, @code{overlay}, etc.

@subsection{Modern Art: Recursive Mondrian}
Piet Mondrian is famous for making abstract paintings with with only rectangles; see:
@url{https://www.theartlifegallery.com/blog/the-enduring-legacy-of-piet-mondrians-abstract-paintings/} and
@url{https://shop.tate.org.uk/piet-mondrian-no.-vi-composition-no.ii/piemon005.html}.

We are going to make something similar by recursively placing rectangles beside and above/below each other.
Eventually we may get something similar to:

@image{img/RecursiveMondrianExample.png}

First we need a function that can give us the colors we want to work with based on a number,
so that we can color the rectangles differently as we move through the iterations:

@codeblock{
(define (get-color numb)
  (cond
    ((= 0 numb) "blue")
    ((= 1 numb) "red")
    ((= 2 numb) "yellow")
    (else "white")
  )
)
}

To get a random color we can use @code{(get-color (random 4))}.

Now we need a function that can create the building blocks of the picture:

@codeblock{
(define frame-width 5)

; Purpose: Given a width and an height, create a rectangle of the given dimensions and a random color which includes a border frame
(define (mondrian-box width height)
  (overlay
   ; Inside color box
   (rectangle (- width frame-width) (- height frame-width) "solid" (get-color (random 4)))
   ; Black frame
   (rectangle width height "solid" "black")
   )
)
}

The idea we are going to use is that we will start with a rectangle of given dimensions and
subdivide it a given number of times (iterations). Here is a template:

@codeblock{
(define (mondrian iterations width height)
  (cond
    ((<= iterations 0) (mondrian-box width height))
    (else
      (beside (mondrian ... ... ...)
              (mondrian ... ... ...)
      )
    )
  )
)
}

Since we are placing mondrians next to each other, we can halve the width of each to fit into
the original dimensions:

@codeblock{
(define (mondrian iterations width height)
  (cond
    ((= iterations 0) (mondrian-box width height))
    (else
      (beside (mondrian (- iterations 1) (/ width 2) height)
              (mondrian (- iterations 1) (/ width 2) height)
      )
    )
  )
)
}

👉 Try: @code{(mondrian 3 300 300)} and @code{(mondrian 5 300 300)}

We also want to subdivide vertically some of the time.
We can use @code{(random 2)}, which randomly return 0 or 1, for that:

@codeblock{
(define (mondrian iterations width height)
  (cond
    ((= iterations 0) (mondrian-box width height))
    ((= (random 2) 0) 
     ...
    )
    (else
      (beside (mondrian (- iterations 1) (/ width 2) height)
              (mondrian (- iterations 1) (/ width 2) height)
      )
    )
  )
)
}

To subdivide horizontally we can use @code{above},
but now we have to decrease the height in order to stay within the given dimensions.

@codeblock{
(define (mondrian iterations width height)
  (cond
    ((= iterations 0) (mondrian-box width height))
    ((= (random 2) 0)
      (above (mondrian (- iterations 1) width (/ height 2))
             (mondrian (- iterations 1) width (/ height 2))
      )
    )
    (else
      (beside (mondrian (- iterations 1) (/ width 2) height)
              (mondrian (- iterations 1) (/ width 2) height)
      )
    )
  )
)
}

👉 Try: @code{(mondrian 3 300 300)} and @code{(mondrian 4 300 300)}

If we want to be really artistic the image has to have the Golden ratio:

@codeblock{
(define golden-ratio (/ (+ 1 (sqrt 5)) 2))
(mondrian 4 (* golden-ratio 400) 400)        
}

👉 Run the function many times until you find a picture you like.
Marvel in it because next time you run the program you will likely get something completely different.

👉 Try changing the colors.

👉 Try a different subdivision in one or both dimensions.

👉 Try varying the number of iterations in each subdivision, maybe randomly?

👉 Want to save an image? use @code{(save-image (mondrian 3 300 300) "mondrian.png")}

Caveat: Sometimes when you use many iterations, the divisions return number that are not integers.
If you encounter this, you can use the @code{truncate}-function:
@codeblock{
...
(truncate (/ height 2))...
...
(truncate (/ width 2))...
...
}
to discard digits after the decimal point.

@subsubsection{Mondrians in the Real World}

The Mondrian structures are not just abstract art,
but used in many places in design, architecture, science and math.

Some uses in architecture (possibly):

@image[#:scale 0.33]{img/MondrianWindowsCrop.png}

(Creator: Robert Francis. @url{https://www.flickr.com/photos/robertfrancis/398440152})

@image[#:scale 0.25]{img/MondrianMesa.png}

(Source: @url{https://myportal.sdccd.edu)})

@image[#:scale 0.25]{img/AlbertslundWindowsCrop.png}

(Creator: Allan Schougaard. Public domain.)

Some uses in chemistry:

Scientists create computer program that “paints” the structure of molecules in the style of Piet mondrian.
(2024, July 15). Trinity College Dublin. 
@url{https://www.tcd.ie/news_events/articles/2024/scientists-create-computer-program-that-paints-the-structure-of-molecules-in-the-style-of-piet-mondrian}

Computer program ‘paints’ porphyrin structures in the style of famous artist.
(2024, July 23). Chemistry World.
@url{https://www.chemistryworld.com/news/computer-program-paints-porphyrin-structures-in-the-style-of-famous-artist/4019839.article}

How about a Mondrian inspired theme for your computer:

Mondrian. (2020). KDE Store. @url{https://store.kde.org/p/1350981}

And on the humorous side:

Mondrian painting has been hanging upside down for 75 years. (2022, October 28). the Guardian.
@url{https://www.theguardian.com/artanddesign/2022/oct/28/mondrian-painting-has-been-hanging-upside-down-for-75-years}


@subsection{The Face of a Clock}

We are going to make a clockface.
That is an image with the numbers 1 through 12 placed around the edge at equidistant points with 12 at the top.

Let us start with creating the background on which the number are place. A nice circle should do:
@codeblock{
(define background (circle 200 "outline" "gray"))
}

We can take a hint from the description and find out how to place "12" at the top.
Since the numbers go inside the circle we can use @code{overlay}:
@codeblock{
(overlay/align "center" "top"
               (text "12" 36 "green")
               background
)
}

So we got 12 in place, and we now know how to place something at the top center of the clockface.
The question is now can we somehow use this to place all the other numbers?
Well, if we rotate the watch face so that the place for 1 is at the top, we can.
How much should we rotate?
There 360 degrees in a circle, and 12 hours on the watch face,
so 360/12 = ... Lisp can do the calculation for us.
Let us place 1 o'clock:
@codeblock{
(overlay/align "center" "top"
               (text "1" 36 "green")
               (rotate (/ 360 12)
                       (overlay/align "center" "top" ; same as before
                                      (text "12" 36 "green")
                                      background
                       )
               )
)
}

Now 12 is in the wrong place, but we can move on to 10, 9, etc. and eventually we will come full circle and 12 will be at the top again.
With that we are ready start writing a recursive function.
What should our stop condition be? Let us say that when we get to zero, we start with the background:
@codeblock{
(define (around-the-clock numb)
  (if (= numb 0)
      background
      ...
  )
)
}

For every other number, we rotate and place the number on a clockface that has on the previous numbers:
@codeblock{
(define (around-the-clock numb)
  (if (= numb 0)
      background
      (overlay/align "center" "top"
               (text (number->string numb) 36 "green")
               (rotate (/ 360 12) (around-the-clock (- numb 1)))
      )
  )
)
}

👉 Try @code{(around-the-clock 10)}. What do you think will happend? Did it?


@section{Recursive Fractals}

A fractal is a self-similar image; self-similar means that if you zoom in on it, what you see is similar to the original view.
So to construct a fractal, we compose elements out of increasingly bigger or smaller elements.

@subsection{The Sierpinski Triangle}

The Sierpinski triangle is triangle that is made out of other triangles. The base case is a simple triangle,
and the recursive case places a triangle on top of two other triangles, very similar to how we constructed the tower above:
@codeblock{
(define base-triangle (triangle 10 "solid" "tan"))
 
(define (sierpinski-triangle iterations)
  (if (= iterations 0)
      base-triangle
      (above (sierpinski-triangle (- iterations 1))
             (beside (sierpinski-triangle (- iterations 1)) (sierpinski-triangle (- iterations 1)))
      )
  )
)
}

👉 Try: @code{(sierpinski-triangle 1)}, @code{(sierpinski-triangle 2)}, @code{(sierpinski-triangle 3)}, @code{(sierpinski-triangle 7)}

👉 Do you recognize the pattern from somewhere you have been?

@subsection{The Sierpinski Carpet}

The Sierpinski carpet is square that is made out of other squares.
The squares are composed with:
@codeblock{
(above (beside square square  square)
       (beside square nothing square)
       (beside square square  square)
)
}

👉 Create a Sierpinski carpet. Do you recognize from somewhere you have been?

@subsection{Koch Snowflake}
The Koch Snowflake is a fractal that starts out as a triangle and the more and more "bumps" are added to each side.
See: @url{https://math.libretexts.org/Learning_Objects/Interactive_Calculus_Activities/Kochs_Snowflake}

We will start by making just one side and then later combine it to a full snowflake.
Side starts out as simple a line of a given length:
@codeblock{
(define (koch-curve side-length iterations)
  (if (= iterations 1)
      (rectangle side-length 1 "solid" "black")
      ...
  )
)
}

Then it the next iteration, we divide the line into three parts:
@itemlist[#:style 'unordered
          @item{The first part is a line of 1/3 the length of the original line.}
          @item{The middle part is two of this sides of an equilateral triangle.
                (In equilateral triangles all the angles are 60°)
                The sides are 1/3 of the length of the original line.
          }
          @item{The last part is a line of 1/3 the length of the original line.}
]

So we have to combine:
@codeblock{
(koch-curve (/ side-length 3) ...) ; first 1/3
(rotate 60 (koch-curve (/ side-length 3) ...)) (rotate -60 (koch-curve (/ side-length 3) ...)) ; second 1/3
(koch-curve (/ side-length 3) ...) ; last 1/3
}

Since we are constructing a image essentially on a line, we can use @code{beside}
but it has to align with the bottom. So we have:
@codeblock{
(define (koch-curve side-length iterations)
  (if (= iterations 1)
      (rectangle side-length 1 "solid" "black")
      (beside/align "bottom"
                    (koch-curve (/ side-length 3) (- iterations 1)) ; first 1/3
                    (rotate 60 (koch-curve (/ side-length 3) (- iterations 1))) ; second 1/3
                    (rotate -60 (koch-curve (/ side-length 3) (- iterations 1)))
                    (koch-curve (/ side-length 3) (- iterations 1)) ; last 1/3
       )
  )
)
}

👉 Try: @code{(koch-curve 200 1)}, @code{(koch-curve 200 2)}, @code{(koch-curve 200 3)}, @code{(koch-curve 200 4)}, @code{(koch-curve 200 7)} 
(Note: Due the way @code{beside} works, the length of each side increases by a few pixes for each iteration.
This is not the intended behavior.)


@subsection{Lindermayer Systems}

Finally, we are going to explorer how to build plants that look almost nature.
This is part of a bigger topic of Lindermayer systems; see: @url{https://en.wikipedia.org/wiki/L-system},
@url{https://paulbourke.net/fractals/lsys}, and @url{http://algorithmicbotany.org/}.

@subsubsection{A Single Straw}

We can make a single straw by recursively add smaller straws onto a base straw:

@codeblock{
(define trunk (rectangle 5 100 "solid" "brown")) ; the repeated primitive
(define scale-factor 0.75)                       ; reduce size with each iteration
(define split-angle 10)                          ; turn the offspring a little
(define y-offset (* 2 (image-height trunk)))     ; place the offspring at the end of the previous image

(define (make-straw iterations)
  (if (= iterations 0)
      trunk
      (overlay/align/offset "right" "top"
                            (rotate split-angle
                                    (scale scale-factor
                                           (make-straw (- iterations 1))
                                    )
                            )
                            0 y-offset
                            trunk
      )
  )
)


(make-straw 5)
(make-straw 10)
           
}

@subsubsection{Simple Tree}
For our first tree we are going to do something simple: we start with a single vertical line and
on top of it we put two smaller versions of the line at a split-angle with each other.

@codeblock{
(define trunk (rectangle 5 50 "solid" "brown"))
(define scale-factor 0.60)
(define split-angle 40)

(above
 (scale scale-factor
        (beside (rotate split-angle trunk) (rotate (- split-angle) trunk))
 )
 trunk
)
}

Next we turn the scaled trunks into full trees on their own by
recursively placing smaller trees next to each other:
@codeblock{
(define (make-simple-tree iterations)
  (if (= 0 iterations)
      trunk
      (above
       (scale scale-factor
              (beside (rotate split-angle (make-simple-tree (- iterations 1)))
                      (rotate (- split-angle) (make-simple-tree (- iterations 1))))
       )
       trunk
       )
   )
)
}

👉 With that you can make your own trees; try: @code{(make-simple-tree 5)} or @code{(make-simple-tree 7)}.

👉 Try varying the trunk of the tree, scale-factor and split-angle to see what you can make;
do not be surprised if the tree falls completely apart,
finding the right parameters is part of the process.

To have green leaves, we can use:
@codeblock{
(define leaf (circle 15 "solid" "darkgreen"))

(define (make-simple-tree iterations)
  (if (= 0 iterations)
      leaf ; the base case will make up the leaves
      (above
       (scale scale-factor
              (beside (rotate split-angle (make-simple-tree (- iterations 1)))
                      (rotate (- split-angle) (make-simple-tree (- iterations 1))))
       )
       trunk
       )
   )
)
}

@subsubsection{Organic-looking Plants}
To make organic looking plants we are going to need two new features:
A way to combine images in such a way that elements can overlap, and
a way allow images to have some level of randomness.

We are going to use @code{(overlay/align "middle" "top" ...)}, as in the clockface,
to allow images to overlap and yet be placed at specific place. Because of the way @code{rotate} works
(rotating around the center of an image), we are going to use a circular image to contain
a branch:

@codeblock{
(define size-multiplier 4)
(define helper-color (make-color 128 128 128 128)) ; semi-transparent gray

(define (branch size)
  (overlay/align "center" "top"
                 (circle (* size size-multiplier) "outline" helper-color)
                 (above
                  (rectangle 1 (* size size-multiplier 1/2) "outline" helper-color)
                  (rectangle (* size 1/12) (* size size-multiplier 1/2) "solid" "brown")
                 )
  )
)
}

Branches and leafs are will be scaled to each level of the recursion:

@codeblock{
(define (leaf size)
  (ellipse (* size size-multiplier) (* size size-multiplier 2) "solid" "darkgreen")
)
}

An example of composing these is:
@codeblock{
(overlay/align "center" "top" (leaf 10) (branch 40))
}

Let us create a recursive function as above using this composition:
@codeblock{
(define (plant1 iterations)
  (if (= iterations 1)
      (leaf (* iterations 5))
      (rotate 30
              (overlay/align "center" "top"
                             (branch (* iterations 10))
                             (plant1 (- iterations 1))
              )
      )
  )
)
}

👉 Try it out with @code{(plant1 2)}, @code{(plant1 3)} and @code{(plant1 6)}
so you can see how the composition works out within the circles.

We do not need to see the circles in our final output so let us make them fully transparent
by changing their alpha:
@codeblock{
(define helper-color (make-color 128 128 128 0)) ; invisible gray
}

Now we are going to vary the rotations so make the plant look more "natural":

@codeblock{
(define (plant2 iterations)
  (if (= iterations 1)
      (leaf (* iterations 5))
      (rotate (- (random 60) 30) ; -30 to 30 degrees
              (overlay/align "center" "top"
                             (branch (* iterations 10))
                             (plant2 (- iterations 1))
              )
      )
  )
)
}

👉 Repeat @code{(plant2 6)} to see if the output resembles natural plants.

So far we have only had single braches, but we can more:

@codeblock{
(define (plant3 n)
  (if (<= n 1)
      (leaf (* n 5))
      (overlay
       (rotate 40
              (overlay/align "center" "top"
                             (branch (* n 10))
                             (plant3 (- n 1))
              )
       )
       (rotate -40
              (overlay/align "center" "top"
                             (branch (* n 10))
                             (plant3 (- n 1))
              )
       )
      )
  )
)
}

👉 Run @code{(plant3 2)} and @code{(plant3 3)}.

Let us make that more random:
@codeblock{
(define (plant4 n)
  (if (= n 1)
      (leaf (* n 5))
      (overlay
       (rotate (random 60)
              (overlay/align "center" "top"
                             (branch (* n 10))
                             (plant4 (- n 1))
              )
       )
       (rotate (- (random 60))
              (overlay/align "center" "top"
                             (branch (* n 10))
                             (plant4 (- n 1))
              )
       )
      )
  )
)
}

👉 Run @code{plant4} with arguments from 2 to 7.
Does the plant start looking "natural"? What if you change some of the parameters?

@section{Advanced Problem-Solving}




@subsection{The Towers of Hanoi}
In this section we are going to look at a problem is that very difficult solve to without recursion,
but easy to solve with recursion.
At the end I hope that you will see that recusion really is a kind of magic superpower.

The problem we are going to look at is called the Towers of Hanoi:

The tower of Hanoi (also called the tower of Brahma or the Lucas tower)
was invented by a French mathematician Édouard Lucas in the 19th century.
It is associated with a legend of a Hindu temple where the puzzle was supposedly
used to increase the mental discipline of young priests.
In the legend the young priests were given 64 gold disks stacked neatly on one of three posts.
Each disk rested on a slightly larger disk.
The priests' goal was to re-create the stack on a different post by moving disks, one at a time,
to another post with the rule that a larger disk could never be placed on top of a smaller disk. 
(Science Buddies, Sabine De Brabandere. (2017, October 26). The Tower of Hanoi. Scientific American.
@url{https://www.scientificamerican.com/article/the-tower-of-hanoi})

There are four rules for moving the discs:
@itemlist[#:style 'unordered
          @item{Discs are moved one at a time.}
          @item{A disc can only be moved from the top of a pile.}
          @item{Any disc that can be moved, can be placed on an empty peg.}
          @item{Only a smaller disc can be placed on top of a bigger disc.}
         ]

👉 Start with one disc, can you solve how to move the disc to another peg?

Too easy? Go on...

👉 With two discs, can you solve how to move the pile to another peg?

👉 With three discs, can you solve how to move the pile to another peg?

For musical introduction see:
Numberphile. (2021, October 27). Key to the Tower of Hanoi - Numberphile [Video]. YouTube.
@url{https://www.youtube.com/watch?v=PGuRmqpr6Oo}.

For an animated introduction see:
Reducible. (2020, May 26). Towers of Hanoi: A Complete Recursive Visualization [Video]. YouTube.
@url{https://www.youtube.com/watch?v=rf6uf3jNjbo}

For a Khan introduction see:
Towers of Hanoi. (n.d.). Khan Academy.
@url{https://www.khanacademy.org/computing/computer-science/algorithms/towers-of-hanoi/a/towers-of-hanoi}

For a mathematical introduction see:
3Blue1Brown. (2016, November 25). Binary, Hanoi and Sierpinski, part 1 [Video]. YouTube.
@url{https://www.youtube.com/watch?v=2SUvWfNJSsM}

We are going to write a program that can move a pile of discs from one peg to another.
The program will tell us the moves we have to make in order to move a pile of discs
from one peg to another. We are going to call the pegs left to right: "A", "B", "C".

Let us start by solving the simplest problem we can:
Moving one disc from one peg to an empty peg or a peg with bigger discs.
All the program has to do is return the "move" instruction:

@codeblock{
; Purpose: Move one disc from one named peg to an empty named peg or a peg with bigger discs.
; So given the name of a peg and the name of an empty peg, create the instruction to move
; from the former peg to the latter peg.
; Signature: String String -> String
; Examples
; (move "A" "B") -> "Move a disc from A to B;"
; (move "A" "C") -> "Move a disc from A to B;"
(define (move from to)
  (string-append "Move a disc from " from " to " to "; " )
)
}

Now, what about two discs?
We have to first move one disc to another peg and then move a second disc to the destination peg,
and then finally move the first disc onto the destination disc.
So to solve this situation we need a source pig, and a destination peg, but also a helper peg.

@codeblock{
; Purpose: Move two disc from one named peg to an empty named peg or a peg with bigger discs.
; So given the name of a peg and the name of an empty peg, create the instructions to move
; from the former peg to the latter peg using a helper peg.
; Signature: String String String -> String
; Examples
; (move-two "A" "B" "C") -> "Move disc from A to B; Move disc from A to C; Move disc from B to C;"
(define (move-two from helper to)
  (string-append (move from helper) (move from to) (move helper to))
)
}

How can we now solve the general problem: given the size of a pile on a peg,
how can we move the discs to a destination peg, using a another peg on the way?

Let us start with the a simple case: if the pile only has one disc we can use @code{move}.

👉 There is actually a simpler case. Can you see what it is? (hint: simpler means smaller)

So we can start with a template, using recursion on the number of discs that have to be moved:

@codeblock{
(define (solve-hanoi number-discs from helper to)
  (if (= number-discs 1)
      (move from to)
      ...
  )
)
}

From your work with three discs, you might have noticed a pattern that the discs have to move in:
First we get @code{n-1} (smaller) discs out of the way, then we move the @code{n}th disc to the final destination,
and then we finally move the first @code{n-1} (smaller) discs to the destination.

To recap that in a more algorithmic way:
@itemlist[#:style 'ordered
          @item{Move @code{n-1} discs from the source to the helper peg.}
          @item{Move a disc from the source to the destination peg (directly).}
          @item{Move @code{n-1} discs from the helper to the destination peg.}
         ]

This we can directly translate into Lisp:

@codeblock{
(define (solve-hanoi number-discs from helper to)
  (if (= number-discs 1)
      ; base case
      (move from to)
      ; recursive case
      (string-append       
       (solve-hanoi (- number-discs 1) from to helper)
       (move from to)
       (solve-hanoi (- number-discs 1) helper from to)
      )
  )
)
}

👉 What does: @code{(solve-hanoi 1 "A" "B" "C")} tell you to do?

👉 What does: @code{(solve-hanoi 2 "A" "B" "C")} tell you to do?

👉 What does: @code{(solve-hanoi 4 "A" "B" "C")} tell you to do? Is it correct?
Check by carrying out the instructions manually.

👉 Can you simplify the function by using @code{(zero? number-discs)}?
What else has to change?


(Inspired by:
Computerphile. (2019, October 1). Recursion 'Super Power' (in Python) - Computerphile [Video]. YouTube.
@url{https://www.youtube.com/watch?v=8lhxIOAfDss})

@section{References}

2.2 image guide. (n.d.). Racket Documentation.
@url{https://docs.racket-lang.org/teachpack/2htdpimage-guide.html}

Beauty and joy of computing. (n.d.). The Beauty and Joy of Computing.
@url{https://bjc.edc.org/bjc-r/topic/topic.html?topic=nyc_bjc/7-recursion-trees-fractals.topic&course=bjc4nyc.html}

Borner, M. (2024, April 8). Lambda screen: Fractals in pure lambda calculus. Text.
@url{https://text.marvinborner.de/2024-03-25-02.html}

H A., Sussman, G. J., & Sussman, J. (2007). Structure and interpretation of computer programs - 2nd edition. Justin Kelly. 

Heap, D. (2012, June 8). racket recursion video 1/6 --- triangle recursion [Video]. YouTube.
@url{https://www.youtube.com/watch?v=gZAXE1GWSF0}

Ho, N. (2023, January 1). An approach to sound synthesis with L-systems. Nathan Ho.
@url{https://nathan.ho.name/posts/sound-synthesis-with-l-systems/}

Krishnamurthi, S. (n.d.). How not to teach recursion [Video]. Welcome!.
@url{https://parentheticallyspeaking.org/articles/how-not-to-teach-recursion}

Olivas, A. (2024). Antoni-ooo/CISC-106-Honors-Project: An honors project I had made for my mesa college introduction to programming class in spring 2024 =). GitHub.
@url{https://github.com/antoni-ooo/CISC-106-Honors-Project}

@section{Appendix A: Other Great Ideas}

@subsection{Logistic Growth}
@url{https://en.wikipedia.org/wiki/Logistic_function}
@url{https://math.libretexts.org/Bookshelves/Applied_Mathematics/Math_in_Society_(Lippman)/08%3A_Growth_Models/8.06%3A_Logistic_Growth}

@subsection{Advanced Mondrian}

@codeblock{
(define (mondrian numb width height)
  (cond
    ((<= numb 0) (mondrian-box width height))
    ((= (random 2) 0)
      (above (mondrian (- numb 1)         width (/ height 2))
             (mondrian (floor (/ numb 2)) width (/ height 2))
             )
      )
    (else
      (beside (mondrian (floor (/ numb 2)) (/ width 2) height)
              (mondrian (- numb 1)         (/ width 2) height)
              )
     )
    )
)
}

@codeblock{
(define golden-ratio (/ (+ 1 (sqrt 5)) 2))
(define (mondrian iterations width height)
  (cond
    ((= iterations 0) (mondrian-box width height))
    ((= (random 2) 0)
      (above (mondrian (- iterations 1) width (* height (/ 1 golden-ratio)))
             (mondrian (- iterations 1) width (* height (- 1 (/ 1 golden-ratio))))
      )
    )
    (else
      (beside (mondrian (- iterations 1) (* width (/ 1 golden-ratio)) height)
              (mondrian (- iterations 1) (* width (- 1 (/ 1 golden-ratio))) height)
      )
    )
  )
)
}

@subsection{The Collatz Conjecture}
Wikipedia contributors. (2024, July 28). Collatz conjecture. In Wikipedia, The Free Encyclopedia.
Retrieved 18:24, August 12, 2024, from @url{https://en.wikipedia.org/w/index.php?title=Collatz_conjecture&oldid=1237098889}

#import "calculations.typ": *
#import "equation.typ": *
#import "endnotes.typ": *
#import "headings.typ": *
#import "images.typ": *
#import "lists.typ": *
#import "page.typ": *
#import "tables.typ": *
#import "title.typ": *
#import "utilities.typ": *

#let main-settings = body => {
  show: page-settings
  show: heading-settings
  show: images-settings
  show: tables-settings
  show: equation-settings
  show: utilities-settings

  body
}

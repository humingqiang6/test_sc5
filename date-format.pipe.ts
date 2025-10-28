import { Pipe, PipeTransform } from '@angular/core';

@Pipe({
  name: 'dateFormat'
})
export class DateFormatPipe implements PipeTransform {
  transform(value: Date | string | number, format: string = 'yyyy-MM-dd'): string {
    if (!value) {
      return '';
    }

    let date: Date;

    // Convert the input value to a Date object
    if (typeof value === 'string') {
      date = new Date(value);
    } else if (typeof value === 'number') {
      // Assume it's a timestamp
      date = new Date(value);
    } else {
      date = value;
    }

    // Check if the date is valid
    if (isNaN(date.getTime())) {
      return 'Invalid Date';
    }

    // Format the date according to the specified format
    const year = date.getFullYear();
    const month = date.getMonth() + 1;
    const day = date.getDate();
    const hours = date.getHours();
    const minutes = date.getMinutes();
    const seconds = date.getSeconds();

    // Replace format placeholders with actual values
    let formatted = format;
    formatted = formatted.replace('yyyy', year.toString());
    formatted = formatted.replace('MM', month.toString().padStart(2, '0'));
    formatted = formatted.replace('dd', day.toString().padStart(2, '0'));
    formatted = formatted.replace('HH', hours.toString().padStart(2, '0'));
    formatted = formatted.replace('mm', minutes.toString().padStart(2, '0'));
    formatted = formatted.replace('ss', seconds.toString().padStart(2, '0'));

    return formatted;
  }
}
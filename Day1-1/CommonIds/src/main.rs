use std::io;
use std::io::prelude::*;
use std::io::BufReader;
use std::fs::File;

fn main() -> io::Result<()> {
    let f = File::open("ids_data.txt")?;
    let reader = BufReader::new(f);

    let mut counts: [i32; 1000]= [0; 1000];

    for line in reader.lines() {
        let index: usize = line?.parse().unwrap();
        counts[index] += 1;
    }

    let mut largest_counts: [i32; 3]= [0; 3];
    let mut count_indexes: [usize; 3]= [0; 3];

    for i in 0..1000 {
        let count = counts[i];
        if count <= largest_counts[2] {
            continue;
        }

        if count > largest_counts[1] {
            largest_counts[2] = largest_counts[1];
            count_indexes[2] = count_indexes[1];
        }
        else {
            largest_counts[2] = count;
            count_indexes[2] = i;
            continue;
        }

        if count > largest_counts[0] {
            largest_counts[1] = largest_counts[0];
            count_indexes[1] = count_indexes[0];
        }
        else {
            largest_counts[1] = count;
            count_indexes[1] = i;
            continue;
        }

        largest_counts[0] = count;
        count_indexes[0] = i;
    }

    println!("{}", count_indexes[0] * count_indexes[1] * count_indexes[2]);

    Ok(())
}
# Codebook for the SMARVUS data

Describes every column of `smarvus`: the question, its scale and
subscale, whether it is reverse scored, and a descriptive name for the
item columns.

## Usage

``` r
smarvus_codebook
```

## Format

A data frame with 787 rows, one per column of `smarvus`:

- variable_label:

  Column name in smarvus

- new_name:

  Descriptive name for the question columns, NA for others

- master_survey_q_no:

  Question number in the master survey

- data_type:

  Type of data

- measurement_scale:

  The scale the question belongs to

- sub_scale:

  The subscale the question belongs to

- reverse_scored:

  Whether the question is reverse scored

- description_question_item:

  The question text

- response_options_post_processing:

  Response options after processing

- modification_notes:

  Notes on modifications

- data_processing_notes:

  Notes on data processing

- other_notes:

  Other notes

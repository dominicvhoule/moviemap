-- A review with each logged film (written when the film is pinned, or later from its card).
-- Readable with the log (logs are public, like the rest of a map); only the owner can write it ("edit own logs").
alter table public.logs add column if not exists review text;
alter table public.logs drop constraint if exists logs_review_len;
alter table public.logs add constraint logs_review_len check (review is null or char_length(review) <= 5000);

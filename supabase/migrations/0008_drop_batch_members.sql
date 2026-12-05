-- Customers no longer see who else is in a ReqShare batch.
--
-- 0006 added my_batch_members(), a security-definer function that returned
-- every customer in the signed-in customer's ReqShare batches (name, item
-- count, bill total, payment status). The customer dashboard no longer shows
-- that list, so drop the function: a customer can again read only their own
-- rows, through RLS.
--
-- Safe to run before or after deploying the new customer dashboard: the
-- old dashboard treats this function as optional and just logs an error.
--
-- Run once in the Supabase SQL Editor after 0007_remove_claim_code.sql.

drop function if exists my_batch_members();

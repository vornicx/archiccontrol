-- Reassign active commercial responsibilities without changing historical activity authorship.
ALTER TABLE sales_leads DROP CONSTRAINT IF EXISTS sales_leads_owner_check;
ALTER TABLE sales_leads DROP CONSTRAINT IF EXISTS sales_leads_next_action_owner_check;
ALTER TABLE sales_activities DROP CONSTRAINT IF EXISTS sales_activities_actor_check;
UPDATE sales_leads SET owner = 'vadim' WHERE owner <> 'vadim';
UPDATE sales_leads SET next_action_owner = 'vadim' WHERE next_action_owner <> 'vadim';
UPDATE sales_leads SET notes = 'Primero completar migración y elevar la landing. Después se prepara el contacto comercial.' WHERE notes LIKE 'Primero completar migración y elevar la landing. Después pasa a % para contacto.';
UPDATE sales_activities SET actor = 'former_staff' WHERE actor NOT IN ('vadim','system','former_staff');
ALTER TABLE sales_leads ALTER COLUMN owner SET DEFAULT 'vadim';
ALTER TABLE sales_leads ALTER COLUMN next_action_owner SET DEFAULT 'vadim';
ALTER TABLE sales_activities ALTER COLUMN actor SET DEFAULT 'vadim';
ALTER TABLE sales_leads ADD CONSTRAINT sales_leads_owner_check CHECK (owner = 'vadim');
ALTER TABLE sales_leads ADD CONSTRAINT sales_leads_next_action_owner_check CHECK (next_action_owner = 'vadim');
ALTER TABLE sales_activities ADD CONSTRAINT sales_activities_actor_check CHECK (actor IN ('vadim','system','former_staff'));

--
-- PostgreSQL database dump
--


-- Dumped from database version 18.3
-- Dumped by pg_dump version 18.3

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- Data for Name: categories; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.categories VALUES ('bf0a7389-ef3d-4cd7-9585-89021ce1cada', 'Jewellery', 'jewellery', NULL, true, '2026-07-18 17:03:28.14814', 'ACCESSORY');
INSERT INTO public.categories VALUES ('9209de9c-f953-4ed7-a296-574548139519', 'Veils', 'veils', NULL, true, '2026-07-18 17:03:33.046491', 'ACCESSORY');
INSERT INTO public.categories VALUES ('75e4d84f-3d96-46b0-acca-4eca9b3b241d', 'Hair Accessories', 'hair-accessories', NULL, true, '2026-07-18 12:27:41.658207', 'ACCESSORY');
INSERT INTO public.categories VALUES ('23658bef-0006-446e-a4cc-60956f2d0fef', 'Bridal Belts & Sashes', 'belts-sashes', NULL, true, '2026-07-18 12:27:41.658207', 'ACCESSORY');
INSERT INTO public.categories VALUES ('fee85fa2-c948-4d15-bacd-9732e758dd64', 'Gloves', 'gloves', NULL, true, '2026-07-18 12:27:41.658207', 'ACCESSORY');
INSERT INTO public.categories VALUES ('00757edb-d735-4e3c-828a-c934641d8f6f', 'Bridal Bags', 'bridal-bags', NULL, true, '2026-07-18 12:27:41.658207', 'ACCESSORY');
INSERT INTO public.categories VALUES ('b681b692-f2dd-4dbb-a8ee-2a0e0e3d16fb', 'Garters', 'garters', NULL, true, '2026-07-18 12:27:41.658207', 'ACCESSORY');
INSERT INTO public.categories VALUES ('3214029b-bce9-4eb1-a39e-fcd073630ed3', 'Party Dresses', 'party-dresses', NULL, true, '2026-07-18 12:41:17.131259', 'DRESS');
INSERT INTO public.categories VALUES ('57f0a367-7d1e-405c-8b51-7c33ab043330', 'Bridal Gowns', 'bridal-gowns', NULL, true, '2026-07-18 12:41:17.131259', 'DRESS');


--
-- Data for Name: gallery_images; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.gallery_images VALUES ('7e99ff5f-4c87-40b3-aea0-cd3380fe9731', 'https://res.cloudinary.com/dexuqaeuf/image/upload/v1785248240/blanche-bridal/gallery/evx1lc1t6j5086g655he.png', 'blanche-bridal/gallery/evx1lc1t6j5086g655he', NULL, 0, true, '2026-07-28 19:47:19.219417');
INSERT INTO public.gallery_images VALUES ('b1ff1908-4622-4783-bb3c-77ee1a82f84a', 'https://res.cloudinary.com/dexuqaeuf/image/upload/v1785248358/blanche-bridal/gallery/tdwbimdpkqoypeuobilf.png', 'blanche-bridal/gallery/tdwbimdpkqoypeuobilf', NULL, 0, true, '2026-07-28 19:49:18.956545');
INSERT INTO public.gallery_images VALUES ('8f2ab0dc-2400-459d-a242-52d1db4eedd2', 'https://res.cloudinary.com/dexuqaeuf/image/upload/v1785248345/blanche-bridal/gallery/z24sxebqvilkts8hjzql.png', 'blanche-bridal/gallery/z24sxebqvilkts8hjzql', NULL, 0, true, '2026-07-28 19:49:19.189451');
INSERT INTO public.gallery_images VALUES ('862ecf1f-e5ce-483c-90c0-a4f58fffc44d', 'https://res.cloudinary.com/dexuqaeuf/image/upload/v1785248326/blanche-bridal/gallery/ryuek3mbobftg9h58k6z.png', 'blanche-bridal/gallery/ryuek3mbobftg9h58k6z', NULL, 0, true, '2026-07-28 19:49:19.454845');
INSERT INTO public.gallery_images VALUES ('316d6f81-6ebf-434c-9107-819f3cb0fce9', 'https://res.cloudinary.com/dexuqaeuf/image/upload/v1785248358/blanche-bridal/gallery/xpqv2fmgdrwynpgs2cbx.png', 'blanche-bridal/gallery/xpqv2fmgdrwynpgs2cbx', NULL, 0, true, '2026-07-28 19:49:19.720627');
INSERT INTO public.gallery_images VALUES ('0dd6eb7e-58c6-4530-b5ae-8c61d0dd2d8d', 'https://res.cloudinary.com/dexuqaeuf/image/upload/v1785248360/blanche-bridal/gallery/xw9u5ky7fywafqfekoge.png', 'blanche-bridal/gallery/xw9u5ky7fywafqfekoge', NULL, 0, true, '2026-07-28 19:49:19.984564');
INSERT INTO public.gallery_images VALUES ('626eefb1-a51d-45a1-9118-81109396f687', 'https://res.cloudinary.com/dexuqaeuf/image/upload/v1785248426/blanche-bridal/gallery/g7yynkffpwlcosvsxj27.png', 'blanche-bridal/gallery/g7yynkffpwlcosvsxj27', NULL, 0, true, '2026-07-28 19:50:42.141463');
INSERT INTO public.gallery_images VALUES ('88bdcf0f-2fc6-42db-aabe-5b9666eea0e8', 'https://res.cloudinary.com/dexuqaeuf/image/upload/v1785248441/blanche-bridal/gallery/yp7ukojhpfup6cye0f3s.png', 'blanche-bridal/gallery/yp7ukojhpfup6cye0f3s', NULL, 0, true, '2026-07-28 19:50:42.326364');
INSERT INTO public.gallery_images VALUES ('898051d6-c51c-41e7-9e7d-cd41e0b3fb76', 'https://res.cloudinary.com/dexuqaeuf/image/upload/v1785248412/blanche-bridal/gallery/ichzcbcs58jnbdthkzdj.png', 'blanche-bridal/gallery/ichzcbcs58jnbdthkzdj', NULL, 0, true, '2026-07-28 19:50:42.540573');
INSERT INTO public.gallery_images VALUES ('d2e24ce7-327b-44fe-a865-00a3be83b402', 'https://res.cloudinary.com/dexuqaeuf/image/upload/v1785248443/blanche-bridal/gallery/l4htakeiaajlbvfxviwd.png', 'blanche-bridal/gallery/l4htakeiaajlbvfxviwd', NULL, 0, true, '2026-07-28 19:50:42.75326');
INSERT INTO public.gallery_images VALUES ('6302f537-17d7-43e4-8415-006334ffdde1', 'https://res.cloudinary.com/dexuqaeuf/image/upload/v1784423840/blanche-bridal/gallery/fdx9bk5j5yl3mc32ektb.png', 'blanche-bridal/gallery/fdx9bk5j5yl3mc32ektb', '', 0, true, '2026-07-19 06:47:16.587626');


--
-- Data for Name: products; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.products VALUES ('0821c105-19d4-4196-8201-7a7dbeda7428', 'Lace & Satin Garter Set', 'lace-satin-garter-set', 'Two-piece garter set — one to keep, one to toss — in ivory lace and satin.', 'ACCESSORY', 'b681b692-f2dd-4dbb-a8ee-2a0e0e3d16fb', NULL, 2800.00, 12, '[]', true, true, '2026-07-18 12:27:41.658207', '2026-07-18 18:06:17.618648', NULL, NULL);
INSERT INTO public.products VALUES ('5359f117-ce65-468c-8a61-07048caa8491', 'Emerald Green Satin Slip Dress', 'emerald-green-satin-slip-dress', 'Bias-cut emerald satin slip dress with a cowl neckline, perfect for evening parties and receptions.', 'DRESS', '3214029b-bce9-4eb1-a39e-fcd073630ed3', 5000.00, NULL, 3, '["M","L"]', true, true, '2026-07-18 12:41:17.131259', '2026-08-14 13:11:35.055517', NULL, 50000.00);
INSERT INTO public.products VALUES ('3533cf48-8e2e-4a4f-b729-333f45c95845', 'Crystal Hair Vine', 'crystal-hair-vine', 'Delicate crystal-beaded hair vine, wraps easily into an updo or half-up style.', 'ACCESSORY', '75e4d84f-3d96-46b0-acca-4eca9b3b241d', NULL, 6800.00, 8, '[]', true, true, '2026-07-18 12:27:41.658207', '2026-07-18 17:59:14.223939', NULL, NULL);
INSERT INTO public.products VALUES ('7e11ae43-14fe-4dc5-97be-4bdb514752f3', 'Embroidered Evening Bag', 'embroidered-evening-bag', 'Small embroidered box-style evening bag with a delicate chain strap.', 'ACCESSORY', '00757edb-d735-4e3c-828a-c934641d8f6f', NULL, 7000.00, 5, '[]', true, true, '2026-07-18 12:27:41.658207', '2026-11-27 07:05:57.402655', NULL, NULL);
INSERT INTO public.products VALUES ('5d2ee46e-63e9-4433-835a-b80ba5a31a73', 'Ivory Satin Ribbon Belt', 'ivory-satin-ribbon-belt', 'Simple ivory satin ribbon belt, ties at the back with a soft bow.', 'ACCESSORY', '23658bef-0006-446e-a4cc-60956f2d0fef', NULL, 4000.00, 10, '[]', true, true, '2026-07-18 12:27:41.658207', '2026-07-18 18:01:42.487875', NULL, NULL);
INSERT INTO public.products VALUES ('6e2e575c-be50-439e-9d94-5b841662ed9a', 'Satin Opera Gloves', 'satin-opera-gloves', 'Full-length satin opera gloves, classic and elegant for formal ceremonies.', 'ACCESSORY', 'fee85fa2-c948-4d15-bacd-9732e758dd64', NULL, 5200.00, 5, '[]', true, true, '2026-07-18 12:27:41.658207', '2026-07-18 18:03:40.209634', NULL, NULL);
INSERT INTO public.products VALUES ('bb6a5859-0c06-4e90-b9c0-7f715c514b2d', 'Pearl Drop Necklace', 'pearl-drop-necklace', 'Freshwater pearl pendant on a delicate gold-tone chain, perfect for bridal or evening wear.', 'ACCESSORY', 'bf0a7389-ef3d-4cd7-9585-89021ce1cada', NULL, 5500.00, 8, '[]', true, true, '2026-07-18 17:27:37.314893', '2026-08-20 06:08:57.087837', NULL, NULL);
INSERT INTO public.products VALUES ('dbf81bf4-60fd-473d-a101-7edc510569ad', 'Fingertip Blusher Veil', 'fingertip-blusher-veil', 'Two-tier fingertip-length veil with soft raw-cut edge, ivory tulle, includes detachable blusher layer.', 'ACCESSORY', '9209de9c-f953-4ed7-a296-574548139519', NULL, 7200.00, 8, '[]', true, true, '2026-07-18 17:53:40.451336', '2026-08-20 06:30:33.66665', NULL, NULL);
INSERT INTO public.products VALUES ('92f9888c-0b84-43a4-b22e-0f7849a3b841', 'Pearl-Trimmed Garter', 'pearl-trimmed-garter', 'Single satin garter finished with a row of small pearls.', 'ACCESSORY', 'b681b692-f2dd-4dbb-a8ee-2a0e0e3d16fb', NULL, 2200.00, 13, '[]', true, true, '2026-07-18 12:27:41.658207', '2026-07-23 20:56:46.084849', NULL, NULL);
INSERT INTO public.products VALUES ('6168585b-b5e5-4b69-8899-b261adffaef5', 'Burgundy Off-Shoulder Midi Dress', 'burgundy-off-shoulder-midi-dress', 'Off-shoulder burgundy midi dress with a ruched bodice, suited to bridesmaids or formal dinners.', 'DRESS', '3214029b-bce9-4eb1-a39e-fcd073630ed3', 7500.00, NULL, 4, '["M","L"]', true, true, '2026-07-18 12:41:17.131259', '2026-08-14 13:06:38.319523', NULL, 45000.00);
INSERT INTO public.products VALUES ('8f5dfa7b-6a26-4e06-81fc-3bfcfde183b1', 'Classic Ball Gown with Cathedral Train', 'classic-ball-gown-with-cathedral-train', 'Traditional ivory ball gown with a structured bodice, full tulle skirt, and cathedral-length train.', 'DRESS', '57f0a367-7d1e-405c-8b51-7c33ab043330', 25000.00, NULL, 2, '["M","L"]', true, true, '2026-07-18 12:41:17.131259', '2026-08-14 13:07:20.300929', NULL, 75000.00);
INSERT INTO public.products VALUES ('877bb97b-d563-4215-aee6-36350d1bd9d9', 'Crystal Rhinestone Sash', 'crystal-rhinestone-sash', 'Thin rhinestone-embellished sash to cinch and define the waistline of any silhouette.', 'ACCESSORY', '23658bef-0006-446e-a4cc-60956f2d0fef', NULL, 9500.00, 9, '[]', true, true, '2026-07-18 12:27:41.658207', '2026-07-20 17:06:59.822188', NULL, NULL);
INSERT INTO public.products VALUES ('a649542c-027d-4b04-a791-522673c48da1', 'Pearl Clutch Purse', 'pearl-clutch-purse', 'Compact pearl-embellished clutch, just enough room for the essentials.', 'ACCESSORY', '00757edb-d735-4e3c-828a-c934641d8f6f', NULL, 8200.00, 9, '[]', true, true, '2026-07-18 12:27:41.658207', '2026-08-19 08:54:48.057124', NULL, NULL);
INSERT INTO public.products VALUES ('2ab7dfac-2c5d-4122-80ec-e3dffa2f8182', 'Champagne Tulle Party Gown', 'champagne-tulle-party-gown', 'Layered champagne tulle gown with a fitted bodice, statement piece for larger celebrations.', 'DRESS', '3214029b-bce9-4eb1-a39e-fcd073630ed3', 10000.00, NULL, 2, '["M","L"]', true, true, '2026-07-18 12:41:17.131259', '2026-08-14 13:09:32.696557', NULL, 60000.00);
INSERT INTO public.products VALUES ('d6bef88d-07c2-481f-95a1-a38df3ac5403', 'Blush Sequin Cocktail Dress', 'blush-sequin-cocktail-dress', 'Fully sequined blush mini dress with a fitted silhouette, ideal for engagement parties and pre-wedding events.', 'DRESS', '3214029b-bce9-4eb1-a39e-fcd073630ed3', 7000.00, NULL, 5, '["S","M","L"]', true, true, '2026-07-18 12:41:17.131259', '2026-08-14 13:09:53.412923', NULL, 25000.00);
INSERT INTO public.products VALUES ('32125a5d-3480-46c8-b851-6725500f9b37', 'Lace Fingerless Gloves', 'lace-fingerless-gloves', 'Elbow-length fingerless lace gloves with a scalloped edge.', 'ACCESSORY', 'fee85fa2-c948-4d15-bacd-9732e758dd64', NULL, 4500.00, 5, '[]', true, true, '2026-07-18 12:27:41.658207', '2026-08-19 09:12:32.501429', NULL, NULL);
INSERT INTO public.products VALUES ('0eb9b57f-8b72-485f-a46a-fd17a9a68477', 'Cathedral Lace-Edge Veil', 'cathedral-lace-edge-veil', 'Single-tier cathedral-length veil with a scalloped lace edge, ivory tulle.', 'ACCESSORY', '9209de9c-f953-4ed7-a296-574548139519', NULL, 12000.00, 3, '[]', true, true, '2026-07-18 17:34:18.871189', '2026-08-20 07:47:38.758945', NULL, NULL);
INSERT INTO public.products VALUES ('27a74bcb-1ff9-41eb-a92b-581b2fa2b705', 'Pearl Hair Pins (Set of 6)', 'pearl-hair-pins-set-of-6', 'Set of six small pearl-topped pins for securing veils or adding subtle sparkle to any updo.', 'ACCESSORY', '75e4d84f-3d96-46b0-acca-4eca9b3b241d', NULL, 3200.00, 18, '[]', true, true, '2026-07-18 12:27:41.658207', '2026-08-19 09:23:56.492382', NULL, NULL);
INSERT INTO public.products VALUES ('2035fb90-9a3b-46f5-abcf-0515cd8117da', 'Rose Gold Bridal Tiara', 'rose-gold-bridal-tiara', 'Rose gold-plated tiara with cubic zirconia detailing, adjustable band for a comfortable fit.', 'ACCESSORY', 'bf0a7389-ef3d-4cd7-9585-89021ce1cada', NULL, 18500.00, 0, '[]', true, true, '2026-07-18 17:48:02.637041', '2026-09-23 17:18:11.931406', NULL, NULL);


--
-- Data for Name: product_images; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.product_images VALUES ('ac681967-1019-4ab1-8d03-fce5e5d23512', 'bb6a5859-0c06-4e90-b9c0-7f715c514b2d', 'https://res.cloudinary.com/dexuqaeuf/image/upload/v1784375856/blanche-bridal/products/q9abruedqsaww25vmg61.webp', 0, true, '2026-07-18 17:27:37.332899', 'blanche-bridal/products/q9abruedqsaww25vmg61');
INSERT INTO public.product_images VALUES ('9d29b77b-3f6c-44c3-affd-fd8e683819b6', 'bb6a5859-0c06-4e90-b9c0-7f715c514b2d', 'https://res.cloudinary.com/dexuqaeuf/image/upload/v1784375857/blanche-bridal/products/edm9mzwrg3f5fqh1ocqd.webp', 1, true, '2026-07-18 17:27:37.336898', 'blanche-bridal/products/edm9mzwrg3f5fqh1ocqd');
INSERT INTO public.product_images VALUES ('c262ba55-1c08-4114-8402-03967f567e7a', 'bb6a5859-0c06-4e90-b9c0-7f715c514b2d', 'https://res.cloudinary.com/dexuqaeuf/image/upload/v1784375858/blanche-bridal/products/attjzp5okwr51okenbwq.webp', 2, true, '2026-07-18 17:27:37.3379', 'blanche-bridal/products/attjzp5okwr51okenbwq');
INSERT INTO public.product_images VALUES ('279962af-d5ff-4b1e-867e-32691d9f04f4', 'bb6a5859-0c06-4e90-b9c0-7f715c514b2d', 'https://res.cloudinary.com/dexuqaeuf/image/upload/v1784375859/blanche-bridal/products/zoeqs8zxoc9bvzmdmnuc.webp', 3, true, '2026-07-18 17:27:37.338899', 'blanche-bridal/products/zoeqs8zxoc9bvzmdmnuc');
INSERT INTO public.product_images VALUES ('5929f7a1-0877-46d2-802f-e43b4ee95c1e', '2035fb90-9a3b-46f5-abcf-0515cd8117da', 'https://res.cloudinary.com/dexuqaeuf/image/upload/v1784377079/blanche-bridal/products/ne7ne5cutdzxflwmwg5d.jpg', 0, true, '2026-07-18 17:48:02.642557', 'blanche-bridal/products/ne7ne5cutdzxflwmwg5d');
INSERT INTO public.product_images VALUES ('f5edf85d-f75f-4325-8547-4794b9923ca0', '2035fb90-9a3b-46f5-abcf-0515cd8117da', 'https://res.cloudinary.com/dexuqaeuf/image/upload/v1784377082/blanche-bridal/products/dsemhjyoq7wjdwl0yvvb.jpg', 1, true, '2026-07-18 17:48:02.644557', 'blanche-bridal/products/dsemhjyoq7wjdwl0yvvb');
INSERT INTO public.product_images VALUES ('d4cd13bb-d067-40c4-8ff8-7992297d7bfa', '2035fb90-9a3b-46f5-abcf-0515cd8117da', 'https://res.cloudinary.com/dexuqaeuf/image/upload/v1784377084/blanche-bridal/products/jyx9niqab8hgje7wsxsu.jpg', 2, true, '2026-07-18 17:48:02.644557', 'blanche-bridal/products/jyx9niqab8hgje7wsxsu');
INSERT INTO public.product_images VALUES ('bae685c1-b78d-43fb-97b4-108cd115b80a', 'dbf81bf4-60fd-473d-a101-7edc510569ad', 'https://res.cloudinary.com/dexuqaeuf/image/upload/v1784377422/blanche-bridal/products/ihrpv2q75d2z6agliucu.webp', 0, true, '2026-07-18 17:53:40.469511', 'blanche-bridal/products/ihrpv2q75d2z6agliucu');
INSERT INTO public.product_images VALUES ('4721d60c-4f7c-4769-bd77-6c57358e7a93', '3533cf48-8e2e-4a4f-b729-333f45c95845', 'https://res.cloudinary.com/dexuqaeuf/image/upload/v1784377756/blanche-bridal/products/xrw8stgah1woh81zasgt.jpg', 0, true, '2026-07-18 17:59:14.200796', 'blanche-bridal/products/xrw8stgah1woh81zasgt');
INSERT INTO public.product_images VALUES ('9c2d9cdc-5742-4a17-b6d0-9f36bcfb238c', '27a74bcb-1ff9-41eb-a92b-581b2fa2b705', 'https://res.cloudinary.com/dexuqaeuf/image/upload/v1784377781/blanche-bridal/products/bkitbjqskdmzwxitnawl.jpg', 0, true, '2026-07-18 17:59:39.629677', 'blanche-bridal/products/bkitbjqskdmzwxitnawl');
INSERT INTO public.product_images VALUES ('4b40f109-2396-4aff-99da-14fe36278e2b', '877bb97b-d563-4215-aee6-36350d1bd9d9', 'https://res.cloudinary.com/dexuqaeuf/image/upload/v1784377846/blanche-bridal/products/c3whhqigamvgyd8v6wwn.webp', 0, true, '2026-07-18 18:00:45.456088', 'blanche-bridal/products/c3whhqigamvgyd8v6wwn');
INSERT INTO public.product_images VALUES ('a69b68e1-5050-4d78-8902-3d959330c544', '877bb97b-d563-4215-aee6-36350d1bd9d9', 'https://res.cloudinary.com/dexuqaeuf/image/upload/v1784377847/blanche-bridal/products/mko7fut9sdwlumwq4hld.webp', 1, true, '2026-07-18 18:00:45.4571', 'blanche-bridal/products/mko7fut9sdwlumwq4hld');
INSERT INTO public.product_images VALUES ('6e65b68c-4730-4074-ae33-e0b58529e97e', '5d2ee46e-63e9-4433-835a-b80ba5a31a73', 'https://res.cloudinary.com/dexuqaeuf/image/upload/v1784377904/blanche-bridal/products/m8bhrtsax6nbpeb3ktb9.jpg', 0, true, '2026-07-18 18:01:42.483731', 'blanche-bridal/products/m8bhrtsax6nbpeb3ktb9');
INSERT INTO public.product_images VALUES ('2aaa5e2d-3a62-45bd-8136-920bfe06d38d', '5d2ee46e-63e9-4433-835a-b80ba5a31a73', 'https://res.cloudinary.com/dexuqaeuf/image/upload/v1784377904/blanche-bridal/products/mgzxooy3btzckhvpzgxp.jpg', 1, true, '2026-07-18 18:01:42.487875', 'blanche-bridal/products/mgzxooy3btzckhvpzgxp');
INSERT INTO public.product_images VALUES ('15d8c566-b518-4ffe-8339-6ad4b87dab86', '32125a5d-3480-46c8-b851-6725500f9b37', 'https://res.cloudinary.com/dexuqaeuf/image/upload/v1784377976/blanche-bridal/products/u17sy4cej1kif8xep6ln.webp', 0, true, '2026-07-18 18:02:54.526374', 'blanche-bridal/products/u17sy4cej1kif8xep6ln');
INSERT INTO public.product_images VALUES ('38785f5c-b321-484c-abbf-469345352b8d', '6e2e575c-be50-439e-9d94-5b841662ed9a', 'https://res.cloudinary.com/dexuqaeuf/image/upload/v1784378022/blanche-bridal/products/n7sdhbfu00tqejubhokp.webp', 0, true, '2026-07-18 18:03:40.207622', 'blanche-bridal/products/n7sdhbfu00tqejubhokp');
INSERT INTO public.product_images VALUES ('ad64e52b-88c2-4b6e-8be6-8cc345f33e15', '6e2e575c-be50-439e-9d94-5b841662ed9a', 'https://res.cloudinary.com/dexuqaeuf/image/upload/v1784378022/blanche-bridal/products/k6kfflxq3kwknp3c2iqv.webp', 1, true, '2026-07-18 18:03:40.208628', 'blanche-bridal/products/k6kfflxq3kwknp3c2iqv');
INSERT INTO public.product_images VALUES ('e892e374-9e9c-4229-bb3e-4a48bb316922', 'a649542c-027d-4b04-a791-522673c48da1', 'https://res.cloudinary.com/dexuqaeuf/image/upload/v1784378076/blanche-bridal/products/cmeafzkoev5sxgodamra.jpg', 0, true, '2026-07-18 18:04:34.535759', 'blanche-bridal/products/cmeafzkoev5sxgodamra');
INSERT INTO public.product_images VALUES ('2f36c6cc-38cb-4233-89a2-35404caa93ea', 'a649542c-027d-4b04-a791-522673c48da1', 'https://res.cloudinary.com/dexuqaeuf/image/upload/v1784378076/blanche-bridal/products/yromjcwuuuyzm49wqj8u.jpg', 1, true, '2026-07-18 18:04:34.537764', 'blanche-bridal/products/yromjcwuuuyzm49wqj8u');
INSERT INTO public.product_images VALUES ('9acd0b68-1ce3-48f8-b407-513261303711', '7e11ae43-14fe-4dc5-97be-4bdb514752f3', 'https://res.cloudinary.com/dexuqaeuf/image/upload/v1784378119/blanche-bridal/products/dp5jl7aku3wnqn8ncoar.jpg', 0, true, '2026-07-18 18:05:17.878844', 'blanche-bridal/products/dp5jl7aku3wnqn8ncoar');
INSERT INTO public.product_images VALUES ('60e0f3dc-f4dc-45ed-8bb1-63ec68b2d0c3', '0821c105-19d4-4196-8201-7a7dbeda7428', 'https://res.cloudinary.com/dexuqaeuf/image/upload/v1784378179/blanche-bridal/products/fht0jrge7ki1fztc8k4y.jpg', 0, true, '2026-07-18 18:06:17.615646', 'blanche-bridal/products/fht0jrge7ki1fztc8k4y');
INSERT INTO public.product_images VALUES ('50bfcb5c-5b99-45a0-b570-f3f34a9fb4c9', '0821c105-19d4-4196-8201-7a7dbeda7428', 'https://res.cloudinary.com/dexuqaeuf/image/upload/v1784378179/blanche-bridal/products/rvnww5szagzygxjbkdpl.jpg', 1, true, '2026-07-18 18:06:17.617648', 'blanche-bridal/products/rvnww5szagzygxjbkdpl');
INSERT INTO public.product_images VALUES ('18b9c5af-1fd1-4bfa-ae6e-e3845a834a2b', '92f9888c-0b84-43a4-b22e-0f7849a3b841', 'https://res.cloudinary.com/dexuqaeuf/image/upload/v1784378243/blanche-bridal/products/jgscocwem0x9gql3njst.webp', 0, true, '2026-07-18 18:07:22.362383', 'blanche-bridal/products/jgscocwem0x9gql3njst');
INSERT INTO public.product_images VALUES ('17aaa7e8-0637-452a-bbba-8bbc36881ec0', '92f9888c-0b84-43a4-b22e-0f7849a3b841', 'https://res.cloudinary.com/dexuqaeuf/image/upload/v1784378243/blanche-bridal/products/bcjistghudbuynzdmcfd.webp', 1, true, '2026-07-18 18:07:22.364387', 'blanche-bridal/products/bcjistghudbuynzdmcfd');
INSERT INTO public.product_images VALUES ('1d669a26-7695-4ae8-a33f-27ce147cb933', '92f9888c-0b84-43a4-b22e-0f7849a3b841', 'https://res.cloudinary.com/dexuqaeuf/image/upload/v1784378244/blanche-bridal/products/zpbpbbliypmqboz9psbb.webp', 2, true, '2026-07-18 18:07:22.364387', 'blanche-bridal/products/zpbpbbliypmqboz9psbb');
INSERT INTO public.product_images VALUES ('7b87d162-6279-4ef1-a9f1-006b262997b9', '0eb9b57f-8b72-485f-a46a-fd17a9a68477', 'https://res.cloudinary.com/dexuqaeuf/image/upload/v1784378306/blanche-bridal/products/zz1ulhbrklmwhbfx6qwc.jpg', 0, true, '2026-07-18 18:08:23.8538', 'blanche-bridal/products/zz1ulhbrklmwhbfx6qwc');
INSERT INTO public.product_images VALUES ('9cee9f88-0b85-4787-9e36-696c0888c3d9', 'dbf81bf4-60fd-473d-a101-7edc510569ad', 'https://res.cloudinary.com/dexuqaeuf/image/upload/v1784377422/blanche-bridal/products/cnqlrftjzbiukgqbtvs3.webp', 1, false, '2026-07-18 17:53:40.470509', 'blanche-bridal/products/cnqlrftjzbiukgqbtvs3');
INSERT INTO public.product_images VALUES ('c05fde75-a3fd-4f41-9cb7-fb12102fd989', 'dbf81bf4-60fd-473d-a101-7edc510569ad', 'https://res.cloudinary.com/dexuqaeuf/image/upload/v1784377422/blanche-bridal/products/hwowdzfyhkmpxbba6bwy.webp', 2, false, '2026-07-18 17:53:40.470509', 'blanche-bridal/products/hwowdzfyhkmpxbba6bwy');
INSERT INTO public.product_images VALUES ('5e5bc3ec-18bb-4b9f-bb90-7887a5937b29', 'd6bef88d-07c2-481f-95a1-a38df3ac5403', 'https://res.cloudinary.com/dexuqaeuf/image/upload/v1786699833/blanche-bridal/products/imp29ezipe06mcsregwm.png', 0, true, '2026-08-14 15:00:31.911012', 'blanche-bridal/products/imp29ezipe06mcsregwm');
INSERT INTO public.product_images VALUES ('acf0cd7f-8afc-446d-a6c6-baed0f020794', 'd6bef88d-07c2-481f-95a1-a38df3ac5403', 'https://res.cloudinary.com/dexuqaeuf/image/upload/v1786699833/blanche-bridal/products/gtccrnr8dfmehrjdq5cu.png', 1, true, '2026-08-14 15:00:31.91201', 'blanche-bridal/products/gtccrnr8dfmehrjdq5cu');
INSERT INTO public.product_images VALUES ('330d92ad-307a-4f0f-acd1-4aee7e375331', 'd6bef88d-07c2-481f-95a1-a38df3ac5403', 'https://res.cloudinary.com/dexuqaeuf/image/upload/v1786699833/blanche-bridal/products/ilteod26aman7cjqaq0s.png', 2, true, '2026-08-14 15:00:31.91201', 'blanche-bridal/products/ilteod26aman7cjqaq0s');
INSERT INTO public.product_images VALUES ('66d90e46-c053-4155-9fb1-a78e96536100', 'd6bef88d-07c2-481f-95a1-a38df3ac5403', 'https://res.cloudinary.com/dexuqaeuf/image/upload/v1786699834/blanche-bridal/products/c1rzgp19sjejvxbdhgcm.png', 3, true, '2026-08-14 15:00:31.913009', 'blanche-bridal/products/c1rzgp19sjejvxbdhgcm');
INSERT INTO public.product_images VALUES ('f596aacd-42c2-407a-86c7-2d3cd702147a', 'd6bef88d-07c2-481f-95a1-a38df3ac5403', 'https://res.cloudinary.com/dexuqaeuf/image/upload/v1786699833/blanche-bridal/products/y3q4gaubtpd7bzsqiz1r.png', 4, true, '2026-08-14 15:00:31.913009', 'blanche-bridal/products/y3q4gaubtpd7bzsqiz1r');
INSERT INTO public.product_images VALUES ('ed969d98-7469-4648-834e-6ea57c14ad8b', '6168585b-b5e5-4b69-8899-b261adffaef5', 'https://res.cloudinary.com/dexuqaeuf/image/upload/v1786699845/blanche-bridal/products/gbmnyvvfctyjbkkfn0t4.png', 0, true, '2026-08-14 15:00:43.375008', 'blanche-bridal/products/gbmnyvvfctyjbkkfn0t4');
INSERT INTO public.product_images VALUES ('d1101111-27dd-4848-9997-677783d83056', '6168585b-b5e5-4b69-8899-b261adffaef5', 'https://res.cloudinary.com/dexuqaeuf/image/upload/v1786699845/blanche-bridal/products/cxnhzkh2lbu4hseul5q7.png', 1, true, '2026-08-14 15:00:43.376014', 'blanche-bridal/products/cxnhzkh2lbu4hseul5q7');
INSERT INTO public.product_images VALUES ('8220e440-fab1-482d-a5be-4051976fae85', '6168585b-b5e5-4b69-8899-b261adffaef5', 'https://res.cloudinary.com/dexuqaeuf/image/upload/v1786699845/blanche-bridal/products/kdjdaatzqiskttdinnic.png', 2, true, '2026-08-14 15:00:43.377014', 'blanche-bridal/products/kdjdaatzqiskttdinnic');
INSERT INTO public.product_images VALUES ('6cd9b09d-abb5-4434-9c5b-cc89a4d3cb31', '6168585b-b5e5-4b69-8899-b261adffaef5', 'https://res.cloudinary.com/dexuqaeuf/image/upload/v1786699845/blanche-bridal/products/o2f66hbrp4zgzdkkvl3o.png', 3, true, '2026-08-14 15:00:43.377014', 'blanche-bridal/products/o2f66hbrp4zgzdkkvl3o');
INSERT INTO public.product_images VALUES ('d302cd94-ed53-4b2b-8d5c-6df7e713fffb', '6168585b-b5e5-4b69-8899-b261adffaef5', 'https://res.cloudinary.com/dexuqaeuf/image/upload/v1786699845/blanche-bridal/products/nb3sm6yxztix623fe4jh.png', 4, true, '2026-08-14 15:00:43.378015', 'blanche-bridal/products/nb3sm6yxztix623fe4jh');
INSERT INTO public.product_images VALUES ('c81361a7-9f24-49ce-91a9-e545f0a9069a', '2ab7dfac-2c5d-4122-80ec-e3dffa2f8182', 'https://res.cloudinary.com/dexuqaeuf/image/upload/v1786700053/blanche-bridal/products/hruuio8lzjlfsoktf9oj.png', 0, true, '2026-08-14 15:04:18.558649', 'blanche-bridal/products/hruuio8lzjlfsoktf9oj');
INSERT INTO public.product_images VALUES ('2ebd4177-0106-4739-bd52-3a0dfa12eecd', '2ab7dfac-2c5d-4122-80ec-e3dffa2f8182', 'https://res.cloudinary.com/dexuqaeuf/image/upload/v1786700053/blanche-bridal/products/ceptdvvc5wm0p1rptaqt.png', 1, true, '2026-08-14 15:04:18.56065', 'blanche-bridal/products/ceptdvvc5wm0p1rptaqt');
INSERT INTO public.product_images VALUES ('9596f58c-e5e4-4136-831c-aa827864f6e7', '2ab7dfac-2c5d-4122-80ec-e3dffa2f8182', 'https://res.cloudinary.com/dexuqaeuf/image/upload/v1786700053/blanche-bridal/products/gy7polv007opthn1q65l.png', 2, true, '2026-08-14 15:04:18.561649', 'blanche-bridal/products/gy7polv007opthn1q65l');
INSERT INTO public.product_images VALUES ('abc86a36-4804-4495-8339-6aa3bc1612a7', '2ab7dfac-2c5d-4122-80ec-e3dffa2f8182', 'https://res.cloudinary.com/dexuqaeuf/image/upload/v1786700053/blanche-bridal/products/sljq0enhfwhb9blsbomh.png', 3, true, '2026-08-14 15:04:18.561649', 'blanche-bridal/products/sljq0enhfwhb9blsbomh');
INSERT INTO public.product_images VALUES ('1429b8c6-c7f4-48f7-8357-ad0e3db895ed', '2ab7dfac-2c5d-4122-80ec-e3dffa2f8182', 'https://res.cloudinary.com/dexuqaeuf/image/upload/v1786700053/blanche-bridal/products/glum1xalnogb09dfqg4h.png', 4, true, '2026-08-14 15:04:18.562648', 'blanche-bridal/products/glum1xalnogb09dfqg4h');
INSERT INTO public.product_images VALUES ('0eef56e5-1092-4fa6-a800-c8e0f58d1624', '8f5dfa7b-6a26-4e06-81fc-3bfcfde183b1', 'https://res.cloudinary.com/dexuqaeuf/image/upload/v1786700075/blanche-bridal/products/glyyjklmxev7w6jenlre.png', 0, true, '2026-08-14 15:04:33.035125', 'blanche-bridal/products/glyyjklmxev7w6jenlre');
INSERT INTO public.product_images VALUES ('07f276e8-aa82-42fe-b5aa-cfe8c844ce90', '8f5dfa7b-6a26-4e06-81fc-3bfcfde183b1', 'https://res.cloudinary.com/dexuqaeuf/image/upload/v1786700075/blanche-bridal/products/cbrhgaqpqawmf1mdqgwf.png', 1, true, '2026-08-14 15:04:33.036124', 'blanche-bridal/products/cbrhgaqpqawmf1mdqgwf');
INSERT INTO public.product_images VALUES ('44d74b78-0212-4eea-a103-1b35d67e90ab', '8f5dfa7b-6a26-4e06-81fc-3bfcfde183b1', 'https://res.cloudinary.com/dexuqaeuf/image/upload/v1786700075/blanche-bridal/products/wk61oobrchqtgainwwhe.png', 2, true, '2026-08-14 15:04:33.037124', 'blanche-bridal/products/wk61oobrchqtgainwwhe');
INSERT INTO public.product_images VALUES ('b3f7ae22-d54e-428d-bf20-c732627ab2fd', '8f5dfa7b-6a26-4e06-81fc-3bfcfde183b1', 'https://res.cloudinary.com/dexuqaeuf/image/upload/v1786700075/blanche-bridal/products/no4cop6z65rhrahwrhjx.png', 3, true, '2026-08-14 15:04:33.037124', 'blanche-bridal/products/no4cop6z65rhrahwrhjx');
INSERT INTO public.product_images VALUES ('7fd78eec-470f-453c-b8fa-8018cc1b8410', '5359f117-ce65-468c-8a61-07048caa8491', 'https://res.cloudinary.com/dexuqaeuf/image/upload/v1786700083/blanche-bridal/products/tf7uuqw3y8zeybpdzjcr.png', 0, true, '2026-08-14 15:04:41.57466', 'blanche-bridal/products/tf7uuqw3y8zeybpdzjcr');
INSERT INTO public.product_images VALUES ('d3b1db63-1474-44b9-8834-2bd838617b44', '5359f117-ce65-468c-8a61-07048caa8491', 'https://res.cloudinary.com/dexuqaeuf/image/upload/v1786700083/blanche-bridal/products/hzqfspuj20tktxtq4pyo.png', 1, true, '2026-08-14 15:04:41.575207', 'blanche-bridal/products/hzqfspuj20tktxtq4pyo');
INSERT INTO public.product_images VALUES ('c225dded-87e4-4d9a-b07c-fd78536b4078', '5359f117-ce65-468c-8a61-07048caa8491', 'https://res.cloudinary.com/dexuqaeuf/image/upload/v1786700084/blanche-bridal/products/aja2nqqkrftjhuzwzwb8.png', 2, true, '2026-08-14 15:04:41.575207', 'blanche-bridal/products/aja2nqqkrftjhuzwzwb8');
INSERT INTO public.product_images VALUES ('392837ec-d98f-4bb2-92de-6f7c60c7e629', '5359f117-ce65-468c-8a61-07048caa8491', 'https://res.cloudinary.com/dexuqaeuf/image/upload/v1786700084/blanche-bridal/products/gdpld2obw1tys1t9gftt.png', 3, true, '2026-08-14 15:04:41.575207', 'blanche-bridal/products/gdpld2obw1tys1t9gftt');
INSERT INTO public.product_images VALUES ('dc0cd55c-5bf5-4c03-ae87-b4d196c82c0c', '5359f117-ce65-468c-8a61-07048caa8491', 'https://res.cloudinary.com/dexuqaeuf/image/upload/v1786700084/blanche-bridal/products/emhrbnwfw7qvdra6ug84.png', 4, true, '2026-08-14 15:04:41.576214', 'blanche-bridal/products/emhrbnwfw7qvdra6ug84');
INSERT INTO public.product_images VALUES ('07200afe-69c1-4237-b8b8-f1a617b95b3c', 'dbf81bf4-60fd-473d-a101-7edc510569ad', 'https://res.cloudinary.com/dexuqaeuf/image/upload/v1787137286/blanche-bridal/products/lqmonwealmadl0k3m1hd.webp', 0, false, '2026-08-19 16:31:23.949821', 'blanche-bridal/products/lqmonwealmadl0k3m1hd');
INSERT INTO public.product_images VALUES ('1b1b561c-8aee-4481-bbff-2ee90bae9de3', 'dbf81bf4-60fd-473d-a101-7edc510569ad', 'https://res.cloudinary.com/dexuqaeuf/image/upload/v1787137320/blanche-bridal/products/cnyhfqjd6wzvsuxe1hbr.webp', 0, false, '2026-08-19 16:32:04.001939', 'blanche-bridal/products/cnyhfqjd6wzvsuxe1hbr');
INSERT INTO public.product_images VALUES ('0b2185c6-db3c-4abd-a3c6-08bf08e333d7', 'dbf81bf4-60fd-473d-a101-7edc510569ad', 'https://res.cloudinary.com/dexuqaeuf/image/upload/v1787137286/blanche-bridal/products/lqmonwealmadl0k3m1hd.webp', 0, false, '2026-08-19 16:31:58.706001', NULL);
INSERT INTO public.product_images VALUES ('91fa3cf1-8caf-4e57-95a5-002f202a95af', 'dbf81bf4-60fd-473d-a101-7edc510569ad', 'https://res.cloudinary.com/dexuqaeuf/image/upload/v1787137423/blanche-bridal/products/pc72urqb2n5tqnevfp1v.webp', 0, true, '2026-08-19 16:33:41.848302', 'blanche-bridal/products/pc72urqb2n5tqnevfp1v');


--
-- Data for Name: time_slot_config; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.time_slot_config VALUES ('7278f7ef-e51b-4a64-bc8e-22db1c8511ab', 2, '09:00', true);
INSERT INTO public.time_slot_config VALUES ('a4c7ce47-a21f-4f29-a379-485f1a7033e3', 5, '09:00', true);
INSERT INTO public.time_slot_config VALUES ('5ddaa8df-7338-402f-bc59-09dfc73a2f2f', 6, '10:00', true);
INSERT INTO public.time_slot_config VALUES ('b0b4d1f7-7283-427b-9274-fbe0ef65e11a', 1, '11:00', true);
INSERT INTO public.time_slot_config VALUES ('1cdbe6a8-5ce3-441e-a9ea-2139e54ebe6f', 2, '11:00', true);
INSERT INTO public.time_slot_config VALUES ('68c17cf4-5580-47bd-8555-6b24b64bd22d', 3, '11:00', true);
INSERT INTO public.time_slot_config VALUES ('846a58a6-5243-418e-a641-d790de17a0b3', 6, '11:00', true);
INSERT INTO public.time_slot_config VALUES ('1f3879c3-6499-4223-9ccc-a58dfb70feea', 1, '12:00', true);
INSERT INTO public.time_slot_config VALUES ('6feaad57-143d-4e6a-ad27-0d5c58756d2f', 2, '12:00', true);
INSERT INTO public.time_slot_config VALUES ('464514dc-665d-4159-8ad4-b77c5b0c3535', 3, '12:00', true);
INSERT INTO public.time_slot_config VALUES ('36442cd6-7e4d-464d-abf6-308d27ad3459', 4, '12:00', true);
INSERT INTO public.time_slot_config VALUES ('a023c45e-b0d7-48e5-8c14-4d4dd99d226f', 5, '12:00', true);
INSERT INTO public.time_slot_config VALUES ('b428ff9f-8b7c-4d01-8ec3-30ca9841a959', 6, '12:00', true);
INSERT INTO public.time_slot_config VALUES ('0657237e-32c1-4af9-987b-323712bed0e2', 3, '14:00', true);
INSERT INTO public.time_slot_config VALUES ('3bf5e35d-199d-4299-ac27-411f3115f165', 4, '14:00', true);
INSERT INTO public.time_slot_config VALUES ('453d3bae-1e94-4ad1-a1b8-ff726b15044d', 5, '14:00', true);
INSERT INTO public.time_slot_config VALUES ('612d60d5-eb92-4864-b8f9-cc0f44072cea', 6, '14:00', true);
INSERT INTO public.time_slot_config VALUES ('75ce54db-a445-4f3b-aa81-21de4c82feb0', 2, '15:00', true);
INSERT INTO public.time_slot_config VALUES ('1165b264-4c4d-4b32-a03b-b776a7296be3', 3, '15:00', true);
INSERT INTO public.time_slot_config VALUES ('0c14f5e9-3c21-473f-b5d3-f7d960086a6e', 4, '15:00', true);
INSERT INTO public.time_slot_config VALUES ('0bdde653-09fc-4e65-85d7-37230d6e930f', 5, '15:00', true);
INSERT INTO public.time_slot_config VALUES ('2ead42ed-6a19-402e-b736-58f551325d9c', 6, '15:00', true);
INSERT INTO public.time_slot_config VALUES ('9720bc3d-cc4a-4803-a9b8-3314d68b8cd5', 1, '16:00', true);
INSERT INTO public.time_slot_config VALUES ('3913c2ac-0d47-4873-bdcf-1b8d2d08281a', 2, '16:00', true);
INSERT INTO public.time_slot_config VALUES ('7c0bbd78-af5a-4cdd-b4ed-82332f0c1f37', 3, '16:00', true);
INSERT INTO public.time_slot_config VALUES ('7b369130-4ab5-41f1-b172-cda24ab564eb', 4, '16:00', true);
INSERT INTO public.time_slot_config VALUES ('3ede3784-11a9-4edd-b300-354fc4621c9d', 1, '09:00', true);
INSERT INTO public.time_slot_config VALUES ('25d5ed70-63d7-41b1-9029-a2530caf92a8', 1, '10:00', true);
INSERT INTO public.time_slot_config VALUES ('6b4efa09-3ea0-44fb-8d63-fb7d775666d4', 1, '13:00', true);
INSERT INTO public.time_slot_config VALUES ('6c50ad8c-fe26-4d32-abe2-1ecc236bdbc3', 1, '14:00', true);
INSERT INTO public.time_slot_config VALUES ('6fc8edf0-2a91-4289-987a-42f00ba3d5e9', 1, '15:00', true);
INSERT INTO public.time_slot_config VALUES ('7ef1a6aa-df74-4ec5-89f6-a04fa8f496c2', 2, '10:00', true);
INSERT INTO public.time_slot_config VALUES ('5e518849-6f4e-4edc-b7eb-61f459945672', 2, '13:00', true);
INSERT INTO public.time_slot_config VALUES ('97d7c511-4bab-49fe-8455-841909f099e6', 2, '14:00', true);
INSERT INTO public.time_slot_config VALUES ('3e57b388-5d39-4d10-8752-07cebfcce5ba', 3, '09:00', true);
INSERT INTO public.time_slot_config VALUES ('59c878cd-7233-47f0-aebb-90786cc9657d', 3, '10:00', true);
INSERT INTO public.time_slot_config VALUES ('75d91228-d732-48e4-ae02-73d47dcf7bc9', 3, '13:00', true);
INSERT INTO public.time_slot_config VALUES ('198f814b-de14-4a6c-bd15-6bdeffbed460', 4, '09:00', true);
INSERT INTO public.time_slot_config VALUES ('a2a98a69-e2f4-4dbb-b763-633b340bc97d', 4, '10:00', true);
INSERT INTO public.time_slot_config VALUES ('720d1201-4d0a-4977-8c49-007e5e8898a6', 4, '11:00', true);
INSERT INTO public.time_slot_config VALUES ('2c9d547d-a7a1-4cd4-9af2-c71f16679269', 4, '13:00', true);
INSERT INTO public.time_slot_config VALUES ('babe13fa-3f63-4321-b3ef-762d5b5be0e6', 5, '10:00', true);
INSERT INTO public.time_slot_config VALUES ('17519eb8-24b0-440b-9ddb-532a70ca088d', 5, '11:00', true);
INSERT INTO public.time_slot_config VALUES ('3f075c82-b104-4da4-94b2-35db221ae4f7', 5, '13:00', true);
INSERT INTO public.time_slot_config VALUES ('3c40e784-cade-46f6-9877-022c366f3ae4', 5, '16:00', true);
INSERT INTO public.time_slot_config VALUES ('0cd09f1a-43d6-481f-bf2a-e7e5c605a0a6', 6, '09:00', true);
INSERT INTO public.time_slot_config VALUES ('685f4b08-c967-4dd7-8efd-30927262c64c', 6, '13:00', true);
INSERT INTO public.time_slot_config VALUES ('b9b9b6d6-7c7c-4c64-afe2-d3a6d8085373', 6, '16:00', true);


--
-- PostgreSQL database dump complete
--



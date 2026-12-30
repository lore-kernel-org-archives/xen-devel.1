Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B6D2606A31F
	for <xen-devel@archiver.kernel.org>; Wed, 30 Dec 2026 03:43:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=valinux.co.jp header.i=@valinux.co.jp header.a=rsa-sha256 header.s=selector1 header.b=woiP959T
Received: from list by lists.xenproject.org with outflank-mailman.1552413.1723990 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xikaO-0003ey-Bp; Wed, 30 Dec 2026 03:42:48 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1552413.1723990; Wed, 30 Dec 2026 03:42:48 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xikaO-0003ei-6k; Wed, 30 Dec 2026 03:42:48 +0000
Received: by outflank-mailman (input) for mailman id 1552413;
 Wed, 30 Dec 2026 03:42:47 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <taka@valinux.co.jp>) id 1xikaM-0003ec-4K
 for xen-devel@lists.xenproject.org; Wed, 30 Dec 2026 03:42:47 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xikaL-00G6ZP-D7
 for xen-devel@lists.xenproject.org; Wed, 30 Dec 2026 04:42:45 +0100
Received: from [10.42.69.9] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <taka@valinux.co.jp>)
 id 6b347cef-8faa-0a2a0a5109dd-0a2a4509eafe-30
 for <xen-devel@lists.xenproject.org>; Wed, 30 Dec 2026 04:42:44 +0100
Received: from [52.101.228.117]
 (helo=OS0P286CU011.outbound.protection.outlook.com)
 by tlsNG-bad1c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <taka@valinux.co.jp>)
 id 6b347db2-be1a-0a2a45090019-3465e47587c1-3
 for <xen-devel@lists.xenproject.org>; Wed, 30 Dec 2026 04:42:44 +0100
Received: from OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM (2603:1096:604:458::18)
 by OS9P286MB4222.JPNP286.PROD.OUTLOOK.COM (2603:1096:604:2c7::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.8; Wed, 30 Dec
 2026 03:42:39 +0000
Received: from OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
 ([fe80::c8c9:25cd:8d13:96d6]) by OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
 ([fe80::c8c9:25cd:8d13:96d6%4]) with mapi id 15.21.0779.007; Wed, 30 Dec 2026
 03:42:38 +0000
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=selector1 header.d=valinux.co.jp header.i="@valinux.co.jp" header.h="From:Date:Subject:Message-ID:Content-Type:MIME-Version:x-ms-exchange-senderadcheck"
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=sJAJE5fvTwLC1lgrAJQib20UpH+EBgmP6rragu4vKSimTELzpyHzgsCUks/u3P3KHOf8esGfvOR/9LyEnSwpgSFss6/6bQgPa1mM0E/mSwRz81A8typh1FcoGTQD7Ny0nMHA3T6HitElLee1qVmMpP4il3bszFT7dfbfdVq81cw/ibzqBKER3pshqpn277vxHqYx9C+SNFbl3VYzIl8pTr/JQ1vRvUY94XQEekl3UIvnjGslc4nuqOuDk8cY3vFzJ+5taYluMHLoYI38m2QNPSwrf/0023Pl8YBaNTSZX8O7c77Rcs5eweyi438JkPt5IyANisD34qTeVRKLEAjrAA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=9C+TgoQPBhQiJ26QbbeMJmtlgscKllKOFywpNzNrlcE=;
 b=ia29dhkVPHHbPFBDo6non8GVElkjx5rgUOIk0JaIGnH8hsvphHYWqsUmQ5dEbjRZOjrLv9j7S6xvmIZig3OnzZYXssMhx8N4Jdc4lfqrwmBiGoKmlKg4CAlN0DruMTFO4nOZ79Lt49DDhiyHFJUEcT3xMZs0rfXGariHtiEjWIsktcN7vQGWlEmYcxt91uYcU0eKQU/WusXDbquMhhtY1rWoRMRFC9PCK3n5JocvUpam1lWiS21H5WqqwGgSWgYiGwg1hABmHY0mRFTjzkkMSApkF7PrsXkVKeZJ3PV48d4uOGQGglsXGjOQMvlmpOezOAgs5laD7Jxc7R+I5ebqJQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=valinux.co.jp; dmarc=pass action=none
 header.from=valinux.co.jp; dkim=pass header.d=valinux.co.jp; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=valinux.co.jp;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=9C+TgoQPBhQiJ26QbbeMJmtlgscKllKOFywpNzNrlcE=;
 b=woiP959Tz2/WAoaFMKmcf6ypPjwAeM8P1Q4zKAex106n5e+/BayU18eBnvbg0Ixt696V8GR1U6YrfpKdOFArM1gtYJLW3MUZYUzGFxj6FRDhs/Z0lis82uEkDukxOBMRRVQwGCI74EZpPR6AyB4jzEhtH09UzaJ1svM6b6+Hj4o=
From: Hirokazu Takahashi <taka@valinux.co.jp>
To: Stefano Stabellini <sstabellini@kernel.org>
CC: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>,
	"michal.orzel@amd.com" <michal.orzel@amd.com>, "jbeulich@suse.com"
	<jbeulich@suse.com>, Julien Grall <julien@xen.org>, Bertrand Marquis
	<bertrand.marquis@arm.com>, Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>
Subject: RE: [PATCH v4 22/30] xen/arm: Balance Dom0 memory allocation across
 allowed NUMA nodes
Thread-Topic: [PATCH v4 22/30] xen/arm: Balance Dom0 memory allocation across
 allowed NUMA nodes
Thread-Index: AQHdkT2LNxY+aYgVj0iuNOHOKLRjMLdpzTgAgAstfAA=
Date: Wed, 30 Dec 2026 03:42:38 +0000
Message-ID:
 <OS9P286MB7222BE949B072499B016079D8220A@OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM>
References: <20261221112107.338468-1-taka@valinux.co.jp>
 <20261221112107.338468-23-taka@valinux.co.jp>
 <a660e934-1760-057e-dca4-66b0cc0d57a9@kernel.org>
In-Reply-To: <a660e934-1760-057e-dca4-66b0cc0d57a9@kernel.org>
Accept-Language: ja-JP, en-US
Content-Language: ja-JP
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=valinux.co.jp;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: OS9P286MB7222:EE_|OS9P286MB4222:EE_
x-ms-office365-filtering-correlation-id: 5220e8a8-53bf-48c5-482b-08df6626f369
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|376014|261223233116899003|366016|23010399003|1800799024|5023799004|4143699003|56012099006|261009223027099003|38070700021|22082099003|18002099003|261026121527099003|261102123227099003|261026140227099003|261028144727099003|261022075727099003|261022105027099003|261021135927099003|261021121427099003|10067099003;
x-microsoft-antispam-message-info:
 /w2MQWlK2+ID1wya/kHYo/u4P0Eyvn0baL5X1xmXYp/93L5P9zCp2zrma49fCx4ohwgPwxkgcavIJldlCqMP8vE5Z29YWG320EgE371vtYuDI457YjzPaAx0ZSl8UcMga8qcSyaYv60fPHa7vGRipNoqFnwAi1+KoxpCO1FaxxK1s4qjlw4OtdGnGBYT1gryMz5Cz/cuMLSb7mIiwfJI5eIWaCy/+gb87xaVXgsWwpIktzt5/vc3ZTzN+VyohTSM4u++PyyPs3FljF0STg+3XxyrrjvQ2vy2oZxR51HchjMYH0vcZiW0YgXgHwoJB8cf8AOCiKBWv3xhFRxtHOkDvwqrMSYLwNJofE+N4DHFcLsMUJXzuVim5RBgnbIy6MIQ+aCNCzIQyYgtlVksyW7jXxrImbIkuj2hXWw5N417j7IcnJje95G+fMEL0TN7iQZBfCopFbDlNTxxzwxnnWYVfu9XgZ+1abP4AcQfduZezrgYVkuyHonen2Eul99IR4tyoNIFLq7+N2qQDKGQSCOkuqgv0XyvP0nRIyoJu51TqqrJCYGoM1/it0NS+36ik6/COjW+k7KVLyTsnNxYB0vDRFGqo+tZK1CAAcMzgN/pnjopQGv1oQgfmzxi7uYFnnJXaNDFQddqbnYVL5i3vfoPVHJfwf+YKd5Fknkxg+PYVW6olBTXAQgx7CFojuZnMrLA3Ej96JZCgF254FP9cILqOgxAgkjOFTwmW0r4T+JNFxM=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(376014)(261223233116899003)(366016)(23010399003)(1800799024)(5023799004)(4143699003)(56012099006)(261009223027099003)(38070700021)(22082099003)(18002099003)(261026121527099003)(261102123227099003)(261026140227099003)(261028144727099003)(261022075727099003)(261022105027099003)(261021135927099003)(261021121427099003)(10067099003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?Y4fMD38dkN1UW1898gkwtg4VpXPTK54uMSO6CjAb7dUDvEFv067H7ulZq1vo?=
 =?us-ascii?Q?TyKI181vRMS537FwWOHPgRvULpQ6l2D7j6p0WbNAW9Cu3XVNxTv5DP7lJxHs?=
 =?us-ascii?Q?yQyNK8w/rFbueSZtH6BoRuePEBNRJjuwhU0PQTK+7oeUdI0LklU44k8dFMvc?=
 =?us-ascii?Q?0OKU43E1j82mrOHyb+/veDwLVUxEtv0rU2DXuHtTsdINKBJH5xWNpW38bIFl?=
 =?us-ascii?Q?vfqYR4jGxJWYwsDIY5TLLJSkRAhafnE7uhWn4MtHqj8DOn3pCdw9vUWFli66?=
 =?us-ascii?Q?3fdNLTDzcm8rILEdMQSDqWir7CPofLxHZyaKifE9xwZ7WfJZM1rrFmiSpFSs?=
 =?us-ascii?Q?ejmJDniG1XILw6INmzlN9uETjKf1ps50GvxyZG0zVdAVId6t5v9iaxaCMXZl?=
 =?us-ascii?Q?kAqYQKXWlzrWojp59yr88P1u7dF3+h19TTpiK8jDaRd7xGUlG4akq59YT5c7?=
 =?us-ascii?Q?L4fPsSqroqkNJwMiEXLa5gd673b+Ciwg/oUmeK2boJidqDEz43ZyzA6kc0jA?=
 =?us-ascii?Q?pWadtLfWWr05MivrvuK0PF0wMCQrH9aVtjEg0fk8sQd2UvRFrSGHfsEjEzo+?=
 =?us-ascii?Q?D6bLJiHJA8HdGrdxDzgpCFNvd7zD7rZ6FamLnRE9de01Gpmb2ce5Z4yLDbpW?=
 =?us-ascii?Q?0w+qWXZ9ic9HIrBfQ996QxzL1YkNGx5vCwwZinm8ObYoFSJpp6w9g9OG+PWq?=
 =?us-ascii?Q?xQcGZ86afcX8ET+Ngitvdo+rFwLMIcjKieFPKuAOK1nLprxaIhhRko8jRevC?=
 =?us-ascii?Q?+Z8aw3rPHQVUbfg6udUm9BZplhFE1SBVt47rKuIaHb+Xo5Mndnpi/9O03FNJ?=
 =?us-ascii?Q?DfeqO9bb39GTgOLYdkIsPQyH10FSHqHBBr4I51/Tu3B29bUOHml/Rtg5oRGi?=
 =?us-ascii?Q?xyjM+x85lrOPhotzNmifk67Q0hJ/mPH5u8SjApDnXe0wHTG71FSzaCjUzk2z?=
 =?us-ascii?Q?sTvrxs8S4ATKjd349qodvSkhi2PNZ+SIfwpRX2omrO4f93OfjD6u/9Sn2r+V?=
 =?us-ascii?Q?YNcL+vfOLhhKjgqRX0TXgoheoGVl7fi4TYONqR2zwYY5lz85JtjQ9wDdBnmR?=
 =?us-ascii?Q?/K+B8zBMWOJqNsLuZV7c18XENs2/+oACjNzrGzBL7ye5X+K4Ip8acoZJueXb?=
 =?us-ascii?Q?qvigGkSjqePVbt/hcBeHKe1FnZXVpsBimXebX/m4WMUMaloDeLpanGbmzsIG?=
 =?us-ascii?Q?XUlNZGp7Y+qx1UTCXjIdvw+CYViZ1YeluraQ24s+JZ1LldAKx9mKMF+nUlSe?=
 =?us-ascii?Q?GlHegQxIOtyi0SF30NQ62zYTX58qjgAsmofTddHv+O2WOgEsScGkIKVqN9la?=
 =?us-ascii?Q?hJewCJEgq5XncNCWPoveBdVaYudoQzT6ktOa8bj62Q7PI5IJDxePYlLavL/Q?=
 =?us-ascii?Q?X0u1bjJ0nLyBSfA2hNkfH909xy6LIr/NbW1Ct+NBckVz7TqJVMRJwLnewVog?=
 =?us-ascii?Q?M61JldlLALQDma72oRqCuR2qB1pt9/xPD/sgnJP+O7YKbgsw4cHWNO8Xs/wf?=
 =?us-ascii?Q?OMdxeYJEAOUIf4C5Ar/+hE4YKLIwGxVfWakEFF0YEJiHp6BJxw2gXzFksCVz?=
 =?us-ascii?Q?nkAXOIL6TVTiJiuq2JCpQdaFLq5K31ju+AOQlCSNup7EAoZ0at8TGLNpNAXk?=
 =?us-ascii?Q?zTm82Yk0mvy0C2AJIY9G8AL1v+B11e5Pj2CrYHTmF/g9jshy28bzmRSvXKsB?=
 =?us-ascii?Q?/w95nEesGvDtLM4OfuPqfGYjU4LDWZDUgmk02o/RJyhtrT0A?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: valinux.co.jp
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: 5220e8a8-53bf-48c5-482b-08df6626f369
X-MS-Exchange-CrossTenant-originalarrivaltime: 30 Dec 2026 03:42:38.8378
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 7a57bee8-f73d-4c5f-a4f7-d72c91c8c111
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: /b0NDsPEhZPznLP6YsCMWLbLaxmAorLxcTfuPAuj4PVi1trnbFZKoEkZuputleEb94djrlZm9hOEWYD6weZpBw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OS9P286MB4222
X-purgate-ID: tlsNG-bad1c0/1798602164-BFCD7034-30A26BC9/0/0
X-purgate-type: clean
X-purgate-size: 3109
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Stefano,

> >  static void __init allocate_memory_11(struct domain *d,
> >                                        struct kernel_info *kinfo)
> >  {
> > -    const unsigned int min_low_order =3D
> > -        get_order_from_bytes(min_t(paddr_t, kinfo->unassigned_mem,
> MB(128)));
> > +    const unsigned int max_chunk_order =3D get_order_from_bytes(MB(128=
));
> >      const unsigned int min_order =3D get_order_from_bytes(MB(4));
> > +    unsigned int min_bank0_order;
> > +    bool is_bank0 =3D true;
> > +    bool exact_node =3D true;
> > +    const struct boot_module *kernel_mod =3D
> > +        boot_module_find_by_kind(BOOTMOD_KERNEL);
>=20
> This returns the first kernel loaded, which with dom0less may be a
> domU's rather than the hwdom's, so Bank 0 gets sized for the wrong
> files. Please use kinfo->bd.kernel, and similarly kinfo->bd.initrd
> below.
>=20
> Also, BOOTMOD_FDT is the host DTB, but what goes into Bank 0 is the
> DTB Xen generates for the hwdom, which is larger: please use
> hwdom_get_fdt_alloc_size().

Okay.

> > +    const struct boot_module *ramdisk_mod =3D
> > +        boot_module_find_by_kind(BOOTMOD_RAMDISK);
> > +    const struct boot_module *dtb_mod =3D
> > +        boot_module_find_by_kind(BOOTMOD_FDT);

> > -    /*
> > -     * If we failed to allocate bank0 in the lowmem region,
> > -     * continue allocating from above the lowmem and fill in banks.
> > -     */
> > -    order =3D get_allocation_size(kinfo->unassigned_mem);
> > -    while ( kinfo->unassigned_mem && mem->nr_banks < mem->max_banks )
> > +    BUG_ON(nodes_empty(valid_nodes));
> > +
> > +    while ( kinfo->unassigned_mem > 0 )
>=20
> The old loop also stopped at mem->nr_banks =3D=3D mem->max_banks. Without
> it, insert_11_bank() maps a chunk into dom0, finds no free bank, and
> frees the pages while they are still mapped. Please keep that check.

Okay.

> > +                /*
> > +                 * Enforce a maximum chunk cap of 128MB for all alloca=
tions
> > +                 * except Bank 0
> > +                 */
> > +                if ( !is_bank0 && max_order > max_chunk_order )
> > +                    max_order =3D max_chunk_order;
> > +
> > +                for ( order =3D max_order; order >=3D min_order; order=
-- )
>=20
> When node_todo is below 4MB, max_order < min_order and nothing is
> allocated, so e.g. dom0_mem=3D1026M panics even on a single node.  Please
> let a small remainder go below 4MB.

Okay.

> Bank 0 is only tried on the first node. Please try low memory on every
> node first, and let Bank 0 reach required_size

Okay, I will try to implement it.

> > +                if ( !insert_11_bank(d, kinfo, pg, order) )
> > +                    break;
> > +
> > +                bank_size =3D 1ULL << (PAGE_SHIFT + order);
> > +                node_todo -=3D bank_size;
>=20
> Bank 0 can be larger than node_todo, which then wraps and the loop
> allocates more than requested:
>=20
>   node_todo -=3D min(node_todo, bank_size)

Okay.

Thank you,
Hirokazu Takahashi.


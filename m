Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7DB0606A31A
	for <xen-devel@archiver.kernel.org>; Fri, 25 Dec 2026 03:47:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=valinux.co.jp header.i=@valinux.co.jp header.a=rsa-sha256 header.s=selector1 header.b=iM50f3Vn
Received: from list by lists.xenproject.org with outflank-mailman.1549199.1722835 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgwGb-0004ux-Az; Fri, 25 Dec 2026 03:46:53 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1549199.1722835; Fri, 25 Dec 2026 03:46:53 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgwGb-0004um-5X; Fri, 25 Dec 2026 03:46:53 +0000
Received: by outflank-mailman (input) for mailman id 1549199;
 Fri, 25 Dec 2026 03:46:51 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <taka@valinux.co.jp>) id 1xgwGY-0004uf-Ss
 for xen-devel@lists.xenproject.org; Fri, 25 Dec 2026 03:46:51 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xgwGX-00H8xH-KW
 for xen-devel@lists.xenproject.org; Fri, 25 Dec 2026 04:46:49 +0100
Received: from [10.42.69.12] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <taka@valinux.co.jp>)
 id 6b2de683-8faa-0a2a0a5109dd-0a2a450c9d58-46
 for <xen-devel@lists.xenproject.org>; Fri, 25 Dec 2026 04:46:47 +0100
Received: from [52.101.228.82]
 (helo=OS0P286CU011.outbound.protection.outlook.com)
 by tlsNG-d25034.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <taka@valinux.co.jp>)
 id 6b2de724-f479-0a2a450c0019-3465e452469a-3
 for <xen-devel@lists.xenproject.org>; Fri, 25 Dec 2026 04:46:46 +0100
Received: from OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM (2603:1096:604:458::18)
 by TYYP286MB3441.JPNP286.PROD.OUTLOOK.COM (2603:1096:400:2f6::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Fri, 25 Dec
 2026 03:46:42 +0000
Received: from OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
 ([fe80::c8c9:25cd:8d13:96d6]) by OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
 ([fe80::c8c9:25cd:8d13:96d6%4]) with mapi id 15.21.0731.009; Fri, 25 Dec 2026
 03:46:42 +0000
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
 b=pv9aUbVUsOC3MfjAF0d4A+QidcGSDaYGw2e6cvz12WxubQCnMzo3Tdgxuo8+vGv18H/ibLykINQZ8GWq3W5b/rluiJGgVEYrjNBGVWL4k/RebQbe60VHMYztKspaJdeQcsTzblMJLVs18Oadxt179TiLoF2+2ZrJBmzU+KBSiRt9kKrqmwDoc/Yufd7BkUv0lFR73/nSiuCeWDiGSSTKpgBtXwekrxK06nnfuJGUiDElIOz8ruxk6gUdeSyq9skm7TxsYNkafxNmMuw0tOE+J1PV14eyHhMO0PPqqdxdWNKG9jfv8oi881JXVdq3eedldXmW4c9cPU77SFRYHTW/Uw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=fM/+gbX2Qe6tXHAt/yFraFZfyBrp+7U/XmmJLfPsCOY=;
 b=HOyBkxBAgBM4YyxQ2GSfrF4cHXvWIfxnDdlJTNTE1WJnaWSSk7NwQskTHW1Njd5S6lCAb8AdoFdVB5APMXJb/UFmvLS/qqED5zcbB2PLuDP07a3K2H6BtCjdmkGd6jWkvJBUepiBy8/0TpyyHnc91atQPrUvf6kJTnSkEaz/C+JE16rkRQvHfLPr+J573zFC2HkScoxiQ/7xMgO+itHHjaHjf7cFeyUhkJnxNyXdxICIA/ealoembYKfFNf9HUaP6hV0XYlCDvOP1mhH9EmQtEGvNtRNsA7dpTor57VgbUDwOngEqW2OYB1/XUsF3AqrZ+UwxtKCtE18N6FgaWBMgA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=valinux.co.jp; dmarc=pass action=none
 header.from=valinux.co.jp; dkim=pass header.d=valinux.co.jp; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=valinux.co.jp;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=fM/+gbX2Qe6tXHAt/yFraFZfyBrp+7U/XmmJLfPsCOY=;
 b=iM50f3VnTuG/w62U8MqtnwLf8YZz+DOj8PpXunUo2+5jtHkMdWwSQ8IMPdtzyfHFUYwmTMFrTUFJwJYC5PKWpiKBFyK/PWqYBmAUKDezIB4tK6mx4eE8HwcdceFbnrr96fvtVBxH7IBW9mp+8Ig6FsgZnke1plGtOOefPZN4Twc=
From: Hirokazu Takahashi <taka@valinux.co.jp>
To: Stefano Stabellini <sstabellini@kernel.org>
CC: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>,
	"michal.orzel@amd.com" <michal.orzel@amd.com>, "jbeulich@suse.com"
	<jbeulich@suse.com>, Julien Grall <julien@xen.org>, Bertrand Marquis
	<bertrand.marquis@arm.com>, Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>,
	Andrew Cooper <andrew.cooper3@citrix.com>, Anthony PERARD
	<anthony.perard@vates.tech>, Jan Beulich <jan@xenproject.org>,
	=?iso-8859-1?Q?Roger_Pau_Monn=E9?= <roger.pau@amd.com>
Subject: RE: [PATCH v4 12/30] xen/arm: acpi: Parse CPU NUMA node information
 from MADT and SRAT
Thread-Topic: [PATCH v4 12/30] xen/arm: acpi: Parse CPU NUMA node information
 from MADT and SRAT
Thread-Index: AQHdkT17Ae/NtdQ+gky1qpqv4FY3rLdpwaIAgANdJCA=
Date: Fri, 25 Dec 2026 03:46:42 +0000
Message-ID:
 <OS9P286MB72222B1B3FB1978EDBB9F97A8225A@OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM>
References: <20261221112107.338468-1-taka@valinux.co.jp>
 <20261221112107.338468-13-taka@valinux.co.jp>
 <551e7f3f-95eb-d60d-7bab-0d935ed50de8@kernel.org>
In-Reply-To: <551e7f3f-95eb-d60d-7bab-0d935ed50de8@kernel.org>
Accept-Language: ja-JP, en-US
Content-Language: ja-JP
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=valinux.co.jp;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: OS9P286MB7222:EE_|TYYP286MB3441:EE_
x-ms-office365-filtering-correlation-id: a8a94e56-2976-4d94-fdcc-08df6239b05f
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|261223233116899003|23010399003|1800799024|366016|376014|7416014|18002099003|22082099003|38070700021|261102123227099003|10067099003|261022105027099003|261026121527099003|261026140227099003|261021121427099003|261028144727099003|261009223027099003|4143699003|56012099006;
x-microsoft-antispam-message-info:
 ML0fLe324nNDOxjbb+raDfqqk3SpDpw672bX+ivL1fNoJMV0dzlOFYnBNZGiRozWNM6dMQ0gSGfxgtqEF/YUIG5hOzcXi4hGHPFag+nmhz6oBQFIwyR/I/2ke0diLgfvVcXaiwKFBHJAniou3yZz4KrvnamQs7C4036QJ04lG192D45UqvR/E/bmlxAfWSNw+6WBlTbUIymRrBEwdJHqurEGA8J8Pg0ZyrHy2vh3usiYewILZQc81Ye/hYOkmX2PkAfdje1tcQnA9NeMpR9KXSo5PCuxzhDvBDncHGTh0f7geqyILMOgZqbc9tFES4RpOmTlw/1J0K1Z68LzDvc2Zun2gjBJV91N3uGWx8tfXkcfCopZi0UYOZSF29gxVdZJXfpc5XEAWvxWu+vLPOgMfb5NxPGC6KaH3X5fcklp1ZQHt8gVcxhjwuOSrI2b6yF1LSFhjjfX9xYVEci9kTzRDH3GoZbfZC1qi57Jg4goIzNBTPWvht6u7c/aHEwMj++keTPHsKIixxHQsrFwXrfW/UhB4a9cULGtA9pmJshkQlnOWJgB7DZreYfQPv7vhDaDLhYEr47jHw+snqmoLZrTTrmIIE8ZvM90EHlJjHn0SaFNGCuZqN0m1oeVXTMIjPptzUaGXLZU5Wf6ldhw93a6jYXZzhyT9VRIjpyGQa6dxgRmwS7GBBQBmPNc+7NyDU1dMcLWTKxyvsfn5AwtBBiAbCkmRKdFQ5s4j9pKF1ahp94=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:ja;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(261223233116899003)(23010399003)(1800799024)(366016)(376014)(7416014)(18002099003)(22082099003)(38070700021)(261102123227099003)(10067099003)(261022105027099003)(261026121527099003)(261026140227099003)(261021121427099003)(261028144727099003)(261009223027099003)(4143699003)(56012099006);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?Ka0smN5K85ff9nvIoWxfiQrUJ/thFnml14aiq5a5nd0YXu4sEw8IM/xgf2?=
 =?iso-8859-1?Q?TgWVw8FxC/a+Jjm9oCZSzMid7pTWBPVDaYphNDRiya4+b+D4JLWiIfL01m?=
 =?iso-8859-1?Q?NkgWwAEzj1XOFPGgz1eHOKHOy1wZ5gNTbIknJWd6yuEn7F9DKEo1sPdUGS?=
 =?iso-8859-1?Q?B7SPdaeLFUpDp8gS+1a97y6LJDlUQ7E7qj84YYSU8IKQqQC8l9G/G6Bf/c?=
 =?iso-8859-1?Q?j3zvVf2fNZNfVhrnRANnWVOVreii2L+4K5yOAEclz5H7pSZRl16s9mUqAE?=
 =?iso-8859-1?Q?185R2wRBNDRac+qiTEgrfxVrLMx7+OxV3StYMKExte5m3od9BjI6NsA+X/?=
 =?iso-8859-1?Q?eLr6mlwuM8QEkwY/qZWW6n6Hv4IARHfhvjlDF+b7Zir7kxqe+mKmVxio2K?=
 =?iso-8859-1?Q?/6rFj2W3yN+prHttsdTv4Dw2yBW+gUtRAJPmWDp8rCtwtMS0WUaZ9pdHbf?=
 =?iso-8859-1?Q?zc86dEkbrtnSoe16iglFtaurt7rCQ53Y+OdBEpX1/DjWNNxPf9askbG21s?=
 =?iso-8859-1?Q?ZGGO1WZQK1MBqHhfxHNg9pf61aSkBXcjEnVpybX84IJ4l6U03nhfHCQPoa?=
 =?iso-8859-1?Q?sSeQrHoXNg2k5GCAhBnl81hQvHSx/4j0fu5wfN+U9X/CCcEN7sAb+TJgyh?=
 =?iso-8859-1?Q?IN4QhbC0RBMCh5gmKl4HI6mkljgpK8zQ5HQ3qMVQJDNRzCzqSu6/6iwj5K?=
 =?iso-8859-1?Q?/fRFBHcWuqCOPyGt8TV98Kchw66l5oaOMC/zCvZVDyiKyWDeC+rlxLM+HT?=
 =?iso-8859-1?Q?nlfbpf0OYr0xuO1auxCBPruwtZWPV2IeLeInOmhlexDmhlW7RjqjQn++hr?=
 =?iso-8859-1?Q?a+H3V2ogNOWqANdmhMzXDfIDvfi08k/JLRlk5LldbwbGie2Y97aIa9PwsW?=
 =?iso-8859-1?Q?FEIkPxSJ8ZBxh+DY3pWDWez/ELB5/UmfYZN2sJs//JWQTUuJ7DGa4X4skK?=
 =?iso-8859-1?Q?9xFa14b4LZt7FV9TH9yCX6RtDJ3u2IZUoNnz3I0IuxVduumTIpBMV28s9I?=
 =?iso-8859-1?Q?XxI3iljqVbhEgkjdwOGzgM2bCksv1+3ZfSjhzo346zvkRvA4N40O3cx6su?=
 =?iso-8859-1?Q?dKFmOUib/NkLoXZPfLIXCT0YUsMXN/9xklEELXqiStmEpUWKbelo5QRwjo?=
 =?iso-8859-1?Q?qpHUY0Noz9gWMMrRSOipJOCRjkjP07yUhOG5G63tAkkiLsZKDijsPqfr4A?=
 =?iso-8859-1?Q?EqlE2bheUubRD0tLIaPmJhvEfWccMI6Bb3+k7i0Fbzwiw0zXvQs6LfVHXj?=
 =?iso-8859-1?Q?KBfagqymgjgqIZi0CzDDR9I8rvVzyGjAmXhpAPT18Orv83m9yRQP7RIYcZ?=
 =?iso-8859-1?Q?mYS315VT8/dVlGlCUpnQepidp1yJsMIuGcSSGi4JztOOmx5tNokxFHQ2zN?=
 =?iso-8859-1?Q?ay/ZzLdHUZj0riZRHyEZUGd1smLea5nbveY+wuwkw84hVgdGcZwJEBGZWR?=
 =?iso-8859-1?Q?9VUB4JRppl0MTwVmD7z0w6CzqwfFwMAXKkQM0wzY0x8MtMZBnmb3NHTybx?=
 =?iso-8859-1?Q?fU76K9wDWuQmZ54G4Yf7pLPSaOFRGg4ZcPBcs/ZnCtiusdMEPCAvkBH7Fm?=
 =?iso-8859-1?Q?8HK5JCqUdPIh0ZFR1cwhDQvm/YX+qScZjx8UOjkebrf+nixjOjFSL0V0PF?=
 =?iso-8859-1?Q?QJfULH496B0XOwmmcyOdq/svG9MmOAzzrT8h+UChvWV3zcwWZ2/f0ckyBI?=
 =?iso-8859-1?Q?SulKHlDqkGiFhpsNrbCJo5+hM+hxXvQE4SLSvyUD08XJl+ScGNFLTnv+4o?=
 =?iso-8859-1?Q?cWWpuYw2FPfVXaNdKfNcDhZSQae5/BqJre8lYu5SiDr1ih?=
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: valinux.co.jp
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: a8a94e56-2976-4d94-fdcc-08df6239b05f
X-MS-Exchange-CrossTenant-originalarrivaltime: 25 Dec 2026 03:46:42.1517
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 7a57bee8-f73d-4c5f-a4f7-d72c91c8c111
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: bN7qNgrwG+mTPO1uknJdjrgmeUeuCLQxyFui31qSQBFwto5hNhUD0n7M/qX2aPUdFC4ZvMmZ0zV7IGM0LgFqbQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYYP286MB3441
X-purgate-ID: tlsNG-d25034/1798170407-022C0A5B-E0415799/0/0
X-purgate-type: clean
X-purgate-size: 3135
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Stefano,

> > --- a/xen/arch/arm/acpi/boot.c
> > +++ b/xen/arch/arm/acpi/boot.c

> > +#ifdef CONFIG_ACPI_NUMA
> > +static int __init
> > +acpi_parse_gicc_affinity(struct acpi_subtable_header *table_header,
> > +                         const unsigned long end)
> > +{
> > +    const struct acpi_srat_gicc_affinity *pa =3D
> > +        container_of(table_header, struct acpi_srat_gicc_affinity, hea=
der);
> > +    nodeid_t node;
> > +    unsigned int cpu;
> > +
> > +    if ( table_header->length < sizeof(*pa) ||
> > +         (unsigned long)table_header + sizeof(*pa) > end )
> > +        return -EINVAL;
> > +
> > +    if ( !(pa->flags & ACPI_SRAT_GICC_ENABLED) )
> > +        return 0;
> > +
> > +    node =3D setup_node(pa->proximity_domain);
> > +    if ( node =3D=3D NUMA_NO_NODE )
> > +    {
> > +        printk(XENLOG_WARNING "SRAT: Failed to setup node for PXM %u\n=
",
> > +               pa->proximity_domain);
> > +        return -EINVAL;
> > +    }
>=20
> This runs from acpi_smp_init_cpus(), after numa_initmem_init() has
> already brought the nodes online. A node with CPUs but no memory is
> created here too late: it is never brought online, and its CPUs end
> up on an offline node.
>=20
> Please create the gicc nodes earlier, in acpi_numa_arch_fixup(). Here we
> can just use pxm_to_node() and skip the entry if the node is not online.

Okay, I will.

>=20
> > +    for_each_possible_cpu(cpu)
> > +    {
> > +        if ( acpi_cpu_to_acpiid(cpu) =3D=3D pa->acpi_processor_uid )
> > +        {
> > +            if ( (cpu =3D=3D 0) && (node !=3D 0) )
> > +            {
> > +                printk(XENLOG_WARNING
> > +                       "The boot cpu belongs to Numa node %u\n", node)=
;
> > +                clear_node_cpumask(0);
> > +            }
> > +
> > +            numa_set_node(cpu, node);
> > +            numa_add_cpu(cpu);
> > +            return 0;
> > +        }
> > +    }
> > +
> > +    dprintk(XENLOG_INFO, "SRAT: GICC UID %u not found in enabled CPUs\=
n",
> > +            pa->acpi_processor_uid);
> > +
> > +    return 0;
> > +}
> > +#endif /* CONFIG_ACPI_NUMA */
> > +
> >  /* Parse GIC cpu interface entries in MADT for SMP init */
> >  void __init acpi_smp_init_cpus(void)
> >  {
> > @@ -168,6 +217,17 @@ void __init acpi_smp_init_cpus(void)
> >      for ( i =3D 0; i < enabled_cpus; i++ )
> >          cpumask_set_cpu(i, &cpu_possible_map);
> >
> > +#ifdef CONFIG_ACPI_NUMA
> > +    if ( !numa_disabled() )
> > +    {
> > +        count =3D acpi_table_parse_srat(ACPI_SRAT_TYPE_GICC_AFFINITY,
> > +                                      acpi_parse_gicc_affinity, 0);
>=20
> Only CPUs with a gicc affinity entry get a node. The others stay on node
> 0 (which could potentially even be offline) and are not in any
> node_to_cpumask[]. Before parsing the SRAT, it would be better to put
> every CPU on first_node(node_online_map) and numa_add_cpu() it, as for
> DT. Then we could call clear_node_cpumask(cpu) for every CPU the SRAT
> moves, not only CPU0.

Okay.

Thank you,
Hirokazu Takahashi.


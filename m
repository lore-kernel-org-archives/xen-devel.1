Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F041606A33B
	for <xen-devel@archiver.kernel.org>; Wed, 23 Dec 2026 07:54:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=valinux.co.jp header.i=@valinux.co.jp header.a=rsa-sha256 header.s=selector1 header.b=utN7erkx
Received: from list by lists.xenproject.org with outflank-mailman.1546242.1721209 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgHBA-0008QZ-A2; Wed, 23 Dec 2026 07:54:32 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1546242.1721209; Wed, 23 Dec 2026 07:54:32 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgHBA-0008QS-7G; Wed, 23 Dec 2026 07:54:32 +0000
Received: by outflank-mailman (input) for mailman id 1546242;
 Wed, 23 Dec 2026 07:54:30 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <taka@valinux.co.jp>) id 1xgHB7-0008QM-TH
 for xen-devel@lists.xenproject.org; Wed, 23 Dec 2026 07:54:30 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xgHB5-009LGj-TF
 for xen-devel@lists.xenproject.org; Wed, 23 Dec 2026 08:54:28 +0100
Received: from [10.42.69.6] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <taka@valinux.co.jp>)
 id 6b2b7e33-8faa-0a2a0a5109dd-0a2a4506c56a-0
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 08:54:27 +0100
Received: from [52.101.229.94]
 (helo=TY3P286CU002.outbound.protection.outlook.com)
 by tlsNG-16d1c6.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <taka@valinux.co.jp>)
 id 6b2b7e30-195a-0a2a45060019-3465e55eff63-3
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 08:54:27 +0100
Received: from OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM (2603:1096:604:458::18)
 by TY1P286MB3121.JPNP286.PROD.OUTLOOK.COM (2603:1096:400:320::10)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Wed, 23 Dec
 2026 07:54:21 +0000
Received: from OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
 ([fe80::c8c9:25cd:8d13:96d6]) by OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
 ([fe80::c8c9:25cd:8d13:96d6%4]) with mapi id 15.21.0731.009; Wed, 23 Dec 2026
 07:54:20 +0000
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
 b=gUvzmkK1T2P/sqGluO2p+AudV6dokhumoN6Bdu5u2n7teW3+pXIq28v3Hkour4OXxtVO8YtfLO97cmEciDVuJGKPQqQYBdyf2a2AE/8DI442grZSq+2iRQt2bRfnfeOgqbKeRdUySLkNFdvYqqJkdczSb1vV9jWLXd1wIlGRD4lq3LA+679MeZxZwB3iZYLsrkXsttA4g8iIScTntsCAkb+MwBG8FbwUm3VWXUoJ2gxK1+ZYMOUg9ugJ0CFn2eWNtNcnc5hpirA6YiuxFrduFOU7oEfOsHUXHX4mEiABbucEtzUtcZumtE4P6NgDFwT5NXFh4SjKXytN57O22pjehQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=9IU4DKtGAPIiDGqYfCMEB8jz5BlHJPA9TUCmc67yKx8=;
 b=w/si5d4rW86wZDiXuQUm+LF1gggT0+1QcbZANtWuAnxRlPpoXvzCECreIkFkM8SU3i2GHcWhoR876Rdq9PYcLJvgr7fqHfcQf4inpAhTp3xKgmi/uiRW6WK0dn28vIuuc+6ZRo2uOTf+s9+0aufxu7AtRcxGViIxKa8Atkhaidhfd50TWiO/lERDfGc6SrdP4YITXDld1cUCjZpYmIMoaKeMMpA1RBBd7YVx2p/A5pKyrbbARmkgCm+kWMIZ0jk0VRnS/iGyEUVX9LvM4mfWjvlnh8I640F+woItuAn4If17oIsT6CIzRYydGfKRmy8HrpXZpx7nraGyQfsBfdgtbA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=valinux.co.jp; dmarc=pass action=none
 header.from=valinux.co.jp; dkim=pass header.d=valinux.co.jp; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=valinux.co.jp;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=9IU4DKtGAPIiDGqYfCMEB8jz5BlHJPA9TUCmc67yKx8=;
 b=utN7erkxfbU+M49UFFoZgfBUuhHS72X0jSTvReVnbg8S+IFEoV2wSG0mwa1wI5iYnbifdISrYiAgBS4utoSYbYh5rqNSQUnOzXw53XjpPcJRFCjrt55yC9p4DGqGRPX4ogHPlAwBzcL/Fr0yBLBNtq53qUF6pX24vg/8uPS6XPs=
From: Hirokazu Takahashi <taka@valinux.co.jp>
To: Stefano Stabellini <sstabellini@kernel.org>
CC: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>,
	"michal.orzel@amd.com" <michal.orzel@amd.com>, "jbeulich@suse.com"
	<jbeulich@suse.com>, Julien Grall <julien@xen.org>, Bertrand Marquis
	<bertrand.marquis@arm.com>, Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>,
	Andrew Cooper <andrew.cooper3@citrix.com>, Anthony PERARD
	<anthony.perard@vates.tech>, Jan Beulich <jan@xenproject.org>,
	=?iso-8859-1?Q?Roger_Pau_Monn=E9?= <roger.pau@amd.com>
Subject: RE: [PATCH v4 02/30] xen/arm: Introduce CONFIG_DEVICE_TREE_NUMA
 config option
Thread-Topic: [PATCH v4 02/30] xen/arm: Introduce CONFIG_DEVICE_TREE_NUMA
 config option
Thread-Index: AQHdkT1vmxYFVtZ8+0eALpXvSa0Gf7dpuh2AgABJhqA=
Date: Wed, 23 Dec 2026 07:54:20 +0000
Message-ID:
 <OS9P286MB72221D980E93E0B4FDFFA0FC8227A@OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM>
References: <20261221112107.338468-1-taka@valinux.co.jp>
 <20261221112107.338468-3-taka@valinux.co.jp>
 <5b8ae3ad-6ed9-95e7-f344-bcf286f3accf@kernel.org>
In-Reply-To: <5b8ae3ad-6ed9-95e7-f344-bcf286f3accf@kernel.org>
Accept-Language: ja-JP, en-US
Content-Language: ja-JP
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=valinux.co.jp;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: OS9P286MB7222:EE_|TY1P286MB3121:EE_
x-ms-office365-filtering-correlation-id: 6eae3bed-bb6d-49e8-0727-08df60c9f3b1
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|7416014|22082099003|18002099003|38070700021|261022105027099003|10067099003|261021121427099003|261009223027099003|261102123227099003|261026121527099003|261028144727099003|261022075727099003|261026140227099003|6133799003|4143699003|5023799004|56012099006;
x-microsoft-antispam-message-info:
 Mc8KDBPLa0Hl4fYh2l4cNdNCjBlqO/WnhLZV4QoKWgdG7nLTcdXpMcul+QD4FzkJpw/V0Bxzv4knEp+R5TwHBXtF6oJWjjrqwNzfcIDt/8RaP2G9N7UJ9vRtCguwnoPW0ADNMQFhWo6E3IBYj9AzNDlcMnHtFCVsxN2lMnKeylgfkswA9hUaZlLcWu1XGpTnpzhjZ0p5yPrR59DbXNWA0UGqAgCGNaW31anhPAAeZ5KYry52fjU6Q0xubD56KmxjxWaI9UWel/8PFV75wlOifoLl+CD9RXkiFGHT+Tk1W94dJXEvaaaV01M7aCvhrcFTYfi7QuV1d6r1+xIo1vttxbgX3IwQn8gr7k17dXc7mQfNI/BtdPBXK9dwpAVEZdbebV1PDCUVkmvzizpSbb+tH8Np6eKwYv7YgxNLxCGoJ01i1diWOt56d6xYuXhynY0SudXZj4In+zmftc3c4HiWsrys23Pjx2yMfTht6CgdkPGg2N//Q2nuJ+0RoSK9TqvnvTTJ/mIbbKlmtiffA7LGYeow8kO6qbE9qP7wxQ0vjsyKmPwCio99eCZG8AuYPH/5t8OvZ316f9pgMDYenrvi61qu6l5hcCmOMCpgRFpOgsxW8F9O44f69cbwD56iyhzrLawj801zgFAMKpOgFsPZAIP9ppy5P2JO9xT2+7lpDT8qNrVLVczg3rJ0YVWTNl3dhUxD6C1dwZf/zt4/rJPEc+htJfCLKBCkOKE5DQJqIv4=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:ja;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(7416014)(22082099003)(18002099003)(38070700021)(261022105027099003)(10067099003)(261021121427099003)(261009223027099003)(261102123227099003)(261026121527099003)(261028144727099003)(261022075727099003)(261026140227099003)(6133799003)(4143699003)(5023799004)(56012099006);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?azIPFTJUREffQc1EaPhyDBfL9ibJVVWbd2n+1w0Kk30IihsL4TaRUHZRTH?=
 =?iso-8859-1?Q?/GOmW3abRFy5sK/oFqvJ8TRYYY3adcM4+ZF27kcDKYtm8kWS0jPcGEu2v5?=
 =?iso-8859-1?Q?F1RkqXm98Fc6uUnDV1sO22kRqo6T0QaqVbnzkflQS213kXBSqFCHw8pyXy?=
 =?iso-8859-1?Q?BhTQJSL9UNVZD86OGMjdi28TdIcDAL7eiTnJvk91jzVfCTkAnt9HoeMFci?=
 =?iso-8859-1?Q?ywas06q1SJHwvnOnCjmHlydVJrd4Gydzzvef94Pl/GUCZjKMRxzVUvUPDK?=
 =?iso-8859-1?Q?jSiVNljx7w2D1SzLN4XuYEswvSKvqjosAjjKdn94YyL5JIz76/6PNJABhl?=
 =?iso-8859-1?Q?EN3OxAugSJFzWHtpMhJASq2D08jMpD6iaqGYLRi+RHEIJILBMpNwQle3Fk?=
 =?iso-8859-1?Q?gqVoaObtOzxmWlA/Qdf7aUXHzTd0Psc+aFBhPn3sJUp6yvfGQeXcSam6t3?=
 =?iso-8859-1?Q?fsp+VZypIJGlJFBTcCJzISn+Q3WwY3+V3CAUssHoRlbbXM4LADTr9drF9M?=
 =?iso-8859-1?Q?gWWYDTc6YfC62QYrGfTPMalAmKqSU7prKEoKJud63H718rBFFHxwnpapkq?=
 =?iso-8859-1?Q?QdVFc6VsSb+gG1Q5ZEopIYN/4No8LeIlobp1zZvFbX80WjynGrcY/+A12p?=
 =?iso-8859-1?Q?3FoLrlMXr/S5Cmy57behWX2sRofIXIb6ynQoMXla6U9mQQgfvHnUOfJboY?=
 =?iso-8859-1?Q?VgRMUhwYMHMBiG32nwneLIbpdZQfc3z0dp3U5E2PrrIZRY//8TKNBFtJh1?=
 =?iso-8859-1?Q?EWla7M0l5JrkkI8Ed3tI2YCHa/8USdWPmvsy1IIK2H4W8oKrPoXUjgThOn?=
 =?iso-8859-1?Q?tQ3sZigzKGb/GcsMZ1Mz+EhXXrkjBil3eYX+/RnaiwTVR8G/CXZKsArttm?=
 =?iso-8859-1?Q?zz36A758hWcxv3HmJM7q31N4SHsh+3dfzA1CiOtXfm5WNLfRMZQw9VFxFE?=
 =?iso-8859-1?Q?AEv1GttjEDmlQQd0K3pOktMJiELrNfnF76Bt27DYjU1UdtstM9FdlulVsH?=
 =?iso-8859-1?Q?ZI6eq2OYesf4TcDJ0GvMIdBdbnVxNzVD4/ShfUrBTnL+0FvwlRJ1dX/0/l?=
 =?iso-8859-1?Q?JhPvrG5TI0ass0JXIlMCKhdHrbOC7JJ0Ae+Pffut51VYtmjFlTZQsBQRG6?=
 =?iso-8859-1?Q?buNTquuTcx0a6XsLPrAoCrPR0Iz6xy6wGHIN3AU+Cpj2fR5LCTnjKCMKBc?=
 =?iso-8859-1?Q?pA05KFsxuUlUMBzAJ4oji2wKENH2/70+GIZmw9liyV61gz0jOszO7UDSbk?=
 =?iso-8859-1?Q?A+XI+HptebNknaI/TTGDRUleNF3rlanBT7Idh0DJyealaoBpi5SDigUK3r?=
 =?iso-8859-1?Q?7biOurVUDLuX8U7X//eL84+4YBa5vef5BZHPmTBSl+/lenPTTud5Qx3v5K?=
 =?iso-8859-1?Q?WNki3g13H6IwaeH9YN36KA2tZWg/1GKqkLskGDCr1VEx/4z4aJe1Sm63LR?=
 =?iso-8859-1?Q?eaZ80Qe4p4njvng4frLLjZZOs/w3+cvvS/gb2p/qXoyZCYEOKV6gGo+m19?=
 =?iso-8859-1?Q?Yngp/ZyZmf+uOUW2jLDKUJ0+t5I7sq/walomU7KRzcEKAlisdikGzBs+U0?=
 =?iso-8859-1?Q?zSSBmgsxD58gaALTyuVF7AzQD6gTujqsZ+ikgyyU3lOERETesfvQbiHdGc?=
 =?iso-8859-1?Q?BlbHvSLO7mGLtuN+wCaq5oBuF1RRFTRgtoLWb+PgbvmWM7jKidlZj1cr/H?=
 =?iso-8859-1?Q?uRIyFNu1iirAu8yPX94Suu2WguPDi8mQAL/OUrTpwUQTLqSXzwSxR+GUWI?=
 =?iso-8859-1?Q?/ibj+nXZqMw6WbFBwc+UPUhHSBCmv3Jl8gMlsckOtv/tn3?=
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: valinux.co.jp
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: 6eae3bed-bb6d-49e8-0727-08df60c9f3b1
X-MS-Exchange-CrossTenant-originalarrivaltime: 23 Dec 2026 07:54:20.2023
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 7a57bee8-f73d-4c5f-a4f7-d72c91c8c111
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: DOZ6E+hlapKLSNBRQXEae1g//G8uzI+4qjQoDhVOcc10aJ6hMzROuhRmQ25A2HHwgpMn8LV+vYU6+PWrMCvlIA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TY1P286MB3121
X-purgate-ID: tlsNG-16d1c6/1798012467-F7ACA77B-EC2A15C1/0/0
X-purgate-type: clean
X-purgate-size: 4978
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Stefano,

> > diff --git a/xen/arch/arm/Kconfig b/xen/arch/arm/Kconfig
> > index 9b744e5012..66c820269d 100644
> > --- a/xen/arch/arm/Kconfig
> > +++ b/xen/arch/arm/Kconfig
> > @@ -23,6 +23,7 @@ config ARM
> >  	select HAS_DOM0LESS
> >  	select HAS_HWDOM_SYSTEM_SUSPEND if !MPU
> >  	select HAS_GENERIC_CPU_TOPOLOGY
> > +	select HAS_GENERIC_NUMA
> >  	select HAS_GRANT_CACHE_FLUSH if GRANT_TABLE
> >  	select HAS_SHARED_INFO
> >  	select HAS_STACK_PROTECTOR
>=20
> At this point, nothing on Arm calls numa_add_cpu(), so
> with DEVICE_TREE_NUMA=3Dy every node_to_cpumask[] is empty and credit's
> load balancing finds no CPU to pull work from. And arm32's setup_mm()
> hands memory to the heap before numa_initmem_init() runs. Probably we
> should move this change to the next patch.

Okay.
=20
> Also, it should be "if ARM_64" ?

Indeed, it seems unlikely that any company will build NUMA hardware for Arm=
32.

> >      /* Parse the ACPI tables for possible boot-time configuration */
> >      acpi_boot_table_init();
> >
> > +    if ( acpi_disabled )
> > +        dt_numa_memory_affinity_init();
> > +
> > +    numa_initmem_init(0x0UL, 0x1UL << (PADDR_BITS - 12));
>=20
> On the non-numa path this makes node 0 span the whole physical address
> space. I think it should be the end of RAM instead:
>=20
>   numa_initmem_init(0x0UL, max_page)

Arm Xen doesn't have `max_page`, so I'll compute the end PFN from
the RAM banks.

> > --- a/xen/common/device-tree/bootinfo-fdt.c
> > +++ b/xen/common/device-tree/bootinfo-fdt.c
> > @@ -121,6 +121,9 @@ static int __init device_tree_get_meminfo(const voi=
d *fdt, int node,
> >      const __be32 *cell;
> >      u32 reg_cells =3D address_cells + size_cells;
> >      paddr_t start, size;
> > +#ifdef CONFIG_GENERIC_NUMA
> > +    unsigned int nid;
> > +#endif /* CONFIG_GENERIC_NUMA */
> >
> >      if ( !device_tree_node_is_available(fdt, node) )
> >          return 0;
> > @@ -136,6 +139,20 @@ static int __init device_tree_get_meminfo(const vo=
id *fdt, int node,
> >      if ( !prop )
> >          return -ENOENT;
> >
> > +#ifdef CONFIG_GENERIC_NUMA
> > +    /*
> > +     * When booted via EFI, the DT data provided to device_tree_get_me=
minfo()
> > +     * does not include 'numa-node-id'. The memory NUMA node informati=
on
> > +     * needs to be populated later from the ACPI SRAT in acpi_boot_tab=
le_init().
> > +     */
>=20
> On an EFI Device Tree boot (no ACPI) this information is never filled
> in: the banks come from the EFI memory map, which has no node
> information, and no SRAT is parsed. So all memory ends up on node 0,
> while the CPUs still get their "numa-node-id" from the DT. Better to
> disable DT NUMA on EFI boots for now, in dt_numa_memory_affinity_init()
> if efi_enabled(EFI_BOOT).

Okay.

> > +++ b/xen/common/device-tree/numa.c
> > @@ -0,0 +1,37 @@
> > +/* SPDX-License-Identifier: GPL-2.0-or-later */
>=20
> For your information, Xen preferred license is GPL-2.0-only. Also later
> on code from Linux is added to this file and the code from Linux is
> GPL-2.0-only.

Okay.
=20
>=20
> > +
> > +#include <xen/bootinfo.h>
> > +#include <xen/bootfdt.h>
> > +#include <xen/device_tree.h>
> > +#include <xen/init.h>
> > +#include <xen/libfdt/libfdt.h>
> > +#include <xen/numa.h>
> > +
> > +/*
> > + * Initialize memory affinity by registering bootinfo memory banks int=
o Xen's
> > + * NUMA subsystem.
> > + */
> > +void __init dt_numa_memory_affinity_init(void)
> > +{
> > +    const struct membanks *mem =3D bootinfo_get_mem();
> > +    unsigned int bank;
> > +    nodeid_t nid;
> > +
> > +    numa_fw_nid_name =3D "DT";
> > +
> > +    for ( bank =3D 0 ; bank < mem->nr_banks; bank++ )
> > +    {
> > +        nid =3D get_numa_nodeid(&mem->bank[bank]);
> > +
> > +        if ( numa_memblks_available() )
> > +            numa_update_node_memblks(nid, nid, mem->bank[bank].start,
> > +                                     mem->bank[bank].size, false);
>=20
> the return value is ignored

I will add code to check the return value.

> > +        else
> > +        {
> > +            dprintk(XENLOG_WARNING,
> > +                "Too many numa entries, try bigger NR_NODE_MEMBLKS!\n"=
);
> > +            numa_fw_bad();
> > +            break;
> > +        }
> > +    }
>=20
> A node that has CPUs but no memory never comes online.
> numa_process_nodes() only brings online nodes in memory_nodes_parsed or
> processor_nodes_parsed, and only the memory banks are registered before
> numa_initmem_init(): the CPUs are mapped to nodes later, in
> dt_smp_init_cpus(). x86 calls numa_set_processor_nodes_parsed() while
> parsing the SRAT CPU entries. It would be best to do the same here: walk
> /cpus in the flattened DT and call numa_set_processor_nodes_parsed()
> with each CPU's "numa-node-id".

Okay. I will implement it.

Thank you,
Hirokazu Takahashi.


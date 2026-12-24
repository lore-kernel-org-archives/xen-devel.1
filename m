Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D983606A31A
	for <xen-devel@archiver.kernel.org>; Thu, 24 Dec 2026 07:28:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=valinux.co.jp header.i=@valinux.co.jp header.a=rsa-sha256 header.s=selector1 header.b=uKpOm10w
Received: from list by lists.xenproject.org with outflank-mailman.1547577.1722209 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgdEe-0003kf-VD; Thu, 24 Dec 2026 07:27:36 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1547577.1722209; Thu, 24 Dec 2026 07:27:36 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgdEe-0003kY-RW; Thu, 24 Dec 2026 07:27:36 +0000
Received: by outflank-mailman (input) for mailman id 1547577;
 Thu, 24 Dec 2026 07:27:35 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <taka@valinux.co.jp>) id 1xgdEc-0003kS-Lp
 for xen-devel@lists.xenproject.org; Thu, 24 Dec 2026 07:27:35 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xgdEb-004TIe-Vf
 for xen-devel@lists.xenproject.org; Thu, 24 Dec 2026 08:27:33 +0100
Received: from [10.42.69.1] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <taka@valinux.co.jp>)
 id 6b2cc962-2eae-0a2a0a5409dd-0a2a4501e3e0-2
 for <xen-devel@lists.xenproject.org>; Thu, 24 Dec 2026 08:27:33 +0100
Received: from [52.101.228.107]
 (helo=OS0P286CU011.outbound.protection.outlook.com)
 by tlsNG-d62444.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <taka@valinux.co.jp>)
 id 6b2cc962-5bcc-0a2a45010019-3465e46bde50-3
 for <xen-devel@lists.xenproject.org>; Thu, 24 Dec 2026 08:27:32 +0100
Received: from OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM (2603:1096:604:458::18)
 by TYWP286MB3787.JPNP286.PROD.OUTLOOK.COM (2603:1096:400:3ff::10)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Thu, 24 Dec
 2026 07:27:27 +0000
Received: from OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
 ([fe80::c8c9:25cd:8d13:96d6]) by OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
 ([fe80::c8c9:25cd:8d13:96d6%4]) with mapi id 15.21.0731.009; Thu, 24 Dec 2026
 07:27:26 +0000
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
 b=dMXgfvKV+1y/b6CnAQ6FlnLtuHZXBGLB0kChEgLl51vz3ogxOmCtbaUP69cACOfDergOM7MR26Inui/Z2a7TFwPLJdP7BWujdawuW/sbWHdbJr4UXwPLt2l2XxUQLsOUfU0GGYwSsYcT8NFRK9OouykIv4sG1zHnZlG66umAKi84ClZW5L7Q2OG9mO9pa8+qTXuN9wJTz8FA23Iyz/4fwlDq1J1sd9bOvG9AjE+KYLWBLY89yec1HGUOBgnADaGiu9PDMC5GM+kvvau0LKSCMIwpLnl4gPMVHnQpgb7EjZzO2P50q82hfJZHc5vDAFQXIS1aOXfg5X0VRSrOmRKidw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=TU6RN4dLHJHPzYWsAlUj+hUeHHHD8753xrc4CzYY03c=;
 b=jfzSmxxXSsTOaONuJLm8rlKEBxBvDtaKBdtZ6cI6load4qn96/0yJRrsiv4o3hBn4YvnnejSpt89W4bSzGlFNPoZSjg54vgA0ujJQ41mB19P3OatZHKQrqB0uxsuv0os2391KCs/GADM1cUTQlOI2ZYAnPU53t3sZ2gX0JRYfcsiUwumU3hucyRBeDh73ktohHxCBi9fTBQIDRJO2RavoRBhVkKlYqTKxEhL+Se01Tcbr5OIrggjl9sBtxflf7ewgfVxl7gkoMVn2yAID/NR5ry3MLz9NCuy3bbNEIgtWfAk8LdCHwtYVdN70Dp5KPa2W75lOmyj5vjcUJi6H5dqkw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=valinux.co.jp; dmarc=pass action=none
 header.from=valinux.co.jp; dkim=pass header.d=valinux.co.jp; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=valinux.co.jp;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=TU6RN4dLHJHPzYWsAlUj+hUeHHHD8753xrc4CzYY03c=;
 b=uKpOm10wginYlPjWtXT06Dt+cblqvprzIwR3ArQhCmJWwIUHUuKo+L1dyNKC4ZIlOMihvJ5tYsdL4WgInFiAzyxVRlHTTOTLrfy96pPxxaHCWl60q+1rFz0xxaCGgFEWA6DeLVFS1m2PtD2pekJFGEzk7HqqmnF3aAdprbWm8mo=
From: Hirokazu Takahashi <taka@valinux.co.jp>
To: Stefano Stabellini <sstabellini@kernel.org>
CC: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>,
	"michal.orzel@amd.com" <michal.orzel@amd.com>, "jbeulich@suse.com"
	<jbeulich@suse.com>, Julien Grall <julien@xen.org>, Bertrand Marquis
	<bertrand.marquis@arm.com>, Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>,
	Andrew Cooper <andrew.cooper3@citrix.com>, Anthony PERARD
	<anthony.perard@vates.tech>, Jan Beulich <jan@xenproject.org>,
	=?iso-8859-1?Q?Roger_Pau_Monn=E9?= <roger.pau@amd.com>
Subject: RE: [PATCH v4 03/30] xen/arm: Map populated CPUs to their respective
 NUMA nodes
Thread-Topic: [PATCH v4 03/30] xen/arm: Map populated CPUs to their respective
 NUMA nodes
Thread-Index: AQHdkT1xCqAf4WDmxEq1iowHnHOeBrdpvBoAgAHiibA=
Date: Thu, 24 Dec 2026 07:27:26 +0000
Message-ID:
 <OS9P286MB722213B98B5DC0E7D59988318226A@OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM>
References: <20261221112107.338468-1-taka@valinux.co.jp>
 <20261221112107.338468-4-taka@valinux.co.jp>
 <1748e65c-04d8-e2f7-84b1-05c7bea6f8f8@kernel.org>
In-Reply-To: <1748e65c-04d8-e2f7-84b1-05c7bea6f8f8@kernel.org>
Accept-Language: ja-JP, en-US
Content-Language: ja-JP
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=valinux.co.jp;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: OS9P286MB7222:EE_|TYWP286MB3787:EE_
x-ms-office365-filtering-correlation-id: 242db975-5811-4a64-53a4-08df618f5bfa
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|376014|261223233116899003|1800799024|366016|23010399003|7416014|22082099003|18002099003|10067099003|38070700021|261026140227099003|261022105027099003|261021121427099003|261022075727099003|261102123227099003|261028144727099003|56012099006|4143699003;
x-microsoft-antispam-message-info:
 FaG7VLL1w+xhT7ynARvUsuVbyQ7YGY+IudLS66Xj0MzOwwCXI4zmT4ZUKDPSp3d6B8VbQd/mzBiIfS7FHg9keVAoOKkalhd5D8e4wxcYmP6T890NNCabi7CygXzoTKQro2Pwuu9spyOWYk05/pUlxqZRz5CurxlNMHDxn0ROi3hM0tQ1buQKxa9GQJo1gDNJ2ReGZ45cnk/8QHnalR/w15xXUT+ZYwVa+ZRscjI/It+X8Y8LPzy96rm/cBP8IxKtPin+yQWL3ya7qvG8UDTchj57eC0VaCH9c8SpwUo33e1asUf26nbI6T4d3zEvuGulE97VU1XMpU0FT2/LkAsgeOzFsysTlNZqPluclhmp37/JoYknvF7tm7+eUmL1dtKObZDymp1rfsrIMVlzG3I0qrIdt0GD5CbLZPUKh7oAqvSOBP9inBSTBEsMo/Jw6NLfF6V8IumLIlpFEcXCFAss5NqT9QzujrpUSXdNN9dXi3LIqJ5HDF4tHGkiXXuxIzlr7IpZpvwwLeda0SLYSZa9R+la8HynZNo2mkc700SqmdLz1yvhVTDjoxOpvsGr89jlkKRGIqdtCEluYmFL0X0+Vwx5JK/VLnfSyrIhneNa7fZJKxQyep6Wd9eOKNXe7qLySKR4RxPx5pnbJLnk04xLmhLU62qUmKdd8W3NwMpL55ZNt+XkYquYHwO8rF6qX5tHqVNEPh6vajAufcVOvMQqD63fusv7284mv3egygaUOBc=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:ja;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(376014)(261223233116899003)(1800799024)(366016)(23010399003)(7416014)(22082099003)(18002099003)(10067099003)(38070700021)(261026140227099003)(261022105027099003)(261021121427099003)(261022075727099003)(261102123227099003)(261028144727099003)(56012099006)(4143699003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?A4v6JR5V7EYbXG/V/zLkbmqFeN14FWX+u/dUjJR9/23ihRP5cVr91V+80l?=
 =?iso-8859-1?Q?7ezZl7z9XSiJTW5KUleAVIyTTUNjVvT6xfO1qzo3mdBGEZrztVy0IcqBfh?=
 =?iso-8859-1?Q?9TgSKsEYmuqbCMA5pZfeGwoJ5kzvIR8V1ILIFBrW9PEMjkofpSxRFR0gKH?=
 =?iso-8859-1?Q?fqXaFjfgWxPCL00rmyYabdXg0STw+cojNJGkilYqc+Qe63EzgIow1frZhO?=
 =?iso-8859-1?Q?xzygSTSBGboWBeTXZ/zCUH3QhxLHr8pz1/YqKMWk7AROpYDD1bfgr58x4w?=
 =?iso-8859-1?Q?Oz2llSniUUajPsd/dmiSZgQ0szv8yvfYImp1kiiU92g1AfCYPJJ0iDkEOO?=
 =?iso-8859-1?Q?RGWFzkOx6ZGTq7qGC9pLeD9QrxUe4SGwHsCtbL+xu9GGDziA8I7gQDxXqs?=
 =?iso-8859-1?Q?FPDC+8e+Zn5zvvYxcj4F8JRGe5jVpORKXhtuPyCTMjLqUdPVvJY3DcVKeO?=
 =?iso-8859-1?Q?kA1hCJa8N7f6LRUPchLs1DIWj0wpDnHwdPi55+qv1pDOIE5x5Ql8Kj49dd?=
 =?iso-8859-1?Q?cR8kqByxgOi0esYSSnqyCYv7s5iFLYjKKX7NXpu72Cmun6WRxZY6sSu6lY?=
 =?iso-8859-1?Q?pbhcWTNEfHXQO0kQLw4O7arFrbZv5qjgdzLsCt2OHsCwU8A5RcN90+eHyC?=
 =?iso-8859-1?Q?6GN1UqGonc6A86vD7hB8n4bRRyIEzYF2yMNmG133z7iRYo9CDr8sGPBuag?=
 =?iso-8859-1?Q?HB5iK2UhEZZZw5yDZfk83zX/bM8FAhIfxeOT9OezbrmXQf7HEc8tsSnNyG?=
 =?iso-8859-1?Q?s8ACEkN0zDipNUVi+VLgkcQFuvquSrFg5JhIluzy0k8jJTJMWBfgvJQhF9?=
 =?iso-8859-1?Q?7pNXo8S/U6H6aNI5B9nryyh07DkJO7bvcbcHsSBJIu+cAHKn9Pp6lAyCMS?=
 =?iso-8859-1?Q?1B4pvh1kZqTYBGB/YbX0GzQdYL2U8F8Vsc+v254ao/PTS5NWdAUBRG4xcP?=
 =?iso-8859-1?Q?dE4XXAR5Z7kwvBfZZH52dpPo2LczAVDquv/WUQF8+JYWLT7dHozUFwT3nN?=
 =?iso-8859-1?Q?DJErJtgI3qQ8r/9nHgiSviK+x728KoWMBI2Z/1gvkPTn0D1w7hGkGYn0IQ?=
 =?iso-8859-1?Q?yYjs4fqrX8qp2w7lxeIfwRwrX0RkaVkMCeCOean+UF8kb80SRXBd5MoMUK?=
 =?iso-8859-1?Q?3KNuB5jA/wt/ZxuHL6if02myJ7hZ4XP2qThAKNB9I/CQ1rOJ7Mkz3ugw+n?=
 =?iso-8859-1?Q?QHfAo54cJsvwDxClFAOzAA2puZdPB9DFwbiAPhgiTAnSM93RomO76qzLJo?=
 =?iso-8859-1?Q?+mgofkcZt8sARSmv+Elcg9nH664/jTm61Ew3Ou2uCHgcOtsGRwpC7SvMzU?=
 =?iso-8859-1?Q?XsFJYRD3j1mDA+LAqLEO7i0pKJkkLx0UABcMavp6wnIfcYVo/GNeW8rPEY?=
 =?iso-8859-1?Q?AB4t4UTjt0nVHTeBzd7og/XwkNwmg2XFGT7CToMo8OQ0xtYwZ/dVy5YzeZ?=
 =?iso-8859-1?Q?FsY017cO0aAMxnM2U+m91rdKlJNyxHhqkY9+Mtn5paa0LpG+6IPvqeXXzm?=
 =?iso-8859-1?Q?jmi8gl8CwJrETyt9dbifTh24RYkn2ZphooPLW72QPMBZXu7TYbsttnwMLx?=
 =?iso-8859-1?Q?JxmEiCOuxfEUYeE0gDLkNueu3dBMDM9uqNskvmy5bextPn/tKBFKgeUGAL?=
 =?iso-8859-1?Q?y/+mWGk9FSwYIaLhf0Q7TfBVWBjGEIF9HA5RRzUMxeng5z3W0UO1WhA9EG?=
 =?iso-8859-1?Q?ocq2p5w6xNafF+HVrGaVfED3JXW294/NHmIO5e6wDgEs55c/g8CC11YcI0?=
 =?iso-8859-1?Q?Np6krrK/UUMNUiVi11ymY2XiwzF9BpPkEVxDiey3uABWeN?=
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: valinux.co.jp
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: 242db975-5811-4a64-53a4-08df618f5bfa
X-MS-Exchange-CrossTenant-originalarrivaltime: 24 Dec 2026 07:27:26.0772
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 7a57bee8-f73d-4c5f-a4f7-d72c91c8c111
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: tH0EZoPjzLpuQdSOVQAgNoS4lKBHjHilUY4eFGiUltZeI5YHqkUIELUwW1DJ93Xk22JxSAOx+75Yu++7gHcsZQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYWP286MB3787
X-purgate-ID: tlsNG-d62444/1798097253-4F74C5FD-882BD569/0/0
X-purgate-type: clean
X-purgate-size: 4150
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Stefano,

> Subject: Re: [PATCH v4 03/30] xen/arm: Map populated CPUs to their respec=
tive NUMA nodes
>=20
> On Mon, 21 Dec 2026, Hirokazu Takahashi wrote:
> > Map the populated CPUs to their respective NUMA nodes. The NUMA
> > node ID for each CPU is retrieved from the Device Tree.
> >
> > Signed-off-by: Hirokazu Takahashi <taka@valinux.co.jp>
>=20
> Probably this should be the patch with:
>=20
>   select HAS_GENERIC_NUMA if ARM_64

Okay.

> > diff --git a/xen/arch/arm/smpboot.c b/xen/arch/arm/smpboot.c
> > index 9db1021ea6..1ae1dde3b8 100644
> > --- a/xen/arch/arm/smpboot.c
> > +++ b/xen/arch/arm/smpboot.c
> > @@ -151,6 +151,8 @@ void __init smp_prepare_boot_cpu(void)
> >      cpumask_set_cpu(0, &cpu_online_map);
> >      cpumask_set_cpu(0, &cpu_possible_map);
> >      cpu_logical_map(0) =3D READ_SYSREG(MPIDR_EL1) & MPIDR_HWID_MASK;
> > +    numa_set_node(0, 0);
> > +    numa_add_cpu(0);
> >  }
> >
> >  /* Parse the device tree and build the logical map array containing
> > @@ -170,6 +172,9 @@ static void __init dt_smp_init_cpus(void)
> >      };
> >      bool bootcpu_valid =3D false;
> >      int rc;
> > +#ifdef CONFIG_DEVICE_TREE_NUMA
> > +    static nodeid_t __initdata cpu_to_numa[NR_CPUS];
> > +#endif /* CONFIG_DEVICE_TREE_NUMA */
> >
> >      mpidr =3D system_cpuinfo.mpidr.bits & MPIDR_HWID_MASK;
> >
> > @@ -289,8 +294,39 @@ static void __init dt_smp_init_cpus(void)
> >           * even if arch_cpu_init() fails (e.g. due to a missing enable=
-method).
> >           */
> >          if ( (rc >=3D 0) || (i =3D=3D 0) )
> > +        {
> >              /* Pass the info to dt_init_cpu_topology() */
> >              map_cpu_to_dt_node(i, cpu);
> > +
> > +#ifdef CONFIG_DEVICE_TREE_NUMA
> > +            {
> > +                unsigned int nid;
> > +
> > +                if ( numa_disabled() ||
> > +                     !dt_property_read_u32(cpu, "numa-node-id", &nid) =
)
> > +                    nid =3D 0; /* default node */
> > +
> > +                if ( nid >=3D MAX_NUMNODES )
> > +                {
> > +                    printk(XENLOG_WARNING
> > +                           "Numa node id %u exceeds maximum value\n", =
nid);
> > +                    nid =3D 0;
> > +                }
> > +
> > +                if ( (i =3D=3D 0) && (nid !=3D 0) )
>=20
> A CPU can still name a node that is not online (e.g. a node ID no
> memory node uses). Please fall back before using it:
>=20
>     if ( !node_online(nid) )
>     {
>         printk(XENLOG_WARNING
>                "%s: NUMA node %u is not online, using node %u\n",
>                dt_node_full_name(cpu), nid,
>                first_node(node_online_map));
>         nid =3D first_node(node_online_map);

Okay.

> > +                {
> > +                    printk(XENLOG_WARNING
> > +                           "The boot cpu belongs to Numa node %u\n", n=
id);
> > +
> > +                    clear_node_cpumask(0);
> > +                    numa_set_node(0, nid);
> > +                    numa_add_cpu(0);
> > +                }
> > +
> > +                cpu_to_numa[i] =3D nid;
> > +            }
> > +#endif /* CONFIG_DEVICE_TREE_NUMA */
> > +        }
> >      }
> >
> >      if ( !bootcpu_valid )
> > @@ -305,6 +341,10 @@ static void __init dt_smp_init_cpus(void)
> >      {
> >          cpumask_set_cpu(i, &cpu_possible_map);
> >          cpu_logical_map(i) =3D tmp_map[i];
> > +#ifdef CONFIG_DEVICE_TREE_NUMA
> > +        numa_set_node(i, cpu_to_numa[i]);
> > +        numa_add_cpu(i);
> > +#endif /* CONFIG_DEVICE_TREE_NUMA */
>=20
> Without DEVICE_TREE_NUMA (e.g. an ACPI NUMA boot) the secondary CPUs
> are never added to node_to_cpumask[]. I think we also need:
>=20
>     #ifdef CONFIG_DEVICE_TREE_NUMA
>             numa_set_node(i, cpu_to_numa[i]);
>     #else
>             numa_set_node(i, 0);
>     #endif
>             numa_add_cpu(i);

I see-that's needed when Xen is built with CONFIG_ACPI_NUMA enabled and
CONFIG_DEVICE_TREE_NUMA disabled, and then boots with a Device Tree.

Thank you,
Hirokazu Takahashi


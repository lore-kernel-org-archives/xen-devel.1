Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6FDF606A31F
	for <xen-devel@archiver.kernel.org>; Tue, 29 Dec 2026 15:17:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=valinux.co.jp header.i=@valinux.co.jp header.a=rsa-sha256 header.s=selector1 header.b=oYm+gJWB
Received: from list by lists.xenproject.org with outflank-mailman.1552185.1723863 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xiYx7-0004Kt-1h; Tue, 29 Dec 2026 15:17:29 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1552185.1723863; Tue, 29 Dec 2026 15:17:29 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xiYx6-0004Km-UR; Tue, 29 Dec 2026 15:17:28 +0000
Received: by outflank-mailman (input) for mailman id 1552185;
 Tue, 29 Dec 2026 15:17:28 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <taka@valinux.co.jp>) id 1xiYx5-0004Kg-RJ
 for xen-devel@lists.xenproject.org; Tue, 29 Dec 2026 15:17:28 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xiYx5-007Ntj-81
 for xen-devel@lists.xenproject.org; Tue, 29 Dec 2026 16:17:27 +0100
Received: from [10.42.69.10] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <taka@valinux.co.jp>)
 id 6b33cf05-02d0-0a2a0a5309dd-0a2a450ae65e-0
 for <xen-devel@lists.xenproject.org>; Tue, 29 Dec 2026 16:17:25 +0100
Received: from [52.101.125.83]
 (helo=TYVP286CU001.outbound.protection.outlook.com)
 by tlsNG-4011c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <taka@valinux.co.jp>)
 id 6b33cf03-f2d2-0a2a450a0019-34657d538120-3
 for <xen-devel@lists.xenproject.org>; Tue, 29 Dec 2026 16:17:25 +0100
Received: from TY7P286MB7234.JPNP286.PROD.OUTLOOK.COM (2603:1096:405:363::12)
 by TY6P286MB7549.JPNP286.PROD.OUTLOOK.COM (2603:1096:405:345::20)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Tue, 29 Dec
 2026 15:17:20 +0000
Received: from TY7P286MB7234.JPNP286.PROD.OUTLOOK.COM
 ([fe80::9caa:1ff:d16c:e15f]) by TY7P286MB7234.JPNP286.PROD.OUTLOOK.COM
 ([fe80::9caa:1ff:d16c:e15f%6]) with mapi id 15.21.0779.007; Tue, 29 Dec 2026
 15:17:20 +0000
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
 b=Rq84rYr2t/9BLJm+3j70p+v1VhAPAgkW2s3wXh4cYcFXMnaaDeuZFCq7Y3/WBrxTh4odzEHdjYyDFEOV4LaDXTHkNSWdT8IBfYMCG+OPdFveAlf6zvdWgPIfZ9o6tEIavF0wgIsUSl3gRC2OoE/NFSc6cEVZxwKyg/MNpf6ACanl86UAPbKGYGrJjnn6xNuWdDxezZuJAPMR7jg3yxCp3vCIi2jWB26PSR/n9KzHXB3TNApcoIvqVCLCAbtZJiUiCbaEbBHOJpCsLHxNfAvXcLoPMroZKdCF7LjNXJKKeMfXYgU7Tsw0b/nfd0dKwzIlvN48N7xy/ym5VuYU7UH8sw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Ij3kyIVNhAGMaNGT/uQO0MYY1gvcFhaDJLj4E0XAc8A=;
 b=yQOAFLQFDtt40+fKq38r+wspjM4ltNnFHf/k5Vdxm2WpLy88C+O7DM+UOJOBbhQpW45/KU3SmR14kB58HC9rNO97zS6wYYI5ARaP0Qa57BWBXyIvJ8Ufl+qR5QzTPxdSkMizjZaHZe/+i9Yex5sJwXRGGGKqjiiQp+/ExVUIYuDvtNIV6vMQwp0sg3mEfC86ZqJGxoVTsFiufni49cFpVCp6ZeELDVhR2CyUi3YXv04E94whUAyeTFCAXWm/8fOhFMZKZKw4+wdK8PYbetEeV1lcablTjS/eIEFBy44h3YblEfO+nDHfr0kQD9u1cWFXJ8V7NazE5vTy0PDYXtctgA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=valinux.co.jp; dmarc=pass action=none
 header.from=valinux.co.jp; dkim=pass header.d=valinux.co.jp; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=valinux.co.jp;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Ij3kyIVNhAGMaNGT/uQO0MYY1gvcFhaDJLj4E0XAc8A=;
 b=oYm+gJWBN88LTaF1iR285bG8Zx9ifdSEs6u8uAzyquiRUl76AwiLBYnnlRMXfz7NX8AbJhiZ3vMuUtpgIaQt7ufPNRZ7eIu4h3FCFTOM4whGV9w5esuBVs3DZPpR1uqK+v13CmdDyDDGIZdSIWzlqvtEu13numzBa9Fs1BjNvx4=
From: Hirokazu Takahashi <taka@valinux.co.jp>
To: Stefano Stabellini <sstabellini@kernel.org>
CC: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>,
	"michal.orzel@amd.com" <michal.orzel@amd.com>, "jbeulich@suse.com"
	<jbeulich@suse.com>, Julien Grall <julien@xen.org>, Bertrand Marquis
	<bertrand.marquis@arm.com>, Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>,
	Andrew Cooper <andrew.cooper3@citrix.com>, Anthony PERARD
	<anthony.perard@vates.tech>, Jan Beulich <jan@xenproject.org>,
	=?iso-8859-1?Q?Roger_Pau_Monn=E9?= <roger.pau@amd.com>
Subject: RE: [PATCH v4 21/30] xen/arm: Generate distance-map node for Dom0
 Device Tree
Thread-Topic: [PATCH v4 21/30] xen/arm: Generate distance-map node for Dom0
 Device Tree
Thread-Index: AQHdkT2KdT0Ov9ixe0G1uykRG8rVfbdpy0EAgApgw6A=
Date: Tue, 29 Dec 2026 15:17:20 +0000
Message-ID:
 <TY7P286MB7234183F504460ABF75FE0DF8221A@TY7P286MB7234.JPNP286.PROD.OUTLOOK.COM>
References: <20261221112107.338468-1-taka@valinux.co.jp>
 <20261221112107.338468-22-taka@valinux.co.jp>
 <667c9fe8-d427-a7a6-dd65-cf015cdeaccb@kernel.org>
In-Reply-To: <667c9fe8-d427-a7a6-dd65-cf015cdeaccb@kernel.org>
Accept-Language: ja-JP, en-US
Content-Language: ja-JP
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=valinux.co.jp;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: TY7P286MB7234:EE_|TY6P286MB7549:EE_
x-ms-office365-filtering-correlation-id: e8b38707-9755-40bc-0314-08df65bed4fe
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|23010399003|1800799024|366016|7416014|376014|261223233116899003|18002099003|22082099003|38070700021|10067099003|261026140227099003|261026121527099003|261022105027099003|261021121427099003|261028144727099003|261102123227099003|261009223027099003|56012099006|4143699003;
x-microsoft-antispam-message-info:
 1G7ITwzTku19HswGF7mMYKpk+rl+bwGJApKJVNIDDJwPTlSLRS8A/RzKg/zW8vESR5kJZRMEpD8hboHX4liym3MMPmJa/pFDgyjZgNHjxe6aCcjd13AKjWmtevpbU0oRXzbmjLdOj1wgkiwhiNqtWeqs+GLtPZBy5F2TO9MsfDzm65mgpKtjxC292DiY1ExJmHVXRoGpWMLLlfSx5XsCw40tMkAdOJ9Xq/SZm5CNfjF1EcUnQw9ep3EEPpcr6FOlG7tVZ4ho5wrJyERVKdY5719mkKjkndwKHxuTYkBJf21AtJMj00UMBts7NSSjtPgnh7waziSRUKofQr9BmNsab4UajjFcKNwTXqhl1YJysKyRNj0cJ74gINACG2orgXhbSvnQ/V7RNcyWR7CBYL5qJ44oDnL819omKeA5PEldoJmw6ESO5fp4mkjBOx2pDlq3EzvZTBVr1VNHGHoO9ph7AihlQvgItnRr2XJq1BvthU+TmbPFqssyXZkiivzdAat4vFPehkkVz3uZf2D9JH6YRuEYDwZafcsWneydKMdjKRPIXTVhyRsaYlCVGhvyyAJa/+jeMbuvGUqgye5rEXih0NO/lkUsOIrOVWP2onB+1KnLQqmJWUbd4YnQFmDqns7D8z2XDKEsdfujG+GxUpqHYKsQ37zZaiUG6+Bcb4AD4Fp7vfyUevbwXPME3tSqCm+hsutGevSk2VgsFPX0HqWeKpyZzZ2UTgq5sTZOD5wtLd0=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:ja;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:TY7P286MB7234.JPNP286.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(7416014)(376014)(261223233116899003)(18002099003)(22082099003)(38070700021)(10067099003)(261026140227099003)(261026121527099003)(261022105027099003)(261021121427099003)(261028144727099003)(261102123227099003)(261009223027099003)(56012099006)(4143699003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?vWx87EjgRFojBas/0++icCx8U9LlsSKIjl16wpWv3i1nTRNGxRvm+iJVWw?=
 =?iso-8859-1?Q?7/LBXd+irXjly6mkFbPoSXkcmB5eqhx4+hfwssJq6zzVOTkW6nkRMyrHCX?=
 =?iso-8859-1?Q?7VOIWgoSPJUP8XUcHTc4tIGjVcIgP2HvMNFqTvBZPR9D4yKgPek67xYjPD?=
 =?iso-8859-1?Q?7o4h+9NE5mcCYcwWCUHR2ImVrkR3hogcNUtj9MCgmec65QwstRLKvHZFAb?=
 =?iso-8859-1?Q?3cpAALKtm2+UTHa3133E8KY4t12hFSf9Tw8AovJpv0ruYQa343ScG/FriA?=
 =?iso-8859-1?Q?I5GV4wVQVseo6RJW8G8fjejGIzcljBe8GnDU5pvPlSRakmY9jaAUHTNPG4?=
 =?iso-8859-1?Q?ttw2ETEVeeCzv2Oxyahz58mKLEINGynNnIuhGgJfZtjthEbvQgYnJeIMJY?=
 =?iso-8859-1?Q?yYUaIzmPKDoK0c2PO7bzP5+LxCmKPNUrFtzJiFrXPVh5CK8PWySswChLSS?=
 =?iso-8859-1?Q?Uf/7nfO2Ey3V680VQJrSQtMD1il32IHj3io/e6n8c/yzjjRZnMcv6eoqIc?=
 =?iso-8859-1?Q?YZ4+2Ap5W4xPHZ5dCjPUMP4utEKU7P40Z40Dxf7fRVbpwX9g/Z4IY75Qck?=
 =?iso-8859-1?Q?NzHq0whl5p7fIYKuG1BGucskHvz0tN8066ps1j8+YwUgqJe/DeUWM9+Xl/?=
 =?iso-8859-1?Q?CLttagDhvVC6YjtKNL0LW85BGTe0Trd1nmpn46BmNhNwPX7IVz2j2Ejf/r?=
 =?iso-8859-1?Q?kwrFq68SGVUw4ZIIMnI5581P4khZJQT4k9+3hNDsjXpxlsMh5uuUB19S3A?=
 =?iso-8859-1?Q?Ov+RTnGzVMgxhsnH2zZqL3esYhkeTdyL48os4COrkzDD9MSSGDrfnCbe7t?=
 =?iso-8859-1?Q?yBhAGwHt0ViaB6DJx9cgSSPVQEce7q9VYag5MvjBTgvM/Qd8rBKaa7WyyH?=
 =?iso-8859-1?Q?G3irbEYmA90Nva34GURkf4/RQuwI11vozPGjwvQqUt6EzUtnwoxxVQW4OD?=
 =?iso-8859-1?Q?3PaDH7HK5gY2jlPVkOSoRgx06sX82MfVCRQoICrrEhsp+kxQ1W8G59QP8c?=
 =?iso-8859-1?Q?A+5w4ngSBfQX7lojxLvYbVU0bfkpKv0O8Fce4Fg7jxyaLTuMeuYVwQJrYt?=
 =?iso-8859-1?Q?MKIsq4hvf0/xM6va5mTTsZIDwJ7nWcimj0RvsRYULJGIRkZ29xLamYZNLT?=
 =?iso-8859-1?Q?fUQ39YhYmWbn6YtpSvpM3Uy3jgomNeJmaiKMMfW2aXMkmeQ/c8YojwIjU8?=
 =?iso-8859-1?Q?7B/982H1m38upQRajCyQxxo8LROK1tOAMb9Tof/TX9aAzSEJDlD3beqz7o?=
 =?iso-8859-1?Q?U47XvCTDJjPRFd5rT+VdXDDWFplbJjAVoWpTL4Tu+3uU54ziUiAFjCS78V?=
 =?iso-8859-1?Q?WEan5xcV3IFCtC2rFNLPn2Au71SjmC721hzVxBhAGzd/7nv/E+t8DS4UXA?=
 =?iso-8859-1?Q?u3VVA8FqsgqHbsGi7sE5H3p+KAaqST1XXIqRfqeXebyn4ChTUzK2dCQHPT?=
 =?iso-8859-1?Q?XS9JvS9V1SEjt6q4lMZsEck1FTJ57AsxFeZMMTWZfd9RZ/ZZr742/gMpm2?=
 =?iso-8859-1?Q?qHjJ6FB8aF8Vj59p6Nq9CmgjquBLyTAYkP5pPMKA7VVeomfsJ5EngHOPZ6?=
 =?iso-8859-1?Q?IGQbb9axUlXdWzYWRC/3dSufSBr9tq/DXlSEcVE2TrMOxbCeYbqYiQx+vo?=
 =?iso-8859-1?Q?D20nFqZhdI4TgWbGVrDym10pgakr6QLu/2NCQq3XHZXspnpYdFfcf9o3Gp?=
 =?iso-8859-1?Q?D9nHYxcNOLQFHG9GMGpuV/TwncbsOpS6cvoAQah6b5kIJFB+L0wzppt7gd?=
 =?iso-8859-1?Q?jzJDpgH95jY4PRynGHjOKFPjul6Sjj+p9NMUc3uXeNKQ01?=
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: valinux.co.jp
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TY7P286MB7234.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: e8b38707-9755-40bc-0314-08df65bed4fe
X-MS-Exchange-CrossTenant-originalarrivaltime: 29 Dec 2026 15:17:20.1104
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 7a57bee8-f73d-4c5f-a4f7-d72c91c8c111
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: /rCyC3aVAc/AX2oANMLYBUTVl4HVkUeqDtTvKLUgvWtvsXoWkIwJdI4jwhkAGFsTQ7gj4xBYxE+0ungNnWVvyQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TY6P286MB7549
X-purgate-ID: tlsNG-4011c0/1798557445-52ADCCFC-9733E221/0/0
X-purgate-type: clean
X-purgate-size: 2572
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Stefano,

> b/xen/common/device-tree/domain-build.c
> > index 2a3565ea43..b21a2ce62f 100644
> > --- a/xen/common/device-tree/domain-build.c
> > +++ b/xen/common/device-tree/domain-build.c
> > @@ -13,6 +13,7 @@
> >  #include <xen/static-shmem.h>
> >  #include <xen/types.h>
> >  #include <xen/vmap.h>
> > +#include <xen/xvmalloc.h>
> >
> >  #include <asm/p2m.h>
> >
> > @@ -624,6 +625,55 @@ int __init make_memory_node(const struct
> kernel_info *kinfo, int addrcells,
> >      return res;
> >  }
> >
> > +#ifdef CONFIG_NUMA
> > +int __init make_distance_map_node(const struct domain *d, void *fdt)
> > +{
> > +    nodeid_t from, to;
> > +    unsigned int count =3D 0;
> > +    unsigned int nr_nodes =3D nodes_weight(d->node_affinity);
>=20
> Dom0's memory nodes can be on nodes outside d->node_affinity: Xen falls
> back to other nodes when the chosen ones are full, and reserved memory
> sits wherever the hardware has it. Please build the map from
> d->node_affinity plus the node of every memory bank written to dom0's
> DT, so that every node dom0 sees has distances.

Okay.

> Also, a hardware domain built via dom0less never goes through
> create_dom0(), so its node_affinity is still "all nodes".

For now, I would like to target dom0 only.

>=20
> > +    uint32_t *matrix;
> > +    int res;
> > +
> > +    if ( nr_nodes <=3D 1 )
> > +        return 0;
> > +
> > +    matrix =3D xvmalloc_array(uint32_t, nr_nodes, nr_nodes, 3);
> > +    if ( !matrix )
> > +        return -ENOMEM;
> > +
> > +    for_each_node_mask(from, d->node_affinity)
> > +    {
> > +        for_each_node_mask(to, d->node_affinity)
> > +        {
> > +            matrix[count * 3 + 0] =3D cpu_to_fdt32(from);
> > +            matrix[count * 3 + 1] =3D cpu_to_fdt32(to);
> > +            matrix[count * 3 + 2] =3D cpu_to_fdt32(__node_distance(fro=
m,
> to));
> > +            count++;
> > +        }
> > +    }
> > +
> > +    res =3D fdt_begin_node(fdt, "distance-map");
> > +    if ( res )
> > +        goto out;
> > +
> > +    res =3D fdt_property_string(fdt, "compatible", "numa-distance-map-=
v1");
> > +    if ( res )
> > +        goto out;
> > +
> > +    res =3D fdt_property(fdt, "distance-matrix", matrix,
> > +                       count * 3 * sizeof(*matrix));
> > +    if ( res )
> > +        goto out;
> > +
> > +    res =3D fdt_end_node(fdt);
> > +
> > + out:
> > +    xvfree(matrix);
> > +
> > +    return res;
> > +}
> > +#endif /* CONFIG_NUMA */
> > +

Thank you,
Hirokazu Takahashi.


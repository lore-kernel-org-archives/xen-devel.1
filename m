Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0073606A31A
	for <xen-devel@archiver.kernel.org>; Sun, 27 Dec 2026 04:59:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=valinux.co.jp header.i=@valinux.co.jp header.a=rsa-sha256 header.s=selector1 header.b=oQsxts7x
Received: from list by lists.xenproject.org with outflank-mailman.1551200.1723108 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xhgL5-0003Fa-OV; Sun, 27 Dec 2026 04:58:35 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1551200.1723108; Sun, 27 Dec 2026 04:58:35 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xhgL5-0003FE-Iw; Sun, 27 Dec 2026 04:58:35 +0000
Received: by outflank-mailman (input) for mailman id 1551200;
 Sun, 27 Dec 2026 04:58:34 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <taka@valinux.co.jp>) id 1xhgL2-0003F8-Nf
 for xen-devel@lists.xenproject.org; Sun, 27 Dec 2026 04:58:34 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xhgL0-002YoH-Np
 for xen-devel@lists.xenproject.org; Sun, 27 Dec 2026 05:58:31 +0100
Received: from [10.42.69.3] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <taka@valinux.co.jp>)
 id 6b309953-2eae-0a2a0a5409dd-0a2a45039bb8-40
 for <xen-devel@lists.xenproject.org>; Sun, 27 Dec 2026 05:58:28 +0100
Received: from [40.107.74.132]
 (helo=OS0P286CU010.outbound.protection.outlook.com)
 by tlsNG-33051d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <taka@valinux.co.jp>)
 id 6b309af1-b64b-0a2a45030019-286b4a843cf1-3
 for <xen-devel@lists.xenproject.org>; Sun, 27 Dec 2026 05:58:27 +0100
Received: from OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM (2603:1096:604:458::18)
 by TYCP286MB3782.JPNP286.PROD.OUTLOOK.COM (2603:1096:400:38a::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Sun, 27 Dec
 2026 04:58:22 +0000
Received: from OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
 ([fe80::c8c9:25cd:8d13:96d6]) by OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
 ([fe80::c8c9:25cd:8d13:96d6%4]) with mapi id 15.21.0755.013; Sun, 27 Dec 2026
 04:58:22 +0000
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
 b=MwUPKzmxeO2wXjwzyKkjroge5HZw5dLnzj4nzQlsKIeX4H/a96GAZUI0Eypnvbx2AlRJ57fGcUCFBvWCqxQXDg9hWDKwXF9yZ2T/8aP0ZfzultM01+iR2LmFoA9VtJpTzxDmz3UnwCdabbh3nTTbEdJonJYO5MJbG99Dr812UpVSPvl4wKvnONcpbFntlSItHuinMqWGsEkNDjcBsROzhMRsx0edjoUhod/tAxu6SM3V8PZ14y+pOMfGZvYA+BCA+NO1RmRMyhPqrKRX0LrRK7EZ7B+4/ki70w1Y6cODBZJvI1dUU489hboq/LP9B0xjpG1NGG2pk5pR9uTflMTIhw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=QjKO/zlUA2RPFKnFleOs2rokW1VQdRAp+uh84qRQ/T8=;
 b=hGxFjoKIUC60D8FXGl0/Hqv5IzrXC+L3OCuxBKY3SqoIlCLi5+t4yUaKzOIqrdmI4y6fs6nssAAzXhoSq3/Ltc1GJt4A0BA533edbJbYVUQYqhKrz7HKjqWZUx30b1NYjw6Qmh+matUQlLd8eGsdjt6d/MlXxG1W+k6q3CWNr4WczU7oQLfPplPycx5svE6xLa0PO4nxlau5L/kPll7Ch/YPRS4Y2SPDxKOvVDq/jNCO30Ay13O9zIkKlBFOIeGiSFT5BJbqtwjLN0/GB6HdZB3M8T51CYLJOfr0jA8d9M6D0CHrFYdourvVh7MAXwl61c0ffU1flp1IMUe1BRuF5g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=valinux.co.jp; dmarc=pass action=none
 header.from=valinux.co.jp; dkim=pass header.d=valinux.co.jp; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=valinux.co.jp;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=QjKO/zlUA2RPFKnFleOs2rokW1VQdRAp+uh84qRQ/T8=;
 b=oQsxts7xb8R9h7tgIwj9AWVZGbPWMqvXc9rSI+m7KmcxMUrV2BmCQ6rvIA/72Rvrd4aox5DEbKhSHLI4HRdBll+J/Mqe9m+vnba8MxW9Gj7aC/PVJzZ5RMDFEeKhsV7mNz6pZHqueL1S1mo8m9f2FndQTTq1Frn4mqJo8I+wRzs=
From: Hirokazu Takahashi <taka@valinux.co.jp>
To: Stefano Stabellini <sstabellini@kernel.org>
CC: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>,
	"michal.orzel@amd.com" <michal.orzel@amd.com>, "jbeulich@suse.com"
	<jbeulich@suse.com>, Julien Grall <julien@xen.org>, Bertrand Marquis
	<bertrand.marquis@arm.com>, Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>
Subject: RE: [PATCH v4 17/30] xen/arm: Reflect physical NUMA node IDs in Dom0
 memory DT nodes
Thread-Topic: [PATCH v4 17/30] xen/arm: Reflect physical NUMA node IDs in Dom0
 memory DT nodes
Thread-Index: AQHdkT2BJq5LEiKEJkyl9IqDVLjSmrdpxucAgAY0o5A=
Date: Sun, 27 Dec 2026 04:58:22 +0000
Message-ID:
 <OS9P286MB7222008350FC424E0BB6C01E8223A@OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM>
References: <20261221112107.338468-1-taka@valinux.co.jp>
 <20261221112107.338468-18-taka@valinux.co.jp>
 <434729df-9b80-cc14-8e42-032c6c2974c0@kernel.org>
In-Reply-To: <434729df-9b80-cc14-8e42-032c6c2974c0@kernel.org>
Accept-Language: ja-JP, en-US
Content-Language: ja-JP
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=valinux.co.jp;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: OS9P286MB7222:EE_|TYCP286MB3782:EE_
x-ms-office365-filtering-correlation-id: 39c5095a-0ab7-4c3f-8511-08df63d60889
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|376014|261223233116899003|366016|23010399003|1800799024|4143699003|56012099006|261009223027099003|38070700021|18002099003|22082099003|261026121527099003|261026140227099003|261102123227099003|261022105027099003|261028144727099003|261021121427099003|10067099003;
x-microsoft-antispam-message-info:
 FS96/VXGgT5tZtYB9/5lT96jJ8JuQOmAd0VKDv2g5aBZhUDKZsuB3Na6YPlUuu88OidbvBzquI0V6MbQ113UvQMy7S3FqBpLPfFV/L+Ot9UQlOau+B6R+/LciQtWU4qr/NlinDnA/4RJPs/xGCx3pz6KaY9U689JL/9gVcBr6OJJFMGPz7Q0iH1R3VHuLbPrGEBQyEt1MAMCSQONdU/PKwCBk7LbZHrgAOT4Siwh9vZnAyBoOJU29ptJspu7XTq8KXGQFRsR6ZRQ0mBFQ5tFVQgfwNb54LDmwpz9/g9y0+Iq0fw+baP0zPCakGe0GHcYNudiLOPIagfo7iMM29QQanV0AEIHJctgwi/jMfDnkXLE/QRaEWcyJpEcYk5NbDkLOA7sd1aQuHhLA53WNdGPFWo4DyS8mb7ekimTguSWiei9HL+cJkqfZ8Q5VRoIYGsfpJEW2luiigJrF6dp+2L9R3f14sQUAzZuJAFhq8+DE6kCd1l3WRs3RGfUeTXD3eA/eehlqyF+YwdMZsYVyKjOhYQcsIDGfU8/fsCrXIPOohYwlRVg1sVdTgRfaLI38g38yI+ZxY6XhkeuVDOPZrQeG9osEsHfWEyYv3nCElTKfO1Ew7o4TZyoV/c4fitu3m7Yx4Zsn1lV6ts+mzSzzGmtsy5D5qriB8ifJeZdiW+2XOQfjFIay5reTtkUwCM7LlEcOB0PX1S4joW8yyJdffYZm9ufwRQWyjMuedgfQvw1S9Q=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(376014)(261223233116899003)(366016)(23010399003)(1800799024)(4143699003)(56012099006)(261009223027099003)(38070700021)(18002099003)(22082099003)(261026121527099003)(261026140227099003)(261102123227099003)(261022105027099003)(261028144727099003)(261021121427099003)(10067099003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?zXoHbtK+AlNYGRp1dDPP/WaLvqmFAKWUixJv+TNYX//i1wQmyz4gYJSNzoQ1?=
 =?us-ascii?Q?J1VOtexpqg84xxMUxMUKXyrYUlsdMM8QA+nNp2sdGfjUrTJqi3vOAaA7sz6Z?=
 =?us-ascii?Q?t8eepmi6lSKta9Mb+N4MlFG681J4G6nR11kuvvhw6g34CZEynMLi9Gi4TBAW?=
 =?us-ascii?Q?xQ+G3tIvnBmyzu8ZNtuO/TViKdhj0ed6FNrKECSURl5n4ZcxnFGN2Iwm9NAg?=
 =?us-ascii?Q?+Z8b2vcTSmXEYvlxSYWeasnM9eHo3xAuhAU+tWdUrnG9UzllD6K1zm5+Uy5S?=
 =?us-ascii?Q?YG4RH8q/109Vyr4XEaHbdH63J8PLFPPazBs34OmAn7lpHzW2jxXbhEvASC/v?=
 =?us-ascii?Q?2JXgccJsSnXgWeiEGhMKZkVC13gFrbdTwRE59akUzVvr/Fdy/1T39IwvlO95?=
 =?us-ascii?Q?/xjFynuRkPnN4t1n224Ly3qhkn1NU6bXybxxc00T1aMC7+jdZRfnUIESoW15?=
 =?us-ascii?Q?XANtvfKIMe7PYE9Wz32fYZ98Opg80f5xtRhhSG2kQQo3bjTLNWBjhVBBJHzA?=
 =?us-ascii?Q?YPZ1w1oFi3j1o3+7VxYrIuSGK9yDOXe4wQOYEZem+Yg+bToyB7ZzllZAatJK?=
 =?us-ascii?Q?HLR9LYbc27tw7vS2u03Wm4Q/Kadi9nBZPVJ6CygIU08bghFuA85wRhYIpV9i?=
 =?us-ascii?Q?bFnGo/a5erD9qaDVmbgCemRb8CQXQuN0a/cpw8th/K8FT4WIA6YHi7lTKYhJ?=
 =?us-ascii?Q?g2VuqzxKtrpuS9nzybLAvZkfIxIDB4FEoaTGdFlyiWodQKZ/ycN+hR2sgUDQ?=
 =?us-ascii?Q?gX0lZ/h/qie1C4J7qbgT2I7mJYKxqmtiwkCBLH/0TKGKd4j7j6cmkat+krm9?=
 =?us-ascii?Q?L4TxBLqLtndUGD6J9LMbNaS+pz0LUeJxOkakr//lxc3YQmR7oemqxeKyFL6A?=
 =?us-ascii?Q?E4NTiffdmlqQCaazIxcsdfvcQbDs8EvaHjeu8sOQo+mrEy3fq3cveehZz2ud?=
 =?us-ascii?Q?QZOvHMTlz4jPEcGCKulExcl7M+IdF587ZQiGp2WyEpQoveeOMRSuRdwUKvHo?=
 =?us-ascii?Q?XG7+VuAbXNq+YGIjssgjMSPsZqGrUuVNJ9pK7uSaorXjIWvIto6LMHdZxjze?=
 =?us-ascii?Q?bPFcLksXGBMqTc8aBfEnAyP2QN1V4h3vueTxhU8G/9qTT+ZW2jiFml2PRSB7?=
 =?us-ascii?Q?4HpjHjUNzFo4I8CzFSPy9cAXCQKJA+7YW4ksxxB7NFzrs4tapo9cTF/xwo5/?=
 =?us-ascii?Q?kdyS18iUNjiJt+oLcBPd8I87EOJ3afjUhz0cDWcuTCDrgI1QpURroMkncQ29?=
 =?us-ascii?Q?PGIYKPySLZw5Dir/eX2llrUEQDz6+I4tPFQpZseBOZj9GwXB2F1CVbTkABGY?=
 =?us-ascii?Q?ci2IWEWrYvMg003gKBv+cfDNSJjkT9OrueD0Bw+aTvhEotuqpyG5NHsMfF2m?=
 =?us-ascii?Q?hSMsCDHPgJprm+qEp+EO/Jxd67AxisDO0dGSX8Wd70BMzIpPry27uyQGPfaK?=
 =?us-ascii?Q?ZEtuRTRctad1no1V2H+63FvtqQ4ES8KP88aYIHDL7bTbXgBlS0C9/TiguLhl?=
 =?us-ascii?Q?OIE+HnFdoU3wCpo7Zh075W+5jG3kzKbi7K6P6Mamur7vsI+kQLVY9nC59V4j?=
 =?us-ascii?Q?Gkpnn9hLcV5vkNGPq6LC+pG35cflhkoLKroXxVc61EcKwV/7XS+YgrJvOKhZ?=
 =?us-ascii?Q?lc+F8JrdCIzeQlmFGV1pQfYU17n8c6sIJ5rltuaDzzK9pjE4EQ09Ksi2VcpA?=
 =?us-ascii?Q?yqWhdRRnboiV5gdwzQcf7h+Q96+BRsxrdjLXLLOvO1J1AVtM?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: valinux.co.jp
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: 39c5095a-0ab7-4c3f-8511-08df63d60889
X-MS-Exchange-CrossTenant-originalarrivaltime: 27 Dec 2026 04:58:22.6716
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 7a57bee8-f73d-4c5f-a4f7-d72c91c8c111
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 5jQGFgHxJXbdKeL/FLatj5hzWewenxYAwPdIN4uUZt5yDyLzx4Ig++4MoZp6NtWSFeE+t4jmtcKbbsjEymS9Lw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYCP286MB3782
X-purgate-ID: tlsNG-33051d/1798347508-A31A287D-68BF2662/0/0
X-purgate-type: clean
X-purgate-size: 3949
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Stefano,

> > @@ -267,7 +271,7 @@ static bool __init insert_11_bank(struct domain *d,
> >          struct membank *bank =3D &mem->bank[i];
> >
> >          /* If possible merge new memory into the start of the bank */
> > -        if ( bank->start =3D=3D start+size )
> > +        if ( bank->start =3D=3D start+size && get_numa_nodeid(bank) =
=3D=3D node )
>=20
> A chunk that ends exactly at bank->start but is on another node is now
> not merged, and not inserted either, since the test below is "start +
> size < bank->start". E.g. bank[0] =3D 1G-2G (node 1), bank[1] =3D 3G-4G,
> chunk 0.5G-1G (node 0) ends up between them, and the banks are no longer
> sorted. Please use "<=3D" there.
>=20
> The "too small below bank 0" check has the same "<".

Good catch. I will fix them

> >          {
> >              bank->start =3D start;
> >              bank->size +=3D size;
> > @@ -275,7 +279,7 @@ static bool __init insert_11_bank(struct domain *d,
> >          }
> > =20
> >          /* If possible merge new memory onto the end of the bank */
> > -        if ( start =3D=3D bank->start + bank->size )
> > +        if ( start =3D=3D bank->start + bank->size && get_numa_nodeid(=
bank) =3D=3D node )
> >          {
> >              bank->size +=3D size;
> >              return true;


> > @@ -571,53 +610,17 @@ int __init make_memory_node(const struct kernel_i=
nfo *kinfo, int addrcells,
> >
> >      dt_dprintk("Create memory node\n");
> >
> > -    res =3D domain_fdt_begin_node(fdt, "memory", mem->bank[i].start);
> > -    if ( res )
> > -        return res;
> > -
> > -    res =3D fdt_property_string(fdt, "device_type", "memory");
> > -    if ( res )
> > -        return res;
> > -
> > -    cells =3D &reg[0];
> >      for ( ; i < mem->nr_banks; i++ )
> >      {
> > -        u64 start =3D mem->bank[i].start;
> > -        u64 size =3D mem->bank[i].size;
> > -
> >          if ( skip_memory_bank(&mem->bank[i], check_ram) )
> >              continue;
> >
> > -        nr_cells +=3D reg_size;
> > -        BUG_ON(nr_cells > ARRAY_SIZE(reg));
> > -        dt_child_set_range(&cells, addrcells, sizecells, start, size);
> > -    }
> > -
> > -    /*
> > -     * static shared memory banks need to be listed as /memory node, s=
o when
> > -     * this function is handling the normal memory, add the banks.
> > -     */
> > -    if ( mem =3D=3D kernel_info_get_mem_const(kinfo) )
> > -        shm_mem_node_fill_reg_range(kinfo, reg, &nr_cells, addrcells,
> > -                                    sizecells);
>=20
> Static shared memory banks are no longer in any memory node. Later
> patches adds them back for the hwdom only. Dom0less domUs
> (prepare_dtb_domU()) do not get them back.

I will add the same code to prepare_dtb_domU().


> > -    for ( cells =3D reg, i =3D 0; cells < reg + nr_cells; i++, cells +=
=3D reg_size )
> > -    {
> > -        uint64_t start =3D dt_read_number(cells, addrcells);
> > -        uint64_t size =3D dt_read_number(cells + addrcells, sizecells)=
;
> > -
> > -        dt_dprintk("  Bank %u: %#"PRIx64"->%#"PRIx64"\n",
> > -                   i, start, start + size);
> > +        res =3D make_memory_sibling_node(kinfo, addrcells, sizecells,
> > +                                       &mem->bank[i]);
>=20
> Each bank is now a separate memory@ node of up to ~96 bytes (name,
> device_type, reg, numa-node-id), but HWDOM_FDT_EXTRA_SIZE still reserves
> 16 bytes per bank, and DOMU_DTB_SIZE is unchanged.  With many reserved
> or static-mem banks the FDT might run out of space again (see
> ad6f396a3f03). Please increase the size of both accounting for  full
> memory@ node per bank.

Okay.

> Reserved-memory banks all get numa-node-id 0, even when they lie in
> another node's RAM. Please use the node of the host RAM bank containing
> them if possible.

Okay.
=20
Thank you,
Hirokazu Takahashi.


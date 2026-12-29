Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA22D606A68E
	for <xen-devel@archiver.kernel.org>; Tue, 29 Dec 2026 13:55:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=valinux.co.jp header.i=@valinux.co.jp header.a=rsa-sha256 header.s=selector1 header.b=K3eeMDwO
Received: from list by lists.xenproject.org with outflank-mailman.1552147.1723827 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xiXf5-0007Pl-OJ; Tue, 29 Dec 2026 13:54:47 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1552147.1723827; Tue, 29 Dec 2026 13:54:47 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xiXf5-0007Pe-LU; Tue, 29 Dec 2026 13:54:47 +0000
Received: by outflank-mailman (input) for mailman id 1552147;
 Tue, 29 Dec 2026 13:54:46 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <taka@valinux.co.jp>) id 1xiXf4-0007PY-35
 for xen-devel@lists.xenproject.org; Tue, 29 Dec 2026 13:54:46 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xiXf3-009x00-4N
 for xen-devel@lists.xenproject.org; Tue, 29 Dec 2026 14:54:45 +0100
Received: from [10.42.69.4] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <taka@valinux.co.jp>)
 id 6b33bb94-8faa-0a2a0a5109dd-0a2a4504c00c-10
 for <xen-devel@lists.xenproject.org>; Tue, 29 Dec 2026 14:54:44 +0100
Received: from [52.101.228.137]
 (helo=OS0P286CU011.outbound.protection.outlook.com)
 by tlsNG-ebf023.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <taka@valinux.co.jp>)
 id 6b33bba0-b57f-0a2a45040019-3465e4894336-3
 for <xen-devel@lists.xenproject.org>; Tue, 29 Dec 2026 14:54:42 +0100
Received: from OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM (2603:1096:604:458::18)
 by OS3P286MB1711.JPNP286.PROD.OUTLOOK.COM (2603:1096:604:1bd::10)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.7; Tue, 29 Dec
 2026 13:54:36 +0000
Received: from OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
 ([fe80::c8c9:25cd:8d13:96d6]) by OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
 ([fe80::c8c9:25cd:8d13:96d6%4]) with mapi id 15.21.0755.013; Tue, 29 Dec 2026
 13:54:36 +0000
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
 b=THLJfDKVDSYKiPl7+I4StpRMho4SRqsE0hxK6RW+cCT5SwySAWYl+LfYv0qtIfGo1fSDbZA7WzVeJsqLpyCxsh7A7jUg3IRYD/EDhZFNRM/yK8ZxMuMQAx03h1tWKAY2FiXq2XiA7uq2c21fiCwGHie6dQa2pJ529LGEBUpDdzr44Fs5qw4xjhu1SxejtLLuzSAuCOxpff9mCf/oLvA/ZoQGjh7xhzft8x44x6cw4AaMOEmlLBCoy2dZx2181x4JfkNHrXNTBQw206Tyzf/r9GdbMaGuVo1novFoegrjq2+WMgF7TOSbEnS93Pl/TwzBmG5u4sp58QMwgPFchDDawg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=v3wEjYq2lgMI3nRcJM71P7TCEi29uv+H36BRmwVzng8=;
 b=uB4zLeiZ7NptWw6iApkMglk7KILuia3SRRJO1kiclGyYsoO8hC4nCqpfLZU86xNk7SbFFTKqy9Gu5mTS+l0yjYHac+7Ak37e8/2OOpB71IVUKf1dD1MMuFh/XPmbKfqkXMWCI5i5dJfDE1x2M/oJkVh/VFmGSgEsrbo/maGrqmOFyDDhZKD44tjkCi7L7o6f0p6MV7McP34ayxPgzf47jBDsbrO06zU7+piqYLrRIa0/z33g15AnC0hMkODuf2Fcwj80gvQ1K5mWNa1qbV41JJ5EFmU7f3IJks837vfwq7I9X3OX5EHviBcpn8A6GJemGzmeSZ4dgodxA4mmFuTJLg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=valinux.co.jp; dmarc=pass action=none
 header.from=valinux.co.jp; dkim=pass header.d=valinux.co.jp; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=valinux.co.jp;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=v3wEjYq2lgMI3nRcJM71P7TCEi29uv+H36BRmwVzng8=;
 b=K3eeMDwOSSFQo78Tk8/6XS9XWgn0kZPRA//eTPclMXhwWo8S7+SN3tErKDfiDxbsq1WscVBw9NFBk+DAqAHq1Fru2h8fygZZgvq5lB0P/2ivVnCNVkuovwbGXOZfRebs9ww0N8VNw6HGMA2NGs7Be1Y9IUOQ2ettLnWUT1EEMx8=
From: Hirokazu Takahashi <taka@valinux.co.jp>
To: Stefano Stabellini <sstabellini@kernel.org>
CC: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>,
	"michal.orzel@amd.com" <michal.orzel@amd.com>, "jbeulich@suse.com"
	<jbeulich@suse.com>, Julien Grall <julien@xen.org>, Bertrand Marquis
	<bertrand.marquis@arm.com>, Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>
Subject: RE: [PATCH v4 20/30] xen/arm: Export Dom0 vCPU-to-NUMA node mapping
 to Device Tree
Thread-Topic: [PATCH v4 20/30] xen/arm: Export Dom0 vCPU-to-NUMA node mapping
 to Device Tree
Thread-Index: AQHdkT2IXvHYzx/MPk67XmCjvnZbcbdpyiSAgApIVMA=
Date: Tue, 29 Dec 2026 13:54:35 +0000
Message-ID:
 <OS9P286MB72225EA21AF824FFC2BB7B878221A@OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM>
References: <20261221112107.338468-1-taka@valinux.co.jp>
 <20261221112107.338468-21-taka@valinux.co.jp>
 <b5bd2824-f70f-ab6e-ecda-0fc362823b41@kernel.org>
In-Reply-To: <b5bd2824-f70f-ab6e-ecda-0fc362823b41@kernel.org>
Accept-Language: ja-JP, en-US
Content-Language: ja-JP
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=valinux.co.jp;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: OS9P286MB7222:EE_|OS3P286MB1711:EE_
x-ms-office365-filtering-correlation-id: 990fd3fa-8d79-4a8d-b139-08df65b34626
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|261223233116899003|18002099003|22082099003|38070700021|10067099003|261021121427099003|261022105027099003|261026121527099003|261026140227099003|261009223027099003|261028144727099003|261102123227099003|4143699003|56012099006;
x-microsoft-antispam-message-info:
 1qqP4hPj+H/IIhTHa2D8Yt92b3PNCSLkmT2LBg026RUlW6Dmb+zo9xFgn1kbM0Jxa1faggy8ompW2/hjIS5u0WH3SOynIVTSiMXqapN0Aigcml0dZFlpiHDZfOvopMA34MMUWGhUPls8AA+XYY/yI69bUnxIfjaYyL/miAImwVLZ/K/IIzBza1juhOmYYjFrwfG75WdDBf0P+pGDV+tMwA8Iamj50Kjk17XM9bjI98oKFyoL6U8EeaiPfjzBugNPYdMFTCJsbeaYnvmazy9bSBUKk7+d5B8eDbF88Ue+ruAP3S345cuabV+8n7md0nCUB2Uh7pGRwt5Xk7B4wQ8eC4iIsOBFZ03xAah28eOEHd/W7aIWp2e9d2OwolSCfw03KFUloccNzfRO8jZKUJGNBwnPjMFp7Oc6gdnfBF2jpQ/AIuCMiBu8PWhpD54B2z+qQLycjDoXvZM7JAHckHYls0smIUfm3FVOyqLTab90D3W7mEQn04vq1/BSzPCR4PWuBga7dXMRW+DK3WV7kM/DJtZ/J6Doh0mMLt0cAdtfK9w0r0SmRiv+P0CE2LM1cRy73HDch/8EmaW6Hd8N8jsGFb2AsfZYOI2FqSmcfKWZ1/XXUzLqZX46bViYAWERDRWsS2JIKpQJvy3viaz5AcndibBtrYOYfRMq2FuHtJDl6NncbFwTjnjHb2F8unYte71+5DEmSKEa3FCHiGQ4Q1HkCiiSreoWa3vP2tDjN97xPTw=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(261223233116899003)(18002099003)(22082099003)(38070700021)(10067099003)(261021121427099003)(261022105027099003)(261026121527099003)(261026140227099003)(261009223027099003)(261028144727099003)(261102123227099003)(4143699003)(56012099006);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?twJlidAnZ377LgO03nxN24vyhkryT4Bxi3lqwDqVCXWv9kpTvSL/5oNUSOjy?=
 =?us-ascii?Q?E2uSBj2OCkD5q9HJ7ILxmQ7dge3XN8JZ0xszKXRUi9AQPDfC0OisyB9d9l4j?=
 =?us-ascii?Q?Rn43GvF7QNnlgwVLCST0uJ3CZCTaPR8f6c6H4pqP0JovYQm4g+agj1ddXIMT?=
 =?us-ascii?Q?koxctZ7Jz7Uudb+GkHYi1S0Pmi2YwBhx73sSmM3ClWdAPaqZ/zWTFXfUq6ya?=
 =?us-ascii?Q?wlB5WLnHi8HAwomCWRaupLf1r6zyrzNvjiFH3HcvHAEq9sVPuwUe4kBcBWLp?=
 =?us-ascii?Q?Z45oRShVIq1yMIMY5/jvGzgHMSJ9CB38j+T9Tb2tBWoY9UgESU6fX6ODHz2I?=
 =?us-ascii?Q?j+DibDMnUHMypFgUwxcYbRkaD+W9v6yZIfnvBSNpu7GV+5OIWgtRHNLxQpMY?=
 =?us-ascii?Q?aIbuMTP36eqFbT5MK2cYxChbLudhREvXs+dv+v7IuFRJDWW4uWMWW6MViyaW?=
 =?us-ascii?Q?uAizIvSJQhHeqFfJc+jQO3G95v1Uz6bmPD8G7Zy6ybp+QBbfPVHThp9yhxuQ?=
 =?us-ascii?Q?4t+6N/+uWTApAMPfjyv5R/zGMLqjF8IHC1B7NliFhUn342D/1T/OOngPnZH7?=
 =?us-ascii?Q?GqtjKYpXphJ+JfZHUkQs8AnFsPJ16YnFefsfFLU0Jv0R5GeUkuw9bpzbMdyj?=
 =?us-ascii?Q?VPrPhkar1b+ONBUQ5ZJ5X90h3JQk6hmm4kFQFSDsjAJ8ThKWAzGSwF8K7fS/?=
 =?us-ascii?Q?noIX2xbhzd7F9qic5ZZO0WfAwPfpupttx6IYuLsZCeoxgj1+PnDUTj5XVrr6?=
 =?us-ascii?Q?r/QwpWoB021gQqcHcklPs08gd5vdRVzQD4k13MGbyDoLTlb0IyH1UkrKnxAv?=
 =?us-ascii?Q?U7vdO3mu/neGFiGV6whgKc1BK9kZVVop0qyoP5ZKx92X0HJn7kOXN8ZudV99?=
 =?us-ascii?Q?RPB2dBrgVTjvEoGdERhB7Y7UXupZKa/lihJDwm79/niYqCXe0Gu29wJ0wNoJ?=
 =?us-ascii?Q?2FvCYwFV0Zxf5VvhK5equqRtDq4DT1KeQf1xPQaVvBQlWA8JF5YD9OOyZOd4?=
 =?us-ascii?Q?GcDF2EGo/NGxil1urWM4zufHTWxZFcCr8R5p55tujWaSt7x7SIeRqEc6nJL1?=
 =?us-ascii?Q?gN+5ekPafG++tXb9VCM5eUW9u7U6CKFcMb+CWUeQwfX3EJMgM/3ZjGRybCZd?=
 =?us-ascii?Q?OH3aWc59pOYkft5hUyy4/Yb9FpwObfZ6FhgKukAl7ml5CMmb0cMDJyfSY3+P?=
 =?us-ascii?Q?IaglD4gPZ38WQTpAWXi7uza3k4VZbd5DnzxywiyGfyWGYJOBHNzO8h8nKGRS?=
 =?us-ascii?Q?HLTElzD8nles3J9OaQ115PWeGTcnas1mi71qdsSBmsVG1yId0W3eBwhfBaN2?=
 =?us-ascii?Q?Fjwa/jAcGIWvcmPgsysho3WXA1GL9CuygvlpvQRO2DBGEKjDE130C8zjOyFQ?=
 =?us-ascii?Q?Iq5d8+QhRPG+vxpsBTEtRVo3j551oR/ynNX+La/WbmG6kul5aeueAbGt9MZa?=
 =?us-ascii?Q?4FoQ7TxQltJrXTNJo5NwDMOB0fcLr6eFuduL2g2a+vflTAuoQlArtU3I7o5C?=
 =?us-ascii?Q?ed94Ze8It6PUNqds39uA1Iu+EN9gOp4CbPZxoea2tdaRLCNFdi9O8xbhP834?=
 =?us-ascii?Q?ZIXuVifE+5KrpHXZaUpAvDzpC01flOLZMk5ni7okuxjC5qdBICYNLrTMrwxr?=
 =?us-ascii?Q?KxsVnGt5ALC/FgidqamBwCNBULlyNu34NNHY13JkoY0mdfKnk0/K8CaL4tLG?=
 =?us-ascii?Q?axcz2fJTyNVzmQ3scnTR1dAX2uUee8n0WVa++viI0tkucM1T?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: valinux.co.jp
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: 990fd3fa-8d79-4a8d-b139-08df65b34626
X-MS-Exchange-CrossTenant-originalarrivaltime: 29 Dec 2026 13:54:36.0259
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 7a57bee8-f73d-4c5f-a4f7-d72c91c8c111
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: mhuvnls0g+08NL4U2Ce4CwEB7LrpzBIHxJOsdpQO3MnDvDtAW6IOFWweQ79o+HaLa85HTnJdgXrb8DVfY9t6NA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OS3P286MB1711
X-purgate-ID: tlsNG-ebf023/1798552483-50EDEB50-362DCCFF/0/0
X-purgate-type: clean
X-purgate-size: 1316
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Setefano,

> > --- a/xen/arch/arm/domain_build.c
> > +++ b/xen/arch/arm/domain_build.c
> > @@ -1433,6 +1433,15 @@ int __init make_cpus_node(const struct domain *d=
,
> struct kernel_info *kinfo)
> >                  return res;
> >          }
> >
> > +        if ( IS_ENABLED(CONFIG_NUMA) )
>=20
> make_cpus_node() also builds the /cpus node of dom0less domUs, so they
> get a numa-node-id too. For them map_vcpu_to_node() makes it up (vCPU i
> -> node i, as node_affinity is all nodes), while all their memory is on
> node 0. So I think it should be:
>=20
>   if ( IS_ENABLED(CONFIG_NUMA) && !d->auto_node_affinity )
>=20
> Also with dom0_vcpus_pin, vCPU i runs on pCPU i, but map_vcpu_to_node()
> ignores it. With pinning, we should use the node of the pinned pCPU.

I think I will generate the numa-node-id property only for dom0 when CPU
pinning is not requested, because when pinning is requested, the pCPU to
which each vCPU will be pinned is not yet determined when this function
is called.

> > +        {
> > +            nodeid_t target_node =3D map_vcpu_to_node(d, cpu);
> > +
> > +            res =3D fdt_property_u32(fdt, "numa-node-id", target_node)=
;
> > +            if ( res )
> > +                return res;
> > +        }

Thank you,
Hirokazu Takahashi.


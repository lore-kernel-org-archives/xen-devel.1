Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41773606A31F
	for <xen-devel@archiver.kernel.org>; Tue, 29 Dec 2026 02:57:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=valinux.co.jp header.i=@valinux.co.jp header.a=rsa-sha256 header.s=selector1 header.b=G0nF+I0D
Received: from list by lists.xenproject.org with outflank-mailman.1551959.1723667 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xiNOn-00009h-HI; Tue, 29 Dec 2026 02:57:17 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1551959.1723667; Tue, 29 Dec 2026 02:57:17 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xiNOn-00009V-Bf; Tue, 29 Dec 2026 02:57:17 +0000
Received: by outflank-mailman (input) for mailman id 1551959;
 Tue, 29 Dec 2026 02:57:16 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <taka@valinux.co.jp>) id 1xiNOl-00009P-Tx
 for xen-devel@lists.xenproject.org; Tue, 29 Dec 2026 02:57:16 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xiNOl-004Cnx-18
 for xen-devel@lists.xenproject.org; Tue, 29 Dec 2026 03:57:15 +0100
Received: from [10.42.69.1] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <taka@valinux.co.jp>)
 id 6b3320f9-8faa-0a2a0a5109dd-0a2a45019c24-48
 for <xen-devel@lists.xenproject.org>; Tue, 29 Dec 2026 03:57:14 +0100
Received: from [52.101.229.122]
 (helo=TY3P286CU002.outbound.protection.outlook.com)
 by tlsNG-d62444.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <taka@valinux.co.jp>)
 id 6b332187-5bcc-0a2a45010019-3465e57a2733-3
 for <xen-devel@lists.xenproject.org>; Tue, 29 Dec 2026 03:57:13 +0100
Received: from OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM (2603:1096:604:458::18)
 by TY4P286MB475381.JPNP286.PROD.OUTLOOK.COM (2603:1096:403:709::20)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Tue, 29 Dec
 2026 02:57:07 +0000
Received: from OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
 ([fe80::c8c9:25cd:8d13:96d6]) by OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
 ([fe80::c8c9:25cd:8d13:96d6%4]) with mapi id 15.21.0755.013; Tue, 29 Dec 2026
 02:57:07 +0000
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
 b=E66uztJTnVKibBSbtsJVWZUGVtOItygqL7OmFfAbgFmknzG6w98jqIk0j7Z0mF3VGCw6qW8WNJUI7tbR7YAkl412A1pkHlMpG4UuFvLH+AlE89GJeZBufmiYuOz/X8iiHCr6c7j+KJKpDYThciS1iPnMJoDtmE3PKr+z0h29GtnlviWefyMf4kRKNISScF43kPUxGwQzHvWCzGVzSPBblYk0pnzcRmXQhJQB1DoxUsLGfMLSOphCT9kvZCyzayw8yEw9HpwnP6rTsWG2BrzhZwU0LLZ53p1tun7Lm6p2B1g33NEWZh2D73lkSoyIdAAbnyZ9yAjsQcx+RxNWf4zzNg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=o+5QYnjdsraTaYwF8PMH2M8j+LzvzMchgDet3Tgq5hI=;
 b=KScTTsSjN/RitpAE/qhAVZZUhmPv6ubEjT8kj0rEB9Fc+4eYN3YiTktzO8aF3K3rk7R3wbppRp0KV5avO0q0YwPabdRriF9y8V9RgeewrUzQilsgrjh5Qk9SCQXklbyZXlAjrW5e8uLkortH9wxQ3jLUEk0pUbOKz6DsLyDO3T+L5B6wkS/6WcFSv8dnvzSvakey2IOKbiAdbQjn+DVod7PTPUI0rscVMFpv42xZVPnqpRevn1QK7k9scpIYG2dQKfMDAX5xBGKU/CyEZqIj1TG+rdkADHm/OKQy1TWXmLrKwfKXiOAAASORChsM3R2xDKc3DncGH3aaq/o1CwRMsA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=valinux.co.jp; dmarc=pass action=none
 header.from=valinux.co.jp; dkim=pass header.d=valinux.co.jp; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=valinux.co.jp;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=o+5QYnjdsraTaYwF8PMH2M8j+LzvzMchgDet3Tgq5hI=;
 b=G0nF+I0DDEvCeFx/HrESxv9lorsNwIpFkZSbmO51/qrCP5LqfhpwCVS3lU58Y/iDk1TmyaKZv8T+Owj7M8yhUSvPJtgrTTLe8ejbgt4WRGonMwegS62JxYWLlcfFhzjNmbJPtdAQJpv9dR/prTCxFSC5nPg55A0Pcr2e+dX2n10=
From: Hirokazu Takahashi <taka@valinux.co.jp>
To: Stefano Stabellini <sstabellini@kernel.org>
CC: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>,
	"michal.orzel@amd.com" <michal.orzel@amd.com>, "jbeulich@suse.com"
	<jbeulich@suse.com>, Julien Grall <julien@xen.org>, Bertrand Marquis
	<bertrand.marquis@arm.com>, Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>
Subject: RE: [PATCH v4 18/30] xen/arm: Balance Dom0 vCPU assignment across
 NUMA nodes
Thread-Topic: [PATCH v4 18/30] xen/arm: Balance Dom0 vCPU assignment across
 NUMA nodes
Thread-Index: AQHdkT2GFY7M49+UdEO/Kk6RjTVBwrdpyFQAgAmSNQA=
Date: Tue, 29 Dec 2026 02:57:07 +0000
Message-ID:
 <OS9P286MB72229EAF4D1940C116AEA5EF8221A@OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM>
References: <20261221112107.338468-1-taka@valinux.co.jp>
 <20261221112107.338468-19-taka@valinux.co.jp>
 <5754e49e-7dc3-3afe-904e-8cd251b93e7b@kernel.org>
In-Reply-To: <5754e49e-7dc3-3afe-904e-8cd251b93e7b@kernel.org>
Accept-Language: ja-JP, en-US
Content-Language: ja-JP
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=valinux.co.jp;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: OS9P286MB7222:EE_|TY4P286MB475381:EE_
x-ms-office365-filtering-correlation-id: c910256c-fb2d-428b-fc2a-08df65576d2a
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|261223233116899003|22082099003|18002099003|38070700021|10067099003|261026121527099003|261026140227099003|261028144727099003|261021121427099003|261102123227099003|261022105027099003|261009223027099003|4143699003|56012099006;
x-microsoft-antispam-message-info:
 d4VAX2ps2E5LccCnR1wGcgHP/5j/Q12DzO/4fTbu6OUnpvmdkj0ScGJ4Ri5Mkd07CWa33+0ASCIngU+JRlfKCGlS5kWr8HtpeD4W3AxOXCUqBrAAaf488amUQM4bMJNyp2dEu1P3UvsUH1FLnSW97OTZMzxGWdAm/PMLfxIBF9HfaLui8VTGdUvNMhs1lmPqwt48NWAI2Q1LDTCvuY32wE0eULorpillKdTDV+irGeJ/QB5V7+zTOANRmiqFQqip1s+hEwYfIoGQj927NuoDZDLUrJkA+853G72g0nXuocA1Z12frrZ5c8B0E5qBLXNRcEOKUj5dO1NnIRtfbywWgEwJ6K85nvsqEcrj1oSBZ3sTeKKgAV/Yt6vsL1A1MRTx6alHrsrr5/MHhCn/YExFG5URMr/nENtnS+p3zSdVgpzRW/eXlUu5xu3x/2giXAXHUV+wR9VN5gZs2TfMUg3L5sYKOJSq8KwpmBv5aOpqOA57Cq9RIDn2aT7uPZkYutatH5Z+N1TFTxsLGs0+Uw8VR5uhpebfH49CNDuqlqTO54ZI9iwcysTrLEAWffqkxjvx22tB1Gi4FD7rI9lR+cLkWip6jfa7dIhGT5ptLRu/2TClnCFkMjuzQLQUeyk0/t7HSvnJw7eS61m62UDF782J5N+4nr9TZ7B+0Q9R/iiEjKHolp0SPs378e7jcOOcrQ5vmqqgUvn7HJ2ByvLpvcYl3km+Ai6MIhwUK2FmVtDHZXs=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(261223233116899003)(22082099003)(18002099003)(38070700021)(10067099003)(261026121527099003)(261026140227099003)(261028144727099003)(261021121427099003)(261102123227099003)(261022105027099003)(261009223027099003)(4143699003)(56012099006);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?tCkP9+TBNMfCG8iqexkRvnkI51F59Xpbvzqxkt9XDFAMmONctCuLrmvBc3KV?=
 =?us-ascii?Q?SrBXjVsHXfXenttlq7VLilGaG/nnvZB4FT0/G2GeEunzvk7QQM+HNkheyF7D?=
 =?us-ascii?Q?xakDmZ3uHw9vD7HpdA3f8Ra57GSUlzQNyVTXJsG/fZVYY4p+4o8i5q+ltCKZ?=
 =?us-ascii?Q?eW++iyithwfFAHFj7AUpMpMzKjBRWlu6Wih7BRnxB3hLCQtgULT/Nw1wPzry?=
 =?us-ascii?Q?+IPVLR+v1+UQmVtw4db/9QB0erMS2xlpxxLybMItms+UXSmY5oeZe4tAa8cV?=
 =?us-ascii?Q?lomVHA/nPvhEEzGMV5v9Bw2n0hOFsdY9t3LZgPsjsfU8JS+rkBQECIyEhRXd?=
 =?us-ascii?Q?zRDAU6ObBjefUxYRhFELsDy/lTdVM6LKTmmjSMe0p2rhB+0IryalHKjQCbI5?=
 =?us-ascii?Q?XRRnwVYFpW/2sR7WY618TDpyWT3yI+FJXqad0ZqUbG7CrsjbvFuxFs09l4uF?=
 =?us-ascii?Q?vV6zeDo16OnFc/sNYYCQmTJpa9iGB3efy54uL1Ijyt/RaHealdVvZ+g8YFYV?=
 =?us-ascii?Q?ZFFSwaq0E+eBkxgSPpFQVXRk+FZIGC9BO8qYjrrmdODmrfJlC5mmfIsZmvvI?=
 =?us-ascii?Q?JX/x9t3DPV1Nb9+xszJEatTqCZjNUB8VRzks538BEdVtGS4IB1sc3b5Jj24z?=
 =?us-ascii?Q?SBUMOK/OBSeV3SWhveRl2EOsORP4Bi8VK/eHQFZ6GJXAYjl4JFxGoEiqAs3m?=
 =?us-ascii?Q?0w5VzNXY36coFyjp3hc0x73A44CXrBzsa0p85ul3PgPawYmQvA3lOIx9oUDa?=
 =?us-ascii?Q?Ni8SbFwcZYy3kway2UnQjPO8hS0lS9oq3cTrW+rRlxyoMa6v6+K2ZIp1QIEe?=
 =?us-ascii?Q?BwXwgw2ewbpGfiVhkQ+gsF2+uraJnr1oJdSOt0hqFYY9FYX0tZFxqaeM5dib?=
 =?us-ascii?Q?pkJy1lzdu8FKD6v7fkOp+03ZfA+k0VE3IR8Djl3A9LAsmYM73xyAaXQWH/aH?=
 =?us-ascii?Q?jm84TluB1FoOpULjZmpQmXY2bePMt8ibYcbaFVd/+i+tnOuooXT7Qeawmlg1?=
 =?us-ascii?Q?OomR6twToBNMilMRD6i2yUzUUEqzr1LBjuNOAtZz8c+tTUjff8DiKPUGmPCG?=
 =?us-ascii?Q?XlZ9LRJWpUWc+Ohe6ZfYtincYxwy+ir463zAZ+gZU2AavOsD6r3I5f37Gj2w?=
 =?us-ascii?Q?zxRQRWc4+U89G1SeOSj1h1vt75e5A41EUs8xNpIK+nD5RrdqTVyCRb2M4Mi3?=
 =?us-ascii?Q?K+mNlA08o2PRLAFi8er5ZLcBv/XCSBgu6LlQY4bTxHj149Ho3aCyp9IxjJPW?=
 =?us-ascii?Q?kPNR9X5kcBv81UySGD5EYT3EAZTwB0hzrl1qB5tOdKA4EFIhf83BjJHbRYz0?=
 =?us-ascii?Q?86Cbv3s6txjxixfwtK0/y2VjKjLkBVtBXxdW7tRfY0zmCCZW3swJN9qbXjEw?=
 =?us-ascii?Q?y//66SkXWYBr5MXgmqnU3nSaX9UU4uNznvi+0MczFdSJX5rmvPSffiFjW047?=
 =?us-ascii?Q?WCebn+cMNRjrTTlVsleCd3x74q/zKCFkRklcMaps/BEe26yFk0YQzKlnQOic?=
 =?us-ascii?Q?yZrFJ0P5VSh5JTXp0Uahtm1NbLR7Urh6DuxOIV8nRE326Vk5gir9ZTfneJte?=
 =?us-ascii?Q?CltNNLFR5upkL+VIInNtVRLJsxeoCAiLQswwFkasWMxQVSISFOuSYU8KA/vV?=
 =?us-ascii?Q?LCrdc+k2BQzRyIo/N3vb+0St3aPoumvfdhLI9PagRC+bTxNvlgLpHjZwf6NT?=
 =?us-ascii?Q?Ft9ZtcHtTabcpfaev924lPMCyKPRbnvhf/NyzMumFqJvUbyC?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: valinux.co.jp
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: c910256c-fb2d-428b-fc2a-08df65576d2a
X-MS-Exchange-CrossTenant-originalarrivaltime: 29 Dec 2026 02:57:07.7735
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 7a57bee8-f73d-4c5f-a4f7-d72c91c8c111
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: mKkerkEnk49HojC2chd3RGLmWXY1MkVHfEHz3Ng0y+TLsHKDz6hCZEcWivZ9dHb3JaODDT+6swJO3HZLRfbHCg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TY4P286MB475381
X-purgate-ID: tlsNG-d62444/1798513033-4F1435FD-AA08908D/0/0
X-purgate-type: clean
X-purgate-size: 1830
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Stefano,

> > +/*
> > + * Map vCPU IDs to NUMA node IDs
> > + */
> > +static nodeid_t __init map_vcpu_to_node(const struct domain *d,
> > +                                         unsigned int vcpu_id)
> > +{
> > +    unsigned int nr_nodes =3D nodes_weight(d->node_affinity);
> > +    unsigned int vcpus_per_node =3D (d->max_vcpus + nr_nodes - 1) / nr=
_nodes;
> > +    unsigned int node_idx =3D vcpu_id / vcpus_per_node;
>=20
> d->node_affinity may include nodes with no CPUs in the cpupool
> (memory-only nodes): vcpu_set_hard_affinity() then fails with -EINVAL,
> which is ignored. Please only count nodes that have CPUs in
> cpupool_valid_cpus(d->cpupool).

Okay.

> Rounding up leaves nodes unused, e.g. 6 vCPUs on 4 nodes gives
> 0,0,1,1,2,2. vcpu_id * nr_nodes / d->max_vcpus spreads them evenly.

I agree that formula is much better.
=20
> > @@ -1987,6 +2010,24 @@ int __init construct_domain(struct domain *d, st=
ruct kernel_info *kinfo)
> >              vcpu_switch_to_aarch64_mode(d->vcpu[i]);
> >      }
> >
> > +    /*
> > +     * If Dom0 has specific NUMA node affinity configured, bind each v=
CPU
> > +     * to its designated physical node.
> > +     */
> > +    for ( i =3D 0; i < d->max_vcpus; i++ )
> > +    {
> > +        struct vcpu *v =3D d->vcpu[i];
>=20
> This pins vCPUs to nodes also in the following cases:
>=20
> - dom0less domUs: construct_domain() builds them too, and with their
>   default node_affinity (NODE_MASK_ALL)
> - dom0_vcpus_pin: sched_init_vcpu() has already pinned each vCPU to
>   one pCPU
> - dom0_nodes=3Drelaxed: this makes the hard affinity one node

thank you for pointing that out. I will restrict this to dom0 only, and ski=
p it
when dom0_vcpus_pin or dom0_nodes=3Drelaxed is specified.

Thank you,
Hirokazu Takahashi.


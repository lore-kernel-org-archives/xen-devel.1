Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E5E2606A31F
	for <xen-devel@archiver.kernel.org>; Tue, 15 Dec 2026 00:42:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=epam.com header.i=@epam.com header.a=rsa-sha256 header.s=selector1 header.b=slj0WadI
Received: from list by lists.xenproject.org with outflank-mailman.1531077.1713617 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdGcr-0004FB-58; Tue, 15 Dec 2026 00:42:41 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1531077.1713617; Tue, 15 Dec 2026 00:42:41 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdGcr-0004F3-1w; Tue, 15 Dec 2026 00:42:41 +0000
Received: by outflank-mailman (input) for mailman id 1531077;
 Tue, 15 Dec 2026 00:42:39 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Volodymyr_Babchuk@epam.com>) id 1xdGcp-0004Ew-Ho
 for xen-devel@lists.xenproject.org; Tue, 15 Dec 2026 00:42:39 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xdGco-004IdX-L6
 for xen-devel@lists.xenproject.org; Tue, 15 Dec 2026 01:42:38 +0100
Received: from [10.42.69.12] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Volodymyr_Babchuk@epam.com>)
 id 6b208ccc-e002-0a2a0a5209dd-0a2a450c9df8-24
 for <xen-devel@lists.xenproject.org>; Tue, 15 Dec 2026 01:42:38 +0100
Received: from [40.107.130.90]
 (helo=MRWPR03CU001.outbound.protection.outlook.com)
 by tlsNG-d25034.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Volodymyr_Babchuk@epam.com>)
 id 6b208cfe-f479-0a2a450c0019-286b825ae176-3
 for <xen-devel@lists.xenproject.org>; Tue, 15 Dec 2026 01:42:38 +0100
Received: from MI7PR03MB022160.eurprd03.prod.outlook.com
 (2603:10a6:290:110::17) by BR0PR03MB934976.eurprd03.prod.outlook.com with
 HTTP via P2P; Tue, 15 Dec 2026 00:42:36 +0000
Received: from MI7PR03MB022160.eurprd03.prod.outlook.com
 ([fe80::1e8e:c69d:3e76:259f]) by MI7PR03MB022160.eurprd03.prod.outlook.com
 ([fe80::1e8e:c69d:3e76:259f%7]) with mapi id 15.21.0709.009; Tue, 15 Dec 2026
 00:42:36 +0000
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=selector1 header.d=epam.com header.i="@epam.com" header.h="From:Date:Subject:Message-ID:Content-Type:MIME-Version:x-ms-exchange-senderadcheck"
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=mfUO1R//VvysLUSPkROgjP9Dqa61LXNHdLDjldEMqg/HJ7gpglgh0GaYfWnQg1Nf6hqBGShvL+GwjsUhIViAsd98eZIG9hdS0gs/cGov61D3uJdNRzMAFDgo4bk5QwOLbH76oIJRE871/jzONBg4G7bTOQ++yntY5JBdfC3WeDrl6eygHhTPWUi73xnnqiG3+WOCukv8ibBLGc+Hwg3lp967zUWm37qr9ziSymaBBktWP64tO+x3LROssqEPENtRx7RDHoTMioP9wpu4vxz8h4GMbkE1x5094KHfG1Qr1uVf/0mQR0fZV/h4xkHdzOM1FoumZvpDvS1tjCgYsSIaMw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=OWmYIJgCot09hQTdJcI99zyoTWel0h8qrs+wq2IsYUs=;
 b=sBTWpmQ5sXWMlJXDlMhVNAxOazmeqKmqF/JGRbcRqXZ2kbiC3azCst74LNcFuWy1qa5Xz0A85jc/wG9y0cGGviTjQYDfDqz4PNI81ygf2mEGGgRUsqo7AflZr9Vk8DvhfPbGUCTe2XuHQOcuHez2zrbQG0ZwOE/tnZJjTmo6MGH1nwiuxMUPmf8oeNdfB4fOq1cKKIrriChx2ykZx9ae2cnfZXV7057IG15vG8O5zsehelMFtGOkd4O2DkTTxi9w37rGzrO6dT90Wjn32ShXf57eOExs0aU0PdOjEVaaaZY4oRvoRd0e5M1qhhuxJPanv2+8YLVb52uP5IK3Qg6z0g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=epam.com; dmarc=pass action=none header.from=epam.com;
 dkim=pass header.d=epam.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=epam.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=OWmYIJgCot09hQTdJcI99zyoTWel0h8qrs+wq2IsYUs=;
 b=slj0WadICY7kFSXrWlpbcwESxOsQLQJjoaRzxl7rPab5w8yiJzsUyTtJG4iUI1bxR+T9n4hxUyMZaH3NYeozANtyLdyxnN18X/zwYGQQgprqj+q/Oa0DBqIFt4mOeTBernhzXria+0STwjWhVHMdH0o3NbyyNe49pgeLTdGSywfi7SQHLFP4cGMENr5Or0ngwZ5FbAdrozUdhgOBbrbF/77hFQUUytFRlyTRgmkOdBuM/zORNfb1fMKegzJH2rVxpnw4dGi1tkoSgslwv0Ic+Slcubcv0lX3FCtokR1rW4NsU0xXcTaQ0OqsEHwkon28gPVv+q+2sV/ca+qsTGxlQQ==
From: Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>
To: Mykola Kvach <Mykola_Kvach@epam.com>
CC: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>,
	Bertrand Marquis <bertrand.marquis@arm.com>, Rahul Singh
	<rahul.singh@arm.com>, Stefano Stabellini <sstabellini@kernel.org>, Julien
 Grall <julien@xen.org>, "michal.orzel | Guest" <michal.orzel@amd.com>,
	Oleksandr Tyshchenko <Oleksandr_Tyshchenko@epam.com>
Subject: Re: [PATCH v4] arm/smmuv3: clean stream tables for non-coherent
 hardware
Thread-Topic: [PATCH v4] arm/smmuv3: clean stream tables for non-coherent
 hardware
Thread-Index: AQHdhjgnlPZLv8Z73kKqpl/ir8bCebddTeqA
Date: Tue, 15 Dec 2026 00:42:36 +0000
Message-ID: <878q1re5ms.fsf@epam.com>
References: <20261207104523.100753-1-mykola_kvach@epam.com>
In-Reply-To: <20261207104523.100753-1-mykola_kvach@epam.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
user-agent: mu4e 1.14.4; emacs 31.1
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=epam.com;
x-ms-traffictypediagnostic: MI7PR03MB022160:EE_|BR0PR03MB934976:EE_
x-ms-publictraffictype: Email
client-request-id: 94cdc04d-aa74-41b4-ab9d-2bb49c7f4262
request-id: cdcc8f5e-cc26-4795-46e6-08df5a4450a4
x-ms-office365-filtering-correlation-id: cdcc8f5e-cc26-4795-46e6-08df5a4450a4
x-ld-processed: b41b72d0-4e9f-4c26-8a69-f949f367c91d,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|42112799006|1800799024|23010399003|366016|376014|18002099003|22082099003|6133799003|38070700021|56012099006|11063799006|10067099003|261028144727099003|261102123227099003|261102124527099003|261021121427099003|261021123027099003|261026140227099003|261009223027099003|261022105027099003|261022075727099003;
x-microsoft-antispam-message-info:
 YvNiNjejFgdg6m2Ze/echmiQalitUDifuzOz4DtcLuJ3t5JgnB0Z/wkRkwKAv66RdFPG9BUmNn6r2FLxK+QYgDT4YYkZYhctDPqyMhHPywrg7qXsoVHOZN7spmK2J/tVsP8l18efBt+YBWC0GHSEdllSq0FyMS8gZHluCn4rfI8KQsgDJdGixwel0AUAbsJ6Dk1Y4+bpTx0G/vSMALmS+72x8balxAODDc3X7w5qwZE7EuZpYUkZfnLmQyLJDHmIMr9M4nSjtzUNvA/2JTLCL/6JMdZ/O3viO/RtsG/MhyAH6NiSh46oXucyOOX4VzunRWBIqwb+a4Rk16iIXfJdOlwhfPakFX+yoC8rVmGSN5Stq1m/Y8pmuOuKjtDD6no/rR5ZFZvriBaIeHtKG9+3U2XrUC4/PvUr4r85PNWIgETzn7DquFrEj8ZelC2y7Pb7IbyLWfrcxUOYV/urgxVflCPgkh+spmjWfbfplID0/2u4sKUP6CoJUXq7nco8anwsdGQaGO+sSrbeA+0+veDs4Ifkozo76Pm23eQhzQnXSo4+CXGcGMlmeeZHHXQknjd2MEktTbCWT0wrfga7dYtL5QB5EQxqheHONwma5Ih0MEFrog7LuGXl0pnMaHx8vss73g42HnFiRbk9jVSWar9sl3qMLe/cPIjFFgyTDQwgckGva26jWPhcqn3SrDloUieHHuyjOFgUUep7FjDISeen1uc2g4PFef8WaWkk4kCWSGI=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(42112799006)(1800799024)(23010399003)(366016)(376014)(18002099003)(22082099003)(6133799003)(38070700021)(56012099006)(11063799006)(10067099003)(261028144727099003)(261102123227099003)(261102124527099003)(261021121427099003)(261021123027099003)(261026140227099003)(261009223027099003)(261022105027099003)(261022075727099003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?nbDQC482QcAEelw5Ia57gk4chwSMkcJ5s8B3fT6v98253yfT+9L1NGazlM?=
 =?iso-8859-1?Q?zHs1Txmfrk8qYRzuiKt/Ftlr0Ryx90hgDrzlGtE5wk7wGFrxqefB0PsXA/?=
 =?iso-8859-1?Q?V7sMKxvjpIIFOpx+rtb8YOeq+0UR0qxefvmmq2OkAxZ9czejvzZmrR0NN7?=
 =?iso-8859-1?Q?wUXCFMolqayI2totlepKylZK3uzxdYtkPHJQUEcrbV1bK9TPlapyfoMfXf?=
 =?iso-8859-1?Q?qMMQrQF8QX+VR+0fD94Hq5XdGdGTLaU1HLQOuR1LbVMSZoC9q+5jUP3ICJ?=
 =?iso-8859-1?Q?+p/tc/Uz7kXX1n0X8S9z/2XsiTpmqI7kG5wmTkvFz5w/dr6WroDp3TNPyF?=
 =?iso-8859-1?Q?FQ+StBy+fpF7+t30uct7MlSuqYQ/VEXoMYXYwgbQjuDp2nbpbKDy5Gwg7A?=
 =?iso-8859-1?Q?hOuahimr0iI4dD24f4G/kKd2guHLeM48vPy8EZ59Pau8kpsp/q0fHd1PF/?=
 =?iso-8859-1?Q?+Rvz4oO+TeBdLoGmnkSS7n05ly90GpVu7rMI7n+B0qsIDL00CXeJwAzbkW?=
 =?iso-8859-1?Q?mUKFNQBujzlYUKTnA3kYuGQtuT5ilzeqJsfDxNerY8AKVvXIefSjLTvBIZ?=
 =?iso-8859-1?Q?QTqeFA5v36wS+EhsNHUyf18RwCWICgDiaGVLhC8vx3trPES6eV1HtCWpIW?=
 =?iso-8859-1?Q?U9lE8p4FTZXdDpVA90ufi97EMhE67yihlvAS50h2UWq116OEDPAfnxO5KW?=
 =?iso-8859-1?Q?8PtGK6lKdKPNOTaiUXNZpZATRHDDxN+sEdHg//7cNGgpDEldqIVhTHAP80?=
 =?iso-8859-1?Q?VoWsDNyDjRNeDbBw9yl12E9nr4nRwR+uMJi8ySzH32EC3upke10e3uCL91?=
 =?iso-8859-1?Q?GTA9w/uRbjEDCkFjY0J6IBV8aSMGUuJakycLLZfM3Tg/qc3FMKpIHyLZ7/?=
 =?iso-8859-1?Q?K7O/NmknCJBrgxXCQPgmSuqFKoUzo/9dP/SXP+LWP4tmcCeAK9X0VoQScO?=
 =?iso-8859-1?Q?U9xq6Qxn9eQE4IaCz/YnSB/FKmTIwCRJ0+fWdrHYbhAJ+0z3MSxjlPHNcl?=
 =?iso-8859-1?Q?od9jjdn4SyVTMF/Tg370PSDIhcCagIhPEbZhO0mj3jY3e3m2azTZVMFCci?=
 =?iso-8859-1?Q?zADNHiPyTTDwFlGwQNlCm1rDQmP8amnPT3u9QjSp9U3QyJckYkdSLcW3W8?=
 =?iso-8859-1?Q?1N7koZ7NEP8AkUHDAFLf6yMcp2kCH9iPiQ7LUOph16FYBiH84WDmLVhONQ?=
 =?iso-8859-1?Q?Vk0wSrryXekdIRO/nkWrJBjcFL3Qqr4DTu5rxoymF1s3qNrFVxniBh49zH?=
 =?iso-8859-1?Q?udIKj+7qpaA5VSJb4Mgw444rIEvrVzSKSifI96MUynsSFw5nVjPfosB9jG?=
 =?iso-8859-1?Q?y6kTeFDWBiXrHTB6kpNtR/aLAkt5J1QyMQk/37iaQuCPcP2PKg6rHHctsq?=
 =?iso-8859-1?Q?Kbwoyi7hmfIFqJfL9igcQV68gVAXLqU+ZIJdKPdeHbqSnj2h6jEgA7nUtU?=
 =?iso-8859-1?Q?uoKfdM7TGVl3JBuOQPER0irqIvXGRlOXLhIe7x5zyM7e6NpPgJyd82aSID?=
 =?iso-8859-1?Q?dTBExMdhttOKowxYNio7JMzbzD5Nt6NuegODNocjkePyFoosadit5pYHyA?=
 =?iso-8859-1?Q?7+xHL/L0Xj39AemoZY9z6Y+GX4pEgMIKGgizXAwPxQEfETu7Cepl/zT28W?=
 =?iso-8859-1?Q?xxELbCvCQLm9ukTWsJVYw/66eOlC9d0oVKc6aTbIEqRWwZNldsozvEG91I?=
 =?iso-8859-1?Q?HzyoPCBPJ1p1MbCXJFwSkLyB2ktwHBDtx71mtHLjVHGXWAYhCz0gcVYy04?=
 =?iso-8859-1?Q?L2BXwWXI1TQAglWnPYjZGbEt+Wr7A/z6uYtajIkQNnJw5KR7F9BpMLgxyi?=
 =?iso-8859-1?Q?Fy/n+R+Njeo8CNnVDvr6IJtBGzHWOMg=3D?=
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: epam.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: MI7PR03MB022160.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: cdcc8f5e-cc26-4795-46e6-08df5a4450a4
X-MS-Exchange-CrossTenant-originalarrivaltime: 15 Dec 2026 00:42:36.6824
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: b41b72d0-4e9f-4c26-8a69-f949f367c91d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: kZiZonNxdieDloZQuVKSTBpih0wNLSAFb31V4K0K1OFL8jVpugZnYSH/IIUhe5cK54VYRgFvZjLyFrmI11obk3Dxk7FeUd81dRVT9jByDc8=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BR0PR03MB934976
X-purgate-ID: tlsNG-d25034/1797295358-770D9A5B-DB9356C4/0/0
X-purgate-type: clean
X-purgate-size: 5957
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Mykola,

Looks like I missed v4 and reviewed v3...

Mykola Kvach <Mykola_Kvach@epam.com> writes:

> Xen's dmam_alloc_coherent() returns cacheable memory. A non-coherent
> SMMU cannot see writes that remain in the CPU cache.
>
> On Orange Pi 5 (RK3588S), NVMe initialization failed with C_BAD_STREAMID
> for SID 0x4100 while the CPU saw a populated L1 descriptor.
>
> Clean new stream tables before use. Clean updated STE or L1 descriptor
> data in arm_smmu_sync_ste_for_sid() before issuing CFGI_STE and CMD_SYNC.
> Keep both sync points around the dst[0] update.
>
> Clean the L2 table before writing its L1 pointer, then clean the pointer.
> Skip these cache operations on coherent SMMUs.
>
> See Arm IHI 0070G.b, sections 3.15 and 3.21.3.1.
>
> Fixes: 452ddbe3592b ("xen/arm: smmuv3: Add support for SMMUv3 driver")
> Assisted-by: Codex:GPT-6.1
> Signed-off-by: Mykola Kvach <mykola_kvach@epam.com>
> Reviewed-by: Oleksandr Tyshchenko <oleksandr_tyshchenko@epam.com>

Reviewed-by: Volodymyr Babchuk <volodymyr_babchuk@epam.com>

> ---
> Changes in v4:
> - Rebase onto fce6e50027 ("arm/smmuv3: invalidate L1 descriptors after
>   publishing L2 tables") and pass the L1 descriptor range through
>   arm_smmu_sync_ste_for_sid(). No functional change.
>
> Changes in v3:
> - Reuse l1size in arm_smmu_init_strtab_2lvl() to clean the L1 table
>   after arm_smmu_init_l1_strtab() succeeds.
>
> Changes in v2:
> - Rename arm_smmu_clean_strtab() to arm_smmu_clean_dcache().
> - Pass the STE pointer and clean size to arm_smmu_sync_ste_for_sid().
>   Clean the given range there before CFGI_STE and CMD_SYNC. Keep the
>   original clean ranges, both sync points around dst[0], and the
>   explicit cleaning during table initialisation.
> ---
>  xen/drivers/passthrough/arm/smmu-v3.c | 32 ++++++++++++++++++++++-----
>  1 file changed, 26 insertions(+), 6 deletions(-)
>
> diff --git a/xen/drivers/passthrough/arm/smmu-v3.c b/xen/drivers/passthro=
ugh/arm/smmu-v3.c
> index 996f78f83e..492ec1bad1 100644
> --- a/xen/drivers/passthrough/arm/smmu-v3.c
> +++ b/xen/drivers/passthrough/arm/smmu-v3.c
> @@ -637,6 +637,14 @@ static int arm_smmu_cmdq_issue_sync(struct arm_smmu_=
device *smmu)
>  }
> =20
>  /* Stream table manipulation functions */
> +static void arm_smmu_clean_dcache(struct arm_smmu_device *smmu,
> +				  const void *ptr, size_t size)
> +{
> +	/* Xen's dmam_alloc_coherent() returns cacheable memory. */
> +	if (!(smmu->features & ARM_SMMU_FEAT_COHERENCY))
> +		(void)clean_dcache_va_range(ptr, size);
> +}
> +
>  static void
>  arm_smmu_write_strtab_l1_desc(__le64 *dst, struct arm_smmu_strtab_l1_des=
c *desc)
>  {
> @@ -650,7 +658,7 @@ arm_smmu_write_strtab_l1_desc(__le64 *dst, struct arm=
_smmu_strtab_l1_desc *desc)
>  }
> =20
>  static void arm_smmu_sync_ste_for_sid(struct arm_smmu_device *smmu, u32 =
sid,
> -				      bool leaf)
> +				      bool leaf, const void *dst, size_t size)
>  {
>  	struct arm_smmu_cmdq_ent cmd =3D {
>  		.opcode	=3D CMDQ_OP_CFGI_STE,
> @@ -660,6 +668,7 @@ static void arm_smmu_sync_ste_for_sid(struct arm_smmu=
_device *smmu, u32 sid,
>  		},
>  	};
> =20
> +	arm_smmu_clean_dcache(smmu, dst, size);
>  	arm_smmu_cmdq_issue_cmd(smmu, &cmd);
>  	arm_smmu_cmdq_issue_sync(smmu);
>  }
> @@ -737,7 +746,8 @@ static void arm_smmu_write_strtab_ent(struct arm_smmu=
_master *master, u32 sid,
>  		 * the STE regardless of whether the old value was live.
>  		 */
>  		if (smmu)
> -			arm_smmu_sync_ste_for_sid(smmu, sid, true);
> +			arm_smmu_sync_ste_for_sid(smmu, sid, true, dst,
> +						  STRTAB_STE_DWORDS << 3);
>  		return;
>  	}
> =20
> @@ -763,9 +773,10 @@ static void arm_smmu_write_strtab_ent(struct arm_smm=
u_master *master, u32 sid,
>  		dst[1] |=3D cpu_to_le64(FIELD_PREP(STRTAB_STE_1_EATS,
>  						 STRTAB_STE_1_EATS_TRANS));
> =20
> -	arm_smmu_sync_ste_for_sid(smmu, sid, true);
> +	arm_smmu_sync_ste_for_sid(smmu, sid, true, dst,
> +				  STRTAB_STE_DWORDS << 3);
>  	write_atomic(&dst[0], cpu_to_le64(val));
> -	arm_smmu_sync_ste_for_sid(smmu, sid, true);
> +	arm_smmu_sync_ste_for_sid(smmu, sid, true, dst, sizeof(*dst));
> =20
>  	/* It's likely that we'll want to use the new STE soon */
>  	if (!(smmu->options & ARM_SMMU_OPT_SKIP_PREFETCH))
> @@ -806,9 +817,12 @@ static int arm_smmu_init_l2_strtab(struct arm_smmu_d=
evice *smmu, u32 sid)
>  	}
> =20
>  	arm_smmu_init_bypass_stes(desc->l2ptr, 1 << STRTAB_SPLIT);
> +	/* Clean the L2 table before writing the L1 pointer. */
> +	arm_smmu_clean_dcache(smmu, desc->l2ptr, size);
>  	arm_smmu_write_strtab_l1_desc(strtab, desc);
>  	/* IHI 0070 D.a, section 5.1: L1STD changes need non-leaf CFGI_STE. */
> -	arm_smmu_sync_ste_for_sid(smmu, sid, false);
> +	arm_smmu_sync_ste_for_sid(smmu, sid, false, strtab,
> +				  STRTAB_L1_DESC_DWORDS << 3);
>  	return 0;
>  }
> =20
> @@ -1768,6 +1782,7 @@ static int arm_smmu_init_strtab_2lvl(struct arm_smm=
u_device *smmu)
>  	void *strtab;
>  	u64 reg;
>  	u32 size, l1size;
> +	int ret;
>  	struct arm_smmu_strtab_cfg *cfg =3D &smmu->strtab_cfg;
> =20
>  	/* Calculate the L1 size, capped to the SIDSIZE. */
> @@ -1798,7 +1813,11 @@ static int arm_smmu_init_strtab_2lvl(struct arm_sm=
mu_device *smmu)
>  	reg |=3D FIELD_PREP(STRTAB_BASE_CFG_SPLIT, STRTAB_SPLIT);
>  	cfg->strtab_base_cfg =3D reg;
> =20
> -	return arm_smmu_init_l1_strtab(smmu);
> +	ret =3D arm_smmu_init_l1_strtab(smmu);
> +	if (!ret)
> +		arm_smmu_clean_dcache(smmu, strtab, l1size);
> +
> +	return ret;
>  }
> =20
>  static int arm_smmu_init_strtab_linear(struct arm_smmu_device *smmu)
> @@ -1826,6 +1845,7 @@ static int arm_smmu_init_strtab_linear(struct arm_s=
mmu_device *smmu)
>  	cfg->strtab_base_cfg =3D reg;
> =20
>  	arm_smmu_init_bypass_stes(strtab, cfg->num_l1_ents);
> +	arm_smmu_clean_dcache(smmu, strtab, size);
>  	return 0;
>  }

--=20
WBR, Volodymyr=


Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B7D0606A31F
	for <xen-devel@archiver.kernel.org>; Tue, 15 Dec 2026 09:04:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=ZvUmZJa7
Received: from list by lists.xenproject.org with outflank-mailman.1531573.1714052 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdOSi-0000Pz-8y; Tue, 15 Dec 2026 09:04:44 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1531573.1714052; Tue, 15 Dec 2026 09:04:44 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdOSi-0000Ps-6K; Tue, 15 Dec 2026 09:04:44 +0000
Received: by outflank-mailman (input) for mailman id 1531573;
 Tue, 15 Dec 2026 09:04:43 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <peng.fan@oss.nxp.com>) id 1xdOSg-0000Pm-Sz
 for xen-devel@lists.xenproject.org; Tue, 15 Dec 2026 09:04:43 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xdOSf-00EMDu-TQ
 for xen-devel@lists.xenproject.org; Tue, 15 Dec 2026 10:04:41 +0100
Received: from [10.42.69.3] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <peng.fan@oss.nxp.com>)
 id 6b2102a5-8faa-0a2a0a5109dd-0a2a4503cbee-36
 for <xen-devel@lists.xenproject.org>; Tue, 15 Dec 2026 10:04:41 +0100
Received: from [52.101.70.18]
 (helo=AS8PR04CU009.outbound.protection.outlook.com)
 by tlsNG-33051d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <peng.fan@oss.nxp.com>)
 id 6b2102a9-fae8-0a2a45030019-346546127d40-3
 for <xen-devel@lists.xenproject.org>; Tue, 15 Dec 2026 10:04:41 +0100
Received: from AM8PR04MB7874.eurprd04.prod.outlook.com (2603:10a6:20b:24d::9)
 by AS8PR04MB7975.eurprd04.prod.outlook.com with HTTP via P2P;
 Tue, 15 Dec 2026 09:04:37 +0000
Received: from AM8PR04MB7874.eurprd04.prod.outlook.com
 ([fe80::ac38:1699:6f18:c5d9]) by AM8PR04MB7874.eurprd04.prod.outlook.com
 ([fe80::ac38:1699:6f18:c5d9%5]) with mapi id 15.21.0709.015; Tue, 15 Dec 2026
 09:04:37 +0000
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=selector1-NXP1-onmicrosoft-com header.d=NXP1.onmicrosoft.com header.i="@NXP1.onmicrosoft.com" header.h="From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck"
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=aU1Ox6jSbmoZxDdgdFYS9Ad7tEm1LUvtmTXU7p7Rc76YevR6jjk+q73cjj036goUwMlJHXU9AdT+IXlzptahR/taX3yvGhZZccjfu1o3gVighAnoW06iDrLNaetk7Jgg9txxOJidm0GSWdfzFDz3UJr7iyCTt1bXZFF14CprSlVgdLJANi8B3MeL4SGBRZaMOgpxdTI3Wa3d0Av/6yL+o6v11wFzGitNLyqgcAU4dshXNykv/karolrmi0DmwcWN5mJp/VdzIhUv9AtjSnt/fE8vVLsW0PKckg8LWweQmmd6L1JvfzeRTgpCouYk0q5qctYi/Zy72cZZB0XBcCsgtg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Ejd87DxfFgvKa9usvUGUh8X1Ka1VpOeSCnYnLp64X/Q=;
 b=ffzEqUEgpeQ2yBR8tiI1bysWicsmWg/Gdl/NMRKRTb4bkli33MTGbYpm+d/GZayLdl8QkyMTu7LdGW1YjlbboCCWvZOf4n58gUBUqfbKhWGjvn++kcrka7zddmxUhaAKKD+SJIYVa+n8bU9QjwOlGv9l9QkK1D/IonioJZGyyAszKQ6VfLDRLQw4mpfoVCT6hHrqzfCTkIip6QdlqcOq0ymyAVvjTVHQWkxM3EhQ5MKrcWo6eE6wgRwF9ij7X6whiV/OAJqBNTMqnh+3U5QWpZSGj3R86Q157jPKT9FiNlXv98z7ikN9hMu1Gl21mYO/zvj8aSZxS5tRObH+lu+ILg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Ejd87DxfFgvKa9usvUGUh8X1Ka1VpOeSCnYnLp64X/Q=;
 b=ZvUmZJa7S8YkBSBiGXb7NCPoqBa26kQCUUZW2/q01lpqhS4qBizKVmwrY9/cgjN0LlyV7vD/uMHbCDf5CwkJikXN8H7r5puMKETr3vCQw9fK8klatfJ8z3zwWzqVfsaXuU6fMpKT9xKHqeJk75Hbp4zuIwMird+esNNdsWPwnaSeYO47dYk3olzm/tp/HvZh9fyMxo3rAHZaOnYSODOiYjIOWsah90VQlB1xiEgC+4X4WqN+/ThbXuMxM6beUOujxyEzj4YcgOqHYRnev97uHMuIvbcPgUdAWAl2/omxczIaInruWuE09SDEQKd/1P7Q8icYP1y9QfV3dY4h3W9UzA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Date: Tue, 15 Dec 2026 17:00:55 +0800
From: Peng Fan <peng.fan@oss.nxp.com>
To: Edwin Thankachan <Edwin.Thankachan@electrifex.com>
Cc: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>,
	Stefano Stabellini <sstabellini@kernel.org>,
	Julien Grall <julien@xen.org>,
	Bertrand Marquis <bertrand.marquis@arm.com>,
	Michal Orzel <michal.orzel@amd.com>,
	Volodymyr Babchuk <volodymyr_babchuk@epam.com>,
	John Ernberg <john.ernberg@actia.se>, Peng Fan <peng.fan@nxp.com>
Subject: Re: drivers/char: imx-lpuart: add i.MX95 compatible
Message-ID: <ayEBx6ag-f7-3jPF@nxa18884-linux-1.ap.freescale.net>
References: <PN7PR01MB79105120034FE2DBFC070BC3F8EC5F2@PN7PR01MB791051.INDPRD01.PROD.OUTLOOK.COM>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <PN7PR01MB79105120034FE2DBFC070BC3F8EC5F2@PN7PR01MB791051.INDPRD01.PROD.OUTLOOK.COM>
X-ClientProxiedBy: SI2P153CA0001.APCP153.PROD.OUTLOOK.COM (2603:1096:4:140::7)
 To AM8PR04MB7874.eurprd04.prod.outlook.com (2603:10a6:20b:24d::9)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM8PR04MB7874:EE_|AS8PR04MB7975:EE_
X-MS-PublicTrafficType: Email
client-request-id: 39421f4b-f9cf-4d73-9a0c-82e796e005c5
request-id: 98177a79-b25d-4fb9-5009-08df5a8a71f8
X-MS-Office365-Filtering-Correlation-Id: 98177a79-b25d-4fb9-5009-08df5a8a71f8
X-LD-Processed: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
 BCL:0;ARA:13230040|23010399003|366016|376014|19092799006|1800799024|56012099006|11063799006|261009223027099003|22082099003|18002099003|261102123227099003|261026121527099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info:
 TmMuKNW2/rfvbxRM+N0tAdZysTkwIVzF0xifh97GPZ/ykV9xDpKPAWfL/bnoE4gZTw0jHjxDXXV/brexQx7kBIOmjCJCkE9RdUkvPREF5kojV+muLIim7p9gRzsJL3Sn1E9Rty5pyKJDm0Fe2MLDB7K/9NrzAnbmz1iylk++kmQJmWiLywAhf8xH8f2qg+STb07y6ppZxvRSgif0OoOT8b58RpOMQrClqcwl5cW5DtONRW2ipny1fxmsK8ixljVKBUwCwlHPsc923wt2ORvKTe2XS3sRrCA8LuupXqjJ6cOKAQ0ObBJmNmeQOwx96EcpnhFSOju1/jL69XZqAGvLj5weUP2c+85/h6pxqXTntlzNPRT6Q9HSHm2QHOzyTJVJlCs1wl/Vu785Vjx3elr225D8rDmdPqUA1TLgomqVbiOYvwkMOYhZXDUZyWXYw36+kbcmOSqpP/i1MJCwg9oSDbzOo4afMMJQelTVCaAH4o7BlCEK1DxB8nBIDstQ1kZHov28iAEWJOe8zxZz/Han1yZR4IzHpDU/Nim2T4Kf4MVkQYVqtJKEkSTzOErZvfvMaqow7u/jYsoA2JjPgrNfHcVmkGdmpNQgffWoOH3ej0ABfMUBGqn99Gnx61UqvEVV7FIGERquUWW4FF6EQIrOxXtptdA1m2pa6lwzyGE+8jM=
X-Forefront-Antispam-Report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(19092799006)(1800799024)(56012099006)(11063799006)(261009223027099003)(22082099003)(18002099003)(261102123227099003)(261026121527099003)(261021121427099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
 =?us-ascii?Q?5JtA6geJlixxjSjSQJutS+suWnz/4619UWoeyKsmvmjKn0Nj9OHw22wZCl/s?=
 =?us-ascii?Q?C6j7kWzuvrEYgM6oMQD8BbMl/t+hKl7Ggt4Mp5KKoXkUXqSVyb5ulvrbUh5Y?=
 =?us-ascii?Q?Yoq0EYxPOsfxcw9HA1atujPe72864a4N/7DceKlIITa/834mhR5c+YOfcoII?=
 =?us-ascii?Q?PZHkMq/n5ANv9DmOMwjI07kM87jCTUTt8EYN46edkf0g+kzPYh8RTZQArQG4?=
 =?us-ascii?Q?A80dZfFBxYPysbGn7OqKZNN3pWs4nrQXked0fWvS7bRK5y1PZflq1Acdr2NC?=
 =?us-ascii?Q?ByC2K9s8QeAGKYWDhUVz6d5xRMldZoBh/WGxlG42LzCcOhDk6cgrnisbc2RO?=
 =?us-ascii?Q?gAXHiC22sD4+ZBvVtTh0yyKFKTZAyA/hwqduPHsehr/5SyEF7GEn2Iv31DBU?=
 =?us-ascii?Q?C+ykKuK04DMlpE50/7SyZSDU8RCIYfpR23dYGqnjgik6UGgmztU32vd8s1rz?=
 =?us-ascii?Q?/t3r9qpzLbvU23DsNVZq/5YtAdfzcftsk3OKqpOp7CpyGGGdFCGUfYFv9voJ?=
 =?us-ascii?Q?m6lAS2/eFZ0JUPfx678vMdKoPGOvEPbDWDyRiXyIzPywF4wdr068MD46IGkw?=
 =?us-ascii?Q?MXNQMi9zWZFKEPhsohwiiNHfxh/VaYZGlNikG4lVy++6u9Ymp6LnK8w2Kjw/?=
 =?us-ascii?Q?BHjYe5hZRc+EhiD7G/WmAbuJcviW+7UwupWSYQaHP/BPwsW3snoHThVKIxLZ?=
 =?us-ascii?Q?k5ZH05Mw/SsUNqJgj2PVtTQDP+eyoq2zM3ftybB9nm0zVMdD6GdPKMM5WFXX?=
 =?us-ascii?Q?XRo/kGlle8VVlyTqAsu/dHI+jFHu2+0BiMFzYCv9CWBzcm+0GF9SdOCe9Yq9?=
 =?us-ascii?Q?o2GOCXhBYn8Kx349WlXDGS3KRJb9YTFBp0ktAqbGJQrunaBpkdlrKR+u1e4u?=
 =?us-ascii?Q?z/x9XI14GXmG/SRDFLYod5qSUy+HQbpomLKIx6M773tUYXWRpJA9HtUCQzDn?=
 =?us-ascii?Q?omhcfTTuTJnOS9taOkxsdPJ7CvuBGC8SXfzfrE7ao+lHaRIO0yaUgCvzXccr?=
 =?us-ascii?Q?T5PQBaxf+ZgVIhrV9yAgn4DIeZ9PocFoQvg7jOBF1qTxJHgvpcthAaswjTA2?=
 =?us-ascii?Q?I2OHWVG3HSlVtnQb6al/veIzP4l+O6g0MwHQZSasXyoACZZ+UvjOsTT3c3nO?=
 =?us-ascii?Q?3r45M0DaH0HOE20ShZqKMUdekglRYfXySvHqcngowV45on0H6nZdyZnPEI85?=
 =?us-ascii?Q?fgvPIr6vlXxI2U2o9Rcd4gtrrbfHr77UDgk+y0dihPGSkz4qRZ4NJJQZF5vB?=
 =?us-ascii?Q?JSS3GLB7bvapjRYukIvD7L0mjRgSP2MlDcmBoif8K2IBjCRvDXgjNEy5nTMs?=
 =?us-ascii?Q?KM92Tp0xr+JnLKbZhD/g0WQDg3uKEPxU/QvLpXTUdikV+Xkm37TtnBtxHHJM?=
 =?us-ascii?Q?VgUKJ5plIyeW1y6nsGzcFlN7Y/wQidWGx9ocn+SN2yp4gASJXQnBa/YVgWbq?=
 =?us-ascii?Q?ikL08Yw8UOZ1/j+QSxnedribGmBm8qgzXJ0zorrROLvKW5UpS5dOoQWI/RQU?=
 =?us-ascii?Q?YPm+TW7MKtwy3G2C7UDPmH43LowSS2/2y54R5IPnXIVTvPuP5swHIioa1wcl?=
 =?us-ascii?Q?EHXvyyP5wTv5zInktoJH4rT1oqeeQ8+V6EyzYtybvaA1QQBcudMC+LDYQUTk?=
 =?us-ascii?Q?8OwxdmV+qdueSsi+qeSwEVpYAuAULVMP4Kd+yXumTM4qHRMShxgAwVyaZgci?=
 =?us-ascii?Q?7Pocj1+UH5qQ6UUKzIFaN/KCK590HIi9QdpZ84Fr/B5A5ZxdDI9h0yqzU1sR?=
 =?us-ascii?Q?Vv8b3kquGyAqbYLCfy2f9jTi/k4MZ9PTLU5VwimuVuGVVXrLAJ4T?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 98177a79-b25d-4fb9-5009-08df5a8a71f8
X-MS-Exchange-CrossTenant-AuthSource: AM8PR04MB7874.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 09:04:37.5817
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: yhHsyY1ByilSJgbSgFw7pIWw7PA+4AlT6k8tHUwUiTZke1MICIXg6jQ312Hrz38EXEa8KUJ1RVomcnoF6BH+hUYfiCtIHBxFre4Gxz/GhqYnGTS7EGJTeMBEYeLrD+vD
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS8PR04MB7975
X-purgate-ID: tlsNG-33051d/1797325481-6FEC24E9-A7245B61/0/0
X-purgate-type: clean
X-purgate-size: 1590
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 15, 2026 at 08:50:08AM +0000, Edwin Thankachan wrote:
>The LPUART on i.MX95 uses the same registers as the one on i.MX8QXP
>for everything this driver does. Add the compatible used in the Linux
>device tree, "fsl,imx95-lpuart", so that the driver can be used on
>i.MX95.
>
>Signed-off-by: Edwin Thankachan <edwin.thankachan@electrifex.com>
>---
>Tested on an i.MX95 board with a Xen 4.21-based tree that carries the
>same line (as does NXP's tree): Xen, dom0 and the guests boot with the
>console on the LPUART. Build-tested on staging for arm64.
>
>Linux binds these nodes through "fsl,imx8ulp-lpuart". I added the
>i.MX95 compatible because i.MX95 is the only SoC I could test. If
>preferred, I can match "fsl,imx8ulp-lpuart" instead, which would also
>cover i.MX8ULP, i.MX93 and i.MX94.
>
> xen/drivers/char/imx-lpuart.c | 1 +
> 1 file changed, 1 insertion(+)
>
>diff --git a/xen/drivers/char/imx-lpuart.c b/xen/drivers/char/imx-lpuart.c
>index 469d791894bd..3a141fa27e4d 100644
>--- a/xen/drivers/char/imx-lpuart.c
>+++ b/xen/drivers/char/imx-lpuart.c
>@@ -239,6 +239,7 @@
> static const struct dt_device_match imx_lpuart_dt_compat[] __initconst =
> {
>     DT_MATCH_COMPATIBLE("fsl,imx8qxp-lpuart"),
>+    DT_MATCH_COMPATIBLE("fsl,imx95-lpuart"),

In theory, there is no blocker to run Xen on i.MX93/94, but anyway
NXP's xen release only supports i.MX95 and i.MX952 for now, so it is fine.

Reviewed-by: Peng Fan <peng.fan@nxp.com>

>     { /* sentinel */ },
> };
> 
>
>base-commit: e1b61f9f54f747f54d9e22de7eb3b0dad59ed1c0
>
>
>


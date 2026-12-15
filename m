Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A285606A31F
	for <xen-devel@archiver.kernel.org>; Tue, 15 Dec 2026 09:34:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=TLB9V7Zn
Received: from list by lists.xenproject.org with outflank-mailman.1531600.1714090 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdOuy-0005mw-Qc; Tue, 15 Dec 2026 09:33:56 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1531600.1714090; Tue, 15 Dec 2026 09:33:56 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdOuy-0005mp-Ns; Tue, 15 Dec 2026 09:33:56 +0000
Received: by outflank-mailman (input) for mailman id 1531600;
 Tue, 15 Dec 2026 09:33:55 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <peng.fan@oss.nxp.com>) id 1xdOux-0005mj-LC
 for xen-devel@lists.xenproject.org; Tue, 15 Dec 2026 09:33:55 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xdOuw-00EU3N-Uz
 for xen-devel@lists.xenproject.org; Tue, 15 Dec 2026 10:33:54 +0100
Received: from [10.42.69.10] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <peng.fan@oss.nxp.com>)
 id 6b21097b-e002-0a2a0a5209dd-0a2a450ae942-38
 for <xen-devel@lists.xenproject.org>; Tue, 15 Dec 2026 10:33:54 +0100
Received: from [52.101.72.47]
 (helo=AM0PR02CU008.outbound.protection.outlook.com)
 by tlsNG-4011c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <peng.fan@oss.nxp.com>)
 id 6b210982-f2d2-0a2a450a0019-3465482ff410-3
 for <xen-devel@lists.xenproject.org>; Tue, 15 Dec 2026 10:33:54 +0100
Received: from AM8PR04MB7874.eurprd04.prod.outlook.com (2603:10a6:20b:24d::9)
 by AM6PPF75641DA54.eurprd04.prod.outlook.com with HTTP via P2P;
 Tue, 15 Dec 2026 09:33:52 +0000
Received: from AM8PR04MB7874.eurprd04.prod.outlook.com
 ([fe80::ac38:1699:6f18:c5d9]) by AM8PR04MB7874.eurprd04.prod.outlook.com
 ([fe80::ac38:1699:6f18:c5d9%5]) with mapi id 15.21.0709.015; Tue, 15 Dec 2026
 09:33:52 +0000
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
 b=YZOq/VxSR3H854O/3aSQMySNdNkL7Z5kY2rtM3Luxzcb5M0cWfGNHBV0nuA7uBHWvRAXfJxMQA1Dn8JgLHVzelKPt8Wxy5nvWhv73EuqP7XfePiVFo3419lyH4fM6QTTLthM9g8Vxs6/aP1513Slt5BN0H/np9ALM/VR0NdXEBFloSNljIxvHoBH+XcaO7U+/42a+5D0B8OqgiWA3vY26jvXXaJFotugdO/l5xb9AwF0D/4YyZSzZpqICKbHEpRjbK3hLwoTfp9s5Ct3jYONPGjeakgZzO39CPZN3Xn2VOT9NSq2DVnnttDykprZN7DeGO/FG8l3cb4lBnnx6Qf9/g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=UexPVoYbZgtT6U+5JOcGaiEdktjUudQ+W66nC6tpsQ8=;
 b=QsiZlhoBKTQx1FNsZzwTUFUH8oC3djRe1877IERvB21KqNqPw4hUK+rysnyIf5N8ChFf5k8u1cKrd0cYXc7PqabmSZxa793rE0MDDV8Rj2gh9iFAtc0JOvNO/uukbCGhqlEOdTJ4m2paVdV/VW+aiAh48Thq0owOmYuB9ehxRO5sFMPFoktZ4pCfk+tIxTr+Me6xoi9LqjOvTzRFOZWSXv0xwCmxT1dPiMOMGqZzKu2Jt7+rCNPN4F0nd0INDWZ32qkvCKgGVK2UBHycZk/9B0gRThCYDZMEjnfB8jTp4MG7bM0FTZdAiXSKwILMo9JTga9d16oK+ip1wYEnWaLGrQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=UexPVoYbZgtT6U+5JOcGaiEdktjUudQ+W66nC6tpsQ8=;
 b=TLB9V7ZnLAjG+zzJoH5a1rsAMJb3kFuTfaQTjbCf1OgaBi9IFktXMEq2+l/AT32ZcGa98iu+f0IQ8xTS8U452K5mdspaoZWQYvWcxXd9UIZRVoF6MzxMSPZmpBgrwiWgtKIStGWRO5SE5Nf9vxIw5OTzmbo1GsTpvhn3la2Ecbj68F6lVy77WfYZNJvGXNloL/Aa1dLeUtuvHcwCpqSPnR6xEM+gNjpqwCpH4QZGUbFsdzsrQ7fMDnslRjVMh4/Te+fBzmHYA8FsaKrsoYIRVEJyhS5l+/y2c52m48rTkj8DHEe+W1zQDTSF0fjrMwCp0RFeq4GpC3+D2ofDs/CsGA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Date: Tue, 15 Dec 2026 17:30:10 +0800
From: Peng Fan <peng.fan@oss.nxp.com>
To: Edwin Thankachan <Edwin.Thankachan@electrifex.com>
Cc: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>,
	Stefano Stabellini <sstabellini@kernel.org>,
	Julien Grall <julien@xen.org>,
	Bertrand Marquis <bertrand.marquis@arm.com>,
	Michal Orzel <michal.orzel@amd.com>,
	Volodymyr Babchuk <volodymyr_babchuk@epam.com>,
	John Ernberg <john.ernberg@actia.se>, Peng Fan <peng.fan@nxp.com>
Subject: Re: [PATCH v2] drivers/char: imx-lpuart: add i.MX8ULP compatible
Message-ID: <ayEIos_oRURjEXXQ@nxa18884-linux-1.ap.freescale.net>
References: <PN7PR01MB7910513B520F521E8315331EE5EC5F2@PN7PR01MB791051.INDPRD01.PROD.OUTLOOK.COM>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <PN7PR01MB7910513B520F521E8315331EE5EC5F2@PN7PR01MB791051.INDPRD01.PROD.OUTLOOK.COM>
X-ClientProxiedBy: SI1PR02CA0048.apcprd02.prod.outlook.com
 (2603:1096:4:1f5::11) To AM8PR04MB7874.eurprd04.prod.outlook.com
 (2603:10a6:20b:24d::9)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM8PR04MB7874:EE_|AM6PPF75641DA54:EE_
X-MS-PublicTrafficType: Email
client-request-id: d3c77983-fd40-4853-9713-c448d25eb1a6
request-id: 334017d5-2e90-418f-a91a-08df5a8e8820
X-MS-Office365-Filtering-Correlation-Id: 334017d5-2e90-418f-a91a-08df5a8e8820
X-LD-Processed: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
 BCL:0;ARA:13230040|376014|19092799006|1800799024|23010399003|366016|56012099006|11063799006|22082099003|18002099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info:
 y7fCXA+6OdDULX7ApTp+CDMSoU3l4S3rcVartso6MxelRT3ESDVSG1I+GZAQ8/mCV2lcrFYAhfVWfVG0u7ZBI17S0jUkTSbDx1DUdCQdPW1ZgNFpO0KOVA30sAQjq/EJqCxKyW8VGSeQx2tdCEmdpwjfL+8BhlCZArDhEptcsGLmBC1+qif8Tuzf2LwNGemqGKxi2uYzVcpPufFKQUyIwJn+vwmE92/jXw3N6J6t684/HSlo7RrYHjv64Nyemmf6zLnRt+5Lc4h0svQXOUw9wc9ASe6SUSJ+XPxxyj2uE+xz4Cz1kd1bnVMtM3g0N29r0yXDXLH/+gYm6qsCzc0GswvWjmDs3EL7NGaGsuRskm7wjw4NowMOvhuHNhcPSi1MoPavPwVxl13xxtjXLJcSAt/Ja8AKeV9KZQ+h8rLgQl8jWfliwy/xT/odFxfIaBxu5orCyKWUPOOGUsXiEMAwPConNx3EpJx9/1MZRlVoS6X/8BjSoQtUDJ1nF/bvkUO0rmm90bBPCi2ULaE2o4JCilu1yOeDR/5VYKqTEeEs/DkF6fmBV2gD/b9sBra8dqa16InqrgP3AtfeLHFM6nRGT+3489swlkvXyS1St+pLbS1YoOfY2r1NaRhkbbEJ/0QcvbuQEdssuPNtvdX2EG91Hf4nNlrkg3aJwoLgbV2mal4=
X-Forefront-Antispam-Report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(19092799006)(1800799024)(23010399003)(366016)(56012099006)(11063799006)(22082099003)(18002099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
 =?us-ascii?Q?Jmt4CCRITXn8ndS7ROh8Pt0x/Ww9+TWn0JaAUFjVRI0O6UpS8hbN9Prid9Gs?=
 =?us-ascii?Q?VNLVi93CgtjKi45Onl1aGVd/7lwffuXYRPopWy77VPY6hg3tS5n1zY/190tH?=
 =?us-ascii?Q?uCZc2onJqp+Kv3Na4tBxw4eQw4nYpzoLDbjJ6hLhAnlwDMakpva9FN9p1Rfi?=
 =?us-ascii?Q?ExFa4AKYrKICSaCuUffiMBC8izwmFsTz4ARppqlnVqR7k+UffryNAqvMqpSn?=
 =?us-ascii?Q?PEk5AQDc3qKvhSDQycLvSnWMH7UKxwM+B3eZ4cP1DFbPOwoho/JJAkJPOe+q?=
 =?us-ascii?Q?1JS0oydBrCM+oBkLXhLU0nECHEZ2V03i740qWm/P4rSZHfJfBicln7tui/qp?=
 =?us-ascii?Q?s3G6o/nBpwrLasSVA+gI0XwQo6xfIq38UQ6VAe4mJGj/fjAasj0hJ7HVpIFp?=
 =?us-ascii?Q?Qwsy7s1H07usXUjd8a/7fKNql6CKqTkxQVsvZiE5WAkk/GuRYc/f3J1oNZUk?=
 =?us-ascii?Q?Y1w8EsId5HJqPSLbZU7yW6dMvRQognWTjbgdCSY51Wd/RKP1imghOU9gAgD2?=
 =?us-ascii?Q?2e9zbChZgvx8bemqyv9nHGMNHSyyuJZ/J8hRqBuwGpyKm9iZOcSFXGyJj6xt?=
 =?us-ascii?Q?WlGBvzwI5sV432VjA5uiyZ+npE0RHMJ/2W2Zz3+S9DYbuR/ewNvIMgFCThKl?=
 =?us-ascii?Q?qnsCwCSkEmmBLfxFwJp8/P270zD/RJZE+mozMeUuOCtFQaqeYfHfYXUEyXvp?=
 =?us-ascii?Q?vjzcrNAY/cYpkfjjyqSTktlztk5hxHknnV7wUK33fEqefA/VhS4Bw5WtoxJb?=
 =?us-ascii?Q?ImmzHVc4MJMdRpUDarQdCEXNw93nsYEnZXtOM7zlAfPvdj6JauHQE3pSVs2A?=
 =?us-ascii?Q?EQHJl+Jb59viF5hUNS6bAmnXCxMUaZnddU9bdcpcswwSuusgF4PcTRShuuKu?=
 =?us-ascii?Q?S8FF29uMuN2E02eBzhxJounAhYMSPygCX2QKPgAuvZia2MHm4rc3ryr5Azss?=
 =?us-ascii?Q?pjSZU943XP/A4QRdtQuuUnBbFka2+SCSSftS0imXDR2k6ItDmfgNIOZK9LL/?=
 =?us-ascii?Q?uUcO+wsfG1mv0S5PcfT60S3WE7rz5bNTU4b5nzMrTpkgGcsU0Prc8MFhotHu?=
 =?us-ascii?Q?3OGkcbikHkcEVaWyX0rQLhZasLhWKUnqtIwt94yzIRfi5y2233xlSoVV95uH?=
 =?us-ascii?Q?i6Q7aAO8oH8nFEW2oFk8UDI5KiDajEx2Fg7B3XzkCZgqorP3mclOIaQEAvz3?=
 =?us-ascii?Q?yZaaNQT9v2wFiTR0Tu5ndP7FW66PNMpYwzuwjFk5Li0jZ9MsuBPKNBNhVpqi?=
 =?us-ascii?Q?UqYo7EsugHm4Zyi3ngnWhW6i5W7S9YQ6BMVqCeUKC8Qplp0GspGMFwolG3po?=
 =?us-ascii?Q?l5P35JsLVIsoeyVcTuOH7K2TSW5jESLZL1oD+ooNd8rY2H4Ii6kU2AseaLTr?=
 =?us-ascii?Q?PYI+I1fzMDQbtHACj+vdi1xP0sUld30bI07Yet/ZDABXYOcnvQpUEnRQiIVk?=
 =?us-ascii?Q?gytQINxWEG0haaMNQwNHmqevFULRxN2kR9DJE1sGTwK1HfQG/jAnxCzS+K3J?=
 =?us-ascii?Q?xe5yNY2YtRWQt9bQJkPQYMTHToTyZOVlLyjoaGEKrwO5yOJCzv/hPbImcq4H?=
 =?us-ascii?Q?jRjJ1tFg1oGpkOW3VneH/RC8vzD3YUL7cYh13rWjpHXAW2BKqhDWXlDnpzAB?=
 =?us-ascii?Q?F3WNeSF7RcYuEfR2tc2r6RC4LeL6GEH4Q47yFyp5dHeCejt28teW3BdfvNNg?=
 =?us-ascii?Q?xFyzWe+AtQ2tFEP8PgLR9AEqrrKntxW5pOu81T2FUEcJ35GHZrkpWA/0ZzeS?=
 =?us-ascii?Q?gGxiltjigJtu/DDxMusPxQjAWOW52JVyAlsllYQ2JO0iP8QAszaK?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 334017d5-2e90-418f-a91a-08df5a8e8820
X-MS-Exchange-CrossTenant-AuthSource: AM8PR04MB7874.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 09:33:52.6871
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: F0zmmZiAT51ePDpZRIT6VsGvSvYLoYVI6/WO3gmuxjf/8o2EoN55kP4OGsx51Cm4a2MTbOmb/GIo77NwXeXx0AAOEMRonp6xdcQtdOWBMODostRoz/q+jDJzzT61aSlH
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM6PPF75641DA54
X-purgate-ID: tlsNG-4011c0/1797327234-5ABD8CFC-A248AFD7/0/0
X-purgate-type: clean
X-purgate-size: 517
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 15, 2026 at 09:20:51AM +0000, Edwin Thankachan wrote:
>The LPUART on i.MX8ULP, i.MX93, i.MX94 and i.MX95 uses the same
>registers as the one on i.MX8QXP for everything this driver does. Add
>"fsl,imx8ulp-lpuart", the compatible that their device trees list and
>that Linux binds through, so that the driver can be used on these SoCs.
>
>Signed-off-by: Edwin Thankachan <edwin.thankachan@electrifex.com>
>Reviewed-by: Michal Orzel <michal.orzel@amd.com>

Reviewed-by: Peng Fan <peng.fan@nxp.com>


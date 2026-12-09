Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA1D0606A31D
	for <xen-devel@archiver.kernel.org>; Wed,  9 Dec 2026 01:52:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=w9FpN5J8
Received: from list by lists.xenproject.org with outflank-mailman.1518810.1707436 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xb6qn-0002gw-84; Wed, 09 Dec 2026 01:52:09 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1518810.1707436; Wed, 09 Dec 2026 01:52:09 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xb6qn-0002gl-1d; Wed, 09 Dec 2026 01:52:09 +0000
Received: by outflank-mailman (input) for mailman id 1518810;
 Wed, 09 Dec 2026 01:52:08 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <peng.fan@oss.nxp.com>) id 1xb6qm-0002gf-9r
 for xen-devel@lists.xenproject.org; Wed, 09 Dec 2026 01:52:08 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xb6qk-00CsP2-FL
 for xen-devel@lists.xenproject.org; Wed, 09 Dec 2026 02:52:06 +0100
Received: from [10.42.69.10] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <peng.fan@oss.nxp.com>)
 id 6b18b3cc-e002-0a2a0a5209dd-0a2a450a8f06-48
 for <xen-devel@lists.xenproject.org>; Wed, 09 Dec 2026 02:52:06 +0100
Received: from [52.101.66.69]
 (helo=DUZPR83CU001.outbound.protection.outlook.com)
 by tlsNG-4011c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <peng.fan@oss.nxp.com>)
 id 6b18b445-f2d2-0a2a450a0019-34654245e1ce-3
 for <xen-devel@lists.xenproject.org>; Wed, 09 Dec 2026 02:52:06 +0100
Received: from AM8PR04MB7874.eurprd04.prod.outlook.com (2603:10a6:20b:24d::9)
 by FRWPR04MB11223.eurprd04.prod.outlook.com with HTTP via P2P;
 Wed, 9 Dec 2026 01:52:04 +0000
Received: from AM8PR04MB7874.eurprd04.prod.outlook.com
 ([fe80::ac38:1699:6f18:c5d9]) by AM8PR04MB7874.eurprd04.prod.outlook.com
 ([fe80::ac38:1699:6f18:c5d9%5]) with mapi id 15.21.0709.005; Wed, 9 Dec 2026
 01:52:04 +0000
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
 b=zNKnHFVI4cppolpcvfvKzxzwTpWvSzWEEkhAulHVsUi70kvZ2MWQOai+8JJeXZm88R1m8GNDjaA1AHSSq7waCkz5iiQwyf8BdCvvrkrDGCcFeA5b1VVf0z9hmt4Rzhmu+qK4e/jI5YS7NEHkEN1w0ERUuXSfMBI9/69q2C0pL6jXbjaD7PbHlClD+ZJsoC2eBkzGldCBdqFGmdmZN4n267+e5/+05ZgcS23bzpc9EOmzkOOyW+bfrv6B5ng1E/1IJ6xvore9q0UXd8eOk6aPyIpsVjRVVY5WAKUwHpoD2GYOrQdD9UqD0Z4p7DgJJA0Q2V+8vY9o/mE85HQ33v5o6g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=PWVwZbvJYY2suaO69NXW7lJ/yIDl2R1+P8A95bJAXgw=;
 b=TGl0xoZcUp8Ui/GE3WQlQ71o+ne8vhaeMW8LqR1VaQo3A+w+d36WHERu04NfDibWi9+ADjbNrBAZrUxkvSwfOULGi0VtISxtPOavtRUq/3Z1xNQV/i1NRMyhWj0Cn06r6fhDwxHn2eAwo2s2hciuw5hc1M5rO9229YXfAz+MvC+EdKv66dT+x4FcFASp5rkLL0rs3kDMBN51euC/Jzfy0GwFZCJrmkLr9x4OGpv3IyZcLcV6Qu7KD1FMI9L56YuQxjQUT9IjjfbQlKS2SLm6NrJXRlYhRxKWGd3o0sO5VHbr+SzcUTMzYcZIWyF7gQoJyXuOzODR3wMD7I+N0Tx6gg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=PWVwZbvJYY2suaO69NXW7lJ/yIDl2R1+P8A95bJAXgw=;
 b=w9FpN5J8vJxNkDa1MnZIlhFHDFhS8FkFvQacwmkpxxM2Dms8DUkSuaiL/kAHxeFIeoIMgA3lVEUzwughkGxkN/b1ex8VmWrm6gfaqzRPXwxROWVKJsCAxeKX9u5Z5zryfMo83Dv5FO7WkoShQlGH8POEEcKM2d/ZScJ1X7toK5FGtPzQUKNg0KcAEf2GL9nE5wQDajBZgFKXS8jTFU2oR5Uz6YmpflDVdPEDCdUAnQUmULgrndk0ieay+qgxQowytjWr6mKjV8x2WDeXlPNDm5qjB5Fc/zIGaJHZDi1ICh1b2XPXx3ed00shJWidrY53I5TJqhBVp4PFjSiJyyP6LQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Date: Wed, 9 Dec 2026 09:48:36 +0800
From: Peng Fan <peng.fan@oss.nxp.com>
To: "Orzel, Michal" <michal.orzel@amd.com>
Cc: xen-devel@lists.xenproject.org,
	Stefano Stabellini <sstabellini@kernel.org>,
	Julien Grall <julien@xen.org>,
	Bertrand Marquis <bertrand.marquis@arm.com>,
	Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>,
	Peng Fan <peng.fan@nxp.com>
Subject: Re: [PATCH] xen/arm: fix spurious SMT warning on CPUs with MT=1
 encoding convention
Message-ID: <axizdKccQ-qmqkcr@nxa18884-linux-1.ap.freescale.net>
References: <20261204-a55-mt-v1-1-35ccb255cb13@nxp.com>
 <e0298c84-cde1-4408-9327-ad8dc9ed1758@amd.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <e0298c84-cde1-4408-9327-ad8dc9ed1758@amd.com>
X-ClientProxiedBy: SI2PR04CA0011.apcprd04.prod.outlook.com
 (2603:1096:4:197::10) To AM8PR04MB7874.eurprd04.prod.outlook.com
 (2603:10a6:20b:24d::9)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM8PR04MB7874:EE_|FRWPR04MB11223:EE_
X-MS-PublicTrafficType: Email
client-request-id: 7141585c-26ed-4d3d-8a77-d48b6a9f0e9d
request-id: 770f9b07-375b-41a3-f717-08df559705f0
X-MS-Office365-Filtering-Correlation-Id: 770f9b07-375b-41a3-f717-08df559705f0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|23010399003|366016|1800799024|376014|56012099006|11063799006|4143699003|18002099003|6133799003|22082099003|10067099003|261026121527099003|261021121427099003|261021123027099003|261102123227099003|261009223027099003;
X-Microsoft-Antispam-Message-Info:
	nb03LKKln7QkXEObmA+WrybZ76nIrzxDhYHPvF4DjEq2jHel0EQ2v4j6jDVuS3ZYgAcTkjd6yO0xCxXs6noYMfzul1MuXLXzqnnR7oWtrgQ0k1YiBo78VfIXq2DTqQqpbAPA2rjZ0CY3IbsSWlwPb63NMx/AUZSnK+gn7Epmsp20oelMpT74JH5HLM3TcPR95Ln9W49ksSO8WS+XPRmwsY5RUgPyFtOdMIgA7DSNq14lkuaGMUr9ziD2YBQuPmN4HX2cidtS3lHI/nAO8oAZUrfZt+MRHejUY95gojGccLX3DDItB+HM0QtrXMUfDMuw7VPMIXsNwNj2pEr9ZeefqCHlR+0ZQMk0UTN7Xk4SNuZUHynLYD7Bwub5ZaaPG3gZYzAEeoJJgztNTIci407AjxScmy2H7IsD5BlGL7HUmUmVhF7PHSTzlYqiZyy39tlIvdO+HFN+BzctL6/l3mzjoQGkWh4pbH2FgSA/XqaIqY9aAdGIVhUJcMyseOK+BtTM1YORGeyn8hZWmlQ+15ykbHAuJp0JaZkudgVa3nOBLqnYXn4kUJy2MwU8iM2vrS4slP89i5EYh/r04NMsRnGov1vLQVpE8xd3yYkT2NwXE7UDNM6W+rVf58rh8MFYxz+U
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(23010399003)(366016)(1800799024)(376014)(56012099006)(11063799006)(4143699003)(18002099003)(6133799003)(22082099003)(10067099003)(261026121527099003)(261021121427099003)(261021123027099003)(261102123227099003)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?v2a9nsORO2OIxBt6CQbRwkotCfqxivPh1J8gg2aob5D3SbA2I83uj+UyB/G7?=
 =?us-ascii?Q?k18Ma4YCkoUOZw1zztIwuAdajoc1w0ccpHfjzHzJTC+KJrQEFCyAsgPvdi7S?=
 =?us-ascii?Q?6KjbnleIWrIOBBlZw2cT7Bg5Ja9nytO44FNCj+juMnEl8PSTBujgAUgNerQL?=
 =?us-ascii?Q?wL5ERGJKSKde/5Pd5Zuuk17YWCNBHov5ZU/Q/r02Q6U2WjfKaFik49SSsLbC?=
 =?us-ascii?Q?JEWUvDeAAIqvoG2buW7tDNtEqSfEGxcd6e+XLhnrYWXze1NguZ3slJKT4s81?=
 =?us-ascii?Q?u2AJX/jWmjre8qauGpaT5u/CEImjwNXJ19wlebQxfhgWkXKuWIffdu5bA8sE?=
 =?us-ascii?Q?tSgj7Vo/LUkn7s/P8shvaAqnMDx/+5uGPbNaj/m0GX1SUEezSHchae8m2EGp?=
 =?us-ascii?Q?r3Z09i5gkywjS0nj1Karqc4LTfcJ04JknXtnbSv9lgafDZ/4q7Is2bqxUI2R?=
 =?us-ascii?Q?VmOU7lKvfpS6tZrz9idyGYX2ajBVnA4Ep+r91KptCjM3tqdH2gLaOVy4yX/E?=
 =?us-ascii?Q?be5WR34IU8P1ZmB5pjvF7ajUql8E+7z2EjaLgbDRZA0jdNT+jwuEx5beS78M?=
 =?us-ascii?Q?YiJtpD8WrPba3jGcDZsJkZ4wVekUeA0IDgDVVV7k+d8x5GGpzmks+vI4l3SR?=
 =?us-ascii?Q?5PV6kw27gQAQ069uTIEQORsr588EvIvvuOvhJGuitnOUQaVslstejHW0upxC?=
 =?us-ascii?Q?U7vZQdWGwG4+8WMYqJtysGPPxbRGPLeZqLe9xGDkRXPWhCr5xjVCfinyFZEV?=
 =?us-ascii?Q?y37HEpMJMwcm/ZRGOBQqR/u4Y1RKf30+X/A+NpTfot7Mt+WOnYmZV56HYY0R?=
 =?us-ascii?Q?b8ZY9juaNYnVn2CnQRmZDEncCDlcFY4xXUssTGMGwXnfqhrAH8C1U703deKi?=
 =?us-ascii?Q?khSBRZnRaPbzC2CnMe6smAKLm02SAJHWAYUd3vFzFyK/RVj+AN13z+mUYu+h?=
 =?us-ascii?Q?b3OiUfa/neNn/jqeCY/W7zBiExYi+iN0RiJWx2u4eoX1MENw1E1ieZ68pmt7?=
 =?us-ascii?Q?5iXL+/rv5OecqUsgWj9QpusDdMpX6IvIzaY6L7imXPsQ1u89I/laGf/yBwjf?=
 =?us-ascii?Q?KeK+nhd60s5ZVD4mE2YNF8TQgXbp8eK4cElmbI2Y7YwruYMI5bK68HXr48fS?=
 =?us-ascii?Q?TI4vV72WQxMEjH3RfLpwtzwNhfUwwaozPnLoHHusEfMrHMpWzRVGXkR3LOu1?=
 =?us-ascii?Q?k3OFS+hi3/lf41cuWUpbSgzy9qxEW4TeqaRvlDA0/CjH/3SpxBIFMkyyMl81?=
 =?us-ascii?Q?heu/TzpKlQOiia1eTipFqptVyzRMW3yklMvInYLMMBLoPTWnl0pW30M4ANm/?=
 =?us-ascii?Q?1r8ixvrZKABzMgjhVV7g6Jip8jkzTiFzelql+P5duYXCFdNq1U9RRa3ELvSr?=
 =?us-ascii?Q?zzPRKWU+41yYOYInIOgblzAnGnjXGQyxaYJqwqPprb/R0RsvkCmo3t5rTZhZ?=
 =?us-ascii?Q?QKtCdZMELSM5y7V9EYErfyeG13JjCDlVz4stYd5bw7CzhKNuNC8PlqzoyoJn?=
 =?us-ascii?Q?oEDcugsdl2UltJ1M6ygeVIUDmMwpuIJTf4RonQ5eF+n4ggMKxa+9f9T5gwTb?=
 =?us-ascii?Q?xedqwcxXAlwtAqW/i039ajHy3A7BqHfkCXKyG+e12Q2tSYLUKi5hyULlE4Aa?=
 =?us-ascii?Q?ISvPQzYJQpvvyKBP6DKscIbycc5591I8EY+o95+BJpH9mNhbY1m4R1P9D9Ut?=
 =?us-ascii?Q?3RpHAVi0YdSPWwDKfZ+7APQIxZGLD2mcl9Pn9q+Opg8wiVfgUyl8odrjD9fy?=
 =?us-ascii?Q?xVijXdyey0hEMzYYYkzaLJS7uKDrsOOTAIiMjn5UbROUuZF3Tb/d?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 770f9b07-375b-41a3-f717-08df559705f0
X-MS-Exchange-CrossTenant-AuthSource: AM8PR04MB7874.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 01:52:04.0448
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: e3vH7XX5Tc9U6NLDFmWkeoqEW4mjqRa1mAxNmoCm5JLV8FLOwyhzEbZZBWGTwQpSx8OJSwqwIv61srpXTU9uA6RPazZqXI5/KUwZuKEi23dIb3wsu3Klh1xKX+P9/89S
X-MS-Exchange-Transport-CrossTenantHeadersStamped: FRWPR04MB11223
X-purgate-ID: tlsNG-4011c0/1796781126-50CCBCFC-5CB0E906/0/0
X-purgate-type: clean
X-purgate-size: 2413
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 04, 2026 at 08:15:26AM +0100, Orzel, Michal wrote:
>
>
>On 04-Dec-26 01:58, Peng Fan (OSS) wrote:
>> From: Peng Fan <peng.fan@nxp.com>
>> 
>> Some ARM processors, such as Cortex-A55, set MPIDR.MT=1 as a topology
>NIT: Some is underselling. A lot of modern ARM CPUs set MT=1 but do not use SMT.
>The only CPUs using SMT are Cortex-A65 and Neoverse-E1.
>
>> encoding convention to indicate that Aff0 represents thread IDs, without
>> actually implementing multithreading (SMT). This caused Xen to
>> unconditionally emit a security warning and incur a 3-second boot delay
>> via warning_print() on all such platforms.
>> 
>> Fix the detection by verifying that at least one CPU has a non-zero Aff0
>Add "also verifying" so that it's clear that the .MT bit check is still in place

ok.
"Fix the detection by also verifying that at least one CPU has a non-zero Aff0"

>
>> affinity level in its cpu_logical_map entry. A non-zero Aff0 is the only
>> reliable indication that multiple threads share a physical core. Platforms
>> like Cortex-A55 where all CPUs have Aff0=0 will no longer trigger the
>> warning.
>A few days ago I mentioned this issue and that is should be fixed while
>reviewing this patch:
>https://lore.kernel.org/xen-devel/fd3e03ab-d06d-4e81-b196-e75fcdd21ca5@amd.com/
>Was this perhaps the input for this patch?

Nope :) we are doing some boot time optimization, and the warning delay
is part of that.

>
>> 
>> Signed-off-by: Peng Fan <peng.fan@nxp.com>
>> ---
>>  xen/arch/arm/smpboot.c | 27 ++++++++++++++++++++++++---
>>  1 file changed, 24 insertions(+), 3 deletions(-)
>> 
...
>> +    /*
>> +     * MT=1 means Aff0 encodes thread IDs, but some CPUs (e.g. Cortex-A55)
>> +     * set MT=1 as a topology encoding convention without implementing SMT.
>> +     * Only warn if Aff0 is non-zero for any CPU, indicating real threads.
>> +     */
>> +    if ( system_cpuinfo.mpidr.mt )
>> +    {
>> +        unsigned int cpu;
>> +        bool real_smt = false;
>Do we need this variable? We could call warning_add and break right away.

sure. it could be dropped.

>
>> +
>> +        for_each_possible_cpu ( cpu )
>No need for extra spaces. It should be for_each_possible_cpu(cpu).

fix in v2.

>
...
>
>With the remarks addressed:
>Reviewed-by: Michal Orzel <michal.orzel@amd.com>

Thanks
Peng.

>
>~Michal
>
>
>


Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55AE8606A31F
	for <xen-devel@archiver.kernel.org>; Mon,  7 Dec 2026 10:07:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=citrix.com header.i=@citrix.com header.a=rsa-sha256 header.s=selector1 header.b=NxtWLaMf
Received: from list by lists.xenproject.org with outflank-mailman.1517107.1705868 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xaVcT-000707-Ok; Mon, 07 Dec 2026 10:06:53 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1517107.1705868; Mon, 07 Dec 2026 10:06:53 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xaVcT-000700-Ld; Mon, 07 Dec 2026 10:06:53 +0000
Received: by outflank-mailman (input) for mailman id 1517107;
 Mon, 07 Dec 2026 10:06:51 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <chunjie.zhu@citrix.com>) id 1xaVcR-0006zu-Fi
 for xen-devel@lists.xenproject.org; Mon, 07 Dec 2026 10:06:51 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xaVcP-008N9q-1b
 for xen-devel@lists.xenproject.org; Mon, 07 Dec 2026 11:06:49 +0100
Received: from [10.42.69.3] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <chunjie.zhu@citrix.com>)
 id 6b16852c-bab6-0a2a0a5309dd-0a2a4503b046-44
 for <xen-devel@lists.xenproject.org>; Mon, 07 Dec 2026 11:06:48 +0100
Received: from [52.101.52.30]
 (helo=BL2PR02CU003.outbound.protection.outlook.com)
 by tlsNG-33051d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <chunjie.zhu@citrix.com>)
 id 6b168537-fae8-0a2a45030019-3465341ef148-3
 for <xen-devel@lists.xenproject.org>; Mon, 07 Dec 2026 11:06:48 +0100
Received: from LVXPR03MB989161.namprd03.prod.outlook.com
 (2603:10b6:408:37e::6) by LV3PR03MB7502.namprd03.prod.outlook.com
 (2603:10b6:408:19c::20) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 10:06:43 +0000
Received: from LVXPR03MB989161.namprd03.prod.outlook.com
 ([fe80::f728:f8a9:4e0c:d902]) by LVXPR03MB989161.namprd03.prod.outlook.com
 ([fe80::f728:f8a9:4e0c:d902%6]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 10:06:43 +0000
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=selector1 header.d=citrix.com header.i="@citrix.com" header.h="From:Date:Subject:Message-Id:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck"
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=pUCbj5vkCeyDAlDst8f99PyRepIEGLzsXlbMhFIBonrLVisQF4WwHwnPyH79yUugE7pyT+tptUGkG9eidXr04ceN5CqBjb0VuVPcS4WJtKAZH1FexeZIWC30g2Hoi6to23VMmEhmp7ue3FRCMKZB0UDdEJlr85aXjWSBggE5RUCZktsk1vKBNhZGZHBU8Gz7+xKgS5q9YO1TJtA4PG4yNhd/w++ymVDKMSwSdgk/4VTiROBd6rM8cgYBxGKn10Y0egWKoPbMyCbFy/5gbQvV+xbi5NCTfI+0ffnuuIkEgYJzTxn7zJAMsBszjGibGfv8t5uJLH72fpLCOT3K4QM30g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=m+ckMnE92XLjhCTM9uNj5gVXTrOZP4z7tvIrbmyIDSU=;
 b=WAe5G/NwHOeWjzgEJ6zbsqAozy6BdKNCWa5aWzuBMFN29R0lQngjBYls2gH2mnVGquYjTU4b0k73qqGu3OH8Wu/rQj7KbsVrhi6N7vj2g4pdcWDnUjf9tGhTCKNtlqPdx5lqYqTHsfjSkcKHKeLTV5WK+BAdMfky0YD1Th0Oaq1gjyVYS8LPUeLpys7Ay2YReDeRVAMIDBbZ4vrp9lyIkRlpMq76reipj223Hcj6o39NwvKcn2P7dP1vC8P3V++qKa9Z9clinvmBqM3LXscj9uzl/V1WyR9JwBUgjeSFq/WMXX0xh1ri/x6P7LjCzpBMv4vP9odCOKNlc7y3TZ5boA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=citrix.com; dmarc=pass action=none header.from=citrix.com;
 dkim=pass header.d=citrix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=citrix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=m+ckMnE92XLjhCTM9uNj5gVXTrOZP4z7tvIrbmyIDSU=;
 b=NxtWLaMfl/N6Se/cGwldyPicSuRxugrhi4XdTct61yt0mY8sw4eR7mvcfz9lfQga0fgER7OUdgLPgi6L/ECy/ZezMxuMqDRi1RfK2ByTMheLTguzgBQx0MAaf5smWg+wwcB36PpQWjXhDWS2vIzGCo5u6UlTS9NHDxJhnhm7vqI=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=citrix.com;
From: chunjie.zhu@citrix.com
To: jbeulich@suse.com
Cc: andrew.cooper3@citrix.com,
	chunjie.zhu@citrix.com,
	paul@xen.org,
	roger@xenproject.org,
	teddy.astie@vates.tech,
	xen-devel@lists.xenproject.org
Subject: Re: [PATCH] x86/nested-vmx: Report capabilities required by Hyper-V as L1
Date: Mon,  7 Dec 2026 18:06:34 +0800
Message-Id: <20261207100634.334447-1-chunjie.zhu@citrix.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <70b685eb-141c-4893-ae46-80e004f0de7d@suse.com>
References: <20261207041657.320276-1-chunjie.zhu@citrix.com> <70b685eb-141c-4893-ae46-80e004f0de7d@suse.com>
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain
X-ClientProxiedBy: SG2P153CA0043.APCP153.PROD.OUTLOOK.COM (2603:1096:4:c6::12)
 To LVXPR03MB989161.namprd03.prod.outlook.com (2603:10b6:408:37e::6)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LVXPR03MB989161:EE_|LV3PR03MB7502:EE_
X-MS-Office365-Filtering-Correlation-Id: 83c0a0ba-f445-4fb9-28f2-08df5449cb58
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|376014|1800799024|18002099003|22082099003|10067099003|56012099006|261022075727099003|261022105027099003|261028144727099003|261026121527099003|261026140227099003|261021123027099003|261021121427099003|261102123227099003|4143699003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info:
	Yo3w6uDxYN/ziexgv2m+duNqpLoGC7YY2vMqafYrtydp3nZHU2yD6nxr1sz7+LGtwE2YHk8ruge48fN2/6QVjetcFKTxAwsxv4rar7Wtt1yY15CbmnE8zH7eOl4YXoI28ptqo5HcUWbFD2bj2NO0ncTC4ybnhgxKl52nGgD5dpjWWimqhQSHH5ckOCtYfmVOXHazVIg7/o3hCyU5IumR+DlhMOWk/s6l/497P8aCswoxaBz8BmTt0BiwJHeZ9GPCxzyPlcpbSAOOo72pUGa3DFHl2iBqztgwQT5tMtVx44/kgeqtKhlmH4hybIPcRQCpmsYqmYxU8BL0Sb/2QtpDDKBCnA0Y7Z8tCcWAI/yM27bOSCGgWiLoyc0xgFQYODFv35M2FaW3lQKVnoGwY+P1IJKkbX8/eBaHv2FimlKfrv2EpZ3bEHb1VWVy3qWQ3+ofO2JqkMXReioBhWsGuRi1t4mmmpEGB9fXvuROaLlZGnYVC2PCGNxwNTU7RB87Iizm94/YF4absJbeH+vhCPNGXl36hzZ7Zfd4PFTfPF4bg9vnY7k5CrHDKd8s+YJpPNa+T4ksyHxOUYBP/jLbVVaauJvKX3FHOjcd10FRjbESbk9+0piSxAPtJZ9RXrnBv0/3obiQBGY5A/frgsgy0q5tyQ==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LVXPR03MB989161.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(376014)(1800799024)(18002099003)(22082099003)(10067099003)(56012099006)(261022075727099003)(261022105027099003)(261028144727099003)(261026121527099003)(261026140227099003)(261021123027099003)(261021121427099003)(261102123227099003)(4143699003)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?V4VmD+4u+n2Wk9GIREGc+SXGCL28JkuVq2F/4rdzesvPLTxvVGRbbAi6vh8n?=
 =?us-ascii?Q?JU9mtWx3gMvqUpb2qV7mevpmO/c87gddiNqU+Dh0yFo7lu2XGSjg69SGq5PN?=
 =?us-ascii?Q?mxRijZ3JVU93Bf7sAPuZLUoz7KrBXt+tz0cex0jFlV2DEMj7JojSanmakTCD?=
 =?us-ascii?Q?DP73ETCtPWG+GjeRVJoQmkJBwy3/bWdr+r0j0c3ixIzFN7USFRScfKU9fx8i?=
 =?us-ascii?Q?sXeRItSMqgU2MTDAZbEgaP5ofyDOmIembY4UnRY6WYmgHA0nSw2wZNxKVv6u?=
 =?us-ascii?Q?Aiyi/yu6sFRv/ExxC2zYxB69urpBVZg9dYjum1as7ZDo+z7Lf12mzSWdt2ml?=
 =?us-ascii?Q?U97AtUaLAzuCQpjI5kYsT/rSYFb1UmcjcaPMq0qaJKl2GtM45UYLdlGZrUQH?=
 =?us-ascii?Q?vpQNm6YsxWiM+9EpWeCU5PBTKhgtckYJ1o+moJNIeqLJ4s1sshSypYbnJ0LT?=
 =?us-ascii?Q?BBC8pszTp2xV074FdYuc+z8H1FUU1nZJJPL3ckyLSw6wRVVhv0IwnaLZLGrA?=
 =?us-ascii?Q?8ETN00BCv7/CzR9YhdGwW4XXw7QqqJwPckUNOoTW4bYjgofLlDaZlh2LNEKL?=
 =?us-ascii?Q?4N+N1se/GAegJSPAghEUalljQdKK0HzM/8cyn9tP66RS8dwpltw8doX2+d7q?=
 =?us-ascii?Q?eH8QY7m76zQQ6kndH6rtbK15DfiGJHPOWtNIZa78BAmgMm0s6dyXkyhCsHS0?=
 =?us-ascii?Q?0YZhPO1g7hbwOsGd74cX3SEa2TjcVHKeoK/PZ+3FLT9L9k4i3BxupAp4biwB?=
 =?us-ascii?Q?aQN6tPVjCqfy1y9zaDvgVNdJChzJiz2K1PdFA3cwZfwFVLDnOsiDGk4Refpk?=
 =?us-ascii?Q?8NQxjZRa30tQX0tVjq3gvX5sMW8ykauixJS6pqaLcs9UaEmSzNfOqPPrjKl1?=
 =?us-ascii?Q?atNLtuKf2jfBzjftB4k73WpRs4vvQgB+kh2emCxT3mB2gayhbAmeqHM1elne?=
 =?us-ascii?Q?uMjn8il1mbR5m91HUvRLeF5KqwYqpMW1dkkZhru+MmKp+FVyy73scImtAYTh?=
 =?us-ascii?Q?QIl8wNCTghtHGYAN0zma5Tka5xPxMV6UDZXRh7M/IJNOSMp/0AI0TKcRC7j+?=
 =?us-ascii?Q?6th5UdJ31b7uZ0VPSuUUzlvoj3DQw0K1VPONW8buhmIVVeYhNz35aOlQ4vib?=
 =?us-ascii?Q?jGyHTK4odzINXdaVu2X+JVWDkVqgvKAfJKXgNAwoEO7TOVgKX/7aovW7ECnu?=
 =?us-ascii?Q?JT3h5K1YEat5m/6GjtcV2hdTFNn81hYIiJUdBLrJlF9XNcyY2vqU16LYWae0?=
 =?us-ascii?Q?cfswzEMfPxgbunW5Sd949xWJkWuuN8mwbfBOr3Aw0/gUmk/OkCoKlDG/JmqP?=
 =?us-ascii?Q?Qpvi/SlfZ9wh6gAOfkcRkVbu5tLxwdf7xXIBiCLKSpqtALHUDLQUu7pfUzXq?=
 =?us-ascii?Q?bmhpRzxFbe8hfWKSkrpXlOZEHI6D96Z6v4wYML5Sjktyw1WlvoJl83xR24dV?=
 =?us-ascii?Q?9LOHFDiyD2YCxs776/bJ8XCaeDOiq055paeYCbNOhCkqhospD6cRMxTeaMzT?=
 =?us-ascii?Q?aiKTSMs4IUiFZT7umIF2DnhqhweyGJjnU9JwzO1E9JHC3k2PekVQ1ZO0pAQ/?=
 =?us-ascii?Q?WWInS5babppkKTAel5PG3D86crfMOxRDlI/rwoIJJBwYKbGI4xsMLgVK1UK/?=
 =?us-ascii?Q?sQ+vVcYpl3pOongxBvqUGokOcWyEaZPWL2NNNuFBmXlI+J+p0VIxR+MV8lxP?=
 =?us-ascii?Q?z7d+TiwISERiRPZgjtvWhyUscXvhqT/X5Y0UrV4OK6Vj+gDz3SMRCs7BCB+3?=
 =?us-ascii?Q?wRXSfOeccA=3D=3D?=
X-OriginatorOrg: citrix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 83c0a0ba-f445-4fb9-28f2-08df5449cb58
X-MS-Exchange-CrossTenant-AuthSource: LVXPR03MB989161.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 10:06:43.5917
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 335836de-42ef-43a2-b145-348c2ee9ca5b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 4k2QUNw4m2Px3wiQt4oXehfRgMR+CGKHFmP44SIvLJ0Q4VlWyT4DFw++Mbh+1WMvCI8eelCspfmzdmth/zmZGA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV3PR03MB7502
X-purgate-ID: tlsNG-33051d/1796638008-75C804E9-4FFB45FC/0/0
X-purgate-type: clean
X-purgate-size: 2003
X-Spam-Status: No, score=-9.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Chunjie Zhu <chunjie.zhu@citrix.com>=0D

On 07.12.2026 08:47, Jan Beulich wrote:=0D
> I don't follow you here, I'm afraid: What CPUID data L2 gets to see is=0D
> L1's responsibility. What Xen provides to L1 is (necessarily) computed=0D
> from host's cpu_has_*.=0D
=0D
Sorry, my wording was unclear.  I'm not talking about what L2 sees.=0D
=0D
Here L1 is Hyper-V, and it is Hyper-V itself (hvix64) which consumes=0D
these values.  Xen provides it with two sources of information about=0D
the same hardware: the Viridian CPUID leaves 0x40000004 and 0x40000006,=0D
and the VMX capability MSRs emulated by nvmx.  I agree both are derived=0D
from the host, but they are not derived consistently.  The VMX MSRs=0D
have already been masked by nvmx (no APIC register virtualisation, no=0D
virtual interrupt delivery), while the Viridian leaves still use the=0D
raw cpu_has_vmx_* values.=0D
=0D
Some of the problems in this patch only showed up when the L1 Hyper-V=0D
started an L2 Windows guest, so these capabilities are inputs to=0D
Hyper-V's own handling of its L2, not something passed through to it.=0D
=0D
I have no source for ntoskrnl.exe or hvix64.exe, so I can't point you=0D
at code to prove this.  What I did was dump hvix64.exe from a running=0D
Windows Server 2022 L1 (using gdbsx, xen-hvmctx, xentrace and xl=0D
debug-keys) and debug the disassembly (sometimes using Intel MTF).  As=0D
far as I can tell, one function reads several MSRs and also executes=0D
CPUID 0x40000004 and 0x40000006, then combines the results into a single=0D
capability mask.  For example, the MSR_BASED_APIC recommendation=0D
(leaf 4, EAX bit 3) is ANDed with another bit derived earlier in the=0D
function before a capability bit is set.  I have not traced which later=0D
code uses the mask, so I can't say exactly which check fails.=0D
=0D
So the patch makes the MSR_BASED_APIC recommendation consistent with=0D
nvmx, which does not offer APIC register virtualisation to L1.=0D


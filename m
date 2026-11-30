Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57F74606A320
	for <xen-devel@archiver.kernel.org>; Mon, 30 Nov 2026 18:57:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=AW5E0k56
Received: from list by lists.xenproject.org with outflank-mailman.1508111.1701102 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xY6YZ-0004rA-Iy; Mon, 30 Nov 2026 18:56:55 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1508111.1701102; Mon, 30 Nov 2026 18:56:55 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xY6YZ-0004r3-G8; Mon, 30 Nov 2026 18:56:55 +0000
Received: by outflank-mailman (input) for mailman id 1508111;
 Mon, 30 Nov 2026 18:56:54 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Alejandro.GarciaVallejo@amd.com>) id 1xY6YY-0004qx-Iy
 for xen-devel@lists.xenproject.org; Mon, 30 Nov 2026 18:56:54 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xY6YX-0058E9-EK
 for xen-devel@lists.xenproject.org; Mon, 30 Nov 2026 19:56:53 +0100
Received: from [10.42.69.10] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Alejandro.GarciaVallejo@amd.com>)
 id 6b0dc6cf-e002-0a2a0a5209dd-0a2a450ac034-18
 for <xen-devel@lists.xenproject.org>; Mon, 30 Nov 2026 19:56:52 +0100
Received: from [52.101.56.54]
 (helo=BN1PR04CU002.outbound.protection.outlook.com)
 by tlsNG-4011c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Alejandro.GarciaVallejo@amd.com>)
 id 6b0dc6f3-f2d2-0a2a450a0019-34653836ddbf-3
 for <xen-devel@lists.xenproject.org>; Mon, 30 Nov 2026 19:56:52 +0100
Received: from BY5PR12MB4999.namprd12.prod.outlook.com (2603:10b6:a03:1da::13)
 by DS2PR12MB9709.namprd12.prod.outlook.com (2603:10b6:8:276::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 18:56:50 +0000
Received: from BY5PR12MB4999.namprd12.prod.outlook.com
 ([fe80::a890:d230:e0a8:6740]) by BY5PR12MB4999.namprd12.prod.outlook.com
 ([fe80::a890:d230:e0a8:6740%3]) with mapi id 15.21.0662.012; Mon, 30 Nov 2026
 18:56:49 +0000
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=selector1 header.d=amd.com header.i="@amd.com" header.h="From:Date:Subject:Message-Id:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck"
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=A8wtUwXhwQc+RP932hqf4ZQuaKYoA4lIblG4vAFAtN9Baq+Q7XPPlq4Zbd5ajtQRW1X4/O5nl+TEb3jazeUTVbI1c0Gif9ECDsRXydTyVcjsW5Chzm5x4pYQ6j9vZhjgycqntJ1k4dd/9+IWdOymb3AGRlwB/IkXFuQHI+R1jXne17oTJQ307ZHmZwtUo1V9SbFqsZmUTtoBrh9OCe4F02vg0XygFYpOECuZl6AilbuxMX7Wk9fy663N80V6aGbwOa69L7OOnXTRa54alnDxCIwxEaS+YkOmfJEZE57H+n3nwYoOln20npGkrVA5j8xjwhThnP801XYyJ2TjZQRmmQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=GMmZcpPJUNECIPSXrhnK/E1EzKXCQwcKfcUPsjMRdgw=;
 b=VtNR6h9/zCDosu6TBspzF9q48aAXqrWZVPReGLhi2gDDaU/rv2tqe+ZsD1Uhc5NxNf4ORFBGQFgEU9S9mrFMenmAAi6rpl4vBcDhjdswZOAaT+xeRe23MjiwkGA/kdBvxOhDE3oDFZlonf/lCz1q9qP+FFFQjCmeyyG2pQyjMNIiPDUbrFF9HQSbruqukDHNMLxTXO37KI7Xf4uBY9QNZAOSLHTaVVbm0l7tlahg+jSJ3v3ACFe+isPLl4OY9RVAti9k/MO47DsjaCzT5FCKKdoG0rx4hK9XAahZmDvDqEF1n47NxuHOQqgtJFCV40BPCVtBGLm4DSW7T6tdsTxxAg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=GMmZcpPJUNECIPSXrhnK/E1EzKXCQwcKfcUPsjMRdgw=;
 b=AW5E0k56CsW0lt966bVssLkHzPm+2Pa0xBLxLsDzuPTkmxjBp6mgvHRlfDOKxETpzjpTpii9j9XNUdxCrjQPQRvp3Gx350gGpKEbK0s7eJ6di+GdhFevPhfrGHz1QBDEUKApMxQBZKslFnCg8lUPWGelmSdbq7ZV4/aMeUoCG0k=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 30 Nov 2026 19:56:46 +0100
Message-Id: <DN8RWPAJ7ZPJ.2KK9SZ7FJSCYN@amd.com>
Cc: "Stefano Stabellini" <sstabellini@kernel.org>, "Julien Grall"
 <julien@xen.org>, "Bertrand Marquis" <bertrand.marquis@arm.com>, "Volodymyr
 Babchuk" <Volodymyr_Babchuk@epam.com>
Subject: Re: [PATCH] arm/gicv3: Fix deadlock in gicv3_set_affinity()
From: "Alejandro Vallejo" <alejandro.garciavallejo@amd.com>
To: "Orzel, Michal" <michal.orzel@amd.com>, <xen-devel@lists.xenproject.org>
X-Mailer: aerc 0.17.0
References: <20261126163828.4051516-1-alejandro.garciavallejo@amd.com>
 <93b2d668-2e57-46ca-87de-8ab9908cac8b@amd.com>
In-Reply-To: <93b2d668-2e57-46ca-87de-8ab9908cac8b@amd.com>
X-ClientProxiedBy: MA3P292CA0071.ESPP292.PROD.OUTLOOK.COM
 (2603:10a6:250:49::12) To BY5PR12MB4999.namprd12.prod.outlook.com
 (2603:10b6:a03:1da::13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BY5PR12MB4999:EE_|DS2PR12MB9709:EE_
X-MS-Office365-Filtering-Correlation-Id: 04dc0cfe-c2c0-4f28-6c19-08df4f13b093
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|23010399003|1800799024|366016|11063799006|4143699003|261009223027099003|18002099003|22082099003|56012099006|261021121427099003|261102123227099003|261021123027099003|261026121527099003|261028144727099003|10067099003|261022105027099003|261026140227099003;
X-Microsoft-Antispam-Message-Info:
	WRs6ebA2kcU/EyugwNEt5qN4yvu0ByMv3TFm16/il5CN3bm8NmwsAfcYgrQ7Fc++8ETZ6UffdfvpQ87JB9K9Mb+NjqF2qWd87UY7vhEAvdpKHe7dgEsgkMlF4bT1EB+6jK7BRPj570BdZYj8mrUDWXLwgRRVBTpx5pM6TlqF6Nq+o5mlcJAzjBsKmZk5/rKk+X3l96/+zPSi8Y6m7yXbs268xiOueicj/Z05UB0f3Ox2Bb3zirfnzHZUkcAwSq3MMtHXYlAgZbWYMPjMW4uJh0Lgv/m2/h0UmHlU2nFR/1EQhXqQ0fFXKArtbckJYEmbAVv21LPMuCL5JGeXw65Z4nhyjVDRoltwy6Whv6AaqKYhsColi46kSgrNu/v6Xdsmq7GmDAac6pFqBwJziIDIsCoor+afxd8tsLoJl08f7HIadKveCoJWAvjjrhKtN8hOGvQlU60QPD3o+/1D507CvHXtW/0I3dUQVF/FPejO7ipkTQGHDAJp8BS+YtX2NyPUOsz08IbyUrbyjWa47jHM5p2HV1xvCImvEH3nTQgKBmPLbeZhRAdrTsF7bj78Fg0ytIvO11QMg5VPMR7671ci7IDBec0dJ6aOZ8QGrhCKp0A9NMyARrbO0utmMqDY67/ata1Vv9jaa4epYeminXFDVxoO4aiGKn7Icok7RBAQjv0=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BY5PR12MB4999.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(23010399003)(1800799024)(366016)(11063799006)(4143699003)(261009223027099003)(18002099003)(22082099003)(56012099006)(261021121427099003)(261102123227099003)(261021123027099003)(261026121527099003)(261028144727099003)(10067099003)(261022105027099003)(261026140227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?aXZmNmg5N0tTWkdXV1dOcU9QRHZ5c3JNNVpZM1phOWl2OW14SEtZdDVORWJt?=
 =?utf-8?B?SVo0YWZ6UmJKOU45NjVwZ1phVjlXVHdBYW1mMW42NTV0UGt1TkJwVVdUSmVM?=
 =?utf-8?B?UXBIcXd3TjU1MUNIdyt3a1kwSndJdFVsUWdZemdFcVNYRzZYeGNCOFRwTW50?=
 =?utf-8?B?UW5VQzBkaVIvSjhjcmU3T2wxQytXanVVRUJEckgxcXRmbGIwZHVhUFpGanVQ?=
 =?utf-8?B?a01hVURvRmVudm13QklhMjVRVE9kL05OL1pnelNxdTdGYXdnZi8rMjVRVHhE?=
 =?utf-8?B?ZmRFU2lxOVZqV3RRQSttaGhUMGhjUzR4aVp2Z0cvUHJHSnViUmY4WnQ2Tmhy?=
 =?utf-8?B?SVNURmx3QWdRR2pPVjlTbjI2WmZ6cytralR5MkdnR0lLL3RjL0cveWRQN3JG?=
 =?utf-8?B?NkRuL0tyNWRlTHkxSCtMcVdZeFNTT3lCeTFObXJMQVliYnNreHJJNTNZaGRm?=
 =?utf-8?B?bWVlMmhsOEMzNk9UbFNQZE42MzIwMlMzWjVzTzhUdTZIRWIrMDREai80VzJQ?=
 =?utf-8?B?S0tpalNESkxIbDRENDJXV2luRFpLZ0JMQk52anRCL0ZpdXlhMmxIdklYYXps?=
 =?utf-8?B?SDRiNklFQlVRQUw4NFRUZnhtM21qMnAyeXcxc2JEaUJSMXM3NXI0RXprRnRo?=
 =?utf-8?B?N21LM2xaWVBCdEtMMldEaUhldjVjMW9qcGhvSENUOG1ZK21DSmhwRzV4OGx1?=
 =?utf-8?B?aHBKOFRlcTFJQ2Z1bTNkay9wRW9WRUdTdVdKNmVSeEJZMUxueDZEMXZFQXN2?=
 =?utf-8?B?M0dZclh1QXJWcnhkTkh1R3BlQTk4MmNOQlc2WE9OUUVTSERUYkUwWU8rS1pW?=
 =?utf-8?B?WjF4ejNWRm4yUmcwNlJoeHVXN2VaR09HaHVucWxoSUhUb2R2cloyQTZBcHNi?=
 =?utf-8?B?eUZ2dmV0bmdKZXhZSWV6Q2VaNDhYQ2RGbHRIOVZOYzNlK0xsR0hDVDhmNFNl?=
 =?utf-8?B?d285cEFYdEc3dEZVY2dxaXRWSEcxbXYxdHBXR1hpdWIzL3UwVnlObXlBVGtx?=
 =?utf-8?B?SEZ2TjVib0V0eEdDKzN0aU9PNVBCNXZ2REtyNWFBVGVyRzQ1QUR0RmJHcmxy?=
 =?utf-8?B?Tjg5WWV1U1l4ZWoyVWFVSUxrR0c3aW0rUmk1TTV2cjlOdEtFSVNDcWkyVXBz?=
 =?utf-8?B?dnJiQjREc0s5U2ZGUTdWUDZDYzVwNnJtUkRQVnVHVHZyazFCdndFUEFQVzhu?=
 =?utf-8?B?Tmg4REhJQ1BjclN2OXZCYUErdEhtVXZhbElyV2dCZi9sbERwMklWLzh1MVJh?=
 =?utf-8?B?SnJ4Mll2dU5GN0RoNWYyMXhsVDZzZW9naW9QOFZRTzY0SEVTUGthM0ZvNmU5?=
 =?utf-8?B?QkFNSTErVkFZZjhHZmhoS3FPbkJlWjcwdmsxT2lVenFnNndyN0VxNitPZXd6?=
 =?utf-8?B?ODliMDdYekQ4K1FMN1hTdzNIcmVWZ3FlemZ2Z3pLSkVnNXVxMDc1c3BSYjdr?=
 =?utf-8?B?bmF2QnpBVHlWN3FhdHh2MTh6ZGpaWmkwcFJvV0lnNUl1aGtUZElkZmxMeUFr?=
 =?utf-8?B?NVljeXdla0xSSHVEWXh2cVd4dFhkR3BFclVaaWhTeXdiZWdVdHg0aWovdnFQ?=
 =?utf-8?B?TXhGZ2FnQTBScnhrdjBQK3hKUFJMU1A3NDNSeHM1L1ZjaFZuME9UYnMvL1Jn?=
 =?utf-8?B?ODN0SUZHWW84RUEzY3MvM1kreXFJSEtDT2wyc01udElCazV6Um9KTXBkdW45?=
 =?utf-8?B?Um5PTVpoaTh6SnI0Qzd2ZDcxeDZIMkhlbkRLcXZIVGZ2dy9TemRUazFnbCtt?=
 =?utf-8?B?b2V2K1JUNU1DdkFhWDhCcU9JNFB4QXJ3OUVjd2VCdUxWV1NIWk5kUW9Kd0JD?=
 =?utf-8?B?c1JqSTBBUTFjS1UweDRuOTRxcG5tSzJFa0RFYnNETHp3WHNJekowSnJuUnZN?=
 =?utf-8?B?VG9vcExWV1N4K2RyOEMxRXc4VUhXUjlkeHlIZ0w4clFMazNFK3ljbFN0b2pK?=
 =?utf-8?B?aFE1NkNzTGZwYnNraUlQT2ZxQnJyVlRaOEw2YTV0cmtjUG8wUVpVUkFDK3Ir?=
 =?utf-8?B?M3NrQTR2YVJMWTd1NUxvR1F1TFVwdUVyZHZlZzgrR2VCRFE1eFZScGQrUnZi?=
 =?utf-8?B?RnVuMTkxUHhUWFhKQXhwV1YzRGttZXNsT3Q1dWN1RWNyKzIzV3M5dThXTlUx?=
 =?utf-8?B?Q3RoTUV2MXBva1hPK2w0UVdlVTJjNy9DajlWL0FTN2laQVQwUnFmU0hrT3ZE?=
 =?utf-8?B?bnYySTlGZFArcVJyZHdreVQyd2FrS2pCd0JDaDJCK1hOUmhCTVhIeGZqdGJI?=
 =?utf-8?B?dGh1dkNoa29lZEFXeThRcnRuQWZnNVcwTzkvRWVJcWJNbm4yZDdIa0JJTEQx?=
 =?utf-8?Q?lyoqI5So1Y4e6X9em6?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 04dc0cfe-c2c0-4f28-6c19-08df4f13b093
X-MS-Exchange-CrossTenant-AuthSource: BY5PR12MB4999.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 18:56:49.7176
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: kXpHAfVyQajqGQjrbFV/B+NXC8Pp4ig+ISlFCwDXQRlaWd2YgC1acb0/ieNhUynKiifmyN9xD1pD5zgX9YmyCg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS2PR12MB9709
X-purgate-ID: tlsNG-4011c0/1796065012-4B6D6CFC-94CE233D/0/0
X-purgate-type: clean
X-purgate-size: 2599
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon Nov 30, 2026 at 4:01 PM CET, Orzel, Michal wrote:
>
>
> On 26-Nov-26 17:38, Alejandro Vallejo wrote:
> > gicv3_irq_set_affinity() acquires the gicv3 lock with a bare spin_lock(=
)
> > with IRQs on from arch_move_irqs(). This happens when a vCPU with
> > physical IRQs routed to it changes pCPU. The same function is called
> > with IRQs off from vgic_migrate_irq().
> >=20
> > If the wrong interrupt arrives while moving IRQs, Xen would re-lock
> > the mutex, but it'll never succeed because it's already locked in the
> > interrupted thread of that very pCPU.
> >=20
> > Have gicv3_irq_set_affinity() use spin_lock_irqsave() instead to avoid
> > the deadly embrace.
> >=20
> > Fixes: bc183a0235e0 ("xen/arm: Add support for GIC v3")
> > Signed-off-by: Alejandro Vallejo <alejandro.garciavallejo@amd.com>
> > ---
> >  xen/arch/arm/gic-v3.c | 5 +++--
> >  1 file changed, 3 insertions(+), 2 deletions(-)
> >=20
> > diff --git a/xen/arch/arm/gic-v3.c b/xen/arch/arm/gic-v3.c
> > index cca49d2a2a..ec1e341f2e 100644
> > --- a/xen/arch/arm/gic-v3.c
> > +++ b/xen/arch/arm/gic-v3.c
> > @@ -1463,6 +1463,7 @@ static void gicv3_irq_set_affinity(struct irq_des=
c *desc, const cpumask_t *mask)
> >      unsigned int cpu;
> >      uint64_t affinity;
> >      void __iomem *addr;
> > +    unsigned long flags;
> > =20
> >      if ( desc->irq < NR_GIC_LOCAL_IRQS )
> >          return;
> > @@ -1473,7 +1474,7 @@ static void gicv3_irq_set_affinity(struct irq_des=
c *desc, const cpumask_t *mask)
> > =20
> >      ASSERT(!cpumask_empty(mask));
> > =20
> > -    spin_lock(&gicv3.lock);
> > +    spin_lock_irqsave(&gicv3.lock, flags);
> > =20
> >      cpu =3D gicv3_get_cpu_from_mask(mask);
> >      affinity =3D gicv3_mpidr_to_affinity(cpu);
> > @@ -1481,7 +1482,7 @@ static void gicv3_irq_set_affinity(struct irq_des=
c *desc, const cpumask_t *mask)
> >      affinity &=3D ~GICD_IROUTER_SPI_MODE_ANY;
> >      writeq_relaxed_non_atomic(affinity, addr);
> > =20
> > -    spin_unlock(&gicv3.lock);
> > +    spin_unlock_irqrestore(&gicv3.lock, flags);
> >  }
> > =20
> >  static int gicv3_make_hwdom_dt_node(const struct domain *d,
> >=20
> > base-commit: 1208df803530bb885419627ab36a43313b98ce5c
>
> gicv2_irq_set_affinity() has the same problem.

True, I only looked at v3.

>
> Shouldn't arch_move_irqs() be fixed instead? It is the only
> irq_set_affinity() caller running with IRQs on. All the others hold a loc=
k
> taken with irqsave. Fixing the caller would cover both GICs.

Works for me. Let me send a v2.

Cheers,
Alejandro


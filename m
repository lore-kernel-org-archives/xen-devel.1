Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4854B606A31D
	for <xen-devel@archiver.kernel.org>; Mon,  7 Dec 2026 04:17:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=citrix.com header.i=@citrix.com header.a=rsa-sha256 header.s=selector1 header.b=upZ2RSE6
Received: from list by lists.xenproject.org with outflank-mailman.1517026.1705834 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xaQA7-0004mg-6t; Mon, 07 Dec 2026 04:17:15 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1517026.1705834; Mon, 07 Dec 2026 04:17:15 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xaQA7-0004mU-1t; Mon, 07 Dec 2026 04:17:15 +0000
Received: by outflank-mailman (input) for mailman id 1517026;
 Mon, 07 Dec 2026 04:17:13 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <chunjie.zhu@citrix.com>) id 1xaQA5-0004mN-En
 for xen-devel@lists.xenproject.org; Mon, 07 Dec 2026 04:17:13 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xaQA4-008nKy-CQ
 for xen-devel@lists.xenproject.org; Mon, 07 Dec 2026 05:17:12 +0100
Received: from [10.42.69.2] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <chunjie.zhu@citrix.com>)
 id 6b16330a-8faa-0a2a0a5109dd-0a2a4502916c-40
 for <xen-devel@lists.xenproject.org>; Mon, 07 Dec 2026 05:17:12 +0100
Received: from [40.93.198.53]
 (helo=CY7PR03CU001.outbound.protection.outlook.com)
 by tlsNG-720697.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <chunjie.zhu@citrix.com>)
 id 6b163346-4900-0a2a45020019-285dc635958f-3
 for <xen-devel@lists.xenproject.org>; Mon, 07 Dec 2026 05:17:12 +0100
Received: from LVXPR03MB989161.namprd03.prod.outlook.com
 (2603:10b6:408:37e::6) by EA8PPF220AB47C9.namprd03.prod.outlook.com
 (2603:10b6:30f:fff5::846) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Mon, 7 Dec
 2026 04:17:08 +0000
Received: from LVXPR03MB989161.namprd03.prod.outlook.com
 ([fe80::f728:f8a9:4e0c:d902]) by LVXPR03MB989161.namprd03.prod.outlook.com
 ([fe80::f728:f8a9:4e0c:d902%6]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 04:17:08 +0000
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
 b=Jvlvd96IUJ/EgXuk+XXplmiAErAibrAcYRXuLkLVhfTjzHc31AvkJRpv1J7mVtGrDyQBE+wHKNwRDKNSY7Ssgm0c53X3c1d5Aeetj/Rfw4vAX/VvzoB0d2e5eaKcSedNWBb9RRdKxBtHFI/06R+wTlgGO5hUclkecFZD+8GsPYO2vi9UV1fWYt48P416IOMbNUjdsgj3B6SzfJJ/l93XNAtK58yfAwxEPqYJq+XqiDhNPWaBTOGHhpQjxlbuOdJPM39ph9I6ZLl9hKBQbjLMcb0XwW3DcKof9McgDGA5vEFmqfW3bGfygwQwvo1JWxzAHPplyyS/OpOT/DEoLBJ4VQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=qYkn3OD5AnhKnWg+teDz01hagyNqmlQOSIR5ughESa0=;
 b=xP/D59Dgi4o9LZ6e7daHTtqTnO/j5neiL/fBS6T4vQkNiniUmqCFaymFyIrbc31YEJACtSfkQnZcNvvcF8nB2vvSZ5QtZB4K60SzPKbc+VFSVo7lp4Vp8We7txxhPPxExirmSLM4id3DX4/dRw3Ho4PMbGzGmw/dvtkerKM+riYCEqrfSYUANPNRPkPIg8aXYXqs7/51PmLrNv5DQaxliZN3prtv43Ht5jiO2UY3hG5qkywdWBXbZvIqaxk/tc4BmdcQWrZ8ou7fvPRdfDqdA6rO28sJsnMbY/SWzGFk4mL7XRKmVDzqsggMKhPNEx83+DcuypObtuUfA/u0i0IpLg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=citrix.com; dmarc=pass action=none header.from=citrix.com;
 dkim=pass header.d=citrix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=citrix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=qYkn3OD5AnhKnWg+teDz01hagyNqmlQOSIR5ughESa0=;
 b=upZ2RSE6W0DHiQ3RcaTWYqS+vFYAJAm5+cbWjHoFEeK3PsGvI8PiJLK2+R2aom57T9bBqTlfossMcEqrZgbeAx/UspN8SFyTl7zNPpn38OG2TVpFBWp3bQ/lb+zy3m2UNWFMpH2jE3U2z7hjyQRg1z523mdEkeEgpBLhTG55eeE=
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
Date: Mon,  7 Dec 2026 12:16:57 +0800
Message-Id: <20261207041657.320276-1-chunjie.zhu@citrix.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <97b8a006-e5b0-4b4b-9cbc-b806132cc6e6@suse.com>
References: <20261130083556.25391-1-chunjie.zhu@citrix.com> <97b8a006-e5b0-4b4b-9cbc-b806132cc6e6@suse.com>
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain
X-ClientProxiedBy: SI2PR04CA0014.apcprd04.prod.outlook.com
 (2603:1096:4:197::18) To LVXPR03MB989161.namprd03.prod.outlook.com
 (2603:10b6:408:37e::6)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LVXPR03MB989161:EE_|EA8PPF220AB47C9:EE_
X-MS-Office365-Filtering-Correlation-Id: 730afbe5-2c1a-442e-afc8-08df5418f514
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|1800799024|366016|376014|22082099003|18002099003|56012099006|261028144727099003|261102123227099003|261022075727099003|261021123027099003|261026121527099003|261022105027099003|261026140227099003|261021121427099003|10067099003|261009223027099003|4143699003|5023799004|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info:
	TRsxdYec8V8SC2PSgmi0UygBPAwTZQQ+BkuNJk98CQ46K+jaEu1nvN75T5A1ybAxMFv0hTIpbDQWe7QcxNO8Al6gQqTqrgd650CoJa7a3SdsRf94cMcWW07qbVyPHoBzRGyu0kylN+Kb/SyMBnQoQIYxJGJ2cjh5AAobYpF33qFJWg9LI1wV33OO/5tSOQi0508H0CXGTZ+9oKrA+bPyJxeP+G7EslK9EPshYeTNQkIo4Z620CLdp8SR+ZGZjNexg+Wr5EtEy17cIT6o7fFEqm02m1YH1rizAJPJjQqSihZ3CVRURDScRVlw4f5u8/4VqyYGmObr6gn6+/h5sB758pVpuXheG0tQzKWhJcBx6KgIjqzq/Lju2dua7KQ+C5Ucm3SSGsJlpDB9eEbR2SccJ4gTKWe06CLBQMnEuWQa9QIMqniisO9A/aAEsvMGiIyGSjNgVwXJeUZFk/zF+qrYkzAk9C06OLsiEaqEPZjEKPlWYKpI9tMdOO4bCrDNlI7b16sqLAO7uSLXZRVOTiNEC0oRPL3ZD06V/J9NZKsyWLA9hEFerXk7v5tiAn29QiKuQ1EJnjkxRS7kebeOSEQT4Yo3h2a0hxlsfTItmPGOpUkVQ0IdFDt5WpY05EnI9TJF5b82GYLumdv3Kt92neR/N5yAZ9C0qqXA67KKjZyhrvM=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LVXPR03MB989161.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(22082099003)(18002099003)(56012099006)(261028144727099003)(261102123227099003)(261022075727099003)(261021123027099003)(261026121527099003)(261022105027099003)(261026140227099003)(261021121427099003)(10067099003)(261009223027099003)(4143699003)(5023799004)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?Wm/t+p1hPT84itCpe5KesU3P/tK/4Q+YmXum1nste2sZ132mmEFLkGnravQH?=
 =?us-ascii?Q?2h2OAkTpms6rLIjkHKv5j001hzTqTqzs9apB4++/dPtHDcq9W/a3f89napVJ?=
 =?us-ascii?Q?Xym7eNfeae/+g+WzUL678RPSDMacVWoNbrHH1r4AG/LSEKVyWu8A9f2wdmkU?=
 =?us-ascii?Q?iHE0GgFO4s5GpKz+lN47kXthRFo8L1uWKZwHE8N3xOa0ZEFm//ORnDNH5taA?=
 =?us-ascii?Q?fOO9S3KW0bOh8ghQBjVk7v5WMMH5twf3La9ze2OY4iCAA4F4cisTeUPAcEht?=
 =?us-ascii?Q?f0Tp7GuRhpsLDCC9U9WKOuFpNaLNP4rbLn0VTqF0v0xp8VcutSv2KPuQrjgh?=
 =?us-ascii?Q?4v9zYOkSpyBr/MXTy/AQxBZOhYynz3vqqOuF/hQE9rZYoI3JKN2di2WdKdTO?=
 =?us-ascii?Q?1iXN1dyWqgi/DZiNrVHkbou4+KMtOxFU0wiRMVihcMt4Z3hzi9ATu6Z9LL8J?=
 =?us-ascii?Q?qD1XCdB+tOA9Syz0AuDETRXNawf6Ht6GVFn73b+wvNKCxJlnr57sYNr5tg3H?=
 =?us-ascii?Q?It34WEKUsSrvLFDmqETH0O5Z2RycyK8uk0Nfk8G1rtBPqilkSgqb11QD0ss7?=
 =?us-ascii?Q?cxN3vFLulC07GeiaOZRBV1Safy12JNa0EFuRCbAZ6qhaHvvDj7BYpzun77C/?=
 =?us-ascii?Q?no25JlUiU0JTOHnbVtGKU6ntx92K49u90kgfHdBsX8FOVfoRc7fnljMwzCpa?=
 =?us-ascii?Q?hIBWxw6OGKeBObWDDecdoNlh612QrhY3eKiU0yANyKZ32Zz3/+W2RAJrgRlf?=
 =?us-ascii?Q?Tjuv/9jT/Dm0ouwWSEk7GLBby3768XUoedtm15WseU/Vbhi3uo3WE2JzKODr?=
 =?us-ascii?Q?pqNVNBBAUzqscihFpViLZ0QeVFNg8tLOP89KJs1hU4TcFggKQOCGSa/PXo6o?=
 =?us-ascii?Q?1IU/IO0h8IMYqqBW5C0D+1buTDITJMxRIYNcAFH7e2BffW7EfFfhmMkA6l75?=
 =?us-ascii?Q?ivQmjL/GHcESKkKC+TFVqY6Zj3mgd3J27sZLHmsj2L1cd5m8BsfAaDe1T8FH?=
 =?us-ascii?Q?Mxc18BUjPWuxetVSd4rvFjbV3b2cBOD/2htZLMebOZve3hNcgbbWffV3O9GA?=
 =?us-ascii?Q?w4iUAFeWX5tytkidjSp3QQKjNPOFqXu1AzmV01WQDOQcGCs5B8VXAQB1qYWt?=
 =?us-ascii?Q?9JPD3U+lajhWFXgInKOOcRSCYh/81UO1gW4WYNfl+afexfAinr3MLPzbudkn?=
 =?us-ascii?Q?+XIBLWPLjHuPQngSf3pIRrLY28MnpDRSFJ2FPAe1t1wBjuHemKZAZAT1UyBL?=
 =?us-ascii?Q?iao+SHuM0cZpxdxtcfiY7iKlGs5O89aKwnesVkuPImKu1+nC3QKNmLKZjnMk?=
 =?us-ascii?Q?4m0KK7PuhdM58yBVluZVB6hM6HLI5ajG5T+A0/YjSsrjNe6saJLFobyOY/Sm?=
 =?us-ascii?Q?6c91Rlr+TD+mmq8rsBX3pZLZ6zz91f5NdUDkIIx7XkQFY6mdDg64/HuDfwHJ?=
 =?us-ascii?Q?rHyjD8BV1KzLATiVmYILQq28+5BvHZFNHR9+7yzhVR2ULR7Ieq2EgPIgjO+U?=
 =?us-ascii?Q?1KnI3RVdNNWU/2C5fmqy5KvtMxn+TpwxRYIQ/xLpwgzGgXEIuJPOuE3EqzZB?=
 =?us-ascii?Q?uV/RoSHGoIlxxlLVATilVD6NvqsB/rd2qGP/KVKn2mur7Z/ygdy2mxe/6eup?=
 =?us-ascii?Q?/xmc7vXTmLTChCh5rJnT/x0izqzKKDIdF0Crivcdzun2Lgt786RPJUnW0Rjj?=
 =?us-ascii?Q?it8U+vvOO2AlwtIPnM6wX/SvrDvaJSa4ZYw0hz0PVn+wvHOOIG1wbCvSlt4h?=
 =?us-ascii?Q?9OyJi39Htg=3D=3D?=
X-OriginatorOrg: citrix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 730afbe5-2c1a-442e-afc8-08df5418f514
X-MS-Exchange-CrossTenant-AuthSource: LVXPR03MB989161.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 04:17:08.0857
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 335836de-42ef-43a2-b145-348c2ee9ca5b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: qXjGv0iXEGlYzUfHUwd+F+fyev9Av/qv2Inir6JnVusZ2Qv756HMZF2GeGSWL1A6tqJTwTGDe/ji+h6O8Rnaug==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: EA8PPF220AB47C9
X-purgate-ID: tlsNG-720697/1796617032-F359C6C6-FC3BDF5E/0/0
X-purgate-type: clean
X-purgate-size: 1481
X-Spam-Status: No, score=-9.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Chunjie Zhu <chunjie.zhu@citrix.com>=0D

On 30.11.2026 09:46, Jan Beulich wrote:=0D
>>     * CPUID: report ARAT in leaf 6.=0D
>>     * MCG_CAP: report MCG_CTL_P and MCG_SER_P to nested VMX guests.=0D
>=0D
> At least for these two, I don't see why exposure should be tied to having=
=0D
> nested enabled. Either we can support the features for guest, or we can't=
.=0D
=0D
I only tied them to nested to keep the change from affecting guests that=0D
don't need it, which is not a good reason.=0D
=0D
For ARAT I will try to expose it as a normal part of the guest CPUID policy=
.=0D
=0D
For MCG_CAP I will rework it so that it is no longer conditional on nested.=
=0D
=0D
>>     * Viridian: do not offer APIC register virtualisation or APIC=0D
>>       virtualisation to a nested VMX guest.=0D
>=0D
> Why would this be?=0D
=0D
nvmx and viridian give L1 inconsistent information.=0D
=0D
nvmx_msr_read_intercept() does not offer APIC_REGISTER_VIRT or=0D
VIRTUAL_INTR_DELIVERY to L1, see secondary controls 1-settings, in=0D
nvmx_update_secondary_exec_control and nvmx_msr_read_intercept.=0D
=0D
But the Viridian leaves are computed from the host's=0D
cpu_has_vmx_apic_reg_virt, so on APICv capable hardware we would tell=0D
Hyper-V that it doesn't need MSR based APIC access, and that=0D
APIC overlay is in use, when the virtual VMX it sees has no such=0D
support.  The patch makes the leaves match what nested VMX really=0D
provides.=0D
=0D


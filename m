Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36DA9606A32D
	for <xen-devel@archiver.kernel.org>; Fri, 18 Dec 2026 08:48:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=mgOY50sQ
Received: from list by lists.xenproject.org with outflank-mailman.1539653.1717823 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeTcw-0007B9-EP; Fri, 18 Dec 2026 08:47:46 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1539653.1717823; Fri, 18 Dec 2026 08:47:46 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeTcw-0007B2-BQ; Fri, 18 Dec 2026 08:47:46 +0000
Received: by outflank-mailman (input) for mailman id 1539653;
 Fri, 18 Dec 2026 08:47:45 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Roger.Pau@amd.com>) id 1xeTcu-0007AL-VQ
 for xen-devel@lists.xenproject.org; Fri, 18 Dec 2026 08:47:45 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xeTcu-0096At-CD
 for xen-devel@lists.xenproject.org; Fri, 18 Dec 2026 09:47:44 +0100
Received: from [10.42.69.5] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Roger.Pau@amd.com>)
 id 6b24f324-2eae-0a2a0a5409dd-0a2a4505d666-22
 for <xen-devel@lists.xenproject.org>; Fri, 18 Dec 2026 09:47:43 +0100
Received: from [40.107.209.20]
 (helo=PH8PR06CU001.outbound.protection.outlook.com)
 by tlsNG-c201ff.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Roger.Pau@amd.com>)
 id 6b24f32d-4cb1-0a2a45050019-286bd114bae3-4
 for <xen-devel@lists.xenproject.org>; Fri, 18 Dec 2026 09:47:43 +0100
Received: from SAWPR12MB999315.namprd12.prod.outlook.com
 (2603:10b6:806:560::13) by CHXPR12MB999221.namprd12.prod.outlook.com
 (2603:10b6:610:2fa::7) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Fri, 18 Dec
 2026 08:47:40 +0000
Received: from SAWPR12MB999315.namprd12.prod.outlook.com
 ([fe80::5382:815f:5b37:73b9]) by SAWPR12MB999315.namprd12.prod.outlook.com
 ([fe80::5382:815f:5b37:73b9%6]) with mapi id 15.21.0731.005; Fri, 18 Dec 2026
 08:47:40 +0000
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=selector1 header.d=amd.com header.i="@amd.com" header.h="From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck"
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=wSADYyABRkhRKx5hKcOSHcQzf7YVoaHi5V06A9Qo45CQMrokVEIGGKFdVMfB7ca5cT4R2lhcX3eKGW5t7Z6fesFp9zM2djRi2I7yA4XELNHiLdqJqV8zLDV9XUNZVQkqmH+B5Tw0TW9XTQX8dNVK/0/by67PNwdhnHKcHT+6kp8jE6dgfxTTlGDKEqCu0anE3jmRe723H2MwvHAWsOe7U6sGvx8ukvxFwXpVOFVXH8RdidOqYtN5Tyr2L49+7GtFS8RZD7ZhYsU0WP4amxK+JL74ZV8o9cxaKpnSM4DyYFm3HK7sTu0gKo/6XgGy1yrBNtF1vtO7gXKGgzS3H/rEJQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=JflDTO6mUMvQAOsyFze6vmWWrgc6FwelGBW9Fw64uv4=;
 b=GV2OILHjlG1zzTJ4W5sBK5SC1e+vwVwSgZbI8CkykYQ5aH8KCV00NsIcKeFcJwIoNOdqTPyBOQNMaIFOy0oyrfaUMGHMvUkFEiLNc3/R3PTP5+qcy8ZXoY7B6R1S8VUjNbVNseeCiyN//z8bE5qjJqXd/cxrGRZRDKh0k/eqkXLfrR7ZBktH4VgRk+HyZWGp+KoyKO2kBWgORLRASc8S1cvHe4IUDaAr1mtdnLEvMMVJaOVfHatNMr658+DKEZ8YGeDMXXuJDtact9iCDa+t+6En/2CyQSSw6nrNgRn+sf/615AKMnXS4GEs8ROneOhgz6dIJLaNQ5NWnJGdYgvARw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=JflDTO6mUMvQAOsyFze6vmWWrgc6FwelGBW9Fw64uv4=;
 b=mgOY50sQMdJlFUU+frfAPYRI2lVduLld24VShT0tWjP5llniYELv8X4KMcjhl55w9JkZsHvrOI+3i4M1mu4iV2nh/Z5EGthswopGC7YZWkUbInMharqzO0lLgMKYhOKX1aQOh2V8GqPRs9u15NwrwwuG71kjcQhykvtuKHHgx1c=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Date: Fri, 18 Dec 2026 09:47:37 +0100
From: Roger Pau =?utf-8?B?TW9ubsOp?= <roger.pau@amd.com>
To: chunjie.zhu@citrix.com
Cc: xen-devel@lists.xenproject.org, Jan Beulich <jan@xenproject.org>,
	Andrew Cooper <andrew.cooper3@citrix.com>,
	Teddy Astie <teddy.astie@vates.tech>
Subject: Re: [PATCH] x86/smpboot: mask interrupts via TPR when taking a CPU
 offline
Message-ID: <ayTzKQ2GgIx3U8om@Mac.lan>
References: <20261218031147.85225-1-chunjie.zhu@citrix.com>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261218031147.85225-1-chunjie.zhu@citrix.com>
X-ClientProxiedBy: MR1P264CA0021.FRAP264.PROD.OUTLOOK.COM
 (2603:10a6:501:2f::8) To SAWPR12MB999315.namprd12.prod.outlook.com
 (2603:10b6:806:560::13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SAWPR12MB999315:EE_|CHXPR12MB999221:EE_
X-MS-Office365-Filtering-Correlation-Id: 72650a05-abe9-4637-031b-08df5ce392bd
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|18002099003|22082099003|10067099003|261022105027099003|261026140227099003|261026121527099003|261022075727099003|261028144727099003|261021121427099003|261021123027099003|261102123227099003|261009223027099003|6133799003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	0jzsq9Jrk3r1Zi5iu84n9G12+uVjd0YdMx0xGXpC171X9wbxKtU7x62DtIbO3dl1BYbTXHCzN9QUWeEGGMFt1pFHui39/zooyakrltiq4G0bNwEOS8+byn+91IMICxSvwtuKkdvJtp619FoM3TJnQgQTQrW0+7dpc2HQOEFXVkV66049HMr8xUm20ylgsKEtjDj2/h5783lAn9ANMvaVEPo+DFxiI5+A/AQ8LKtNW1kn6kjR29yfP4Vn7DilubxHQMFMVCHk9MV7uGWPvTvHmw0GLVNZaEkg4Mf+5JjeQ1jV+G+A/WJLZDwQ2ZF3lbXtmZdh5HiiFjrbepfpwaowV+lstDv36ldBpe7Nx7vLAgPgrS49vnxADbKIii2j/xswJUBeosDFAVrWAXemyhZhfqSQOz7NfgZYa00OzGIMkRyqvsN/EGU3GuNQ4cgRxOkp6mHa1+oWKZs123RUrzMtBztV+WcBE4Oj8gtip7GMltKtaU1Em9m52OuePDOKK+qmVgVmKllugBVaqivLV6oO9tSFqT8sUOX/bxTddBLyJN/BZQglKuDU/OCwhM5u/VQfU5Se0S3aZc8rXuYz7FdOgMWXofKxYG4vmFtWJ2/0uCRaB0F4Bdee8daUN5snd3cfNIpWgfUbMKIe3lYsbNA2aXFBV2CZwZ2MYX+zGeOtc14=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SAWPR12MB999315.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(18002099003)(22082099003)(10067099003)(261022105027099003)(261026140227099003)(261026121527099003)(261022075727099003)(261028144727099003)(261021121427099003)(261021123027099003)(261102123227099003)(261009223027099003)(6133799003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?eUcyaGlsVW9WSXJmTGEyQzBnTmtUcHRuc2NRMlpjMWJIVC9UUmtRdi9VRGZP?=
 =?utf-8?B?b1pleE4rWitoRWdXTTJUcHpBcDF3UVFmYVpkZlUreEVVNG5PV1JpclVCVW1q?=
 =?utf-8?B?RTVsanV0N0JnRFBTS0xFaDhicXVwRWxhaVlvaThHWERTdGhWL0FwRjlNTVlv?=
 =?utf-8?B?TXhySDBqM3I4Y2dQSy9JWkl0V2lCMVdYQmdGck9qZWNQYllYRzdGc1BZWmdu?=
 =?utf-8?B?ajBtMU1kQUtFbTdzVHJtUWoyMkEydkwyOXRmY2VtM0dmUHNScG1CUks1Qmt0?=
 =?utf-8?B?ZGtLblBkRVpzRm5LNVM3KzJpSTNmM3N0U2MxL1BhMnVXalNXaHpkNkdDUEhw?=
 =?utf-8?B?WGZzakJSd0h5MmxycFpqVTZveFJWZHFCalZlKzd6WmN0R2lNTmlSc3ZMOTlQ?=
 =?utf-8?B?L0U1YkhLV20xdjZmOUx3QlpWck05OUFWR0E3YmV4d3IvQ01zWjN0Q2xDbld2?=
 =?utf-8?B?NEw0SlhWeWtpWVlNK0NDQTExQ0sxakdDWUljcFBEZm51YnBsYkZrcHgrOEds?=
 =?utf-8?B?L1Ztd3d3YkRyL1VRaWZtazg5NjlYMzBUNVhHWjJuRzkrbVpHSjk4R0VpVjQ4?=
 =?utf-8?B?bkNvMWxYalFvdTFhL3dUSTZDTzlIUWc4dWo4S20zSi94WnJVYis2anN4d0ZX?=
 =?utf-8?B?SjZWRWVQSlNWUVpscmZIVnFxQ05GaXFuVTRFaVZncVg2OTVWVGZTUDkvMVcv?=
 =?utf-8?B?YlRTcGZkcHZrTlhpSEpMRWJLN2wvMUxNQ1crcjhVbXIrb2dBTCtVcEJ6dlp3?=
 =?utf-8?B?OHVLWldEMzVnN1ByaHFXSVgxZzErTi9uMnVvU09nU2VNaG03bkxLemlNeU5p?=
 =?utf-8?B?VElsUzBEVFB0MDdmUG8rZkV6dm9jQm9leVJWU0xWRENHSTNKSlBCdUxEL1Y4?=
 =?utf-8?B?V2RwdlR4UkZPQTNrQmx2R21ZNldKY1Vud1VWMTBLdVhhU0ZvUWx3WEhISXND?=
 =?utf-8?B?a2MrTmIwQ1dTL1d6Z1JVMzlxbWNXRnVDMG1ERzZ6QmxVUWU0eWNsSGdBcmpQ?=
 =?utf-8?B?eDBJM0FJN28zRERIdHp6NUd1dmdVME4xZUhnaTZrRlBoeWRMaTB1ZWFnbk1T?=
 =?utf-8?B?bXNsS0dNT1A0Q0pOcDVSZldYYytoTmtEU2llWC9wb1JVSTlCamxTNEdMdFRS?=
 =?utf-8?B?THFMRnlrMkpLcmNRVVZUeVRYcGNEdXVBUnRZTUorRU8xdWVNdytWeTRNYkxR?=
 =?utf-8?B?VVYrRGhWMlMyWExnUE5IUVNxdzJCVnk3THFNQTlqTEZuRDBvaXRvRDl4cnd3?=
 =?utf-8?B?Zm5LUHJiWSs1ZDdoejdXRkNZZDVBeElDQVE0RFF3bFF6S2s1UExvR3lQcHI5?=
 =?utf-8?B?K0phMWlBOUs3MDRtK3VXZDNneU9TVnBybWhMbkRTN01iSXdyV1BTQU10UDhG?=
 =?utf-8?B?YnIwWWZ2bTNJcEtranV0b3ovalJpV29kV3lWVWI5NWF4UHZGNHJuY1dSUnR4?=
 =?utf-8?B?dUFvRXFXSmRSa3NLTTl2SFl1Y0hnT2pqSXlKMlZBQ3dVMWN2bkJIYkZOTUEz?=
 =?utf-8?B?d3BrcVlRSDV4eDMxMTdicUQ0NVVCRUplZEVwSXZtOW5XSkdnLzNHK1kzZEZh?=
 =?utf-8?B?NWhaTXJnS25acjd5SEIxeFJuaTVJYUxCM0pjVTJaZ091UzJPdzEvbEQ3WFZF?=
 =?utf-8?B?OU5JdWVFVThmckVYc2NjOXJseGJBdldqcTRXSVRrcDlsbUZIYlFNSnphd25Q?=
 =?utf-8?B?clY2MjdPMkZVT2M4M00vU0tGR3czVDJYT3pmdW04YUF3TC83NXdWTkFaeHdX?=
 =?utf-8?B?Uk4zNFVSblVpMWtxV1c2TEsyZVM0U0hDWWVPR25ydjRFZERZS0NkY2NSZWI3?=
 =?utf-8?B?cTdGVWltUE9jbGdkYlQ2WFhJTEFrbVVuOG54dzl6Q1lRUTMrT3hGUW90RlJr?=
 =?utf-8?B?NGZXa041cGNDVzhVVE9oNVNUc1YvNk5LQzdRall5TVduWWI1NkVLVVFuK1NY?=
 =?utf-8?B?V3pDZm1xTHprZzJ5MWIyQVM1RTNZeWNjZEYya1RMb2JST2cweTRDemFvcjlY?=
 =?utf-8?B?Q0MydG1tL2M3cGx5L0orY3UxK0drcHNpZDVISWdEME91eXovTEdLNFVaSWVH?=
 =?utf-8?B?bFMvSTU3NDRiSVRCREEwZVBTcEwxbStUSFhWc3AraUplM3l4aHFSMmZLKzJP?=
 =?utf-8?B?TlNNeUc0emRKUlZGQkJNN3BDTVJYTWRLT1NEYlBjcFFkU0xQUFgybC80b2w4?=
 =?utf-8?B?a0FMQXB1RENxdW8wb2x3WHcvbTBlV3FPSWZHUDFWMHdSdjByWGNXanJ2bUNO?=
 =?utf-8?B?dEV2U1JzTG5PYnBJMEVwR05kOUwrYWI2S0hpbmR2RXB2bjJqUFh1VUFxSGJr?=
 =?utf-8?B?eUd6STNTZldsaGp2Q202OHVPbG1CMExVMFB3Y3ZDNHU5bHU3aHgwdz09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 72650a05-abe9-4637-031b-08df5ce392bd
X-MS-Exchange-CrossTenant-AuthSource: SAWPR12MB999315.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 08:47:40.0962
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: n78Hf7CsI+g2+ArIoHL+WF1Qf5jHEDdOt1x8X2MSzCUvEId7DBj/r68qSmZMmHGZrKulE4AgCiGZvcGtlhzYKQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CHXPR12MB999221
X-purgate-ID: tlsNG-c201ff/1797583663-F429B2A1-39A898A7/0/0
X-purgate-type: clean
X-purgate-size: 4044
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 18, 2026 at 11:11:47AM +0800, chunjie.zhu@citrix.com wrote:
> From: Chunjie Zhu <chunjie.zhu@citrix.com>
> 
> After __cpu_disable() returns, stopmachine_action() re-enables
> interrupts, and the CPU goes back to idle_loop() before play_dead()
> disables them again.  If the stale vector belongs to a guest IRQ with
> ACKTYPE_EOI (level-triggered IO-APIC or non-maskable MSI), it gets
> serviced in that window.  Interrupts that arrive after fixup_irqs()
> has checked the IRR are serviced there too.  do_IRQ_guest() then
> re-adds the CPU to action->cpu_eoi_map and pushes an entry onto its
> pending EOI stack, after fixup_eoi() has already cleaned both.  The
> CPU then dies with the EOI still outstanding.
> 
> When the guest later EOIs the PIRQ, desc_guest_eoi() sends an IPI to
> the offline CPU, which triggers:
> 
>   Assertion 'cpumask_subset(selected, &cpu_online_map)' failed at common/smp.c:54
>   on_selected_cpus+0x9c/0xd4
>   desc_guest_eoi+0x162/0x167
>   pirq_guest_eoi+0x29/0x35
>   do_physdev_op+0x63e/0x144b
> 
> On release builds the IPI targets a dead CPU instead, the LAPIC EOI is
> never issued, and the line stays stuck with Remote IRR set in the
> IO-APIC.
> 
> Fix this by setting the local APIC TPR to its maximum in
> __cpu_disable() before evacuating IRQ and EOI state, with interrupts
> still disabled.  The LAPIC still latches incoming vectors into the
> IRR, so the IRR checks in fixup_irqs() keep working.  The CPU just
> can't service any maskable vector from that point until it reaches
> play_dead().  NMIs and #MC are unaffected.  The TPR is reset when the
> CPU is brought back online (INIT and setup_local_APIC()).
> 
> Fixes: e2bb28d62158 ("x86/irq: forward pending interrupts to new destination in fixup_irqs()")

Hm, I'm not sure the tag is very accurate.  The race was already there
before this commit.  The change just made the window possibly bigger
than it was before.

> Signed-off-by: Chunjie Zhu <chunjie.zhu@citrix.com>
> ---
>  xen/arch/x86/smpboot.c | 16 ++++++++++++++++
>  1 file changed, 16 insertions(+)
> 
> diff --git a/xen/arch/x86/smpboot.c b/xen/arch/x86/smpboot.c
> index cc542ca233d2..4898ea4da31a 100644
> --- a/xen/arch/x86/smpboot.c
> +++ b/xen/arch/x86/smpboot.c
> @@ -1353,6 +1353,22 @@ void __cpu_disable(void)
>  
>      remove_siblinginfo(cpu);
>  
> +    /*
> +     * Raise the TPR to block delivery of all maskable vectors on this CPU.
> +     *
> +     * Once stop_machine_run() exits, stopmachine_action() re-enables
> +     * interrupts and the CPU returns to idle_loop() before play_dead()
> +     * disables them again.  Without this, a vector still latched in IRR
> +     * (fixup_irqs() only reads IRR when forwarding) or arriving late could be
> +     * serviced on this now-offline CPU, and do_IRQ_guest() would re-add it to
> +     * an ACKTYPE_EOI action's cpu_eoi_map after fixup_eoi() has cleared it.
> +     * A later desc_guest_eoi() would then target an offline CPU.
> +     *
> +     * The TPR is reset when the CPU is brought back online (INIT and
> +     * setup_local_APIC()).
> +     */
> +    apic_write(APIC_TASKPRI, APIC_TPRI_MASK);


While I understand that this fixes the issue, I feel it's a bit fiddly
IMO.  The most common approach would be to ensure interrupts are
disabled after fixup_irqs() is run.  That however is not trivial to do.

It also raises the question about Xen partially dropping interrupts.
Any interrupt that's delivered after fixup_irqs() stays in IRR, but
it's neither serviced not forwarded.  Maybe a better approach would be
to introduce forwarding of interrupts from do_IRQ() itself, and
possibly remove the forwarding done in fixup_irqs()?

That approach would strictly rely on interrupts being enabled _after_
fixup_irqs() has run, so we would need a comment somewhere to state
enabling interrupts after fixup_irqs() is no longer a side-effect of
how CPU offline is performed, but rather a requirement.

Thanks, Roger.


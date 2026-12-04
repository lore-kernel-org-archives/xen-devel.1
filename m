Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E1E9606A322
	for <xen-devel@archiver.kernel.org>; Fri,  4 Dec 2026 10:50:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=VEsayHXe
Received: from list by lists.xenproject.org with outflank-mailman.1514078.1705413 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZQrg-0004Y0-00; Fri, 04 Dec 2026 10:50:08 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1514078.1705413; Fri, 04 Dec 2026 10:50:07 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZQrf-0004Xt-TP; Fri, 04 Dec 2026 10:50:07 +0000
Received: by outflank-mailman (input) for mailman id 1514078;
 Fri, 04 Dec 2026 10:50:07 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Roger.Pau@amd.com>) id 1xZQrf-0004Xl-5z
 for xen-devel@lists.xenproject.org; Fri, 04 Dec 2026 10:50:07 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xZQre-004qtS-CJ
 for xen-devel@lists.xenproject.org; Fri, 04 Dec 2026 11:50:06 +0100
Received: from [10.42.69.10] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Roger.Pau@amd.com>)
 id 6b129add-2eae-0a2a0a5409dd-0a2a450ab2ca-2
 for <xen-devel@lists.xenproject.org>; Fri, 04 Dec 2026 11:50:05 +0100
Received: from [40.93.194.44]
 (helo=SN4PR0501CU005.outbound.protection.outlook.com)
 by tlsNG-4011c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Roger.Pau@amd.com>)
 id 6b129adc-f2d2-0a2a450a0019-285dc22c047e-3
 for <xen-devel@lists.xenproject.org>; Fri, 04 Dec 2026 11:50:05 +0100
Received: from SAWPR12MB999315.namprd12.prod.outlook.com
 (2603:10b6:806:560::13) by DS0PR12MB999266.namprd12.prod.outlook.com
 (2603:10b6:8:426::5) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Fri, 4 Dec
 2026 10:50:02 +0000
Received: from SAWPR12MB999315.namprd12.prod.outlook.com
 ([fe80::5382:815f:5b37:73b9]) by SAWPR12MB999315.namprd12.prod.outlook.com
 ([fe80::5382:815f:5b37:73b9%6]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 10:50:02 +0000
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
 b=GL4KXM67GB4n2cXQpNc6CXDGIKb86+5XtHCsk9Yxeca3g2T/uZFy00Clf4/h6rSw68SQwPW6lxGlS8KifL2RtHvv9An3zugl2VSYIiX90N8YA4kAKhDSQAkR7sP0kUcjClvZz4mLYVyrc5huZPNAm926w1B/znIQaz8Zxk1n5/rJ5a4aaXF8+mKXKNFreq723Hy7Zyj2CgYZG68dXtTgkOoExH5mtkpsu6Sd3MKxTuWEHRWoIT7JHyaJhVDc8QcuEk8JvWANi1CGtHaHwV+C7bNdnCZaoFAL/zFWypT2AN8UgRjgB+cYoi3bIQ+vVXGgm5N6H/rruQHyEhmNWgu65g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=irW8R2msjSsWU+O8KoiGqjxwuozKbpQJkXs+JKSpmns=;
 b=XcbfkbU0khKwaZzLntWutgYqLixS8POKw8ZT4dXFtvdjIHpY+EbuIyEJXgv2Qc4nLVVc3FK1V3SXHcvw82P3ZeY7uVB6MTMOUmllWWrV9kvjBxbT2Y5KaFZtydm7JWdMo3eq0A7aAjWOHYd+yQZXxKPN6b90z4TDFQT2pB0I3tnSm0T+obexCanSZsvLFA20L9cIz2XdYaOzkCBtbi9w7rGDVsKCjiO5wBmWBx7EA1eCxG47XNMcaCPS5ktXI9/SV4/CQxeZJI4iEYBCzTn+ZV1NfHog0rH30G0Pq587OLZs8/sFRcc/VuKJqY1rK63tHSWJpeg3CbNG2fwJ1b0GRQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=irW8R2msjSsWU+O8KoiGqjxwuozKbpQJkXs+JKSpmns=;
 b=VEsayHXeUQ0g/KL6T+FGRhhmvC6peTivsjHbn++iy0MxE19E/T7JF2d5HcR7QjmoE1Dap+AFuiQy3PyjZwhUAJdN4hm3bleVByAVHdsZbMCF6dYA/5N/J7cbz2YywZZ7UVAVsmneocJdqG8n+/5SCLYjG62KnI70/5RlRUU/NCk=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Date: Fri, 4 Dec 2026 11:50:00 +0100
From: Roger Pau =?utf-8?B?TW9ubsOp?= <roger.pau@amd.com>
To: Andrew Cooper <andrew.cooper3@citrix.com>
Cc: Baptiste Le Duc <baptiste.le-duc@vates.tech>,
	xen-devel@lists.xenproject.org
Subject: Re: RISC-V bugs from scanning
Message-ID: <axKa2Eytrwn6HLq2@Mac.lan>
References: <fcc19409-9a60-4ff9-b420-c90f3c117508@citrix.com>
 <1796379238.8631fc262581453bbf619ec5b2062170.1a2408bdf9b0003875@vates.tech>
 <1deb05d8-0fea-4bc2-b5c4-d4df7c030b73@citrix.com>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <1deb05d8-0fea-4bc2-b5c4-d4df7c030b73@citrix.com>
X-ClientProxiedBy: MA3P292CA0006.ESPP292.PROD.OUTLOOK.COM
 (2603:10a6:250:2c::14) To SAWPR12MB999315.namprd12.prod.outlook.com
 (2603:10b6:806:560::13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SAWPR12MB999315:EE_|DS0PR12MB999266:EE_
X-MS-Office365-Filtering-Correlation-Id: a31c6639-3f28-4dc4-8031-08df51f45949
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|376014|23010399003|11063799006|4143699003|261009223027099003|18002099003|22082099003|56012099006|10067099003|261102123227099003|261021121427099003|261022105027099003|261026140227099003|261022075727099003|261028144727099003|261026121527099003;
X-Microsoft-Antispam-Message-Info:
	18s6w2sYjsoR6TsorpK9bq+0zefZUDn12LzTsIGHn0y78v6G1t/DOMPFiVgWudMs8bVKXZQcWS+UZ0QtEzQK18DBjmrq90wKtkQb6CdN2v9bNWniGyQuUNMq5TGKaLBwkrHE4O6T0Kl71ujm7NxuUiMxTmQ5fMPykVhS+5wuA/I+C+OcWt26ErKVv25R0u3570cLtxSktqdbXhJ19+coaegUggTqVxKkdrhHHYds93EUsufMOdVOqS/3Gv5AWwi9ZWiZlSGIEtu3tF3PljrewugrsIVevNJGNHuo6QkhsHMCV2L9rBwRatuDMaYgQfjIp9S2ocCcb9zg1Aki6R8m6+L1NVbGeHsbp57rfzj3natHSyvI0RqZ/wCYtFGfactAsARYJKeyEI4jNCseEMWgyXh/QrOCxOUvzsQ8HBb6Aynh3JuUh+FGKbFLNCFbKx3LQ9k55pzH6ScwQxB+dHftq31UECbf0D2nACtZ2jFi1Uy+1rv8OodGE/nQA6xgESt458wjAngemFWm/A2O35Y5DrBGmNaCVT+14MHfQT1hkpYVixavCH6Cm59AMaxKjrZv5wcrYSeiZ1rFW42WnscJx3wIT1cHVfdIf3GPbx9lLE+J1SekICwn89Do7iJ9ve7A
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SAWPR12MB999315.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(23010399003)(11063799006)(4143699003)(261009223027099003)(18002099003)(22082099003)(56012099006)(10067099003)(261102123227099003)(261021121427099003)(261022105027099003)(261026140227099003)(261022075727099003)(261028144727099003)(261026121527099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?Qm9YbTBrTjNXNUgydTNjWG5jdnVXYWhyNDBRam1PenlEbzg3bmp0Smt6K1Yx?=
 =?utf-8?B?bHFqWmtDand2amF6VWpTUWw0VCtxZ0ljTHk1Qkh5WHNsYUNFckFieGRVZHVo?=
 =?utf-8?B?WjNwNGVpMlVObCtqVEUrVmF1ZFZObUtTQ3dBWGQ3cHg3V2VvbzdIYnY0QS82?=
 =?utf-8?B?ZGJNekgzZVZaRUFrR1Q2ZzRNNitlTGtiMDFHYUlnUFQyRElkQzZvd3cvRWxi?=
 =?utf-8?B?TnpGYUFTRXJjYjF1Z1dKbnM2U21XY00wU3NHQkdLZm5wR2lyYmFGV3pnU2ZY?=
 =?utf-8?B?NEdwcWh3WGZYd1ltWXhjNTVRMXYrbUZZajlFTnZHZmkwNkJpTXVCVkN2T1Bi?=
 =?utf-8?B?bkZUSGNwaFlFdVF0TXBtUFFETG9XcFJsREdLSFZGUCswc25VeUVvcldKdzNJ?=
 =?utf-8?B?eFZYK2J0R2VyaC9yYjRZWFNyaHNObjJsM3M4bXN2Q0RINUxMUHR6eFY5VFJR?=
 =?utf-8?B?SFFjY25taFcrTVB0dmticnNtN0hibnJwUklGYlFKK1BNQXErQVlKcGJHTGJs?=
 =?utf-8?B?aDRPUXgyckVpZ1VpblBibXE2L2hJWFhzZHc0Y295Qno1a1JEQXVCNTlXUHZV?=
 =?utf-8?B?MTJZeExCWVNGdXRzWHAyWHdUT0dKenlxVDdoV05DUDJ0S0tWdzRJaHNmak1V?=
 =?utf-8?B?WjNEUFZNMHRQTUgyZ3hqSlZ0WGhFd091NUFNSHZpaGdNNDErOGQzejl4bzNT?=
 =?utf-8?B?OXd5SkVJYXVwQmp0RzNNaDgwcUI5RXhHZ01Cb21TKzRWMEhoYS9xdVQ1WEtT?=
 =?utf-8?B?V1dWWE51VjhoWGhYNkREcWo2Y3R4ajk1bW91VE1ndjNnM0k4YUY1MmlIUEg4?=
 =?utf-8?B?UGZHa0hrZTB6c1Q2STlZcDMwYm0zNzJHRHlHcEtlLytrV3pzK1Z2N0d6bGY0?=
 =?utf-8?B?Sy84VEkraHVmUUdQd2lqNmlqV0t6MVRuMkJjdmRxNXY0ckRSakx5WWdQVlRY?=
 =?utf-8?B?VUExUC9majYwTmcxdExhMXdWbm5GNFk0NXZFQ3Q2cHNnSUVPSi9COXhRdGR1?=
 =?utf-8?B?R1JQOXFOcVc2aFFPRmVrMWNUWDlrdUd1bjZ3ekhkOU02Zm0xbVJEUExVUWo1?=
 =?utf-8?B?QzR1N212NHBhRkt6YUNDUHREQVBQdUtiOUNCSm1PVGNEdHh2UWF5K3lpaWJL?=
 =?utf-8?B?N2pWTFI2T1N0b3I5UXBPMTE2ZmJ5V3RUTy9PdWVuWFFzcDloSmlQWmtOWGln?=
 =?utf-8?B?cUltaDJkbUMyM1Q0RDFDQm5Vd2pyOVg1a1JmN1RzM3c1VkE0emEwc0NCRG1E?=
 =?utf-8?B?b3BJUmVxSnd5VWJneGhlRHVUWW1zK3hWNm9JOHlUblJaMTFVQzVUUG41MGY4?=
 =?utf-8?B?QkQwYjQ5VXcvWGlBYVhXSFRuVzZJbmoxVzIzeUV0Nk1CS2oxM1hqU3dKVDR3?=
 =?utf-8?B?SnJ2eEl2YXNZdUdLNFEzUEUwSTIvTjZXeDVLZ3hLY2k1M1F3SjQ5cGxjak95?=
 =?utf-8?B?N2hEQXk3N3duUzM5Uk8vaFJkYTZRSjRzSG1FWjJRbjg3TU14dHN1d2hKRUhw?=
 =?utf-8?B?dVVxNTRsM2FaUTlMSUxJang4alJtQU9LdU14V2dwc1RFR09rUVVSNDFuUHVs?=
 =?utf-8?B?ZFhJT1JSblBSaSsvd1IrNGNkYk5Ndnl1anVBSkZvdHVCcmFhUXlJSi9WclVy?=
 =?utf-8?B?Sk9QUXF3UDlucW82QkdZOFo4dXpYM0ZZYUgwSys5K1JBcXZVY0JsYWpMYUp0?=
 =?utf-8?B?a05wS0YzTS9oSWxGc2MyZndqanVKcERtQTFHRU95QkJzZXFoVndKTHFoSmxL?=
 =?utf-8?B?Z2EzeXhwZlJVS2pPcTgrTzdEMjdsTGFpNStrSFUrb0FwL0xmMmo5QUNSSi9m?=
 =?utf-8?B?SWxSYXFIOHhKRHNoMm02bTJUV1pHdE95MHF5NStlRmpZakJkWUU4OVQxRWI2?=
 =?utf-8?B?eTlDc0ZzRy95WHNBbkRCS2h5amt1c3dIUDVKVHQxT2VtazZtZE9ZeE1jVWxU?=
 =?utf-8?B?VG04bHg5cFZYM0ErS1piMTd3eHlzMFo1dWVURFBERUl6ZTZURmdLUFV2UWkz?=
 =?utf-8?B?ZVlPRVpiVjNXQ245bG1PSWE1S1JubU5qZzljWC82MUtSdmlDRVFwZEcxSE5F?=
 =?utf-8?B?UmRXcVBEbXFlT2d3OC8vN1R6NjBiT2ZOMnI5UjgySFZoOXRzTVdOZllvWHNY?=
 =?utf-8?B?VEFiclpOSjQ1cUJxeXFla3diVU1mMTlqb0o4VnhrWWl2UDNXMHFPWUZVSlYx?=
 =?utf-8?B?SmkvazJzTlY3L1dpRXJ0V1BRUjN6YnNaWEs1dTB6dEM5VWkxMW9HTmVIZXRH?=
 =?utf-8?B?Nk9tS0pTd0VpT0lMaEFWRm13NlRzVUFSMmlxaDFrZWI4K0YzMHZGS1ZSejhW?=
 =?utf-8?B?VWRzSGp1aVlHbGpmTnZyN0d5OVA2dk1kMmFQdkl1RDk3M3JYQVJwQT09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a31c6639-3f28-4dc4-8031-08df51f45949
X-MS-Exchange-CrossTenant-AuthSource: SAWPR12MB999315.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 10:50:02.3655
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Uv+KJm1XVNi9onGKeahDT6iAsAibkSFLqcyYXSGCS9GuOJyEQ2sldYMBc2Z4JjMlEpeyBVEzghuhkOjw/o8V6w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR12MB999266
X-purgate-ID: tlsNG-4011c0/1796381405-4BAD4CFC-5AA2A87C/0/0
X-purgate-type: clean
X-purgate-size: 2495
X-Spam-Status: No, score=-11.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 04, 2026 at 10:21:12AM +0000, Andrew Cooper wrote:
> On 04/12/2026 10:13 am, Baptiste Le Duc wrote:
> > Hi,
> >
> > Thanks for the reports. I created according public issues on our gitlab
> > olkur/xen:
> >
> > 1. cpu_khz becomes 0 for a timebase-frequency below 500Hz (medium)
> >    https://gitlab.com/xen-project/people/olkur/xen/-/work_items/67
> > 2. IMSIC device tree properties allow undefined shifts
> >    https://gitlab.com/xen-project/people/olkur/xen/-/work_items/68
> > 3. IMSIC MMIO regset validation is looser than the former exact-size
> > check
> >    https://gitlab.com/xen-project/people/olkur/xen/-/work_items/69
> > 4. p2m_set_type() swallows a failed metadata page allocation
> >    https://gitlab.com/xen-project/people/olkur/xen/-/work_items/70
> > 5. paging_ret_to_domheap() returns success when the pool is too small
> >    https://gitlab.com/xen-project/people/olkur/xen/-/work_items/71
> > 6. total_pages counts only the free pages of the P2M pool
> >    https://gitlab.com/xen-project/people/olkur/xen/-/work_items/72
> > 7. hartid_to_cpuid() matches pcpu_info[] entries never set
> >    https://gitlab.com/xen-project/people/olkur/xen/-/work_items/73
> > 8. APLIC source number check off by one, source 0 not rejected
> >    https://gitlab.com/xen-project/people/olkur/xen/-/work_items/74
> >
> > They all carry the SECURITY label, so the batch can be found here:
> > https://gitlab.com/xen-project/people/olkur/xen/-/issues/?label_name%5B%5D=%F0%9F%97%82%EF%B8%8FSECURITY
> >
> >
> > Anyone can pick one up: assign yourself, then open the fix MR with a
> > Fixes: trailer and link the issue from the MR sidebar.
> 
> To be clear, these were found by scanning the security team did.  None
> of them are security issues, because RISC-V is still in development,
> which is why they're fine to be out in public.

We have done no analysis of those.  Just from reading the title some
look like they might be security issues if RISC-V was security
supported, others would be plain bugs.

> As they're suspected bugs in staging today, if fixes appear, they should
> be at the top the upstreaming priority list.
> 
> If it were me, I'd use an "UPSTREAM" label or similar.  I think it's a
> better fit in this case.

Yeah, I would avoid using the SECURITY label for anything that's on a
public issue tracker: that gives the wrong impression that Xen handles
security issues in public.

Roger.


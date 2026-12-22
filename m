Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C174606A31A
	for <xen-devel@archiver.kernel.org>; Tue, 22 Dec 2026 11:29:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=yHBIDxmL
Received: from list by lists.xenproject.org with outflank-mailman.1544982.1720114 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfy3H-0007hk-PA; Tue, 22 Dec 2026 11:29:07 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1544982.1720114; Tue, 22 Dec 2026 11:29:07 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfy3H-0007hd-Ma; Tue, 22 Dec 2026 11:29:07 +0000
Received: by outflank-mailman (input) for mailman id 1544982;
 Tue, 22 Dec 2026 11:29:06 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Roger.Pau@amd.com>) id 1xfy3G-0007hW-Fa
 for xen-devel@lists.xenproject.org; Tue, 22 Dec 2026 11:29:06 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xfy3F-00CYTN-Ow
 for xen-devel@lists.xenproject.org; Tue, 22 Dec 2026 12:29:05 +0100
Received: from [10.42.69.7] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Roger.Pau@amd.com>)
 id 6b2a5eec-bab6-0a2a0a5309dd-0a2a4507ec7c-44
 for <xen-devel@lists.xenproject.org>; Tue, 22 Dec 2026 12:29:05 +0100
Received: from [52.101.53.33]
 (helo=BL0PR03CU003.outbound.protection.outlook.com)
 by tlsNG-ef75cf.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Roger.Pau@amd.com>)
 id 6b2a5eff-b4ea-0a2a45070019-34653521834d-4
 for <xen-devel@lists.xenproject.org>; Tue, 22 Dec 2026 12:29:05 +0100
Received: from SAWPR12MB999315.namprd12.prod.outlook.com
 (2603:10b6:806:560::13) by CY8PR12MB8241.namprd12.prod.outlook.com
 (2603:10b6:930:76::10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Tue, 22 Dec
 2026 11:29:02 +0000
Received: from SAWPR12MB999315.namprd12.prod.outlook.com
 ([fe80::5382:815f:5b37:73b9]) by SAWPR12MB999315.namprd12.prod.outlook.com
 ([fe80::5382:815f:5b37:73b9%6]) with mapi id 15.21.0731.011; Tue, 22 Dec 2026
 11:29:01 +0000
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
 b=G9ythRAvkrSfbel5duVx4Y5l+aOTaFfB1bcqOEm5PPhVtCr3Ggn2zYk1TQpd6I4LTXXtbz5+SsQbyELq903nbVZC891r790PUtTPlErsgOldum4z41beh3GJpJmllBnKQNBO0JFoFT7p3Nmfwumgex2qW35zz64bcFJ5eISXm9y9X0R72vkUwtd7A93FvJr139LG2x4vODn2Og7YMk12D6pX+r8fIxKrLUpXaM9Uq9P/sI3D5SirBP6WR/a6A33e08wqrsCdq5lF+8yOKNGtNEvmMtglv7AQlDoH9dftj0eeaz0ZZhBLdpMcihAhRsrq+zfE4FihmxQiHEQ/hBqLAA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=6vmkyb4zPSA2GyUApxxUObhZOmsKnYHngvfcYYd4Mh4=;
 b=hTy6nu/DDUdF7Dm+f9DD1QqsDxKf4Djyco3UQV531QeiNVS+IdORUz3o6ZXi1cYsRpxmESUcuSUmfTb9Hfq+3+lBbRrjVywkvmbaFgX602DY6QIovVnAtCEIK6x39VNvAK0qQ1T8+4EXWHWet1jq72pJ0M7hAwkfYgqpfZ6rMUK6C8kSNfVvtiHBsiR6QFxhBd0iRu8s+4RzVhJa/SLydqgHixjzYD8r4/gmwg77QvLkkQgdh9fIHNZarqUWU48UV1DFj0oE8deaGIE3NnaRbuw6aWRPQB7g/ypArIqQLHL2wNDwhp70qjZ0XwyS63cqtBhzlFR6hyg9mjLxn/c4jw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=6vmkyb4zPSA2GyUApxxUObhZOmsKnYHngvfcYYd4Mh4=;
 b=yHBIDxmLN+KBxAt5EhX2rAmrVtOvG+eJPmMKBl6TvNZ130QUx0b6jcPelr/CuaSKYknxCWDx3uemlizkKQ/wyqy09/cNAryCyrV6cWmyR5+1WVWqzNvVLKpsEpdtZO91DRj50Yf/AHgCNhka+3Gbw7fp1gJlmKcHzbYhI8LKimc=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Date: Tue, 22 Dec 2026 12:28:59 +0100
From: Roger Pau =?utf-8?B?TW9ubsOp?= <roger.pau@amd.com>
To: Jan Beulich <jbeulich@aol.com>
Cc: Anthony PERARD <anthony.perard@vates.tech>,
	Andrew Cooper <andrew.cooper3@citrix.com>,
	Michal Orzel <michal.orzel@amd.com>, Julien Grall <julien@xen.org>,
	Stefano Stabellini <sstabellini@kernel.org>,
	xen-devel@lists.xenproject.org
Subject: Re: [PATCH v5 2/4] xen/pdx: handle an empty region as the page at
 its base
Message-ID: <aype-xdrxvkBWGCY@Mac.lan>
References: <cover.1797869501.git.roger.pau@amd.com>
 <8467288b33f7ae9d197351fa175c72079f345d7e.1797869501.git.roger.pau@amd.com>
 <02df8eed-6356-47b2-8f34-545edbfdd62b@aol.com>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <02df8eed-6356-47b2-8f34-545edbfdd62b@aol.com>
X-ClientProxiedBy: MA3P292CA0052.ESPP292.PROD.OUTLOOK.COM
 (2603:10a6:250:48::8) To SAWPR12MB999315.namprd12.prod.outlook.com
 (2603:10b6:806:560::13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SAWPR12MB999315:EE_|CY8PR12MB8241:EE_
X-MS-Office365-Filtering-Correlation-Id: 774c78e3-67be-48f8-7be2-08df601ec732
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|56012099006|4143699003|11063799006|18002099003|22082099003|261026121527099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	OFyZ/YZ+ukLZ2ARFecak1WBDc+rPMdSkLJFscujtLaFuqzvnQG3PrXaKvxEGqIG6ZUvyZw6al/oFpEsts/hcJSKxO6mmu1YztJzifiEJm+ZAOLCI/0p/jEM2OYNP2hw9vvGPgcrIzSSJUYJm+aCNgvoo9ldeikuPKbu2103byd56BdbunDUoUDFGs///Usri4I0aNCZXlxvW8FkgR17f0r0zMQt1QRpfMbKBUaz0P0qV7TfquSpiSGUDxL3FcaSvL41TAPKqHpZV/j76iFFcSswhii9Rmn9ghzwj09zuXLKNWm6f7V89PmJkKkd4T1Q+8XqFfXwrF3RNqPYBTcTLvC687lF/1byNZYaWxtLah5w8cd1RyCpXPWYKQcdZYu/+ZN0WjixX4Tuhj+VDNjS4sApykp++W39YHEVl6SvMno/yGc/JxFKr1pHIzeYtR6HgDfGFynrjiiDb+MBc0QrDLOkkVCLof1R+kF2XjzlvMoD2lAh8LWHUhKe8Ea8z5jbWkRF/tURSuIO+i9dIL2Sr+b4PFsOzdEuq8KyGYQJuWuD7lHtOn7di3m9PvolgzaO6Gdz2pGSwNoe7Fds3JwdgMV8qrQXCmMj79U5c4+Rvam/wvOPCqJWgR/yYrF8xzcUJ8XqDIIbAJqAZ0qS0Hle1YCfe9fpi/P0HmLfsZMfvUG4=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SAWPR12MB999315.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(56012099006)(4143699003)(11063799006)(18002099003)(22082099003)(261026121527099003)(261009223027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?RVdwNHYrU2RORjRRbDlPeTVsU1ZLdnhYZFV0THVIMk1GaE5JZ3o5a3lBN1dr?=
 =?utf-8?B?Zi9ueVJRL0drNDhpWVZnT0FRak1lS09JTmhHTW5lbFQyM0NHeXdITlltM3Yy?=
 =?utf-8?B?ekZYYlIrTkVrTUgxV2ZYbmZIdGUrdWdZWm5jNDJYNTRiS20vVnZtRFhFandU?=
 =?utf-8?B?Sm02VkpKTGxDbmVITzF6TFh1MDhPV1lmRTNUYVV0UlJkUmVnMlNVcmhTeDBI?=
 =?utf-8?B?Mld1bFFDaGpEQUdxSUJ4NVZuMGRjalBLeDJBdUlYVUx0QWVPaHJMd3lhNUha?=
 =?utf-8?B?cDZaRW1ESmFMNGpOTlBnSGZ2VklSLzRGRHc2RmJEZnBna3VFbTdNNHlaOVBw?=
 =?utf-8?B?aXBobGdGV1NkSktwQTRibXpZQXdNRExnb3FUa3VmSjJOb1FraGVIRmIxVXRD?=
 =?utf-8?B?N3BaU3B0MDg0S0c5RFRtNkRra3ZwdGpqa3FYMDE1VnpkbWpPVzI5Uzd6Zkl3?=
 =?utf-8?B?RTlXb3lMNExyZ2VCNkF5a3U0dTVTQm5jdENqbTB4cFBJajZBdDdsc0J0d3pS?=
 =?utf-8?B?THcrejhLd09pcFdGYzZtOXA5Y1M0V3lyMXNMcDEvZEFFNU1udWw2RjZNTGNE?=
 =?utf-8?B?TlF5eVg5U3FZaFZkWG5Vd3UxcW1oazRId3crN3dzd1pQRWFrblZncDhialdm?=
 =?utf-8?B?ZmVPMnhVcnhuK0lQVzMrSGUyWnVEWm0rNUt5ajRwdVhyQ25kQ3ljc3l4RE4v?=
 =?utf-8?B?SEI0aWtFMjZsVXMvY1Jrbit6OGRBWXBidUh0M0VjdW9zZXE0dnl5ekN5RUIx?=
 =?utf-8?B?cjZ2cUlJSTVJeXhiT2M3L1BMMTI0bWYxZW9PaXR4SWs0NXJ5TXJtYldVVG9N?=
 =?utf-8?B?RE9IbDk4T3pJTlQ0VjZmN3FDVld4WHhnL1dJWDBSOUUzVGxrMGdsRTg0K200?=
 =?utf-8?B?eTlROWtBK2dtTzR3VnhON0FyWUplRmo0bEt1b1BmSVAvb2VCbi8zOEZ5NEp6?=
 =?utf-8?B?QkVwRFh4Yjd1UitDdm9aSVF1Z0hTV01TV2NJTERvbjJOaTNLOUZJTXV2cUFE?=
 =?utf-8?B?V3hYcHJuemFRTWtFaVdWWW0wbGlJK3gvcjJrS0c1empBVmNVa2JaVHJlWHpN?=
 =?utf-8?B?cVAralVMWDN6c2Q2M0cwMnBsc1BEanpYdzBGZnp6VU5YNFRCNHE3dFltTmZz?=
 =?utf-8?B?ZDE2ODNYd1lGb2RWMG1lQmhvWUp5L1pVWFJQUTVCWFp3dmxaM1YyVUxneXF0?=
 =?utf-8?B?VXRVemRzQnhnMGUzNWdUMmlqaW1GYWlkSjNvU2VoU21uRUUyZnBwT1c5cmk4?=
 =?utf-8?B?bStNck1SYmhCZEVxTkcwZzFvNWlFdTVjQ0IyUXM1ODdJZ1Y5amlGRlFOaUZ1?=
 =?utf-8?B?SlJWK1VFbnQvYThHenNyWG5kSktqNWxvWGJpVHBINVJKYU5pT084MWlmWWFR?=
 =?utf-8?B?b1doYkh5dGFiWkVYcWZDT1hreVZhdjY1SG9qNE9VNzlFZUtGWDcvcS9ReVZE?=
 =?utf-8?B?dnUxa0dxa0xKTnlwazFVdFRFLzJBTjMwZFVPZmdicGJTL00vV2NVU2orVFhq?=
 =?utf-8?B?K25LTGY2K2dwaUJIMXk2UGRDR2pUZitZdkFBUXQ1SC9uZ1lWdDBXQkdTT0lw?=
 =?utf-8?B?aEltS0ptTjhuSXlOYjZvMGNYQmRHaGtYZi92U2dGa2xTRmdIM2tSOGUvbHV0?=
 =?utf-8?B?dktRc3RKQnhMMjlLRGxqOVU4RzVRa05nWjBGSjl2cnE5UmtoT1hoamovMGhN?=
 =?utf-8?B?Z2NHSzBxeVp2VlBzVEVrRktmcldJZk1LeVNJTmhQdzJzcGNKZ2lITmEwV3Uy?=
 =?utf-8?B?dWI4Y3lkOHdvWEtDSlBFUmQyVFVuMjJNb0g4aXUyYVVtalozWUcxZHdlSUdo?=
 =?utf-8?B?YUlrNHVHeUxCOE8yNlRwam11UmliRTdUa0huL0h4VU5VOUpGZzEyVTBqNXZ1?=
 =?utf-8?B?RFpyY2M4dUIzdjNaZnp5RGdCYzR4c1kwVC9hc0dSbGs3ZWdFSnphd2hrSzhq?=
 =?utf-8?B?QUs3RGh3eVRVdlRvZWNTZncwQlg5bjQ2U2RWTUMxenIzSzc5K2Y2T0R0S1hY?=
 =?utf-8?B?azBqQkZmbVlJMDU5OGpMMWlKZDJ2dlpweEk5czVOU3hwQkpwWVNBY1IzSThE?=
 =?utf-8?B?RDZZcmx6R2xEbkY1V1hnRVFtWlBDcVVTOXN6TW1WemJSNVhNYmRPcU5lNm9v?=
 =?utf-8?B?MXpRZ1lFVGF1b2JkcXdqS1dRbHRSR1NvRzZkVkFWYzcrc0dCY1FLY20valRq?=
 =?utf-8?B?SzdDanpxWW9nVitPM0VwMXRQeXBhMHpOVnBEUytxSzFKbk52Kys1b1RJQ2Rt?=
 =?utf-8?B?OWhGZlRYaHhZS01Fd0FoWndVRnMwd1RxMk93M2pFMk9IUm1FZ0tWd1VjaWtt?=
 =?utf-8?B?Z3JxU0pWSFpoTWhHczBsKzFxRzAxQ0pEcHliSFRzWS92Ry9IaGZYdz09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 774c78e3-67be-48f8-7be2-08df601ec732
X-MS-Exchange-CrossTenant-AuthSource: SAWPR12MB999315.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 11:29:01.7955
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 3K96h1MpgTDldc2EJARKh473/Og7nnuWsoCxWSqHPgYobmy57xTJalHGtfpYCp/nptMVwkiz0C4bTGjs8r4trA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PR12MB8241
X-purgate-ID: tlsNG-ef75cf/1797938945-A52CCAE4-3803EA2B/0/0
X-purgate-type: clean
X-purgate-size: 810
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 22, 2026 at 09:48:45AM +0100, Jan Beulich wrote:
> On 21.12.2026 17:26, Roger Pau Monne wrote:
> > --- a/xen/common/pdx.c
> > +++ b/xen/common/pdx.c
> > @@ -231,8 +231,9 @@ bool pdx_is_region_compressible(paddr_t base, unsigned long npages)
> >  {
> >      unsigned long pfn = paddr_to_pfn(base);
> >  
> > +    /* Handle an empty region as the page at its base. */
> >      return !(pfn & pfn_hole_mask) &&
> > -           !(pdx_region_mask(pfn, npages) & ~pfn_pdx_bottom_mask);
> > +           !(pdx_region_mask(pfn, npages ?: 1) & ~pfn_pdx_bottom_mask);
> >  }
> 
> Hmm, wouldn't we better change pdx_region_mask():
> 
>     return fill_mask(base ^ (base + len - !!len));

I don't have a strong opinion, I can switch to that form if that's
your preference.

Thanks, Roger.


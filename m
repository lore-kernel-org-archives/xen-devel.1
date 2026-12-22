Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00E9F606A33D
	for <xen-devel@archiver.kernel.org>; Tue, 22 Dec 2026 12:08:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=fBaBTTA5
Received: from list by lists.xenproject.org with outflank-mailman.1545040.1720159 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfyfW-00075x-Ok; Tue, 22 Dec 2026 12:08:38 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1545040.1720159; Tue, 22 Dec 2026 12:08:38 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfyfW-00075q-Lo; Tue, 22 Dec 2026 12:08:38 +0000
Received: by outflank-mailman (input) for mailman id 1545040;
 Tue, 22 Dec 2026 12:08:37 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Roger.Pau@amd.com>) id 1xfyfV-00075i-Fl
 for xen-devel@lists.xenproject.org; Tue, 22 Dec 2026 12:08:37 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xfyfU-007Dao-Sn
 for xen-devel@lists.xenproject.org; Tue, 22 Dec 2026 13:08:36 +0100
Received: from [10.42.69.3] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Roger.Pau@amd.com>)
 id 6b2a6836-2eae-0a2a0a5409dd-0a2a4503e532-28
 for <xen-devel@lists.xenproject.org>; Tue, 22 Dec 2026 13:08:36 +0100
Received: from [40.93.201.33]
 (helo=CY3PR05CU001.outbound.protection.outlook.com)
 by tlsNG-33051d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Roger.Pau@amd.com>)
 id 6b2a6842-fae8-0a2a45030019-285dc92182df-3
 for <xen-devel@lists.xenproject.org>; Tue, 22 Dec 2026 13:08:36 +0100
Received: from SAWPR12MB999315.namprd12.prod.outlook.com
 (2603:10b6:806:560::13) by IA4PR12MB492409.namprd12.prod.outlook.com
 (2603:10b6:207:129::8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Tue, 22 Dec
 2026 12:08:32 +0000
Received: from SAWPR12MB999315.namprd12.prod.outlook.com
 ([fe80::5382:815f:5b37:73b9]) by SAWPR12MB999315.namprd12.prod.outlook.com
 ([fe80::5382:815f:5b37:73b9%6]) with mapi id 15.21.0731.011; Tue, 22 Dec 2026
 12:08:30 +0000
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
 b=GdWjWh7tg9E3NNJWkx9i1jdFJZOr28feAuhpJQY0G1jcL3TumwUKSTdKXyC12gqkOfaaxPrjRb2NteQA9v8vIcAbZqz+pwFzpzM7eAJND4ygV6qFvj8cWkDiJKA9X48mPjmA3Uxu8Z5K2TuM4OfupQw0b8H2OtsCGy820B9B6n1s7hE6cjUiIgTp4seiBDGGcMsmXERXW3CvNFAymRpe+6u5CX/bXYQQQpOzGfqc0QaKrVbFdVKSGXBPuzc7bZY6jizWwNTYOnVJINhBk39Y7O/ppMGkJlR5l6b3yGohBAa/qLKmBF5p/wrhOVuBPB3xGaJ1qbNMe4krlTSriW4l7w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Fs8LhP24gCDAb2zCowup1FBNAW01DaBDUW9TTIbKmcc=;
 b=j23zSLF6dutmNyEe7Cj8uZvRvJAUZ3C2LJvFZNbrii92SEdfbU+YnfzfBwGlUIw+bG9Ra50N6MNw1Jd2XL6+Nk9eWhtVUbsxSG2YPgjJRF9roLlC+izUMbgaHY/e8YYMd3+vbNkv5nblRO8MkDxxJbBd3Bk31aOJd0HocIzVRhp4vdzeJq6PldWh0vKs3q05JBAYxYv2ETwiEz1nnXwHva6N81lyaaT9e69ZyqUAPEEx+AJI58w9uZgjMJ31iWiEBikoGuBEG2aauDL/KkIZ25k0vVY+vU7tKhYRR3W8NhqLj2h604PYpQ6X8xxjOacLaL215lKkf4hpwAvuru7NWQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Fs8LhP24gCDAb2zCowup1FBNAW01DaBDUW9TTIbKmcc=;
 b=fBaBTTA5jvNQbSMI0cwJGpdOlwyrr2TRCpCMcN8e0PxkHOHlAJkU1QyYf6vwd+kOQg87oJMcLoD9aJEtQmYFzt5/eL2w7gLBeYUiINABBzrjE1UbFp5IOrT5bpbHTZUSMAOBpgHbT19eIYhFynQ7S6H/gS+sPEgLX7n9kEmodSI=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Date: Tue, 22 Dec 2026 13:08:27 +0100
From: Roger Pau =?utf-8?B?TW9ubsOp?= <roger.pau@amd.com>
To: Jan Beulich <jbeulich@aol.com>
Cc: Anthony PERARD <anthony.perard@vates.tech>,
	Andrew Cooper <andrew.cooper3@citrix.com>,
	Michal Orzel <michal.orzel@amd.com>, Julien Grall <julien@xen.org>,
	Stefano Stabellini <sstabellini@kernel.org>,
	xen-devel@lists.xenproject.org
Subject: Re: [PATCH v5 2/4] xen/pdx: handle an empty region as the page at
 its base
Message-ID: <aypoO8cwR1zNj-zk@Mac.lan>
References: <cover.1797869501.git.roger.pau@amd.com>
 <8467288b33f7ae9d197351fa175c72079f345d7e.1797869501.git.roger.pau@amd.com>
 <02df8eed-6356-47b2-8f34-545edbfdd62b@aol.com>
 <aype-xdrxvkBWGCY@Mac.lan>
 <cd6abb18-d110-45e5-bfd4-b5a6fb5e1ebb@aol.com>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <cd6abb18-d110-45e5-bfd4-b5a6fb5e1ebb@aol.com>
X-ClientProxiedBy: MR1P264CA0040.FRAP264.PROD.OUTLOOK.COM
 (2603:10a6:501:3e::11) To SAWPR12MB999315.namprd12.prod.outlook.com
 (2603:10b6:806:560::13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SAWPR12MB999315:EE_|IA4PR12MB492409:EE_
X-MS-Office365-Filtering-Correlation-Id: 31f3f7b1-e393-417c-df1b-08df60244b37
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|1800799024|366016|23010399003|18002099003|22082099003|261026140227099003|10067099003|261102123227099003|261022105027099003|261026121527099003|261021121427099003|261009223027099003|261028144727099003|56012099006|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info:
	Fz9NndCqQXGsaY++mQ4/YVxEyy66FPtg+Z/CLyoL1Gpdo+kRBI4Hl/N1p/0o5wsCiR6huN90cwXYlUusG831FyGJFeT7v9lJOk1cIdpey/5n3m7sq/vn2Vn7atFwVTAD8s/fUdyN/+pAgRqXrxp1zdTmbCNn6fH7q9JH/6xUNpxjyQtUTHG0G1akc8QkmLhLo3BMZst++ZicxE45N68SzWa8wk0Zz9go22XA8hpyC+fIOADfzC04H4jahpDkJ6FdkQa3drtDBzlNInyCY6zsWsJblic4rI419gZHcpQYcXUccsce9vIul+eZtfYyGJ/UxKtbaK1WCnxSzOvEeODL0i7ePALZpyZuUrjvDJvr5Av4ECbqmg+37vmpuTGATi6h0EupLKPSQly9c1HWlD7HGaXOFO9TfKnjr3FL0dLo5tVMeWFSdbH8jRm1n8PqM7Gv4pWh4EreqgXS86qstym98XXsENtwAZSOzDB8yOPuftG/C1MC6lWLygQxuzt5Y2ts8aMemsXohZrCKxdxYjR3NpI7leXZVvS+GJ3Nk8dKyZC8ZZ9MizkQ/iFO1qK9TRoUcwZthhUUZk+yX2JtK84JEFD17qcUoDxjeti0aoaPekCSNhEy9kYk7MX78Ek96FKIjOv6KuLmKu5rNaPwyZUYV5QyRhcpSYgUtZpwghJl850=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SAWPR12MB999315.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(18002099003)(22082099003)(261026140227099003)(10067099003)(261102123227099003)(261022105027099003)(261026121527099003)(261021121427099003)(261009223027099003)(261028144727099003)(56012099006)(11063799006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?Vi9lOFdOOWhEaGtWOEhWL1hSd1RMTWdoM2JQbTNFK3VWV0czcjdMckN6TWdz?=
 =?utf-8?B?cGlDc1NScU1PSFBsNnc2UnBtdWxqeWxHOHpEMXBJam5raGlrYS9vNGxtdksy?=
 =?utf-8?B?aGw1aEVHWWJVY0M2ekhBTHVML2lJWGw5bmcwUDJWUHQ3VS9pb3h3d1JndEdw?=
 =?utf-8?B?L0d4UEdRUjhnRzJlaGplUGhXczJDUTljS0tWRVJ5aWRLeWRyZ3VNTUg3dmN2?=
 =?utf-8?B?QzdPYUNZa2NxMDlNWlJVdTNTSms5UE4reTRUbW9YVm1ZT1g4K1RabDVUMVAv?=
 =?utf-8?B?NTJYbHIxUm5XQ21qaS96TkpVMXdSdEVvOXB6aXc1eXdycEUzRXBzWnJBc3I4?=
 =?utf-8?B?THNpZHFiQm8wK0s5MElJTm9VZjloYUg3dm84UE5WMGt4dmNNeUtTL2s0N2RP?=
 =?utf-8?B?OHJ6b2NYY2FXRU1mSjd6MGZxdmEycEEwSHlLRUNmSEZrQitoRjhUQ1JqckN4?=
 =?utf-8?B?U29XdnpubWczaitnR3hXZ2MzT0RSSmovTXZ2SE04Nm9haHBGaERTL1lQRmhU?=
 =?utf-8?B?U0k5amFvM0tyZkZwNXovTjRVZ2lGc3VoKzQ1eWk4K2tBa1dodmRqbVNTYzFO?=
 =?utf-8?B?VGduZmE1dWdkZWlKWGFWdC9mbTJzbHZTaDdzcUdSK2Jxb29IeTdJb2EreEtG?=
 =?utf-8?B?MFhlL2Q2c2xDdE5xSk1tUkNoK1lrcERieEk2aFhUc25uWUtmbnBPaHhtQ2xk?=
 =?utf-8?B?ZDAySFhOZEVGUzJ0bXRjVjRKRmFHNUF6Y29ZZ1Bpa3gzNFYrZHFKZW13UFhp?=
 =?utf-8?B?MWxreDFGbisvUTllRE5DL3dKT2xYVi9TLzh1eGgvYXFQZjZsOXVIOEdxQW4z?=
 =?utf-8?B?Zms4TjhjUVpIYWswY2tKSEsxU0tnWGQxeCtrY3dHa0E0SkZQZFFtS0o0TlZX?=
 =?utf-8?B?WlRnc0d2R3hObnNTeHJZOXkxdDBYSHVEOE1oS1RmZlA0MlBDT0VwcHJJMk8x?=
 =?utf-8?B?MXN4c1d0SEt1NlQzaXFEOXFsYTVndG02K0tSQ1BPZUZyVldVL1JMMUJSVzhi?=
 =?utf-8?B?TjFDTEh3alRraEZsby9xVlVhcS9NSzhjNjNDTUtDQ0FiZEVuMHNnOVZGc0FU?=
 =?utf-8?B?M1lqOWxaWHBtNWtZZzc4dVI0djJtczY4OFEzaHl4cDhxdWJWbm1jMmdobXRm?=
 =?utf-8?B?OVp2RHVRSDhBRVZkMmxxVGcvYUlLaFBpcE0wY0hBTEd1Um5JZW9YOVBDcVZU?=
 =?utf-8?B?Zlg4THB0dEI4M0ZlKzkvV3FVblQrQW5zZjNDTUlDeDFjelBBYnRDV09Vc1M1?=
 =?utf-8?B?V2FvbjdkditZQjljRklkNlQyODBEUzBrSjV5UDh2TTgyaklKRTVHYTljZHlM?=
 =?utf-8?B?YmR6UFRucGJlRkpEQkFaeXRNbDBpcncyVjNvUk5vbVNoOVROQlVPRXkyaFY5?=
 =?utf-8?B?MUNvNHh5UFNnNFVSTWZEWEtVQThSbjJjWHJnT1dnRHpoTk16TzhlL2t6OWx1?=
 =?utf-8?B?THJvenpWd2xnTkt6Y1ByZU9YV0h0UTEzRFBkZndnOUpCd0JUa0ZmV0daRGll?=
 =?utf-8?B?eDRPUllXUGU5dEZSMnJYV3ZWZFByNjFJV011TDRrdHk0RGpuTUFoMmJXd3U3?=
 =?utf-8?B?a1hoNVZJd2NmdWRySHBISms4RVhoVko3Q0ZtZnhPTTBnUUZETy9OUDBYN2tV?=
 =?utf-8?B?bWJ1dE53d25iZlk0U21aWlIwUklpWGVJWUJJZ2k5N0JqSlNjSm9wdzlzTU5J?=
 =?utf-8?B?eW5nQzJLZHVFRDVpRHIwc2pxTXJab2dBK1ZzbGhNMUpvdHV0SWk4clJaMDJk?=
 =?utf-8?B?eXlXL3EreXFrTEFaejVOUEgwelZncFhocVNsMFdZdmowajdUOHcrWXNsQVRj?=
 =?utf-8?B?VndKRnNUYXZVNDNOS1gvNTNjUVRxa0lvVUhtUGVlYVdlaWVzUW9QWFgwUGhs?=
 =?utf-8?B?Y254OXZ4OEp2MzBSWVpxUWZBdUt4RE9QeGtUcGNMSit0Q3Z0eTRUZGdVNjNx?=
 =?utf-8?B?UEV5WmdKaFVMTHFiMjFpcDVSaDZndVBjNThHamViV1ltRkpwdzhkNG9MNTNh?=
 =?utf-8?B?MUlkNHU0bGVSaUptbnRaZW40d3QzRUlUcHluQmU3VVNEUWt0R0VXSkYya1Q4?=
 =?utf-8?B?WWF0a1hPMFVibFVCZjVQZi96OVRub2pCZG5yaXJHL1pRQkJiT0pjMTVHVW9T?=
 =?utf-8?B?MnRIQTV2V1ljNnI4eURsQ1VqelVGRXF5TVVTRUNtV3BUYTVPbVFiSlRCK0Ro?=
 =?utf-8?B?dGFCdkNtakNtcmZGU2huYThrelVEZjZWcmxteUROMjBILzR3RDBzZG5MTk9U?=
 =?utf-8?B?SWJkS1U5dzRWcEdWMWRPcmxUQUNmOTJUdm9uRXdGem1LTTFtWUJoYjVoc0Zq?=
 =?utf-8?B?cDFzcmdRelhCTFdkOE1JNFUyaTJGQ0ozTWoySytsd3pGSHBLUy9PUT09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 31f3f7b1-e393-417c-df1b-08df60244b37
X-MS-Exchange-CrossTenant-AuthSource: SAWPR12MB999315.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 12:08:30.8297
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: TxkTLZCbbElN5TjDS3dZzHUKuyf2iROUiu4INzerljOskPww6CYGoy0lCo/I4SfohWKLoVzjC+QtdJY6RHenIA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA4PR12MB492409
X-purgate-ID: tlsNG-33051d/1797941316-7448C4E9-9A167D1E/0/0
X-purgate-type: clean
X-purgate-size: 1559
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 22, 2026 at 01:02:46PM +0100, Jan Beulich wrote:
> On 22.12.2026 12:28, Roger Pau Monné wrote:
> > On Tue, Dec 22, 2026 at 09:48:45AM +0100, Jan Beulich wrote:
> >> On 21.12.2026 17:26, Roger Pau Monne wrote:
> >>> --- a/xen/common/pdx.c
> >>> +++ b/xen/common/pdx.c
> >>> @@ -231,8 +231,9 @@ bool pdx_is_region_compressible(paddr_t base, unsigned long npages)
> >>>  {
> >>>      unsigned long pfn = paddr_to_pfn(base);
> >>>  
> >>> +    /* Handle an empty region as the page at its base. */
> >>>      return !(pfn & pfn_hole_mask) &&
> >>> -           !(pdx_region_mask(pfn, npages) & ~pfn_pdx_bottom_mask);
> >>> +           !(pdx_region_mask(pfn, npages ?: 1) & ~pfn_pdx_bottom_mask);
> >>>  }
> >>
> >> Hmm, wouldn't we better change pdx_region_mask():
> >>
> >>     return fill_mask(base ^ (base + len - !!len));
> > 
> > I don't have a strong opinion, I can switch to that form if that's
> > your preference.
> While I like the !! slightly better than the use of the conditional
> operator here, that was only a minor secondary aspect. The main point
> was whether to make the change in that other function.

Oh, I see.  Strictly speaking the only caller that possibly deals with
0 length regions is pdx_is_region_compressible().  The other callers
of pdx_region_mask() are in pfn_pdx_compression_setup(), which doesn't
deal with zero length regions because they are ignored in
pfn_pdx_add_region().  The memory ranges array used for setup
(ranges[]) should never contain empty ranges.

Regards, Roger.


Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63579606A31D
	for <xen-devel@archiver.kernel.org>; Thu, 17 Dec 2026 12:27:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=citrix.com header.i=@citrix.com header.a=rsa-sha256 header.s=selector1 header.b=M592Y8sX
Received: from list by lists.xenproject.org with outflank-mailman.1537076.1716752 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeAa6-0001Wb-Hp; Thu, 17 Dec 2026 12:27:34 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1537076.1716752; Thu, 17 Dec 2026 12:27:34 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeAa6-0001WT-Ee; Thu, 17 Dec 2026 12:27:34 +0000
Received: by outflank-mailman (input) for mailman id 1537076;
 Thu, 17 Dec 2026 12:27:32 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <andrew.cooper@citrix.com>) id 1xeAa4-0001WN-EH
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 12:27:32 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xeAa3-00Dwoy-RB
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 13:27:31 +0100
Received: from [10.42.69.8] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <andrew.cooper@citrix.com>)
 id 6b23d530-8faa-0a2a0a5109dd-0a2a450892a2-8
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 13:27:31 +0100
Received: from [40.93.201.65]
 (helo=CY3PR05CU001.outbound.protection.outlook.com)
 by tlsNG-c1860d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <andrew.cooper@citrix.com>)
 id 6b23d532-f659-0a2a45080019-285dc941e315-3
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 13:27:31 +0100
Received: from CH8PR03MB8275.namprd03.prod.outlook.com (2603:10b6:610:2b9::7)
 by SA1PR03MB6595.namprd03.prod.outlook.com (2603:10b6:806:1ca::5)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Thu, 17 Dec
 2026 12:27:28 +0000
Received: from CH8PR03MB8275.namprd03.prod.outlook.com
 ([fe80::a70d:dc32:bba8:ce37]) by CH8PR03MB8275.namprd03.prod.outlook.com
 ([fe80::a70d:dc32:bba8:ce37%4]) with mapi id 15.21.0709.014; Thu, 17 Dec 2026
 12:27:28 +0000
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=selector1 header.d=citrix.com header.i="@citrix.com" header.h="From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck"
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=sCXJMQce70fKpBn3D51TufjfLStpTEWt7kN87UUJvllp/NJ7YEy/u/olJpEnryJ6ZWOBDLZ1OuIBkS618RuySajZbjJ3rmcR5BvFrUmqYEJ+f3jCbFnuW8Mf8+tlWsyWFNKiuUpX8Kd91XI9aNF3GyFDNTVVDkv3c99WsQsej2Irh/hbPM13GnjyPy7trjNOdEzNC0JKo92lNkycWsZ7vOMQS/g99CSLV+pgx1XMXqbOCcUG+FP3C29caNhAwkHX0LqVCtN8S5bs5LCI7eui8h2b/G+65EXxDS2B/dNA4/qH+m7WxSeewwkoCDxpPX2T9aPUGfooeCdRxF79drV6AA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=RnC83LsS6MBekwCxeBiVcXlAusO7+mIaSSsjFVjpzqM=;
 b=Eet9gkSIE6KvXwub+FaEdNTGqetsTh3mvYEnK9TtqJHUyD84zRz4flH2NDjSwIxO5MKqezkqHo1Rl0fGAaah+S1BWPeLMlzTKg1xUX8SjllAwdW0STdc7n55LxmloSChnhVlZxUVnMFw4CDTAF3a/niybIUDH/KUaff9FbAfVifnMd3XVOPj2+5aYQb4+FBD1w7iHAkYDzYYGsEbZdQvhFCTx9aTo8hFi7frYUx2NPP885VtOG99lT6PCVMTS3HbEYeTofF9QkHZ+jJRWeMYcRG1OlzWgA7csrHSRJtedqzwRnEddYoNhF93NKBoHqTGJkZnx7m+kCAtN1H6QcKLHA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=citrix.com; dmarc=pass action=none header.from=citrix.com;
 dkim=pass header.d=citrix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=citrix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=RnC83LsS6MBekwCxeBiVcXlAusO7+mIaSSsjFVjpzqM=;
 b=M592Y8sXns2LhofBhE5KQz9JNrtAwzbzmjFtB+38G1RahK5Bkn/shtVTvEK93QB5yg4j8at/ZPGxHhDg1Wu0DgOy4ECkEln7Mh9VMQifT0EChwhW4ltAw7CEuytwACnXhwx6lbIJsW0n5NDAIH/KBmK+7yUjG7dfC+yZI8SP2QE=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=citrix.com;
Message-ID: <62796212-6b21-4bb3-a45e-a090ffbd4b09@citrix.com>
Date: Thu, 17 Dec 2026 12:27:23 +0000
User-Agent: Mozilla Thunderbird
Cc: Andrew Cooper <andrew.cooper3@citrix.com>,
 Xen-devel <xen-devel@lists.xenproject.org>, Jan Beulich
 <jan@xenproject.org>, =?UTF-8?Q?Roger_Pau_Monn=C3=A9?=
 <roger@xenproject.org>, Teddy Astie <teddy.astie@vates.tech>,
 Julien Grall <julien@xen.org>, Volodymyr Babchuk
 <Volodymyr_Babchuk@epam.com>, Bertrand Marquis <bertrand.marquis@arm.com>,
 Michal Orzel <michal.orzel@amd.com>,
 Oleksii Kurochko <oleksii.kurochko@gmail.com>,
 Baptiste Le Duc <baptiste.le-duc@vates.tech>,
 Timothy Pearson <tpearson@raptorengineering.com>,
 Ross Lagerwall <ross.lagerwall@citrix.com>
Subject: Re: [PATCH v2] xen/link: Merge .data.read_mostly section into .data
To: Stefano Stabellini <sstabellini@kernel.org>
References: <20261216184931.1827463-1-andrew.cooper3@citrix.com>
 <68d5ea38-588c-b942-6598-392209f94bfd@kernel.org>
Content-Language: en-GB
From: Andrew Cooper <andrew.cooper3@citrix.com>
Autocrypt: addr=andrew.cooper3@citrix.com; keydata=
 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
 6+ahAA==
In-Reply-To: <68d5ea38-588c-b942-6598-392209f94bfd@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: LN2PEPF00020209.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:608:1::5e6) To CH8PR03MB8275.namprd03.prod.outlook.com
 (2603:10b6:610:2b9::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH8PR03MB8275:EE_|SA1PR03MB6595:EE_
X-MS-Office365-Filtering-Correlation-Id: 81c1385e-5f22-4dd8-2c63-08df5c391ce3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|7416014|1800799024|376014|23010399003|11063799006|56012099006|4143699003|261009223027099003|22082099003|18002099003|261028144727099003|261026140227099003|261022105027099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	GnSUPYqZlSUfTA2N2JoF9iZmwufL4S/UJDMs9VYqhsIAza7nY++zv5+6s0j59fq+Il7BPG0/ytOwafxOWZSLY2nQKrIToC4x4khrvYVoMvGAUswocuJDJP5+Pep8v0HUiJlezQS1pB0mihxqddqZxmINUq3iEmbW7iwZhj/v4UXySaXD1X7p846RAFTqXIPa3JOkPtV0yiRIc2fWdatyC4N7IU1sKftIQ4yG4gxl45T7u+VcreQwcVofLd/IV2fu0NV5gXtAh5licYhhB6XKzSe+c6bekY2sYOmIFmepdmbFZitKo1XTN7syUuyuCcvXcjzt8j354brUGiI1sHiq8T52gCfMC2LCw1VhNv5Fm3pFYQTnkmTCQsOG4Z3/U/EObisVBtcffS0sVEWnZpIJot2Bcg7Jy+COwqKJDtNgj7cxJGWQAQScgIjlLE/kggZqfSYzsi5mp6RDpcmjqata7mwQSdAVuEkvnRBOsCkpoYHURDupTtQwic2RyKIm9mEBRHJ2VQQG1hdVJ5H8dMStFmBUibnuRBlTZxPkqqofxOD200QjTgl/EkX/aTc1GG59pWKNSo7EvjnL7xEtJGBmCc4QR/vw8TzSNGwtALeR1WsrEpRimeDebIZZ/iST5z86cCNfYfwpOqGnahyD0dPK1cUOiYFhRvB/IH+ujNqXoFs=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH8PR03MB8275.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(7416014)(1800799024)(376014)(23010399003)(11063799006)(56012099006)(4143699003)(261009223027099003)(22082099003)(18002099003)(261028144727099003)(261026140227099003)(261022105027099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?SDVQZ3I5dURzSTJhdUdCU2wza0Y2dVR0bmF3RGJJUWY4WEIzVVZFamhBV3pN?=
 =?utf-8?B?MEZyT2N4azhVUnRhVi9BYWJKWnZiaVZMT2NlVkZ1d0EvN2ttODd1K2Y2Qlht?=
 =?utf-8?B?NGdFZ2N4Z3kvL1NncUdhcUVQVXJiUWFpVUVIbHJWNEYwZXk5L01kTU9mMGZK?=
 =?utf-8?B?ejFzU1RFMlNvMDVHMS9JWHQ3ZzhBeVI4azJicDNLSWNMMGlvT2t5Z2lsczgx?=
 =?utf-8?B?YXRvZEZJc2gxMGh1ckhSUkNXZzRZQWRTT1oyM29tN1dubzJPNDFLUEFOd3JY?=
 =?utf-8?B?UEdFUUkyb2xxSkR4QTVNS3pNUkZFbm1UUWhCZFdOMjNwQ0ZZRUFhUksrcUgz?=
 =?utf-8?B?RGxKQ1lZSzhaMHZycmp3WlZDZW9GS2dzZ3Y0OVUvN1JRK3k0a3RpLzhTbUQ2?=
 =?utf-8?B?ZDBsY0lGOGJuUG5ZV2NXS3AxY1d6Nm5kUVFTU0twUmtFN3lMdmZOeExyaURq?=
 =?utf-8?B?d0htTnZnazBUUjdNNmZtbkJvTy9zYUw2dUVvWUZqVXhXODBORm8xcFlnTFJx?=
 =?utf-8?B?ZFZ3TnF1L3VLQ20yTTM5TFk1VFlKT3BZbWRKbi9lQ1E4Z1dQdFJpMXhBZUJ4?=
 =?utf-8?B?SHJqTGl4Vk50YWRoQ1M1UXVpT2RxMjkrTlIrMDUvdG9tL1p1ZjlBN0pPMzF4?=
 =?utf-8?B?R0N1RjZqSWtsaUNrZVp5K20xWGNQK2MwdS93MW5jczJqaDcvM1hPN3FoRXFO?=
 =?utf-8?B?S1g1cjNJZnlkM3cwa21Hc3R5UkcwYmF1OE1aeHMreDN3L0V1MkJIMmlyYjdw?=
 =?utf-8?B?N2Voa3Y1RForT0o0VnhnakxSODlmZnRLeUxLb3U0dDRwVEhJRVlGQWxWL0Nn?=
 =?utf-8?B?MnhFWnpwZFZIRjZQRWJFVEJNS20xWlRneXVFbmNyOGlGS1BoZHVWeXhzZVFZ?=
 =?utf-8?B?b2QrcUxsZFFXQzgxNXdQOXZNQ1pSQ3JLaGpoSUlqNEtOdXRDc2NiQURTYVJR?=
 =?utf-8?B?a0RJZ3ZrRUhjUjlNTUtMVkV3VllxVkl5WC8zN0c2YlhzaFdpaDZleG5YV3pl?=
 =?utf-8?B?cWRpdjJrN1hnUklYUytoUWxzK3NOVDJDY1N5U01jWHIvN2ZraUFlVnoxaENB?=
 =?utf-8?B?NThqTHlhRWtlVnRCSWxkMzV1dloyaXcrQ2VyM3BmcVZVYklUR01lM2xQSUcx?=
 =?utf-8?B?eVJsZjBOR0FuTlRmdHhlRjBDblpkYjJyRkNpVlkyaXJuTHZJSm9QVHBkbEw0?=
 =?utf-8?B?bkdlVllPYUgrNHlVbDg5YnNYME15UVRzdzkvbExSUGx2L2ovK1Q4VTJVRFE0?=
 =?utf-8?B?Y2hMOUprOEd6WnBRNW5QS0d4bnZqTjdYTXI5Ulg0YkVndG1tbHZ3VkR6SkhB?=
 =?utf-8?B?L0dnUHBuQmlYOUUrZ044VERRSHZjT1ZuOHJpQkliaW5Kb3Z1S2s3K1VHYVgz?=
 =?utf-8?B?SU1nRXVEQnV3Y0R1V0xONHFOeG54N0UvTldlUGF2K2RFY3NTRWVnY3pmRXBv?=
 =?utf-8?B?aVdoRjVjbStRY29jZjFOVHNZK082elJtNjVIbUdBQm5wNUh6Y1NpcFB2bXJi?=
 =?utf-8?B?Wjd2STJub3FtWTlWNVppd3VJRUZKWkdLMTFzL0orMWVpMGE3ZThnVU5oVjZH?=
 =?utf-8?B?SGRBUExjTTFXSGhaQWhDL2x6YjFNRzlqRDlmYVpETU42c05iQ2ZJN29IanpF?=
 =?utf-8?B?VGZlQ1A2eVpEL2djQndYaW1nSFFEcU9LNGFSSkk3NXBsc25nY0tEVGtSS1dI?=
 =?utf-8?B?NEV1TU4zWTF6QkQ2aCtRSHJ3eHllRkpsb0lmWXFGVll6VSthNHZsYjA3SHFw?=
 =?utf-8?B?WFVVc2pIbis0eTFKMks3NkREK0l2YkVEU3QrTE1HVnVxL3hwZnQ5L3RWNFRs?=
 =?utf-8?B?UEZZNFJnZmhxY2RzR1owSDFmR0pOdFU4NHhzc2grdG9zZnhmQTZkZFNjSCtV?=
 =?utf-8?B?eC9LK3hTTTVjSzdEYXE3bkZFTzBidmxxSGRvRmlyZ2pHWmQyM0FUQVg1QTlM?=
 =?utf-8?B?cDVBcFEzQ2JaRHhoeDZlVDlaaWpPelcwcnYzR2lTRVhxZ1VtZmRzQ3NlT0lP?=
 =?utf-8?B?dDgxcDRzMUVBaTdWaG03bDVMQTZWWHptWC9hcVJ1ZUlYNjczaWpIQUExN0Yr?=
 =?utf-8?B?cnMwT0dvYjRZdUVkR3pqL0tuQjk0ekZVZVBCQkgyd1VMcFcrbWpybFNwRS9l?=
 =?utf-8?B?cGU5eWsveDNtVEJkWHIzOWFPcDlaNVYwRFBUWkZUZFkwUHJPbUxWZGlNeUln?=
 =?utf-8?B?ZVJmV2U5Q0dNbnRoTHlNeXpXZTI5a3BERkpxeUpYSzhaR2JXakJUeVNocGpJ?=
 =?utf-8?B?TkYyUE5zTGp5M1o2VEM2aW5vOEppQklUdnk2cWhYZzE5OFFSOWxqcjdOQ290?=
 =?utf-8?B?amxzN05HZnNlUzNvMWg5SExqWmVaWXcwdDlHTHZMS2ZndnloMFc4QT09?=
X-OriginatorOrg: citrix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 81c1385e-5f22-4dd8-2c63-08df5c391ce3
X-MS-Exchange-CrossTenant-AuthSource: CH8PR03MB8275.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 12:27:27.9294
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 335836de-42ef-43a2-b145-348c2ee9ca5b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Lu1VXdu8S+zIlfCa7dSXdYURSV4VEx/73mVOpQ68yFyi0tu4KPNjQJAXjTO23jub/gWzTkah+WYXaeNFwVNnhxTIOD04LgVTRIG2SAebpjo=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR03MB6595
X-purgate-ID: tlsNG-c1860d/1797510451-D6D4087B-B0281953/0/0
X-purgate-type: clean
X-purgate-size: 1454
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 17/12/2026 12:35 am, Stefano Stabellini wrote:
> On Wed, 16 Dec 2026, Andrew Cooper wrote:
>> The Microsoft UEFI Signing Requirements require all sections to be aligned per
>> the SectionAlignment attribute.
>>
>> Xen.efi on x86 currently selects SectionAlignment=2M but does not honour this
>> for the .data.read_mostly section.  There's no good reason to have it separate
>> from .data, so merge it to avoid needing to pad to 2M.  Follow suit in the
>> other architectures.
>>
>> Use an explicit ALIGN(SMP_CACHE_BYTES) in all architectures, as that's the
>> minimum separation required to make .data.read_mostly function as intended.
>> Some architectures do not have any objects in .data.page_aligned, so do not
>> gain minimum separation as a side effect.
>>
>> No functional change.
>>
>> Link: https://techcommunity.microsoft.com/blog/hardware-dev-center/updated-microsoft-uefi-signing-requirements/1062916
>> Signed-off-by: Andrew Cooper <andrew.cooper3@citrix.com>
> With this, .data is now 2M aligned in xen.efi, but .buildid, .bss and
> .reloc still aren't. Are those being handled separately?

The plan for those is the TODO added in c144aece4251, including the
.sbat section which is sat on the mailing list somewhere.

.data.read_mostly is the odd one out being a top level section that
really oughtn't to be.

>
> Anyway:
>
> Reviewed-by: Stefano Stabellini <sstabellini@kernel.org>

Thanks.

~Andrew


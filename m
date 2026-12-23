Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8D0F606A31A
	for <xen-devel@archiver.kernel.org>; Wed, 23 Dec 2026 21:47:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=citrix.com header.i=@citrix.com header.a=rsa-sha256 header.s=selector1 header.b=yBSCi+fO
Received: from list by lists.xenproject.org with outflank-mailman.1547065.1722100 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgUAm-0003Nz-ME; Wed, 23 Dec 2026 21:47:00 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1547065.1722100; Wed, 23 Dec 2026 21:47:00 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgUAm-0003Ns-JY; Wed, 23 Dec 2026 21:47:00 +0000
Received: by outflank-mailman (input) for mailman id 1547065;
 Wed, 23 Dec 2026 21:46:59 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <andrew.cooper@citrix.com>) id 1xgUAk-0003Nk-U6
 for xen-devel@lists.xenproject.org; Wed, 23 Dec 2026 21:46:59 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xgUAk-009p3m-2Q
 for xen-devel@lists.xenproject.org; Wed, 23 Dec 2026 22:46:58 +0100
Received: from [10.42.69.5] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <andrew.cooper@citrix.com>)
 id 6b2c40f9-2eae-0a2a0a5409dd-0a2a4505b696-34
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 22:46:58 +0100
Received: from [40.93.198.57]
 (helo=CY7PR03CU001.outbound.protection.outlook.com)
 by tlsNG-c201ff.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <andrew.cooper@citrix.com>)
 id 6b2c4150-6ecc-0a2a45050019-285dc639a473-3
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 22:46:57 +0100
Received: from CH8PR03MB8275.namprd03.prod.outlook.com (2603:10b6:610:2b9::7)
 by SA2PR03MB5802.namprd03.prod.outlook.com (2603:10b6:806:f9::13)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Wed, 23 Dec
 2026 21:46:53 +0000
Received: from CH8PR03MB8275.namprd03.prod.outlook.com
 ([fe80::a70d:dc32:bba8:ce37]) by CH8PR03MB8275.namprd03.prod.outlook.com
 ([fe80::a70d:dc32:bba8:ce37%4]) with mapi id 15.21.0709.014; Wed, 23 Dec 2026
 21:46:51 +0000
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
 b=rfpYHQfLyqX37og9iZNI94R4jrjmvgcQGMVnOWH8Q0JdUDgnhYdRokY7RBD9a28OboVobPYaA4YJZIslnqW0rFiUEPNdGOCbkw3B9WBkL3oLS57o5Wji2cwVK82S31PcSz3fcdBFN6Lc2qE/hPvv5ujsQ1eZlUKKZZT0A5Tp50uecyDKyr8konbVq1zkgK/Gy1dDfa/kFlzxpnogXM4vxzZkrviQeGbQk3+DxkCOnGHoQC6+v+soEWXA0k+xQ5AlWAW63F+fnV+21M9dp0Rx2/HpkyEZPQAQUpGaB08QMuYm4vweG8l8mgjeB0Acmbn/7iD8fZtOgl0zc//LYEz66Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=173nzZ1+hEVxDSVo8VM/F8irBv+ioVEHerTWAnT/aKQ=;
 b=Pc1CpVF34xbNo2NPHFmDwLMkVycqM2LTPmCil8d2+GdwQVF9s1zL5g8IwzmOSPZ17iuR/gHPgaMVFJjvageU2Tt7oScssyDsYprQcopXQceBIqvS8JA6AbGeJ2JX+xtp4J6VLRHI5D2VS7Z1tpkkSnsfYmnAN0ojHF0vGrGoK8m1YA/pUw8CbyIgct83AyiY52gg95I8n5CZgi6KSMwaWJ0P9NSBFboXChI9t9iR/PRms1OVi/rRGYVx15QxDFvf2Be3sxFcEU/6OY0X454tCBjDNH2UWVpR026VZwGbh+zYiysbi1vHE5P3N6TVfTOZ5yNLFjVJ2it6inoa4nudvg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=citrix.com; dmarc=pass action=none header.from=citrix.com;
 dkim=pass header.d=citrix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=citrix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=173nzZ1+hEVxDSVo8VM/F8irBv+ioVEHerTWAnT/aKQ=;
 b=yBSCi+fOJX6HhTezpXeysjRgGCDyGU43h4QZx5K85F1LD63RbyCde2N6/e1UuitTV7c1yH+WwGWVLfNaePkTYORn5oAdQSPxOnU+fJQj72hknp5csI/WEF0FA7alpcV3yys8lzd91pNgBmvXQ0lWlA3hbpS5i5/1Rh1MwBcUkWY=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=citrix.com;
Content-Type: multipart/mixed; boundary="------------YWRn0U9whl4XfIlQbiGDa3r1"
Message-ID: <47a97341-fb1a-445a-892c-4af3c2164345@citrix.com>
Date: Wed, 23 Dec 2026 21:46:48 +0000
User-Agent: Mozilla Thunderbird
Cc: Andrew Cooper <andrew.cooper3@citrix.com>,
 =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>,
 Teddy Astie <teddy.astie@vates.tech>
Subject: Re: [PATCH] x86emul: PAUSE vs REX.B
To: Jan Beulich <jbeulich@aol.com>,
 "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
References: <0e7066d1-ad82-4abd-a2ae-e5c69fa7c3e8.ref@aol.com>
 <0e7066d1-ad82-4abd-a2ae-e5c69fa7c3e8@aol.com>
Content-Language: en-GB
From: Andrew Cooper <andrew.cooper3@citrix.com>
Autocrypt: addr=andrew.cooper3@citrix.com; keydata=
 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
 6+ahAA==
In-Reply-To: <0e7066d1-ad82-4abd-a2ae-e5c69fa7c3e8@aol.com>
X-ClientProxiedBy: LO4P123CA0425.GBRP123.PROD.OUTLOOK.COM
 (2603:10a6:600:18b::16) To CH8PR03MB8275.namprd03.prod.outlook.com
 (2603:10b6:610:2b9::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH8PR03MB8275:EE_|SA2PR03MB5802:EE_
X-MS-Office365-Filtering-Correlation-Id: e387bdc4-8a66-4f88-1ad2-08df613e40f5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|376014|23010399003|6049299003|6133799003|22082099003|18002099003|10067099003|3023799007|261021121427099003|261009223027099003|261102123227099003|261022075727099003|11063799006|261022105027099003|261026140227099003|261026121527099003|4053099003|261028144727099003|56012099006|4143699003;
X-Microsoft-Antispam-Message-Info:
	8u6bLFIPbBmFKqfUGmgva+Rb8/1WT5T3c0HT6qFy5v7FgUvn3lz0A5aFU3qdc19i5uo4c7UsJiiiNzmRnTEwYrbpAinRqbXDupXxNb2IIgJ7sHeqLCLOxdJUsUBI0+uH1nPZOi35XHFc9zO1DSLaGkLLCRrs+0Fi9iE1N8bGbX2Fji9IwdyoFjel1TSr8Y2/QWlMBSLbya+5qyun1Xil8FbPsnxu4+jPbA93eVIHQjUK0ftw8WRliJKs3qa9N0fK4g4XNJGy4rMYc+q9CXeGGtgbS1PGoj9c98dKAjPZmpNIEpwmeVLZ+yYZO28HM+aKkeWOp8fFoVocXG7iy/26we+vdY0bgseNiWO8iHOxl7MpXe/GWl7x1EDpBwYVoJccdSdcmPl/5EtnkKuDY6vE/v7b4jeO33O7Fl534DgZCPi8lFy18KI3JApi4R7itLJk3NYNNWYzQxAo56QrySqzzBaIBkYxwj7GbQTZ52cMVtr4rOYrV14y/FVWESUqtEa3cdUK4Mxvo38k20WSv/DvaVNUhVy+NKU5AvX9x4AIMIiBTP+ynW3zkFqixRNIE64vy5QecYfvyTIV4S67oxDjXwU4i56Ej2nRnZvUZ+TtTm+s1Sx9nUcR9xrsww2jZKEVbgmx4TcrgdpF6As7R3rQQSLvpIj6C8ned4x231jQPxc=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH8PR03MB8275.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(23010399003)(6049299003)(6133799003)(22082099003)(18002099003)(10067099003)(3023799007)(261021121427099003)(261009223027099003)(261102123227099003)(261022075727099003)(11063799006)(261022105027099003)(261026140227099003)(261026121527099003)(4053099003)(261028144727099003)(56012099006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?T3hYY1g3L0lob0dlNHNXaEtLTW9HUzRjU080eGNVaWhPOE9pTWlWWjlaTnlZ?=
 =?utf-8?B?TDd5bks3NEY0WTdvS0FlM0doYWdlN2NHcjRMYzdrTlJnNldJYVlRK2hPWGU3?=
 =?utf-8?B?L3I2YVVJVGJkVk1hYXhiVWxYWjl6bldEajRLcnZYMnNLem1ucnhHVXFUTzZT?=
 =?utf-8?B?Q2Q1ekxnYlNWcUM1Zk00T0ZQUTlIbU1tZ3J0RFlPNkpSRjlqQ1hHcHczSDhL?=
 =?utf-8?B?Y2ROaWcvZTh2S1pNN3V6elBMZS9FM0xlbEI5RVRZbnppZVVxa3lLTjZkSUJ2?=
 =?utf-8?B?NU5WbGpHbUxnT2xwa2ZiVFFqRnhZYUhqeVBETWYzN3RTNkFVQ3VyNXI1SDlv?=
 =?utf-8?B?TndvL1lqSldDbDRPRzZsV21xWkh3d0tidEZLKzVwREpMWWdRWWFyZVJLMGd2?=
 =?utf-8?B?bXJiQkkvdVU4OVZWV3hsN3EvRENGazhCWEFUbHJmeDdSaUhNSXdwcFpnTjFz?=
 =?utf-8?B?SXppNkRYLzhFR2E3ekFHTG1nelRqQVZWOWJNTjBpNnFka3dNM0pnZE1xYVBV?=
 =?utf-8?B?MFVJWDBXOEQvRWplMDZHVG42VDBkQkl4QzR2eGlpVHQzVXFLWW41UUc5YWl1?=
 =?utf-8?B?b2wwTm9Ja1kwY2I5UmMySVRQNnZ0K1JKbDd2cGNYdDJ0dzZGWTlFRjR2Nzl4?=
 =?utf-8?B?MVNWL3RYZ2ExKzlWS1pXQWtjcXpnWks0T1RkaGRMQmRteDBIaHpFYk5wWENt?=
 =?utf-8?B?Qll4dVBucUV2V1czSERLZis3cUZqYUxNaGN5ZTMxTlNROUdJR1VsbFdGbWMx?=
 =?utf-8?B?Nk5icEFWa09naElkenRtRndOaTVUK0hQd1hVa0cwOCt1ZzVnUlovS3ByMERM?=
 =?utf-8?B?R2xCcWlybWkwbENnZXRjTkp2R1hLWEpONmtGb0JGNDFpREI4K1gwNks3Tks5?=
 =?utf-8?B?cFB1SWpyQnowbUxtVGZHVGQ3enY0NWl6VnhCczVRSUJwQWErQzhWd3crZ3po?=
 =?utf-8?B?djhFeGtkcmh1bHZTbkdDUXNJNnpDQWRFa2psOFp4dDV6YnNPYzltMC9hQTJa?=
 =?utf-8?B?OER5NTJUQWI0bGdVWXJTbmdnNmZoRlFYQ1NKRE1DT2NYbUdXcXVqYVhkRk9z?=
 =?utf-8?B?VVZ1QUQ5WkpUNWVGZUgvdUtZTHRsZW9UcUFZd0hKaXVIeEpZZWRyTkh2MjMr?=
 =?utf-8?B?Y2w4eHl2SlcxWjZuK2FMRXZhbGxPUXZISFNSN2NBS0RoZldrcmUrc2NXRWVt?=
 =?utf-8?B?dHJuZEJrN3JyL2kxeXEyUTFKVlFXN1ZQREJSSS9UMEU4dkVHYUh6NnNQY245?=
 =?utf-8?B?bmkwanhIWjZQNUY1UFFpQzlzTnRLZkxPZU1wV3Q3YU9aZFlHanNDUFVURDlq?=
 =?utf-8?B?QWx6aTNrRkhDaS9vT25wVGJsSWFnV0ZEd2hoVFQ3VkFKWk15VFNXNjBHa1JC?=
 =?utf-8?B?M2dETVpSRkZEdnpWSkVkeVpRM1Z5UGl2eG1jR1lOVjJlL25FUUo2VHZtZW5i?=
 =?utf-8?B?L2haMExHU2xYckg3Zlk3WTZZZ0FUc01iUEJKZTlmRnhxN1RReXVNOVhUL2xJ?=
 =?utf-8?B?RjVtd1BMZGRhMWRZdHBUaUo0Q21mS3J6Rm5KZzV6L3VrU2QvbE56UXhJcE82?=
 =?utf-8?B?RU9nUVZwZTU2RzBsa0d0WVRlZEluUHFUL3VlbHEzeG1aQUhpbnBTZTlyOCtk?=
 =?utf-8?B?Nm5oTDNMSmpHbjZGckNoRlhIbk5WVTFqQ2hzNmJ5UnUwMEFLajliSUdlU1Bp?=
 =?utf-8?B?TWhDRlF5dDBlM0tqUVcrUEtaMzFQZHV6UXl0dlVKa083dHFuSFVNOU5pUWFC?=
 =?utf-8?B?dHJtZWhCSWFzZy9oUDdBWHV5MkQvU2Z0c1hiQzBhTmlUdmVCT0dQUmJ3aFg1?=
 =?utf-8?B?MFY2dFRrV1dHbm1qSHhKZFZ3V0xiaGN4UXh4Rk9MUHFCRi9raWNLL2pwdHJr?=
 =?utf-8?B?VU1ubWQ5T0VRMURvM2xSZGI2bFAzZDNjT1JmRnJXSDYvcUpFallNOXd2L1RK?=
 =?utf-8?B?WTFudHNXWkRHZVl2aHF6ZzF0VEx6SmU5dGN1VzJxdnVzYlFtK21WMVp0a25H?=
 =?utf-8?B?a2JXNzdLRVpXQWE3MVp0YkdRWTlPdWtZTlpLVklBRlFCVlpoMlc3S25NL1A5?=
 =?utf-8?B?bzJESGdhVlF3ODc5VldNRi85c0hLKzd3cjhzMVRkNE90b0t3M0NkVGVvODA4?=
 =?utf-8?B?dXgxZUx4eHpQeDdESE1Ha1lqVndVY09GOGlEa0g0YWhTZXdlM2s1QjJSOGpx?=
 =?utf-8?B?K3EzNkZaZWtTSXd0MVlMWjFIQURXUzgwa3hjMEF1a3VseFcvRThwVVZ4SVhE?=
 =?utf-8?B?ZngwaTBYSVNkRE9tVEFPcGlSQ0ZFbnNuRkI5UDhPTUgyK2hqZjJoalNqSkZv?=
 =?utf-8?B?dzFIbmZBVjJiMjRoMmk0UGx0U0xlWWMzY0RCV2I0RzJZOGdMTCtWT2YwazVS?=
 =?utf-8?Q?an0xHZsblt3mmRkM=3D?=
X-OriginatorOrg: citrix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e387bdc4-8a66-4f88-1ad2-08df613e40f5
X-MS-Exchange-CrossTenant-AuthSource: CH8PR03MB8275.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Dec 2026 21:46:51.8321
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 335836de-42ef-43a2-b145-348c2ee9ca5b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 1AfDEpusA/giDh3uhRSYILs1M/NJ5HBly0+eB8D52zdReU5ETLAW++M95nhnH44+xQZAIjOEOkBxLwuYR0cGa0FqdUk32XZ/OxuNVdOXitI=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA2PR03MB5802
X-purgate-ID: tlsNG-c201ff/1798062418-083690FD-082AAF66/0/0
X-purgate-type: clean
X-purgate-size: 13183
X-Spam-Status: No, score=-13.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--------------YWRn0U9whl4XfIlQbiGDa3r1
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 23/12/2026 2:39 pm, Jan Beulich wrote:
> On Intel the F3 prefix uniformly alters the meaning of opcode 90, like it
> does for other major opcodes where F3/F2 alter meaning. AMD hardware,
> otoh, considers this a normal XCHG when REX.B is set.
>
> While there also style-adjust the other involved fall-through.
>
> Reported-by: Teddy Astie <teddy.astie@vates.tech>
> Signed-off-by: Jan Beulich <jan@xenproject.org>
> ---
> As (for the time being) I don't have access to AMD hardware anymore, I
> can't check whether an operand size override also squashes the PAUSE-ness
> of the (major) opcode.

I had my AI generate a test case (attached) exploring this.

Full summary:

Both CPUs decode opcode 90 the same way except in one case: when F3 and REX.B are both present, Intel executes PAUSE and AMD executes XCHG. I tested an Intel i7-13800H (under WSL2) and an AMD EPYC 8024P (Zen4c, Xen PV dom0).
  Same on both CPUs
  - 90 is always a real NOP. It never acts as XCHG %eax,%eax, which would zero-extend %rax, whatever the prefixes (66, F2, F3, 40, REX.W, REX.R or REX.X).
  - Only REX.B makes it a real exchange: 41 90 is XCHG %r8d,%eax and 49 90 is XCHG %r8,%rax.
  - Without REX.B, the instruction is PAUSE whenever F3 is the last of F2/F3. F2 F3 90 is PAUSE and F3 F2 90 is a NOP. 66, REX.W, REX.R and REX.X make no difference.
  - 66 makes a REX.B exchange 16-bit (66 41 90 is XCHG %r8w,%ax), and REX.W overrides it.
  - F2 is ignored.
  - REX before a legacy prefix is ignored, as the architecture requires, so 41 F3 90 is PAUSE on both.
  - No encoding faulted.

  Difference: F3 together with REX.B
  ┌─────────────┬────────────────────┬──────────────────────────┐
  │  Encoding   │       Intel        │           AMD            │
  ├─────────────┼────────────────────┼──────────────────────────┤
  │ F3 41 90    │ PAUSE, no exchange │ XCHG %r8d,%eax, no pause │
  ├─────────────┼────────────────────┼──────────────────────────┤
  │ F3 49 90    │ PAUSE, no exchange │ XCHG %r8,%rax, no pause  │
  ├─────────────┼────────────────────┼──────────────────────────┤
  │ 66 F3 41 90 │ PAUSE, no exchange │ XCHG %r8w,%ax, no pause  │
  ├─────────────┼────────────────────┼──────────────────────────┤
  │ F2 F3 41 90 │ PAUSE, no exchange │ XCHG %r8d,%eax, no pause │
  └─────────────┴────────────────────┴──────────────────────────┘

  Intel checks for F3 first and ignores REX.B. AMD treats REX.B as selecting r8 and then ignores F3, like any other unused prefix.


~Andrew
--------------YWRn0U9whl4XfIlQbiGDa3r1
Content-Type: text/x-csrc; charset=UTF-8; name="pause.c"
Content-Disposition: attachment; filename="pause.c"
Content-Transfer-Encoding: base64

LyoKICogcGF1c2UuYyAtIHByb2JlIGhvdyA2NiwgRjIsIEYzIGFuZCBSRVggcHJlZml4ZXMgaW50
ZXJhY3Qgd2l0aCBvcGNvZGUgMHg5MC4KICoKICogSW4gNjQtYml0IG1vZGUsIDB4OTAgaXMgc3Bl
Y2lhbDoKICogICA5MCAgICAgICAgIE5PUCAoKm5vdCogWENIRyAlZWF4LCVlYXgsIHdoaWNoIHdv
dWxkIHplcm8tZXh0ZW5kICVyYXgpCiAqICAgRjMgOTAgICAgICBQQVVTRQogKiAgIDQxIDkwICAg
ICAgWENIRyAlcjhkLCVlYXggKFJFWC5CIHNlbGVjdHMgYSByZWFsIHJlZ2lzdGVyIGV4Y2hhbmdl
KQogKiAgIDQ5IDkwICAgICAgWENIRyAlcjgsJXJheAogKiAgIDQ4IDkwICAgICAgWENIRyAlcmF4
LCVyYXggPT0gTk9QCiAqCiAqIEZvciBlYWNoIHByZWZpeCBjb21iaW5hdGlvbiB3ZSBleGVjdXRl
IHRoZSBpbnN0cnVjdGlvbiBvbmNlIHdpdGgga25vd24KICogdmFsdWVzIGluICVyYXggYW5kICVy
OCB0byBzZWUgaXRzIGFyY2hpdGVjdHVyYWwgZWZmZWN0LCBhbmQgZXhlY3V0ZSBhIHJ1bgogKiBv
ZiBOIGNvcGllcyB1bmRlciBSRFRTQyB0byBzZWUgd2hldGhlciBpdCBiZWhhdmVzIGFzIFBBVVNF
ICh0ZW5zIG9mIGN5Y2xlcwogKiBvciBtb3JlIGVhY2gpIG9yIGFzIE5PUC9YQ0hHIChhYm91dCBh
IGN5Y2xlIGVhY2gpLgogKgogKiBCdWlsZDogZ2NjIC1PMiAtV2FsbCAtbyBwYXVzZSBwYXVzZS5j
CiAqLwojZGVmaW5lIF9HTlVfU09VUkNFCiNpbmNsdWRlIDxzZXRqbXAuaD4KI2luY2x1ZGUgPHNp
Z25hbC5oPgojaW5jbHVkZSA8c3RkYm9vbC5oPgojaW5jbHVkZSA8c3RkaW50Lmg+CiNpbmNsdWRl
IDxzdGRpby5oPgojaW5jbHVkZSA8c3RkbGliLmg+CiNpbmNsdWRlIDxzdHJpbmcuaD4KI2luY2x1
ZGUgPHN5cy9tbWFuLmg+CiNpbmNsdWRlIDx4ODZpbnRyaW4uaD4KCiNkZWZpbmUgUkFYMCAgMHgx
MTExMTExMTIyMjIyMjIyVUxMCiNkZWZpbmUgUjgwICAgMHgzMzMzMzMzMzQ0NDQ0NDQ0VUxMCiNk
ZWZpbmUgTlJFUCAgMjU2CiNkZWZpbmUgTlJVTlMgMjAwCgpzdGF0aWMgdWludDhfdCAqY29kZTsK
c3RhdGljIHNpZ2ptcF9idWYgam1wOwpzdGF0aWMgdm9sYXRpbGUgaW50IGZhdWx0X3NpZzsKCnN0
YXRpYyB2b2lkIGhhbmRsZXIoaW50IHNpZykKewogICAgZmF1bHRfc2lnID0gc2lnOwogICAgc2ln
bG9uZ2ptcChqbXAsIDEpOwp9CgovKgogKiAgICAgbW92ICAkUkFYMCwgJXJheAogKiAgICAgbW92
ICAkUjgwLCAgJXI4CiAqICAgICA8aW5zbj4KICogICAgIG1vdiAgJXJheCwgKCVyZGkpCiAqICAg
ICBtb3YgICVyOCwgIDgoJXJkaSkKICogICAgIHJldAogKi8Kc3RhdGljIGJvb2wgcnVuX2VmZmVj
dChjb25zdCB1aW50OF90ICppbnNuLCBzaXplX3QgbGVuLCB1aW50NjRfdCBvdXRbMl0pCnsKICAg
IHN0YXRpYyBjb25zdCB1aW50OF90IHRhaWxbXSA9IHsKICAgICAgICAweDQ4LCAweDg5LCAweDA3
LCAgICAgICAgICAgICAvKiBtb3YgJXJheCwgKCVyZGkpICAqLwogICAgICAgIDB4NGMsIDB4ODks
IDB4NDcsIDB4MDgsICAgICAgIC8qIG1vdiAlcjgsIDgoJXJkaSkgICovCiAgICAgICAgMHhjMywg
ICAgICAgICAgICAgICAgICAgICAgICAgLyogcmV0ICAgICAgICAgICAgICAgKi8KICAgIH07CiAg
ICB1aW50NjRfdCByYXgwID0gUkFYMCwgcjgwID0gUjgwOwogICAgdWludDhfdCAqcCA9IGNvZGU7
CgogICAgKnArKyA9IDB4NDg7ICpwKysgPSAweGI4OyBtZW1jcHkocCwgJnJheDAsIDgpOyBwICs9
IDg7CiAgICAqcCsrID0gMHg0OTsgKnArKyA9IDB4Yjg7IG1lbWNweShwLCAmcjgwLCA4KTsgcCAr
PSA4OwogICAgbWVtY3B5KHAsIGluc24sIGxlbik7IHAgKz0gbGVuOwogICAgbWVtY3B5KHAsIHRh
aWwsIHNpemVvZih0YWlsKSk7IHAgKz0gc2l6ZW9mKHRhaWwpOwogICAgX19idWlsdGluX19fY2xl
YXJfY2FjaGUoKGNoYXIgKiljb2RlLCAoY2hhciAqKXApOwoKICAgIGZhdWx0X3NpZyA9IDA7CiAg
ICBpZiAoIHNpZ3NldGptcChqbXAsIDEpICkKICAgICAgICByZXR1cm4gZmFsc2U7CiAgICAoKHZv
aWQgKCopKHVpbnQ2NF90ICopKWNvZGUpKG91dCk7CgogICAgcmV0dXJuIHRydWU7Cn0KCi8qIE1p
bmltdW0gVFNDIHRpY2tzIHRvIGV4ZWN1dGUgQG4gY29waWVzIG9mIEBpbnNuIGZvbGxvd2VkIGJ5
IFJFVC4gKi8Kc3RhdGljIHVpbnQ2NF90IHRpbWVfYmxvY2soY29uc3QgdWludDhfdCAqaW5zbiwg
c2l6ZV90IGxlbiwgdW5zaWduZWQgaW50IG4pCnsKICAgIHVpbnQ2NF90IGJlc3QgPSBVSU5UNjRf
TUFYOwogICAgdWludDhfdCAqcCA9IGNvZGU7CgogICAgZm9yICggdW5zaWduZWQgaW50IGkgPSAw
OyBpIDwgbjsgaSsrLCBwICs9IGxlbiApCiAgICAgICAgbWVtY3B5KHAsIGluc24sIGxlbik7CiAg
ICAqcCsrID0gMHhjMzsKICAgIF9fYnVpbHRpbl9fX2NsZWFyX2NhY2hlKChjaGFyICopY29kZSwg
KGNoYXIgKilwKTsKCiAgICBmb3IgKCB1bnNpZ25lZCBpbnQgciA9IDA7IHIgPCBOUlVOUzsgcisr
ICkKICAgIHsKICAgICAgICB1bnNpZ25lZCBpbnQgYXV4OwogICAgICAgIHVpbnQ2NF90IHQwLCB0
MTsKCiAgICAgICAgX21tX2xmZW5jZSgpOwogICAgICAgIHQwID0gX19yZHRzY3AoJmF1eCk7CiAg
ICAgICAgKCh2b2lkICgqKSh2b2lkKSljb2RlKSgpOwogICAgICAgIHQxID0gX19yZHRzY3AoJmF1
eCk7CiAgICAgICAgX21tX2xmZW5jZSgpOwoKICAgICAgICBpZiAoIHQxIC0gdDAgPCBiZXN0ICkK
ICAgICAgICAgICAgYmVzdCA9IHQxIC0gdDA7CiAgICB9CgogICAgcmV0dXJuIGJlc3Q7Cn0KCnN0
YXRpYyB1aW50NjRfdCBiYXNlbGluZTsKCnN0YXRpYyBkb3VibGUgdGlja3NfcGVyX2luc24oY29u
c3QgdWludDhfdCAqaW5zbiwgc2l6ZV90IGxlbikKewogICAgdWludDY0X3QgdCA9IHRpbWVfYmxv
Y2soaW5zbiwgbGVuLCBOUkVQKTsKCiAgICByZXR1cm4gdCA+IGJhc2VsaW5lID8gKGRvdWJsZSko
dCAtIGJhc2VsaW5lKSAvIE5SRVAgOiAwLjA7Cn0KCnN0YXRpYyBjb25zdCBjaGFyICpjbGFzc2lm
eShjb25zdCB1aW50NjRfdCBvdXRbMl0pCnsKICAgIHN0YXRpYyBjaGFyIGJ1Zls0OF07CiAgICB1
aW50NjRfdCByYXggPSBvdXRbMF0sIHI4ID0gb3V0WzFdOwoKICAgIGlmICggcmF4ID09IFJBWDAg
JiYgcjggPT0gUjgwICkKICAgICAgICByZXR1cm4gIm5vcCI7CiAgICBpZiAoIHJheCA9PSAodWlu
dDMyX3QpUkFYMCAmJiByOCA9PSBSODAgKQogICAgICAgIHJldHVybiAiemV4dC1lYXgiOwogICAg
aWYgKCByYXggPT0gUjgwICYmIHI4ID09IFJBWDAgKQogICAgICAgIHJldHVybiAieGNoZzY0IjsK
ICAgIGlmICggcmF4ID09ICh1aW50MzJfdClSODAgJiYgcjggPT0gKHVpbnQzMl90KVJBWDAgKQog
ICAgICAgIHJldHVybiAieGNoZzMyIjsKICAgIGlmICggcmF4ID09ICgoUkFYMCAmIH4weGZmZmZV
TEwpIHwgKFI4MCAmIDB4ZmZmZikpICYmCiAgICAgICAgIHI4ICA9PSAoKFI4MCAmIH4weGZmZmZV
TEwpIHwgKFJBWDAgJiAweGZmZmYpKSApCiAgICAgICAgcmV0dXJuICJ4Y2hnMTYiOwoKICAgIHNu
cHJpbnRmKGJ1Ziwgc2l6ZW9mKGJ1ZiksICI/JWxseCIsICh1bnNpZ25lZCBsb25nIGxvbmcpcmF4
KTsKICAgIHJldHVybiBidWY7Cn0KCnN0cnVjdCBwZnggeyBjb25zdCBjaGFyICpuYW1lOyB1aW50
OF90IGJbMl07IHNpemVfdCBuOyB9OwoKc3RhdGljIGNvbnN0IHN0cnVjdCBwZnggbGVnYWN5W10g
PSB7CiAgICB7ICItIiwgICAgIHt9LCAgICAgICAgICAgICAwIH0sCiAgICB7ICI2NiIsICAgIHsg
MHg2NiB9LCAgICAgICAxIH0sCiAgICB7ICJGMiIsICAgIHsgMHhmMiB9LCAgICAgICAxIH0sCiAg
ICB7ICJGMyIsICAgIHsgMHhmMyB9LCAgICAgICAxIH0sCiAgICB7ICI2NiBGMyIsIHsgMHg2Niwg
MHhmMyB9LCAyIH0sCiAgICB7ICJGMyA2NiIsIHsgMHhmMywgMHg2NiB9LCAyIH0sCiAgICB7ICI2
NiBGMiIsIHsgMHg2NiwgMHhmMiB9LCAyIH0sCiAgICB7ICJGMiA2NiIsIHsgMHhmMiwgMHg2NiB9
LCAyIH0sCiAgICB7ICJGMiBGMyIsIHsgMHhmMiwgMHhmMyB9LCAyIH0sCiAgICB7ICJGMyBGMiIs
IHsgMHhmMywgMHhmMiB9LCAyIH0sCn07CiNkZWZpbmUgTlJfTEVHQUNZIChzaXplb2YobGVnYWN5
KSAvIHNpemVvZihsZWdhY3lbMF0pKQoKc3RhdGljIGNvbnN0IHN0cnVjdCB7IGNvbnN0IGNoYXIg
Km5hbWU7IGludCBiOyB9IHJleFtdID0gewogICAgeyAiLSIsICAgICAgICAgIC0xIH0sCiAgICB7
ICI0MCIsICAgICAgIDB4NDAgfSwKICAgIHsgIjQxIC5CIiwgICAgMHg0MSB9LAogICAgeyAiNDIg
LlgiLCAgICAweDQyIH0sCiAgICB7ICI0NCAuUiIsICAgIDB4NDQgfSwKICAgIHsgIjQ4IC5XIiwg
ICAgMHg0OCB9LAogICAgeyAiNDkgLldCIiwgICAweDQ5IH0sCn07CiNkZWZpbmUgTlJfUkVYIChz
aXplb2YocmV4KSAvIHNpemVvZihyZXhbMF0pKQoKLyoKICogcmV4X2ZpcnN0OiBwbGFjZSBSRVgg
YmVmb3JlIHRoZSBsZWdhY3kgcHJlZml4ZXMuICBBIFJFWCBwcmVmaXggd2hpY2ggaXNuJ3QKICog
aW1tZWRpYXRlbHkgZm9sbG93ZWQgYnkgdGhlIG9wY29kZSBpcyBhcmNoaXRlY3R1cmFsbHkgaWdu
b3JlZC4KICovCnN0YXRpYyBzaXplX3QgYnVpbGQodWludDhfdCAqaW5zbiwgY29uc3Qgc3RydWN0
IHBmeCAqbCwgaW50IHIsIGJvb2wgcmV4X2ZpcnN0KQp7CiAgICBzaXplX3QgbGVuID0gMDsKCiAg
ICBpZiAoIHJleF9maXJzdCAmJiByID49IDAgKQogICAgICAgIGluc25bbGVuKytdID0gcjsKICAg
IG1lbWNweShpbnNuICsgbGVuLCBsLT5iLCBsLT5uKTsKICAgIGxlbiArPSBsLT5uOwogICAgaWYg
KCAhcmV4X2ZpcnN0ICYmIHIgPj0gMCApCiAgICAgICAgaW5zbltsZW4rK10gPSByOwogICAgaW5z
bltsZW4rK10gPSAweDkwOwoKICAgIHJldHVybiBsZW47Cn0KCnN0YXRpYyB2b2lkIHRhYmxlKGJv
b2wgcmV4X2ZpcnN0KQp7CiAgICBwcmludGYoIlxuPT09ICVzID09PVxuIiwgcmV4X2ZpcnN0ID8g
IltSRVhdIFtsZWdhY3ldIDkwICAoUkVYIG5vdCBhZGphY2VudCB0byBvcGNvZGUpIgogICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIDogIltsZWdhY3ldIFtSRVhdIDkwIik7
CiAgICBwcmludGYoIiUtN3MiLCAibGVnYWN5Iik7CiAgICBmb3IgKCBzaXplX3QgaiA9IDA7IGog
PCBOUl9SRVg7IGorKyApCiAgICAgICAgcHJpbnRmKCIgJS0xNXMiLCByZXhbal0ubmFtZSk7CiAg
ICBwcmludGYoIlxuIik7CgogICAgZm9yICggc2l6ZV90IGkgPSByZXhfZmlyc3QgPyAxIDogMDsg
aSA8IE5SX0xFR0FDWTsgaSsrICkKICAgIHsKICAgICAgICBwcmludGYoIiUtN3MiLCBsZWdhY3lb
aV0ubmFtZSk7CgogICAgICAgIGZvciAoIHNpemVfdCBqID0gMDsgaiA8IE5SX1JFWDsgaisrICkK
ICAgICAgICB7CiAgICAgICAgICAgIHVpbnQ4X3QgaW5zbls4XTsKICAgICAgICAgICAgc2l6ZV90
IGxlbiA9IGJ1aWxkKGluc24sICZsZWdhY3lbaV0sIHJleFtqXS5iLCByZXhfZmlyc3QpOwogICAg
ICAgICAgICB1aW50NjRfdCBvdXRbMl07CiAgICAgICAgICAgIGNoYXIgY2VsbFs2NF07CgogICAg
ICAgICAgICBpZiAoICFydW5fZWZmZWN0KGluc24sIGxlbiwgb3V0KSApCiAgICAgICAgICAgICAg
ICBzbnByaW50ZihjZWxsLCBzaXplb2YoY2VsbCksICJTSUclZCIsIGZhdWx0X3NpZyk7CiAgICAg
ICAgICAgIGVsc2UKICAgICAgICAgICAgewogICAgICAgICAgICAgICAgZG91YmxlIHQgPSB0aWNr
c19wZXJfaW5zbihpbnNuLCBsZW4pOwoKICAgICAgICAgICAgICAgIHNucHJpbnRmKGNlbGwsIHNp
emVvZihjZWxsKSwgIiVzICU1LjFmJXMiLAogICAgICAgICAgICAgICAgICAgICAgICAgY2xhc3Np
Znkob3V0KSwgdCwgdCA+IDUuMCA/ICJQIiA6ICIgIik7CiAgICAgICAgICAgIH0KICAgICAgICAg
ICAgcHJpbnRmKCIgJS0xNXMiLCBjZWxsKTsKICAgICAgICB9CiAgICAgICAgcHJpbnRmKCJcbiIp
OwogICAgfQp9CgppbnQgbWFpbih2b2lkKQp7CiAgICBzdHJ1Y3Qgc2lnYWN0aW9uIHNhID0geyAu
c2FfaGFuZGxlciA9IGhhbmRsZXIgfTsKCiAgICBzZXR2YnVmKHN0ZG91dCwgTlVMTCwgX0lPTkJG
LCAwKTsKCiAgICBjb2RlID0gbW1hcChOVUxMLCA4MTkyLCBQUk9UX1JFQUQgfCBQUk9UX1dSSVRF
IHwgUFJPVF9FWEVDLAogICAgICAgICAgICAgICAgTUFQX1BSSVZBVEUgfCBNQVBfQU5PTllNT1VT
LCAtMSwgMCk7CiAgICBpZiAoIGNvZGUgPT0gTUFQX0ZBSUxFRCApCiAgICAgICAgcmV0dXJuIHBl
cnJvcigibW1hcCIpLCAxOwoKICAgIHNpZ2VtcHR5c2V0KCZzYS5zYV9tYXNrKTsKICAgIHNpZ2Fj
dGlvbihTSUdJTEwsICZzYSwgTlVMTCk7CiAgICBzaWdhY3Rpb24oU0lHU0VHViwgJnNhLCBOVUxM
KTsKICAgIHNpZ2FjdGlvbihTSUdCVVMsICZzYSwgTlVMTCk7CgogICAgYmFzZWxpbmUgPSB0aW1l
X2Jsb2NrKE5VTEwsIDAsIDApOwoKICAgIHByaW50ZigiRWFjaCBjZWxsOiA8YXJjaGl0ZWN0dXJh
bCBlZmZlY3Q+IDxUU0MgdGlja3MgcGVyIGluc24+W1AgaWYgPiA1XVxuIgogICAgICAgICAgICIg
IG5vcCAgICAgIHJheC9yOCB1bmNoYW5nZWRcbiIKICAgICAgICAgICAiICB6ZXh0LWVheCByYXgg
emVyby1leHRlbmRlZCBmcm9tIGVheCwgcjggdW5jaGFuZ2VkXG4iCiAgICAgICAgICAgIiAgeGNo
Z05OICAgcmF4IGFuZCByOCBleGNoYW5nZWQgYXQgTk4gYml0cyAoMzIgemVyby1leHRlbmRzKVxu
IgogICAgICAgICAgICJSZWZlcmVuY2U6IDkwID0gJS4xZiwgRjMgOTAgPSAlLjFmIHRpY2tzL2lu
c24sIGVtcHR5IGJsb2NrID0gJWxsdSB0aWNrc1xuIiwKICAgICAgICAgICB0aWNrc19wZXJfaW5z
bigoY29uc3QgdWludDhfdFtdKXsgMHg5MCB9LCAxKSwKICAgICAgICAgICB0aWNrc19wZXJfaW5z
bigoY29uc3QgdWludDhfdFtdKXsgMHhmMywgMHg5MCB9LCAyKSwKICAgICAgICAgICAodW5zaWdu
ZWQgbG9uZyBsb25nKWJhc2VsaW5lKTsKCiAgICB0YWJsZShmYWxzZSk7CiAgICB0YWJsZSh0cnVl
KTsKCiAgICByZXR1cm4gMDsKfQo=

--------------YWRn0U9whl4XfIlQbiGDa3r1--


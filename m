Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67C21606A31D
	for <xen-devel@archiver.kernel.org>; Tue,  8 Dec 2026 14:21:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=citrix.com header.i=@citrix.com header.a=rsa-sha256 header.s=selector1 header.b=J6IrtOFu
Received: from list by lists.xenproject.org with outflank-mailman.1518460.1707205 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xaw4X-0007t4-Ic; Tue, 08 Dec 2026 14:21:37 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1518460.1707205; Tue, 08 Dec 2026 14:21:37 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xaw4X-0007sv-Du; Tue, 08 Dec 2026 14:21:37 +0000
Received: by outflank-mailman (input) for mailman id 1518460;
 Tue, 08 Dec 2026 14:21:36 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <andrew.cooper@citrix.com>) id 1xaw4V-0007sp-Re
 for xen-devel@lists.xenproject.org; Tue, 08 Dec 2026 14:21:36 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xaw4V-00E45g-8E
 for xen-devel@lists.xenproject.org; Tue, 08 Dec 2026 15:21:35 +0100
Received: from [10.42.69.4] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <andrew.cooper@citrix.com>)
 id 6b181267-bab6-0a2a0a5309dd-0a2a4504878e-18
 for <xen-devel@lists.xenproject.org>; Tue, 08 Dec 2026 15:21:35 +0100
Received: from [40.93.196.36]
 (helo=SA9PR02CU001.outbound.protection.outlook.com)
 by tlsNG-ebf023.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <andrew.cooper@citrix.com>)
 id 6b18126c-b57f-0a2a45040019-285dc424668d-3
 for <xen-devel@lists.xenproject.org>; Tue, 08 Dec 2026 15:21:34 +0100
Received: from CH8PR03MB8275.namprd03.prod.outlook.com (2603:10b6:610:2b9::7)
 by BN9PR03MB6106.namprd03.prod.outlook.com (2603:10b6:408:11b::6)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Tue, 8 Dec 2026
 14:21:30 +0000
Received: from CH8PR03MB8275.namprd03.prod.outlook.com
 ([fe80::a70d:dc32:bba8:ce37]) by CH8PR03MB8275.namprd03.prod.outlook.com
 ([fe80::a70d:dc32:bba8:ce37%4]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 14:21:29 +0000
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
 b=shcInozoOKdBZwjUTYyKLyVdi6yAm2FSPD1D+YTpcA+OJIf/TDxjXBTci2Ln1hfItCJUDqYpll7fVRrT2VhiAavIIRtWyF4a5v24BVRc24rE+EtqZ55Yhs/igkw6otZBPPS/Mx8ExyOr4CEX+ncw7ik+o9Wy4TqXWinFR0zh7vyyxSPchdZz01R7t0MkyL3bCs18+nQ/greCC7ChUm88jM3D9NyNWkaCQW1bXFHVb4DRwFo3t8xkN/AyKlCOusr/Ofj83uXzeRM7fxr1GiXONlMevFK+quFc0cBJAREnJfCA72j0QOkl4aPHHY9k89EcmKPbGf5Yy7fXoIOxtAeOYw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=KAuDZsdS9flRf3AqlvXQeksYvmAb9gqXIbf/ZTVWLTo=;
 b=Y4LOS86D6wmZ3lfMEGiqOnpFvoZDvuVASuz9ns95xNF82735n+QraFxA05KHYuZtDXrRo1QaE8BrLAOMAHtLQaFTHjZupjkNcqzwFz2jpIPtojOuIwRbUxrX/sgxBc49mZ1VKSlxzxOni1rSj82X3eQlZ7jqZHHh7RHUDBnfn1PL3PNO3noEsYxQWZRbr1oP9QUZKL+ovbMXQFIG5Mg5PAsrs6DaGhgXziSB3GHPh5JuuzqNyVymhN2J36cfyNbgAHFShcyb1IjmsKfh2uTUnbXWD2sE+vZRnmiquA8hsu5bMC/BQjZxd/f5cwH53Vk1jQxrIKj24iBnVKSDBVBDOQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=citrix.com; dmarc=pass action=none header.from=citrix.com;
 dkim=pass header.d=citrix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=citrix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=KAuDZsdS9flRf3AqlvXQeksYvmAb9gqXIbf/ZTVWLTo=;
 b=J6IrtOFuvz7nTvYSf94hq48lBUpmsfw91ecOb6rHAg+q3nIrJ5J5TzbLyHJLtmnyygRvMHhGH9/tp7OdFiCeUn0sVPdtt4gqHQPODmD+kD/XvKx3XpvjtNF3w+i86rTrmxRK0XtTtLwK6/m5XN+UYop+dsTB/FX+ywWhlAXIUeE=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=citrix.com;
Message-ID: <645d708e-b3fa-4e63-9b2f-83db8098c67a@citrix.com>
Date: Tue, 8 Dec 2026 14:21:26 +0000
User-Agent: Mozilla Thunderbird
Cc: Andrew Cooper <andrew.cooper3@citrix.com>,
 Teddy Astie <teddy.astie@vates.tech>, =?UTF-8?Q?Roger_Pau_Monn=C3=A9?=
 <roger.pau@amd.com>
Subject: Re: [PATCH v2] VMX: don't have TS set in HOST_CR0
To: Jan Beulich <jbeulich@suse.com>,
 "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
References: <c503b329-78a7-4d3d-b7cb-c1ecdd6f4b63@suse.com>
 <3a1e8e2b-6eb0-4229-ae5d-9ef64c47f1c8@citrix.com>
Content-Language: en-GB
From: Andrew Cooper <andrew.cooper3@citrix.com>
Autocrypt: addr=andrew.cooper3@citrix.com; keydata=
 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
 6+ahAA==
In-Reply-To: <3a1e8e2b-6eb0-4229-ae5d-9ef64c47f1c8@citrix.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: LO4P265CA0123.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:600:2c6::10) To CH8PR03MB8275.namprd03.prod.outlook.com
 (2603:10b6:610:2b9::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH8PR03MB8275:EE_|BN9PR03MB6106:EE_
X-MS-Office365-Filtering-Correlation-Id: f81f340f-7603-4be6-79b6-08df55368d1c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|23010399003|376014|11063799006|4143699003|18002099003|22082099003|10067099003|56012099006|261022105027099003|261026121527099003|261028144727099003|261022075727099003|261026140227099003|261009223027099003|261009221227099003;
X-Microsoft-Antispam-Message-Info:
	mvrICtND29+/IuHxND3bUF9vFbJuV45IRZg6qsz0/l9b+DZyBNXF/+zkVMtcthwtncm+JKh5moIe6oqZwhlWB82NuToH804xhtYi2aOZm7QYdtHyunQ5KAp9vkx6nunaNXrQcc6IigOfXu0C4FBU0Gk/Tn0UKq98GPYPdlUG5P/SaCMfD/BXeM5ACMtWOz8BsI8qEzowU5H03JU9YnSnkixdYXFbdmTjNPumV1khWYP4P/S1JK5ubkDZ4RiOnbbFZ6H/uTfN//W5+35inW1BB2qY1iM0xVtIpYws47EGoDLtAhs0GnO+kTDHozXGy2giYyVei69PUKJEbU7A14f7IB0cUNFK/Iupr6HN0SfNnHs4vZh4fcM6Yv8BaNPEcwJ+0OOfXa4YH/3hohduXj/AwG0DVBzc+Yx9Tj0MWcadRKElCaBG54r0/DSh10TE/th1L31SP/LZ/xIy5Tjhyo1fgou9DGgf+1KMkWjs0hbN8NtoMFII5M8dGjHx1b8sSpomFh/xaVu38Aw99WPcx7mJpDg+HM5e6MObg9U46dio48xWCgAJIYZvDkLuX0z2nFIkSvchKEh7wWCCOaLSp5ywRKaxDRUNIk5zHtWyqtZpLyV18rAaBKKG27pEaZQ4kgMTuwN1sPAr6neSbY8GDdJo+YY9BKQDretIz0zkVVmPm7Y=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH8PR03MB8275.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(11063799006)(4143699003)(18002099003)(22082099003)(10067099003)(56012099006)(261022105027099003)(261026121527099003)(261028144727099003)(261022075727099003)(261026140227099003)(261009223027099003)(261009221227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?SkdSL3ozVXl2UVFKS0plZ1c5WUcwcVIyUDIyVk1vN2dUUmFwNCtueGh3NHYr?=
 =?utf-8?B?SDU4cXUwOTJqQzRydnZVdXgwb1J2TkpSL25VWmpRZEI2OWk3SGFmY21qL0Z4?=
 =?utf-8?B?V1E2VUEzSFc3UzlkYWNoZ2pJU1VoaUptK1ZCbnl5cWc5bUZYblFVbVcxNjBB?=
 =?utf-8?B?OGd5V1pOaXg5TWVOWWZycEFYelY1SzFJSGVONEJCcTV5eEovRThuSmp3VEly?=
 =?utf-8?B?dzUvTVZ1ZHY5Z21EWVpCL2VXSXNkZ0ZaWGI3U2F0MU5kZEdYZ2hGNUJWNTM2?=
 =?utf-8?B?SEs0d1B5RnhRMHhxbDJXVS8xOVVtNEFZVmowYmpWbUkrOUl2cWR6cmYvQ2pE?=
 =?utf-8?B?WS9QdzBoclF5VEkyY2dUNjUvNHNsQTFWNFFVWW1xaXdRQW1OU2cxM1dIZWNR?=
 =?utf-8?B?aUlWSE9BOGN1cnVPMmV6QTJZMGJzaURjU2orZHZySVA4V09Qb0QxM3VvbkFz?=
 =?utf-8?B?dEFqWFRmSndiVkZYVkJsRllwWmhZM0l3d0d4QVl5TlN5NjVobENXeENEM2xR?=
 =?utf-8?B?MlYwNSt6VkpWUHBTUkRuZm1xai9KMGVuU3ZQWEU0U3NTM1hQdVBqRFlWRWtB?=
 =?utf-8?B?K1JXZkRCUDhndWtVWEIrbGc0M0JhOWJ6QXY0RnZoTzlFakhldzE2eWgxTytG?=
 =?utf-8?B?dDlDL0wyaDJDby9sYURSQnRqd1IrYzBLdVp0dVhJMkQzWEdtQWE4UG1OMUxj?=
 =?utf-8?B?MS9KQ3RuTUZzNWVyakVFZjRvRUJwMVd5ZlVDQkZiRWhodjlMM0x3QVQ3Tmhm?=
 =?utf-8?B?MDJJQTlIZTFlWVJEUm5hUTlYTGJ3azFvUkRlRkpReVJPOWlZNy8xZ0xQRUNV?=
 =?utf-8?B?NGhrelJ3dHdlcVZUM0tXcG9JZSthb1RMdnBGTnFTc1JsUnF6djh0S3pwa0li?=
 =?utf-8?B?bTVnTXlyNXlKRXJPdlRjUzVDVWM0SmVaRE1LOUtYdEJmK3BuWStaWTRuL0JX?=
 =?utf-8?B?ak9nVDhaSEg0Tlg0aFZCaE9YN0hqd3R4SWxaWGptSTN3S0RTM0Q3TUNkaE5u?=
 =?utf-8?B?aVdjYkpWLytmUk90K0NpRkNqSUZtNXJaR2pQWlJQNFlhaGlNdnluN1pGcXpz?=
 =?utf-8?B?dStGUkM3RVBKNDZSUkdNV1ZvblFJREJDSlF4RC9nK0tXV3J0LzFEU041YlpW?=
 =?utf-8?B?bU10SVJvL0NNd2JycytIbmRaMyt2S1ZkV1BRaUNmS3pleHIrNDhiSVcwaEtk?=
 =?utf-8?B?b1pJc2ZuU2hkSmlPSW9iRkhmeDlUNHFUbDRYSEdwMktZM3RZdFhvYmd5QmpP?=
 =?utf-8?B?R0pVQ2RtRmhDaHZsdlRlOFFIbkl6eHh2bmhqWTF5bTN4WFpTaTNzbWZJVk5W?=
 =?utf-8?B?NFFPbWUwOFJBL2w0Nndob21VbzFORTVHTUE4UWljTER6Q1psTzliVEk4TUxN?=
 =?utf-8?B?VjI4Q0xqTVl5NjlYZUxhMnB2aWYyTS93OFNSbHdtSkRCdzZ1amFXWXhBbUlQ?=
 =?utf-8?B?Sk5yMnA3c3MzMk5BQ1RrYkF4SStPcXJJN0EzY0hhSWtpTDVXd0tuTWRXcWZz?=
 =?utf-8?B?bkkvc04rUWp4elRoRUtrM04vMC9MN0pxaTlQNXhROWJTMGpQQXZrcThIUGln?=
 =?utf-8?B?YWF1MjVmcUxraldsTmhQbHp0Y0VFWloxL0diM1lJTExaWnpSbzMraVV4UDFl?=
 =?utf-8?B?Qk5WYVlFdHgvN2dlVUNuQWIxT3h2dmZmM3NwWklHNnE4Y3RFOUFPaFFOVjJ6?=
 =?utf-8?B?cU5IS01zUFZUdmdYb05uU01DdnJ5cjNYTjZzUlArT1Uvd0UwM3VmWnVZcFNx?=
 =?utf-8?B?dCsvdlFZSnhMYkRQVkVkRDg2TXBvTVVkZEE3RXA2aU44b05mekFnTXpsMlhp?=
 =?utf-8?B?bHR3UDB1eURRZW9jQnJXWWxpU20rYk1WN21SNmowS2dkVjJBemJvOEd1akdr?=
 =?utf-8?B?aG93dSt6M3FnN3pDVXhFZnZLUHlIQ0FHWmIzb20vbFFKd0g5elV3a3V1bDVR?=
 =?utf-8?B?VTA0V2Y0M0h5SFpKRkdwUzlzUUZOMGdXVFdBbnBVcldqZ2VPTEpGNCsxQjF2?=
 =?utf-8?B?UndXRVpxekhZTVVpRzN4MkZZaUw0YW9wRUkranByaW5hTkZsZGFHMHV3VGp2?=
 =?utf-8?B?aG9EdWVvZzR2R0I2eGpiL2FnbjBXc09ZcVJxWlViZDhDR2x6NzExUi9UL3JS?=
 =?utf-8?B?aWp0WlN3TkZSYVhmVWYyMjBCRUorNTVuZTVGVm9UbkxJVDFQajgvbXNOdG9D?=
 =?utf-8?B?ZDA5aTlha0FCcFJ0WU5jdG94WUhiZUZVNXNxNFl1clJvL2lRK1hSMnltbXdE?=
 =?utf-8?B?ZUpKRWxBbDJXdU5VOEJGRmVxNVN1WnNEcmQrZkdMb3NLZGVuM0dBM3g2Z0ha?=
 =?utf-8?B?RGZnTlNwTnJoaHRLR1NaRlUvOWFuQzhSWDJsOFVHN3VCNlJXT1QraE1nS2pI?=
 =?utf-8?Q?LGWXHNuX1+B0hrgw=3D?=
X-OriginatorOrg: citrix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f81f340f-7603-4be6-79b6-08df55368d1c
X-MS-Exchange-CrossTenant-AuthSource: CH8PR03MB8275.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 14:21:29.5552
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 335836de-42ef-43a2-b145-348c2ee9ca5b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 0tLRPeFZUNLGaiZn1NgLfTlHy5/wi8zdy+YdzxNSfmsXJ6LyGcJNELrWiR8VlMerkPy5smxoSglmFLpObNj7xZwNltdqAeU2uORrtbR4EC8=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN9PR03MB6106
X-purgate-ID: tlsNG-ebf023/1796739694-528C9B50-728983BA/0/0
X-purgate-type: clean
X-purgate-size: 1232
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 08/12/2026 1:08 pm, Andrew Cooper wrote:
> On 08/12/2026 1:05 pm, Jan Beulich wrote:
>> Latching the current CR0 to set HOST_CR0 in a VMCS is not only wasteful,
>> but problematic: The vCPU we're running on may, when it belongs to a PV
>> domain, have CR0.TS set. Code elsewhere in Xen, in particular in the insn
>> emulator, however expects to have CR0.TS clear except when running in the
>> context of a (PV) vCPU where the guest wants the bit set. Use the value
>> that trampoline_protmode_entry() and efi_arch_post_exit_boot() also use.
>> In fact, introduce XEN_CR0 to centralize which value we want uniformly
>> set.
>>
>> Fixes: 511ab162efe4 ("x86/vmx: Remove lazy FPU support")
>> Reported-by: Roger Pau Monné <roger.pau@amd.com>
>> Signed-off-by: Jan Beulich <jbeulich@suse.com>
> Reviewed-by: Andrew Cooper <andrew.cooper3@citrix.com>

Seeing as we've got the first OSS-Scanner report now, this is
ANT-2026-4J2BBEUS.

I suggest we use:

OSS-Scanner-ID: ANT-2026-4J2BBEUS

as a tag, similar to how we have Coverity-ID.

OSS-Scanner identified this as a security issue, but the security team
deemed it not to be, because guests cannot control whether TS gets into
HOST_CR0 or not.

~Andrew


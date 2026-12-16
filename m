Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE03F606A31D
	for <xen-devel@archiver.kernel.org>; Wed, 16 Dec 2026 14:13:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=citrix.com header.i=@citrix.com header.a=rsa-sha256 header.s=selector1 header.b=cpdckOaO
Received: from list by lists.xenproject.org with outflank-mailman.1534437.1715826 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdpl5-0004BU-7r; Wed, 16 Dec 2026 14:13:31 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1534437.1715826; Wed, 16 Dec 2026 14:13:31 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdpl5-0004BN-4z; Wed, 16 Dec 2026 14:13:31 +0000
Received: by outflank-mailman (input) for mailman id 1534437;
 Wed, 16 Dec 2026 14:13:30 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <andrew.cooper@citrix.com>) id 1xdpl3-0004A3-PE
 for xen-devel@lists.xenproject.org; Wed, 16 Dec 2026 14:13:29 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xdpl3-005DmO-5y
 for xen-devel@lists.xenproject.org; Wed, 16 Dec 2026 15:13:29 +0100
Received: from [10.42.69.2] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <andrew.cooper@citrix.com>)
 id 6b229c84-8faa-0a2a0a5109dd-0a2a45028010-14
 for <xen-devel@lists.xenproject.org>; Wed, 16 Dec 2026 15:13:29 +0100
Received: from [52.101.85.33]
 (helo=BYAPR05CU005.outbound.protection.outlook.com)
 by tlsNG-720697.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <andrew.cooper@citrix.com>)
 id 6b229c82-4900-0a2a45020019-34655521e811-3
 for <xen-devel@lists.xenproject.org>; Wed, 16 Dec 2026 15:13:26 +0100
Received: from CH8PR03MB8275.namprd03.prod.outlook.com (2603:10b6:610:2b9::7)
 by BL1PR03MB5976.namprd03.prod.outlook.com (2603:10b6:208:30a::19)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Wed, 16 Dec
 2026 14:13:21 +0000
Received: from CH8PR03MB8275.namprd03.prod.outlook.com
 ([fe80::a70d:dc32:bba8:ce37]) by CH8PR03MB8275.namprd03.prod.outlook.com
 ([fe80::a70d:dc32:bba8:ce37%4]) with mapi id 15.21.0709.014; Wed, 16 Dec 2026
 14:13:21 +0000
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
 b=KMGXpgZ95BxMx/EmzdEgm4ljJ25X1xLracAN+8Jm2Ub13tMrsyNlOD/FbU7yGub0cJtu13OsmZZTP0YDbGPJzENGqWdo6YpHAapjj7svlCJ2/YuRMJ3KNLgw63gQLGuGlTFnG4SkB7BoV/zE5tcgLiupLL8Z0vTs6Ui5HMFJu0fpzAAAyUkT8/uUxf1s/IWFWS+l3jZaHzLVbAplZurAX6lrScyZceGDtRjGEaGuSz7ykONMhbcXM3RXhycvEVeyUgPfSed6IvyMbLygDeSUXjRBrVqLf/y6akJpgJ2ydmxDg7XvF0dYEsfOwP305x1iGz4DYxbOLEvW5mNj+Stlzg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=nNe8CKU/RZvufwDq4bdrpephYZoPfZ31skRPiWVHZo4=;
 b=nstPYO+yPlFCPTFIVtoO5m8K+oI6+etZWpG7KuEWu5hhC9p4ODMzQs1qn9OF6+7e+PHC5BICPm/TR/C6BX1sUN2+EGvxfiqlK24c2YaBusd3tX5rYJG4vU2/eIEf9MrMnCVCr1q75zAqcQqpoU7ZqVMC3Ska3nRSCeAXB03EZgcF/etSv0fKX3QNqhDUUMzWIxlLQnCnaivTYhvdG8sa22pWax6qvv3HORUwWChIf/ZlmWKfqeCP4dFfiZUR6fYsPrWdDC39VLZCLyNVKNC2Q3peGs0h/BJjMDBteMBWhyAhIh3vRLN4zoCqh1jaZ7jrRhsq0vzSkiuhakRKOY1Gog==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=citrix.com; dmarc=pass action=none header.from=citrix.com;
 dkim=pass header.d=citrix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=citrix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=nNe8CKU/RZvufwDq4bdrpephYZoPfZ31skRPiWVHZo4=;
 b=cpdckOaOCMiWO7VhvWcu8P/uWcIwFKsYINcsI4ZP6c3MvaGwe0s9JUr/uap/NctfYt2jxUyrmwOasQ3OCSsP2NrnkkpQtO/OCh7YVruQ0DGSjrxt3VGDTfllZ2y7OvalLDt3scAJmXoDif1hNUI7zai1DFbtcuHsoWAP+Sx87oA=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=citrix.com;
Message-ID: <9b205cb4-0f1e-4f7e-9dfb-be9be7f61ffe@citrix.com>
Date: Wed, 16 Dec 2026 14:13:16 +0000
User-Agent: Mozilla Thunderbird
Cc: Andrew Cooper <andrew.cooper3@citrix.com>,
 xen-devel@lists.xenproject.org, anthony.perard@vates.tech,
 michal.orzel@amd.com, jan@xenproject.org, julien@xen.org, roger.pau@amd.com,
 jserv@ccns.ncku.edu.tw, marscheng@google.com, eleanor15x@gmail.com
Subject: Re: [PATCH 0/5] xen/sort: sync with Linux
To: Stefano Stabellini <sstabellini@kernel.org>,
 Kuan-Wei Chiu <visitorckw@gmail.com>
References: <20261214172708.1971765-1-visitorckw@gmail.com>
 <255a4581-e525-96d7-aa94-ca660eef44ce@kernel.org>
Content-Language: en-GB
From: Andrew Cooper <andrew.cooper3@citrix.com>
Autocrypt: addr=andrew.cooper3@citrix.com; keydata=
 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
 6+ahAA==
In-Reply-To: <255a4581-e525-96d7-aa94-ca660eef44ce@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: LO4P123CA0126.GBRP123.PROD.OUTLOOK.COM
 (2603:10a6:600:192::23) To CH8PR03MB8275.namprd03.prod.outlook.com
 (2603:10b6:610:2b9::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH8PR03MB8275:EE_|BL1PR03MB5976:EE_
X-MS-Office365-Filtering-Correlation-Id: 68baa4bd-35d7-43e2-38d9-08df5b7ebd2e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|23010399003|366016|376014|7416014|4143699003|56012099006|11063799006|18002099003|22082099003|261022075727099003|261026121527099003|261021123027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	wVQJJkYPsxcJnDnn6kN/kXQ9fdhOe3okASUXnJKH4umW8/YETEjiB69ZGNWizwkWzSzAisFeL8tMHH89sh9erj72Obp5KJ2HkdMzD1UuHeIjEOkmHERZtSzmSjrxoZN7gQT1kGm9fU0kpB4nV0uPZQFc8fAxfDLRkQTQLq69X4vsseoY+LfhuH5/dYZzJrgICdEjpELw63cnr42ceyzYY9KGC2H0/dYD7znG348wwtwjxEt9OP2pcTgRj2slj0qFGLLu4Eg6/h0E+DwnwZVvj3dK8XJQWhEtjvotYj7QFMt+TnQ7OntbTjVQpGe75+B9ir8HLGgLTB5/zVddVvjVDPbZEqHe+4329oFl6NlrTxRRw1nboV67NuyNi8ZhG00ZaNt/VgRfMWisJRScbPoSMNh6uEcWgrccYFNeNr/Aob7pL63pqXgpJrOhUnBv4Xn762c2RiMIFasCRct+qdSKZGCEh5E8WdURh1jbBlyJrC724xq/Ap40Ox1Z8ARbjaMn8yjaZobLzfDcJeAaoQ3L5G4Ri//OayB4NA4l0GtA/O4vjlk8/hUGEhs2iWHiE7BRvfxh3mp0YanhhIbkXV6Yfo/AHtKCMuog8Pa17EzZp6AiSI+fPyDaae93gtR8dqmNsPzCXvCStsaH1uS0YjKaBR+WwmlDmGih1HHDOebfsNE=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH8PR03MB8275.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(366016)(376014)(7416014)(4143699003)(56012099006)(11063799006)(18002099003)(22082099003)(261022075727099003)(261026121527099003)(261021123027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?bEJ6V0phT1dYRDR3SCt1ZkZUMUpBVkR2TGhOK0U3QVp1RkZtQk1Sdy8vSzkx?=
 =?utf-8?B?Z2RYYU5BaThGblIxaWIyeXY4ZW9VbVBvK3VkekJsS3Fkajhpb0NVNG9rQzFY?=
 =?utf-8?B?bnFTekZUR1JxTTN1ZmJ5aTVkQ3Q1ellxRHF0QjBPUEZ2SDdWNCswTlhLKzIy?=
 =?utf-8?B?eFZEWjFMNEZnbzN0NWpoYm5oWlA0RzF3ZGJUZGpNdUVadGFSaUMrUVFEczN3?=
 =?utf-8?B?THJPeTR1WWs1MkYrM0JSUUQ4SEhOVG5BS1VrTEUybFVpMDgrbTFHVEh6SW94?=
 =?utf-8?B?TDY2c2txODlHUzg4UnZ5SlZLeU5DWFNlZ0lMY0JjQXVzTGErQnZWVi9RL2FM?=
 =?utf-8?B?V3pwMEEyT3lPUXZPcXhzQTdPWmY2bG5XWVV5VHZEU1lxWVlJV1BNYlRuY2hm?=
 =?utf-8?B?QzRDYXlkWFdVS09EQWluOER6SWMwTTNnR0tkSm1jQjRMSDVTRXVNOC9ZcnYw?=
 =?utf-8?B?Q1g2Sjd3ZUx0eWJxT3d6ZnFNclNoRWNXUmZPY281cGFhM2s5ZkdrM0E3MkZs?=
 =?utf-8?B?Ujk1MnBSMDg1NFo1TWRpRDhvdEZ1Q1NpMU4vUlB4ZTVSYUowWXBzSnhva3NX?=
 =?utf-8?B?T1Q0SHp3TEYzdzFzNG5mYk5qc1I1WjVNdUNsTmRqUjR6TW1hQ0xtMHcvQXMx?=
 =?utf-8?B?NVVqaFZHTWZka0Myc3R2SmR1SVZSYm1UUTRPRGpOSzZOcmU4a3ZuSVVXaUlH?=
 =?utf-8?B?RW8zTVVabnZCY3VRT0loZnovcncrTVVscjI2MnExZVV0V0YvSlZBOXZwSWpq?=
 =?utf-8?B?N3BDNW1iaWdTUGhWRTZNalBpSFJJZ01KemY5R21oRXVtcVh0MGhwdEVWbGNt?=
 =?utf-8?B?QTExTThLaUhaTWM5V3pUYkxTVlA2WjRkci9iVmpsVW9IZld6Z1hoazBHaTIv?=
 =?utf-8?B?UmQ3c0xvdnRHSis2MEVYdGxkNmswWTY2VVJuNXpkNlBPL3hIU0FudkdQYVg3?=
 =?utf-8?B?Z21RYWVRRnpXM1dsTjlldCtxYU92cy9NcGc4QkVCZEJQVXVCUW1aY0hNWUF3?=
 =?utf-8?B?MlJlcGUrNFlGMndyNTc5cDV4LzkzMG1PTkErM1dqUHdqYUJtMWFnOFJDSzky?=
 =?utf-8?B?L1JhU3dZUWI2WkhrYW1vdDBEM05wb3BXWjlzQ0RHNks3MXlNOUdIemVrWG0x?=
 =?utf-8?B?ZUtVM1F0a3JnbmhUNTRJYTBBNDlmdW0rTXg0R0ticnNtOTh0eFI2ZUlrMUNx?=
 =?utf-8?B?Y2VqbzZJWGMrdVdTVkhVR1Q0SWpBZU9YWngvYWJISUdTaWxEN0tUREI1T0I3?=
 =?utf-8?B?Y3ZnTEJlSjNpZUVvTkNaYjBJZmZVOWh1L2hOc2ZVK2pLak5mM0MxdUZvUGh5?=
 =?utf-8?B?eEkrQklRdkVIZlJ3aHJCRnE4Vkx1WjgyU1ZrWG5IR1ZVdWVaYlZlWHRnbGIy?=
 =?utf-8?B?RERGV05rSk5oVXlLcEdSV0lOWjZJbWNBVGhhQjIrOWNBUEY1Mk9TS01ra2hN?=
 =?utf-8?B?MjZrRTF4ZXJMOVpHZmVpemc3dU95MVNLK21tVWNTNkRrVFRqdU1KSnFGdHds?=
 =?utf-8?B?ZHdVM3pEd0RjTHdIYjdMbDI0cWo2SGtoYm1EWXBlYXVBNmlCNnRNSVFob21r?=
 =?utf-8?B?UUJ1NkNnYmw4Q1RwbGxxa2tMcll5UWIvSWp0aGRtcHRPbEhhTGw4cDZKNDJJ?=
 =?utf-8?B?VHN1eXA0UVJ1cWFVdGtGWFNweTRvaEZiRWNreTlOaHpKWWtYQ2U4cHpWQUdS?=
 =?utf-8?B?VnlzZXE4VmRjaUJtR3NBcnlaVlZKZG9obXZJVCs4NldMeURIYUNNeE9yS1VZ?=
 =?utf-8?B?aUtRZGRSNHM1a09HTnNFUTRFZDg0aVFCbUtPRFlQU1hiQXZLa2xxTnBJNUdZ?=
 =?utf-8?B?NHd6WFJPT3hubzdTZjN2byswU2IyaFdNc0ViQTZmU2FWeUpPRzhqZjNMRGU0?=
 =?utf-8?B?S1ZKaGpQSkhUYnBNRk9wZVV2d0dLbytUWXkzZnZYUzVTazEySWtSd0lmTUo2?=
 =?utf-8?B?ZE9FMnlMaWpld3ZBNWJmS3l6VDdjREV1VHNXVjRGUFlyZmRuY3VMVi9oTVZ6?=
 =?utf-8?B?dEF1bHdGRjZ6WHc5OUM3VjVTNXR2MEFkc0RiNGU3a2lleUplVmYrNSt4eHpu?=
 =?utf-8?B?NEk1QmJITTRjYitaV3RCU3Y2b1dST0FsNFJDTVhUSFkyZ1pwRnVDazZuYTJs?=
 =?utf-8?B?SE1OMVc4MFVLS1g2T09mQmw2aGE2K3ppRjQ0SXJMM29uaDhnUVFxYnMvTVZI?=
 =?utf-8?B?L1g1aTR5cWhYdXYzUkpoOUFMMjhDOWFLOXpLR0t1RlJ3Y0NYNFhKZ2lYazhZ?=
 =?utf-8?B?TnV3UlkzZ0dtN05tR1Z1bUVhbHdvbFdoSi9YWDJsNC9neThHeFFXUDZBbHRj?=
 =?utf-8?B?R2g3SkNwZDlXbXhaYWdtUnRzS29Qb1lnMFd3WnpDcWg5RG5sakhYQ1JXUmd0?=
 =?utf-8?Q?2WBOEhgILf+/zHbQ=3D?=
X-OriginatorOrg: citrix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 68baa4bd-35d7-43e2-38d9-08df5b7ebd2e
X-MS-Exchange-CrossTenant-AuthSource: CH8PR03MB8275.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 14:13:20.9644
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 335836de-42ef-43a2-b145-348c2ee9ca5b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: VAb1TUl/NBILlqUDHkq53sPCIoLMHQ6jSUEUJWretFdxnSbIy1mJEL3Svvg9/Olpye8fP/3Q89n+Yt3Gup+rNDzBvSgdWLWgWeJAMPcoapE=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL1PR03MB5976
X-purgate-ID: tlsNG-720697/1797430406-F0D806C6-3DA8BB27/0/0
X-purgate-type: clean
X-purgate-size: 1903
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 16/12/2026 12:16 am, Stefano Stabellini wrote:
> On Mon, 14 Dec 2026, Kuan-Wei Chiu wrote:
>> Sync Xen's sort() implementation with upstream Linux to pick up
>> bottom-up heapsort, the double-pop and final element optimizations, and
>> the comparison function documentation.
>>
>> Build tested per patch on x86, arm64, arm32, and riscv64.
>>
>> Below are comparison and swap counts sorting 10000 elements:
>>
>>   pattern    old cmps   new cmps   delta   old swaps   new swaps   delta
>>   random       235468     136712  -41.9%      124239      119219   -4.0%
>>   sorted       244460     137425  -43.8%      131957      126872   -3.9%
>>   reverse      226682     140687  -37.9%      116697      112047   -4.0%
>>
>> On arm64 hardware with -O2, calling sort() out of line on 10000 random
>> elements dropped from 7643.3 us to 6485.7 us, a 15.1% reduction.
>>
>> George Spelvin (1):
>>   xen/sort: use more efficient bottom-up heapsort variant
>>
>> Kuan-Wei Chiu (4):
>>   xen/sort: optimize heapsort for equal elements in sift-down path
>>   xen/sort: optimize heapsort with double-pop variation
>>   xen/sort: optimize heapsort for handling final 2 or 3 elements
>>   xen/sort: clarify comparison function requirements in sort()
> Reviewed-by: Stefano Stabellini <sstabellini@kernel.org>

I'm committing this, but there are some corrections I'm making too.

I get a sneaking suspicion they crept in because of the new AGENTS.md,
and I'll be submitting corrections to Xen's docs later.

Mostly its around the handling of the Origin tag, but patch 1 uses a xen
macro which wants undoing (the rest of the function uses bithacks
everywhere so abstracting only one away interferes with readability),
and there's some inter-patch indentation changes which have come about
because of the tabs->space conversion, which I'll take out to reduce the
churn.

~Andrew


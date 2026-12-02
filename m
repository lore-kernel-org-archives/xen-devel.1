Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B57F606A32D
	for <xen-devel@archiver.kernel.org>; Wed,  2 Dec 2026 14:53:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=citrix.com header.i=@citrix.com header.a=rsa-sha256 header.s=selector1 header.b=oD2XxQPf
Received: from list by lists.xenproject.org with outflank-mailman.1510647.1703343 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYlht-0008Eg-Tt; Wed, 02 Dec 2026 14:53:17 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1510647.1703343; Wed, 02 Dec 2026 14:53:17 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYlht-0008EX-Qm; Wed, 02 Dec 2026 14:53:17 +0000
Received: by outflank-mailman (input) for mailman id 1510647;
 Wed, 02 Dec 2026 14:53:16 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <andrew.cooper@citrix.com>) id 1xYlhs-0008EN-IY
 for xen-devel@lists.xenproject.org; Wed, 02 Dec 2026 14:53:16 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xYlhq-00BobW-Af
 for xen-devel@lists.xenproject.org; Wed, 02 Dec 2026 15:53:14 +0100
Received: from [10.42.69.5] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <andrew.cooper@citrix.com>)
 id 6b1030d8-8faa-0a2a0a5109dd-0a2a4505a0fa-12
 for <xen-devel@lists.xenproject.org>; Wed, 02 Dec 2026 15:53:14 +0100
Received: from [40.93.194.44]
 (helo=SN4PR0501CU005.outbound.protection.outlook.com)
 by tlsNG-c201ff.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <andrew.cooper@citrix.com>)
 id 6b1030d7-4cb1-0a2a45050019-285dc22c8161-3
 for <xen-devel@lists.xenproject.org>; Wed, 02 Dec 2026 15:53:13 +0100
Received: from CH8PR03MB8275.namprd03.prod.outlook.com (2603:10b6:610:2b9::7)
 by BN8PR03MB5075.namprd03.prod.outlook.com (2603:10b6:408:df::13)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 14:53:10 +0000
Received: from CH8PR03MB8275.namprd03.prod.outlook.com
 ([fe80::a70d:dc32:bba8:ce37]) by CH8PR03MB8275.namprd03.prod.outlook.com
 ([fe80::a70d:dc32:bba8:ce37%4]) with mapi id 15.21.0688.010; Wed, 2 Dec 2026
 14:53:10 +0000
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
 b=XbRJC1UkbOMwS67b0jj+WspXQGStYtCX/5sFJmmUpL6jL+wKsbSLdUWw2abIkhp4X4awQA6MTpz4IM4TK/7ddWcdrJq7oJrTcCR7asG5LkpdTE1owyW4zSFHSXO3lS8ixx6mhk497N33uGy1Z7C0oDhXfmbTl3UbzDt92MiJZod8NW5znZqut2SBcd9qwb3YxJO/E5nj7oORBeAKBFOgqJmm4QIXKoWaaEw8fkWz/Z9ONwslZSBQ1kIJUWLtaj05MT56tHpnL+QITY1cIqBIPDClPvjerw0HzLx8VLB+Tcq7D34Zo8M7K8vTqMsF+xHW5fACx7G9fbRhEhyrfLsObQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=155N+4qmogzjiv/aB3xFxNAOSkD21ypGNt/JyLk07m0=;
 b=iRQ6yTweErNGwdaSQU6/h0SNI0FHqs+zOUhBeMlh+zi2OnZyaH3kd/+oDEy83QE/ZwEpx5VV6WaDlwJurrZ3kJkhfDq/4KladVurjVXJ203Fx+sYfZxNN+54TQmSycrGhfpv+qBd2U11NGwmDmEpnoCHQDZJWqr01sxalsqg3Di5ZPLPc2i8v5MgI/oCcB0RLPc7UT3MY3wbtW29pA2vbTOL7rciCmmsbF/gLzYHwFoS4srvea+M7UH12AvPSfp+DxHqRAHjy8pHjLx9eNI1YR7HALDYPEIoXm4gkHOY6r2igmOH1V9yNjmgIX8bkGcpXt0SfCsIgGld3e32HWPCqQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=citrix.com; dmarc=pass action=none header.from=citrix.com;
 dkim=pass header.d=citrix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=citrix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=155N+4qmogzjiv/aB3xFxNAOSkD21ypGNt/JyLk07m0=;
 b=oD2XxQPfHDLfV1+H6uHZ25F77lFaWE5H6EZOa5Ke2cfrnUaKSqZQbupyOZB/BmOMNE2iSTWsUWB8MD3XVUxWh2LHEQxshRbCDfVXiv7njeR6M7WBFJVRIltc8xP2nDdHqtOlJrQMuIExAD1jhUxVyIckWGxEn+Y8VePxBflqXEA=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=citrix.com;
Message-ID: <274042f3-c372-4ab4-94ef-8a7c79d3089f@citrix.com>
Date: Wed, 2 Dec 2026 14:53:06 +0000
User-Agent: Mozilla Thunderbird
Cc: Andrew Cooper <andrew.cooper3@citrix.com>, Julien Grall <julien@xen.org>,
 Stefano Stabellini <sstabellini@kernel.org>,
 Anthony PERARD <anthony.perard@vates.tech>,
 Michal Orzel <michal.orzel@amd.com>, =?UTF-8?Q?Roger_Pau_Monn=C3=A9?=
 <roger@xenproject.org>
Subject: Re: [PATCH 2/2] docs/misra: efi_boot_mem_unused() is gone
To: Jan Beulich <jbeulich@suse.com>,
 "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
References: <90f9ce82-3477-4882-b1f2-550f27e4e3d7@suse.com>
 <a06bb0df-2d0c-457c-9054-509cea4b12d6@suse.com>
Content-Language: en-GB
From: Andrew Cooper <andrew.cooper3@citrix.com>
Autocrypt: addr=andrew.cooper3@citrix.com; keydata=
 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
 6+ahAA==
In-Reply-To: <a06bb0df-2d0c-457c-9054-509cea4b12d6@suse.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: LO4P265CA0066.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:600:2af::9) To CH8PR03MB8275.namprd03.prod.outlook.com
 (2603:10b6:610:2b9::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH8PR03MB8275:EE_|BN8PR03MB5075:EE_
X-MS-Office365-Filtering-Correlation-Id: df9195c7-ee20-489a-7c69-08df5083fb6d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|376014|23010399003|10067099003|56012099006|261022075727099003|261026140227099003|261022105027099003|261026121527099003|261028144727099003|261021121427099003|261102123227099003|261009223027099003|22082099003|18002099003|4143699003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info:
	7VIARUCVHDd7/5csQ5ihJf6XduM4tqzkC2s/zzcWL6/qsXu+U535bOXI4Bk/Oj6OKj8GXj5TYGEsgOQwm6+RXjsc/7o73xMBuDohtEMywQYPudKJ/Q3w9P3186VLwgmjhnttCqZnIVie/L1Txtb5PMXtiQ2JCisqbFdxotwUxYWwbgzR7kCh7JTqdjlCC9E46Ugnpz/+zleZTsrvcgN/0YGZGFDT1ccCKBLUANn+ZOcFc1JSShwsjlgUI64Cdo9py5km98ijvUa/eJqRyGBUfECJzUmqNHg8aEhJ2/Fcu/+OE1wzOi7WoE/c+fIzctpeEnBLe5kbQggTHaQQLFxCJdcPSavDDZZr3y2bII53d5o554v4EK2lNjpbIuiY/JhOhSenvsmx+EWOoVKeACQ8lJwF99Hfq5cGEv/p8rt5i8l4MyBF5lhyMrexbXlI3MWF7eRRfRO88I+BdJ9j7lBN3zlGAkPj5qhyF2ko5AViBSgVl3IKUTblWNpwlIrYysOvC/ZnAvEc8tMVVBx76HckEDNCAyLlq8M/Pm3WA9kazKyAIcKMTAjBZZOfW1/NA2LKD1ZkdA/fpcBQtKqVoDryLWMO77SaWpP6P9Po1NbXgVxIx9Bg8p1klwafE1o7e6gCzpfA2+sfzW5fPuGpQuuw8qXg7uivd9fDZuTZJwPc6gU=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH8PR03MB8275.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(23010399003)(10067099003)(56012099006)(261022075727099003)(261026140227099003)(261022105027099003)(261026121527099003)(261028144727099003)(261021121427099003)(261102123227099003)(261009223027099003)(22082099003)(18002099003)(4143699003)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?emNmMm1OU1dUL1RPTmtoNFlqZUoxeHQxL0JhS1pxUHVhZVg3WXdRQzVGWU5i?=
 =?utf-8?B?S1ZrQytuT1JJYWhhWThFYnlPRCtiVlBUOGFTMVR2VVhBUlVYL2JocVViZnB0?=
 =?utf-8?B?Z0RTWGJsNFNtMVhPTXo1ZGhmU3MwS3pIcmt3MnQra29xR1J4Qm1DL3pOb1ha?=
 =?utf-8?B?QW43bVdMbEpZOW5LYzZmWlhJcktzSGZUM2Y1cUU5dDVnOGcxY3lnZEhZNWxh?=
 =?utf-8?B?TlRwUUxzYkNiMzR0NVYwaEdaWURLNzhFcjU3NlVlcWpkTGNNMEsvQ3J0QlNY?=
 =?utf-8?B?Z3dJcUZCU1JWWUxRVGQ5SUFheVJTblVUYWZ3ZGJXVHVuRytCWTZSZ3NqRTFG?=
 =?utf-8?B?anJtdUF2QWN0dHA1M3l6YVdjaEVFY0hXVys0STNPWFlDYWFVQlh1bkRBYTBB?=
 =?utf-8?B?ZlN0cGw4QVRLUkY0bTQzR3AxdWJ2Q3h0OUFmWFhkYWxTa3hBRzVlcFVyb0pQ?=
 =?utf-8?B?bXlpV0dFVjQzcmw1MURjUFdBVmpCNzhJTnJlZUVaSlU3dVlDYVlDcGdGM1ZQ?=
 =?utf-8?B?WnFsdUhPTk83eWlaYjRvdGVZMWY1UFJIQXlOSHJ0Rm9nVnZic1RoUkVWeEZU?=
 =?utf-8?B?RWhjSTJYSndTNFFRZDVPUmxxSUZuWEZsb3JYWlcwODB0dWpoSmpsOHhnaFpE?=
 =?utf-8?B?RVpGdWNvblZvVXBHRzNQbHpndzdPMCswY1cxcDFVZ2k0MFBOUkNlTTNVME5i?=
 =?utf-8?B?dTJqK0x2RFNxVFRkMGhMM2JoYkVyY1dtMDBhM3prWVVjbWlZS2U5T0h2SnVi?=
 =?utf-8?B?MUxvVDM4ZEo5L090L1FMNWYzNm1PQVVMRTUweTk2U3AweHRXd2Yxang0M09q?=
 =?utf-8?B?YVhmeDRlQ0JJZ3RYT05KcE1oOVZ5KzRjY0h4cXZ1NjdUTEV4U2xMWDdWa2Yr?=
 =?utf-8?B?cFFVTGpCWjZrVk40Wks4SFFoZXhTTWwvcVN4MEk3Z1VlU2hOcEttWm5FU1U2?=
 =?utf-8?B?ZTRSVlBRM3ZiR2ZaTGpWcHNSUGlIdi82Ujl0T01YWlk3ekVCbDlRV2doRitY?=
 =?utf-8?B?dkYwN0cvalQ3QXN4L1hVQ2hhRXBMb292TEozZENsNGF0UUlRLzV0NGdNVzNW?=
 =?utf-8?B?c1NoeXlOWXJBNWRYTmZDVzdBMWY2MTd1K0hObnpNcFVmc1ZZcUZLQWNaTGpw?=
 =?utf-8?B?SldNY3llQ2lSTnFmdkRsVEFlNC8xVUIwZGE4SWRMOS9KYVhzbEpOcGw3cGRL?=
 =?utf-8?B?NExEK0tqVUI0ZHMyaCtOUWwxUjIwWjROOXg4bkFGakc0ODBKY09aOXlXQkZM?=
 =?utf-8?B?VGY5VWlxQ003cW9vM2I2WHVBNUZzSTRYNXRmdUFnRlZEQm40dTFTL2xLMXJC?=
 =?utf-8?B?Q2hjenc3Yng4R1duQ0dqeG0vNTQ4bGhiWHVKQytRaE56Z3ZvN1R1Sjk1UFM2?=
 =?utf-8?B?UDVDZUgyYmRWSkNsei9jYjR5NUhPU2dxTjAvWkNXUG5DUGc4Mkgwc2NvVHlv?=
 =?utf-8?B?K0dUd0hVRkRDOGErRGlndHVQSnMweVFHSHNSdklXL1F4QmFZVUlCVXZYRS83?=
 =?utf-8?B?RFVBL2JqcnAvVlRlOVVoaGl2TFhrc0paTVllb1hzbktNYjVOditGZkNJOEti?=
 =?utf-8?B?QUtma1l2Z3hsa0ovSVNESGJWNk90dUhXeGN6L1dxU25UYnhDK0E5M2FQSG93?=
 =?utf-8?B?R3h5aXFvTTkyVHNPUkJvWDJZdlRiZzFSaEl6alp2Y2dMd2EzN2RXdlZjRDM0?=
 =?utf-8?B?TjFUZERQL0ttcUhROGV6ejB6Z0J6cWU0QnQ2Y1l4RjBGYXMrbjh0cUp2UEUr?=
 =?utf-8?B?ZTVpMGtlQVpOa0U3OVM0RlV4TFBwbDhPSXpXK29tT2IxTWlOTXBTSElnaUVM?=
 =?utf-8?B?UXlaYUNSbVZKdTRpbGRYcXFZWEdvREFzNm9vcEhPYnlQL1ZieEhPd1BETFVM?=
 =?utf-8?B?Z2hHRHhVN000RVB0NHpiaHg5dW5BY1ZlNVNkTEJGRE1hUUwyQ0M1M0RrcC8x?=
 =?utf-8?B?a3NRM1lRdVRjTFpJaXplbmFxQ3c5UEZ0aytVQllXN3VDV0dFdnlwTk8zaXlT?=
 =?utf-8?B?R2JMRDROWDdRc2R5UDUreHYzWXEwWUt0bml5NDdRNW5qc0cweGNZTzlCazhz?=
 =?utf-8?B?TEZzV0h5L0NOOWdnMGdjVmFxcTJtd2JTZmgxdHdLTWRIOUhLZHA3M2liMGgy?=
 =?utf-8?B?RVFkTUNhdkpEeVVmSFBKaGJTWHZiRVBFTzVoamZtS1pZSVhhcE00TVM0Yk5P?=
 =?utf-8?B?NkVYdGsrZWNmb3lCV2thaGJqRVFFYjIwWXdCSkVyWCtmWFpGWi9aWEQ1NENv?=
 =?utf-8?B?UlZYS0RsQVgvaXc4SVdIZXYwVWJUZGYwb21RRHIyRFhobWd0Q29HNVl4QUp1?=
 =?utf-8?B?MXpmUzhFempCcnRwTjFreTcyNXVxbS8vdVBKd1ZkVStSbkVJS29KZz09?=
X-OriginatorOrg: citrix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: df9195c7-ee20-489a-7c69-08df5083fb6d
X-MS-Exchange-CrossTenant-AuthSource: CH8PR03MB8275.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 14:53:10.1074
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 335836de-42ef-43a2-b145-348c2ee9ca5b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 832uNj4j94b+K/q3HjWE4Wm4oLYj0nFpWhH6yixZZpeqGGVoKNzE55DPVVsqFmyJJ40J30GEQL0aWRw1ofdh8kQeMB4pWCsyGnp2a9b8kws=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN8PR03MB5075
X-purgate-ID: tlsNG-c201ff/1796223194-F66B52A1-B4D521E7/0/0
X-purgate-type: clean
X-purgate-size: 776
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 02/12/2026 2:32 pm, Jan Beulich wrote:
> Drop it from the "database" too.
>
> Fixes: 18b2e1fc6e ("x86/EFI: replace ebmalloc()")
> Reported-by: Andrew Cooper <andrew.cooper3@citrix.com>
> Signed-off-by: Jan Beulich <jbeulich@suse.com>

Acked-by: Andrew Cooper <andrew.cooper3@citrix.com>

> ---
> I have to admit that I wasn't even aware of this file. Tracking function
> properties separately from the functions themselves can imo only ever lead
> to staleness. Hence I question the existence of this file.

I wasn't aware of this file either...  I simply told my AI that we had
MISRA configuration and when reviewing patches check for the
configuration going stale.

It does appear to be used by automation/eclair_analysis/propertyparser.py

~Andrew


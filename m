Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4305606A31F
	for <xen-devel@archiver.kernel.org>; Wed, 16 Dec 2026 09:55:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=citrix.com header.i=@citrix.com header.a=rsa-sha256 header.s=selector1 header.b=v8SBOTMq
Received: from list by lists.xenproject.org with outflank-mailman.1534031.1715597 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdliv-0001p0-4h; Wed, 16 Dec 2026 09:55:01 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1534031.1715597; Wed, 16 Dec 2026 09:55:01 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdliv-0001ot-1M; Wed, 16 Dec 2026 09:55:01 +0000
Received: by outflank-mailman (input) for mailman id 1534031;
 Wed, 16 Dec 2026 09:54:59 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <stephen.cheng@citrix.com>) id 1xdlit-0001oB-CT
 for xen-devel@lists.xenproject.org; Wed, 16 Dec 2026 09:54:59 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xdlis-00DqxB-PJ
 for xen-devel@lists.xenproject.org; Wed, 16 Dec 2026 10:54:58 +0100
Received: from [10.42.69.4] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <stephen.cheng@citrix.com>)
 id 6b225ff2-2eae-0a2a0a5409dd-0a2a4504a8a6-4
 for <xen-devel@lists.xenproject.org>; Wed, 16 Dec 2026 10:54:58 +0100
Received: from [52.101.61.16]
 (helo=DM1PR04CU001.outbound.protection.outlook.com)
 by tlsNG-ebf023.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <stephen.cheng@citrix.com>)
 id 6b225ff1-b57f-0a2a45040019-34653d109e0a-3
 for <xen-devel@lists.xenproject.org>; Wed, 16 Dec 2026 10:54:58 +0100
Received: from CO1PR03MB7889.namprd03.prod.outlook.com (2603:10b6:303:275::14)
 by SA0PR03MB5483.namprd03.prod.outlook.com (2603:10b6:806:c0::14)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Wed, 16 Dec
 2026 09:54:52 +0000
Received: from CO1PR03MB7889.namprd03.prod.outlook.com
 ([fe80::2d02:5605:87a2:6767]) by CO1PR03MB7889.namprd03.prod.outlook.com
 ([fe80::2d02:5605:87a2:6767%4]) with mapi id 15.21.0709.014; Wed, 16 Dec 2026
 09:54:52 +0000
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
 b=uHqwrvuwhsDurzaGfIVadkDos6k9rbWe/6IOPZcTW3uRQE/VZV4uMKqoOi9V7LUAcoPTMgZ/yRgJnzEBV8fCOOiAAOvfwunusGZmVTAiZ1jMsirlUjEQHoHqlyUZ3G5dBm8GERbva+bylp+YOLyTlrrfkKkGGV3ewhz2K9Un5evALHDYa+U9K8IlfA0oSyJwjQcHX1q3Xe+3rWIOJ5Z2OKucbrCBLl8kkiIRdc9z9wb8Ffu6iXmo4orox+1MJEAe1HZQpIJoMObncCK/Zoghrsr18O39M6J4zvVi/pz7zy6N8w4Y1rECCCoh724G3qyyIVkgvfUl9nmCCWBvJDMFcw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=OG279KaEgrzUYh9qBKNpX+rxWDlZ8Z8NH4wATsX8Ozo=;
 b=Ss586LtB8SO1J6EsXnF/hSaruxXvnHlKQ5fYtfJtQ0IOym8u41pC5nGVikvVhGgDej1+OY+l4LeYVUrmt6xEl7yqc00gIPNRFAmd58l3OxQ4zcjvjkVQ7ZvXVvgALnvmIDpFQMkBq07f720x4/IBQoALUMzInFONpH00m6/lJgOjaM6ujWlv3q295bLUN+skuuiyHPkQEVW0Nshijwfh5hfhlsI7mbdyI3DIVRpxFgmmb5Kbeis5F/6k77ycf3mY5Z8ncPpVSjIZS5bsGvBHFv18LDKwYwfrranNx26+l1n98NTFQUWV9DlywzSykKiN9/kCsY/R6/gt1eW4EzPjSQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=citrix.com; dmarc=pass action=none header.from=citrix.com;
 dkim=pass header.d=citrix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=citrix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=OG279KaEgrzUYh9qBKNpX+rxWDlZ8Z8NH4wATsX8Ozo=;
 b=v8SBOTMq+dkfh3iSWvkus4deFnDSpNdSvIZsGf3gyxxLHfY5WCEptgixZ8XTAcj74cia71W3VwNtYUWJHgVLqF/21b24UykRXamh9BqDd3tQbRRhvFvEXty8LhTr9XQf1QhDUAnWAjmDeL85IHSr4Qsr/XF3dgNliMHvbdxZLwk=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=citrix.com;
From: Stephen Cheng <stephen.cheng@citrix.com>
To: xen-devel@lists.xenproject.org
Cc: Stephen Cheng <stephen.cheng@citrix.com>,
	Ross Lagerwall <ross.lagerwall@citrix.com>,
	Jan Beulich <jbeulich@suse.com>,
	Andrew Cooper <andrew.cooper3@citrix.com>,
	=?UTF-8?q?Roger=20Pau=20Monn=C3=A9?= <roger@xenproject.org>,
	Teddy Astie <teddy.astie@vates.tech>,
	Jason Andryuk <jason.andryuk@amd.com>
Subject: Re: [PATCH v2 0/6] x86/svm: TPR bugfixes
Date: Wed, 16 Dec 2026 17:54:43 +0800
Message-ID: <20261216095444.186143-1-stephen.cheng@citrix.com>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <20261210091428.1754368-1-ross.lagerwall@citrix.com>
References: <20261210091428.1754368-1-ross.lagerwall@citrix.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MI1P293CA0027.ITAP293.PROD.OUTLOOK.COM (2603:10a6:290:3::7)
 To CO1PR03MB7889.namprd03.prod.outlook.com (2603:10b6:303:275::14)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR03MB7889:EE_|SA0PR03MB5483:EE_
X-MS-Office365-Filtering-Correlation-Id: 8e88586d-5523-4f99-61cf-08df5b5aa17c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|23010399003|376014|366016|22082099003|18002099003|10067099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info:
	2BHsHSRwTqu9Ve6SuUTpHRlPLp9ZLLo2BkaO1pesn626wjJ8d9+bbz/T2EkslfUjFJY5gTZUDNR0fAaNk+5NrYgXwec01wbBbpCSAVoz5LX/k5ZB80w+MmrsnRPY4UcdDgCFQ3xA/wUe4H2yQk5XiCbNszIIdEmqGz1I4fkBvLr3Jdftp14pPumzFadA8BvDyUvkM+b2Rw58M6SVGCyU/FYd1iP+Ihk8Q36NPNU93wOuia7HIUG7/Lr91qnUr6gXDVnRDjRbSG7agnjUbkkDcIARFURtW44TV9qhm7c67f5o7sxHyMQzewnb64tg1/yxGI/TLyvPvEs1DA4gkJzUusuxmtWjVle/762KZ7a58mQBJrnMF80Tsh1njOTPnr7pFvcfxoz8tsgSJB88kl+rzwQJry+jAcRrOWCr7CSn3SUdZe23gorTnNBTR3OSrarPzDEoPbBYLWTo3qHskFZWeCW/4AsQ0JujCJCzhSrRo5vh5hNKWMczdBNwXq5+YKFwfw2qieQSd/5EG75QLmR34Wb+7f84Ae21gKZZzrv3YR3+x3tFaR4+d+SqDFttMNuUR5famum1nZVI2uJoU0DIwKpP+uNsnUabNqDO1WRJ18xVHhXdV/Y8g4DLO0FYv43oVEvGunciJCQh535+y9NeFj0GkVtwz6e2HKbhHZ9CQ2g=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CO1PR03MB7889.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(376014)(366016)(22082099003)(18002099003)(10067099003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?RUFxRk0wZ2FDYlQzbG0yRGpOZUpNYnd3dVloTCs5bFE0aFlnQi9jdjhPckxr?=
 =?utf-8?B?TnNvMVhIQWVRNU1jdjlGQXlCWjNvUi9BekFwUHg3Q2c1ZDJFemZTRmhMNDNF?=
 =?utf-8?B?VEhzVCtzK0I4eEx3UWVWUGJObnRuQWFRcE1DdUlpUXVJVmlUMFJoRVBTODRq?=
 =?utf-8?B?K1lNZ1NGS2pXemt2WkF2c2J4MUFLaVZ0eUpFZ0NqbDdSYzhZRndTNDJ5V3pk?=
 =?utf-8?B?akNRb0NmeS85UDF5ZHV0YzhSWHkvWmI3MGo3bStZZWF3b3pjUWJqcEJDWmg1?=
 =?utf-8?B?Z1dmYnJHZCtRNStZSEFmMXgwRWNPTjNkUXhTbjBpYzArU0Q2Q2I3Mm1qS0hG?=
 =?utf-8?B?dmd6L0tCbzZFcE9wUUVpLzJUbndiWnRzYktCR3lna1B0bjRjVkRvdHE1QVZK?=
 =?utf-8?B?TURrenhBaXA2T2ZuLzVUZHE5eERuUWJvSzRvRmxNWEYwRGtGai9KYzcyTXNE?=
 =?utf-8?B?eTNadnF6RmdFcklUOUpYbi9KQkhKb1V0cGt2UXU1SEo4UmFNa0UxZWlDMnFP?=
 =?utf-8?B?clJLZmJUU3lRelJvREdoZXdMd1Bua0l4T2Z4YmM5R3dCVzhEb0tNcm1ja1NP?=
 =?utf-8?B?ZHExTU9zLzQwUjRMYnR5WUFjdGtSVGY3MjJpSE15bSs3N2FUdDRZcVpKc1hF?=
 =?utf-8?B?ZG82YVQvYmFRcGpUbVRQVWRibUc2amcyVjljeHIrUE1BL2l0M2VFVUZjdHdn?=
 =?utf-8?B?c1YzVHI4ODhqWm1WOTBTTGJrVVNyS1dSVEpUeC9nK0ZnWWtNMXZjWW9KVmZK?=
 =?utf-8?B?MUd5Rm5SWFBYenlpeVorN1lJZndta3NuSDl0Q1NOY0lXcG9GOTEzcWE4ckdx?=
 =?utf-8?B?S2g3cXZxbzJsaFpCV1h5bkkvbTlvVXFXNng4VmZnU2NuQ1lubnYyTGZvblQ0?=
 =?utf-8?B?VENPRVFveFBQVTcrR0xMeGFPSFBPTEE5ckJieitGa0YwT3IvZzFGQUFxazkx?=
 =?utf-8?B?NVNqdDdETkcyRis5VGxJZkU0TW94VXQrMlhESHl6UUEwb2pTcXY5bFFnWTIr?=
 =?utf-8?B?T3NlSzh3MDQ0SlBFRHlmb2hDcmovY0JOTWFVdVpVQWNtMUxFOFk3TFJ3Zkpj?=
 =?utf-8?B?UkxVZ3RIZFBiRXM4Q09DMWxNNjluNmdWN3N1Z2NuU0pEVS9vdXRTcHZLbzNt?=
 =?utf-8?B?UzljbXZIcThsUUU3Ukk4R3k4ejJzOE11aFRpL1dPUVZWSlV4K1FtbkVCUDls?=
 =?utf-8?B?ZXNZNlJPa2VpWExIY3o1dVBPYWNSMm1YemMxemRTTDJwdDI5VFlZMHExQk00?=
 =?utf-8?B?ZjlnbU5VenoyWE1ZaDFIKzA0K0JCRnNFTUk2bTNUZHhaZ2dpNEd5MUNZOXJy?=
 =?utf-8?B?dEIrY1FIWVF0cG1ZVlZpQzNUUmxQYlpnaUUya0oxbVB6L2xkYUJSSUcyT09l?=
 =?utf-8?B?bU9ud3Zhek5YL2RHTGc1S2tRUXp2bGVWUG5XOW1seDVqTWs4ZC9zYlU3YjNu?=
 =?utf-8?B?clcwMlNYNXB2T1llcWw3aEpCNkw4UDMzRG1iYSt6ZmRCaWNucmgwOEE5MGdl?=
 =?utf-8?B?N0ExdjI2Y21xaU9SUVFKQXl3MTJlL3NOK3hHMU9WM1o1K0NETHd2NUYxcFJh?=
 =?utf-8?B?b1hDZWVKa0E5ejM5dnFlTllpRzFSQ2l4Ui9SVEdRUlVvSXlWcDZ0aVhHQlhw?=
 =?utf-8?B?M2UrWjgxRDgwSDEwYmlxWFM2MXhNaUVlZTc3VEtFUTN0VG5kUXVJS2U3cngx?=
 =?utf-8?B?dVdieHRwVUxEOUJjd2xubzhHV3VCRm9CeEhmc1ZNT252RndKMG56TFJxRVVS?=
 =?utf-8?B?MjJmdTlZVytXaXNpV0JHbnVBbWxHdHdSZkFmb0pMeXF3MnpwN3M0eWdIakMr?=
 =?utf-8?B?WU8rdjZzMXV4TG9Gbm1oZVpDeVQ5UStHVTF6SnZ6TVFtVFZrL1d0L2l4WjBj?=
 =?utf-8?B?cStFYkVDWXFkTVNGV3JBMGFZMjJFQ2FUaW9KOWRuWUpIaGswaUJld25CejNM?=
 =?utf-8?B?Z050bkhNT0k0M2ltUGF4cVByVTNDRDlmdG5ZVzd6UE1WQzl5VVNSaWwyVDV4?=
 =?utf-8?B?Sy8ra3NzSHdpZlVBdVZHTEJ2K0dlbGVZL3g4MlJmSlNOTy9uWkJrUm15TmZB?=
 =?utf-8?B?MFl5Z3pBMFkxdmJnRUFJcWxqUkhqTDcxZHR0MnJ3VlZ6Q1FrOXAvL0RscEN1?=
 =?utf-8?B?c0JqVHpVcXZCZGtKVU81VDUrQkVVcFlGYTEzMDRJcHlJZzB1M042eGhBb1dW?=
 =?utf-8?B?MXJYalc0dzNmN2d1elBmY3dqRUd0OW9TZjJmS1JMcjJlYlZOeEZWQUFvUE16?=
 =?utf-8?B?NE1PRzhKZlpPOFBwY09hT2hIR3RDbk1yMStGQVUyQmJ0bUhZdjl4QXcxL1NK?=
 =?utf-8?B?bCtGWjNqU2F0MnhIN0JXdElCYWlSV2xQbC9obGtkbkNudEFnVk41dz09?=
X-OriginatorOrg: citrix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8e88586d-5523-4f99-61cf-08df5b5aa17c
X-MS-Exchange-CrossTenant-AuthSource: CO1PR03MB7889.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 09:54:52.7346
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 335836de-42ef-43a2-b145-348c2ee9ca5b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 5Hn+XjMs1enmL9KbuW56rU1yOynKpaem9dwvsFDi/2ebYAbI9Mw1pByAOQwsPfG/1l1KazOQ2Kj7Sxs6rzFIJNMk1h3EQebyrtyMS8ugi80=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA0PR03MB5483
X-purgate-ID: tlsNG-ebf023/1797414898-C0CDFB50-4810B20D/0/0
X-purgate-type: clean
X-purgate-size: 311
X-Spam-Status: No, score=-10.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 10/12/2026 09:14, Ross Lagerwall wrote:
> This series fixes several bugs around TPR handling for AMD.

I tested the series with an XTF test on a real AMD machine. Apart from
Andrew's suggestion on 1/6, the patches look good to me overall. I added
two small comments on 3/6 and 5/6.

Thanks,
Stephen


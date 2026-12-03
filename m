Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABDE4606A322
	for <xen-devel@archiver.kernel.org>; Thu,  3 Dec 2026 10:52:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=epam.com header.i=@epam.com header.a=rsa-sha256 header.s=selector1 header.b=bH4saJqO
Received: from list by lists.xenproject.org with outflank-mailman.1512054.1704357 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZ4QZ-0007Ho-OI; Thu, 03 Dec 2026 10:52:39 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1512054.1704357; Thu, 03 Dec 2026 10:52:39 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZ4QZ-0007Hh-LM; Thu, 03 Dec 2026 10:52:39 +0000
Received: by outflank-mailman (input) for mailman id 1512054;
 Thu, 03 Dec 2026 10:52:38 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <dmytro_prokopchuk1@epam.com>) id 1xZ4QY-0007Hb-2k
 for xen-devel@lists.xenproject.org; Thu, 03 Dec 2026 10:52:38 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xZ4QV-00EQJr-3p
 for xen-devel@lists.xenproject.org; Thu, 03 Dec 2026 11:52:35 +0100
Received: from [10.42.69.11] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <dmytro_prokopchuk1@epam.com>)
 id 6b1149eb-e002-0a2a0a5209dd-0a2a450b9568-40
 for <xen-devel@lists.xenproject.org>; Thu, 03 Dec 2026 11:52:35 +0100
Received: from [52.101.83.89]
 (helo=GVXPR05CU001.outbound.protection.outlook.com)
 by tlsNG-42698a.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <dmytro_prokopchuk1@epam.com>)
 id 6b1149f2-b7e8-0a2a450b0019-346553594e75-3
 for <xen-devel@lists.xenproject.org>; Thu, 03 Dec 2026 11:52:34 +0100
Received: from AM9PR03MB7526.eurprd03.prod.outlook.com (2603:10a6:20b:3de::17)
 by PR3PR03MB6652.eurprd03.prod.outlook.com with HTTP via P2P;
 Thu, 3 Dec 2026 10:52:29 +0000
Received: from AM9PR03MB7526.eurprd03.prod.outlook.com
 ([fe80::904d:5820:80e1:41ba]) by AM9PR03MB7526.eurprd03.prod.outlook.com
 ([fe80::904d:5820:80e1:41ba%3]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 10:52:29 +0000
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=selector1 header.d=epam.com header.i="@epam.com" header.h="From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck"
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=IgcJpLoliFMUrkf1OwBujZGPuenTAJ+yjze9CVpKKg/Ig1IU4csdvSAq1cqFdIw8g0RTVKww7wF2jj2ZgEwyzujVOK4J/fqJTbokOLUQNEZk1zKZlKSdzexvDtSy2YpDxTEn4tmVYhUxdzENuphx5Mb91xKrGITvqlTBJjCldOhVTAztSE5NeliOIBOG72hTsbQqeJYLdNYtJW3fxP4vWmZpthSJl1jenHE/YLjtImnf8DGiFnSCFWUrLgvHXlNHyOSidUFU/enxp7PamHCNyP5+XVGd96dEqve69+YEV+WR9Ejy1RatLxugG0ZuHqfEQZEyFiD31dStqxSQaD8+xQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=m5F9S+e3mSA4pceE/2+XVWuDR0VKZ5/vdBCI1FJJhcA=;
 b=qBcd54wNyrwmSOZuftYbrlyv48JiQTTD0l/6sei+U5gNuVf15+SucGhPcCgVkjOqrDLSmmOcO4VTwTzpqxWJAmfAwmTDGGtFffifemLrbOEs435cKL0V3HajFA2+NTlHL96u7wYbBtbbW4wp+aEmZu2tmCFtZ4MLo4K/hJKOvIg8pBKE5B0lN4/z0hcc8/Hcewg2PfxGPOfdT+8ojRVsECyMKIldRRVxGlLjiQxVdFafYD+B1U4pZCWKGCH2Kb+IIp6ykM858ZD4ev2KCF+j3SlcvH/VwjvD82jUA0HDLAtGV8wJ6l0LIlRA6yayJsqZl/A+gy4mPs3563/6BEhWaA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=epam.com; dmarc=pass action=none header.from=epam.com;
 dkim=pass header.d=epam.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=epam.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=m5F9S+e3mSA4pceE/2+XVWuDR0VKZ5/vdBCI1FJJhcA=;
 b=bH4saJqO57wNHjo0da9w01CW1qFAQb0x9Y7IbCmZeLlugfMoZINydu/AGM7x7/iHs22jmYl1ToBPkFYetSeL4iQSJwnOWdFc8KsSoiMacde8ow4/x7SOvlXCC270x+nOijM2ghGtC85p0nxdubg5hYCCOJFSL6PryswJme9RuUO10GoiFRJyDgDy9klrbS1Zi1sYjIgGvnNBl8BO4l1PgFO92aKxUSo0PCCSSl6iR3sQ13kaqvay/LXv2ZyEzFFXUdksN++4bnyTa7WXx/5OYXxfiN5riIEeMsejRKZil00t+JUuQ7ysiCBlRROyyKqf6EsDEk40oWzuh53tA1pGWg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=epam.com;
Message-ID: <f1d0938f-9a68-44ac-86b3-1a37294a0444@epam.com>
Date: Thu, 3 Dec 2026 12:52:28 +0200
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] misra: deviate MISRA C Rule 18.3 for linker symbols
To: Jan Beulich <jbeulich@suse.com>
Cc: Nicola Vetrini <nicola.vetrini@bugseng.com>,
 Doug Goldstein <cardoe@cardoe.com>,
 Stefano Stabellini <sstabellini@kernel.org>,
 Andrew Cooper <andrew.cooper3@citrix.com>,
 Anthony PERARD <anthony.perard@vates.tech>,
 Michal Orzel <michal.orzel@amd.com>, Julien Grall <julien@xen.org>,
 =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>,
 "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
References: <828b7d1a3e7f8095a3a9c22687bc430452cbfeb7.1796156489.git.dmytro_prokopchuk1@epam.com>
 <5fb81d1b-6d1d-4825-8b9b-43d2f178f25d@suse.com>
 <2fbe975b-9046-465f-a643-7b3511997dd6@epam.com>
 <bf47279a-947b-4c03-92b1-febe70bf9b04@suse.com>
Content-Language: en-US
From: Dmytro Prokopchuk <dmytro_prokopchuk1@epam.com>
In-Reply-To: <bf47279a-947b-4c03-92b1-febe70bf9b04@suse.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: AS4P189CA0013.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:20b:5d7::16) To AM9PR03MB7526.eurprd03.prod.outlook.com
 (2603:10a6:20b:3de::17)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM9PR03MB7526:EE_|PR3PR03MB6652:EE_
X-MS-PublicTrafficType: Email
client-request-id: 8cf8020c-5850-45b8-8e3e-38de33d76ac5
request-id: d6a454d8-6b67-4170-e591-08df512b86a4
X-MS-Office365-Filtering-Correlation-Id: d6a454d8-6b67-4170-e591-08df512b86a4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|1800799024|366016|376014|7416014|22082099003|18002099003|10067099003|56012099006|261028144727099003|261022105027099003|261026121527099003|261026140227099003|261009223027099003|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info:
	qSYI9RCJDBkiY2rENYgGCL8FklShKWT7SBYFLPtDeRG/7vuNH5F+pZPfPcdyvb6ZFAr2Ank+RzOnPlR0QfsoHsJF4FKtYJoM0gzbKLvNJGInGa5UveEcisFnLe7HGbhjInEbE9KiBteu9EzUqbL7S3E5sLrdtfx1ex6U8ItijqSNbXOcqeQpsIxOKToK4dHiOMBlBe2hkbKeWGARIipEtLTA6LBGT7/4f7q4HImR56CkkROK/xkZg2cBjAKUYm5VCTcIv72dkOTzxOfXT7neOqhDfIL257nfvhd8TS5PsdVgiK0CE+QIHIrPfhlo2S8G1vq21cRbt0L7mZOVbDdJl9IdBxDn0qAQA+Qy+vxGXfwuAdO2vqFXpYQG80lF0W4HAJPBa2mpMSZnE99X+KyPKdxNZsdaD8bD4du6V2cMArRtCDEeZAPNzs/DWQNxHW5EM3Cl7ZS06vhtpswbLcVuSgM3IdWPlCMC24csq0zOaHJb3VU/Pa8MY2eqGCjAPtNqpGBc7UDs3IPQh+1FbbIQL2Dy4+UGOSgGte8ZFadZU27RfPVj5PzD42fz8j5h4UoqSDXjqCrqU1fg6qBRp3Bah5/3g1/FJNrioEXqfadVNZRvWyVOuyQZLKRyv0p9N1CjsZtvmWsibLJZxoLJpPLmShIr35quJmID6fIQJ0gppyk=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(7416014)(22082099003)(18002099003)(10067099003)(56012099006)(261028144727099003)(261022105027099003)(261026121527099003)(261026140227099003)(261009223027099003)(11063799006)(4143699003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?Zk9QVVJsS0pRUXJWZVA2Q20yMHpReUY3UzJnNy9UUjRmTElYc3dBakdlV1Jy?=
 =?utf-8?B?VlhyQXo5b3d6T3ByR3lqQUxUVmpVZnI0ZUE0QTRySkpDdWZsYlJoTUxqYmxp?=
 =?utf-8?B?eDZrRkxBYWhldURNNko5UTU4dkx1UzhKRGhpa2FkcjJ5cWJtTUk5STBZZkNV?=
 =?utf-8?B?MXQ2a2podDNDcVRFc3Z6cllEMTcraWdJekJMZWxQOTFoVmdQMFlTdFJKdGZU?=
 =?utf-8?B?RWllRUNvS2QwV0dTSFFMNVNVeVpub3pjT2N2UXpPMkZPYWlSek1welJlVVhO?=
 =?utf-8?B?ZnVwQi9ubVpsVWp4WjljS1BFb2xpSWhSMWFGVUtFWmROdC9pZTV0YUVYY0J1?=
 =?utf-8?B?Nk4vdVZkOVhlSitTNTBNVWRzeU9FbHVjbll0SDA0M0FHdXQvRVFlWU1hMWk0?=
 =?utf-8?B?RUhCVW8wZDlDMUJvTjZQNncvYjJxQ2lwbk5nd1ZyY2RPUlZEbnczYnJORzdm?=
 =?utf-8?B?b1BPa1dVLzNOczVwMWo2TmxpeGhWc0dZN3FscFROR2tPT3pUd21Rdm8xTmZ3?=
 =?utf-8?B?aHNxTWxtOFE5M2tsV3hWMkprOVJJWWV0UDRycnVvcGpCeWx2SUUvdTlTUVJX?=
 =?utf-8?B?Y2xRYVRYSlJwS0U3eDFyZUdPVGp6aEJGYTBDc1B3MHhhOVkzMHFmNC9QRElH?=
 =?utf-8?B?YzJNS3J0aDNxMEQxZHpPQ0kvb3hLam5tckg1aUN4Y2JRakNjU1liY2xvQWZF?=
 =?utf-8?B?eGJWQ3JpRW9ZSUU5RjdZZGk2QjB2QlB6Vi96ZkNCWCsyQS9mSCtjZmxnRFNy?=
 =?utf-8?B?MDJQYW1ZaGc2SVlFeUR2bmc3bHhZTlI1MW9nRnFqVndjYkNSanhFaHh6L09Z?=
 =?utf-8?B?SHZmU21EWEVEditTKzA4UGJuOEw0UUwzSmgrUDZkbmUyZHZCd0EraWkxTyt5?=
 =?utf-8?B?d1VIZmlUQzFOUkl3a0Jrbmt6VFEzYk5SRVBtMUhzeW9PQURFaUM1VDQ4MjN2?=
 =?utf-8?B?NW1weDYvdTZkVkxWdmIvK3VIazhNemkvOTlNc1lPRFlwOGg2ZUw3QjZ3S09L?=
 =?utf-8?B?akp6Z2tQM0FEYlcxbG9aTnpQUXgwV1M3QVNsWktGVzUva1dnaWFQeDBrT0x0?=
 =?utf-8?B?ZUtkSmNNcTM0bHNhVWY4NmY2dlF1ZmZwZGF4WFhEeEpXM2FiSDJjSUFSalZs?=
 =?utf-8?B?MDkwdDJFYXdJOGcyT2J2VmdZWG1DSnVCMWxXTGliRkxRUjJxdzlzL2FtL0Jn?=
 =?utf-8?B?NGxwcktKS0RPVmozblpxMzZLYUgrNlU0OUF1OGdYOFkvdkJLNzF3RFhOdFVT?=
 =?utf-8?B?UDJhOGZJZzg2QVdlNTZTWFpMQVVaM3BYYndRN3huT0F1ZHRyajJDSlRDMEhu?=
 =?utf-8?B?SVhmMG1wa2xlNUtYWXVaUWNSNnplazM5cTJLbUNKWUNrK1JLRlVDTDNoL3hx?=
 =?utf-8?B?VGNCeEdIaHBuRk0rYkowc2FSWklsdUNObjJFRXBSTDh3SUJFcXI4UENkNzlY?=
 =?utf-8?B?RmQ2Ky93SkcyR0Y1eUlsY2NkckhZYmpVSlcxeG8rY2F0WGRzV2I0ckhJcUJN?=
 =?utf-8?B?QWlFbGljN1BXZ2tNd1NxTWJFUmxrV0VidFNMVGlzRm1GaHdSc3R1SUZRWjhi?=
 =?utf-8?B?N2pHNWNWZitIaVF4a08wN1NjYlRBdldQbG4xaWdHYjJsU1RUejQwVkxDb1NB?=
 =?utf-8?B?ZVNhNWpHNER6Wlp1ZllGb3pnV3dYN0tISXUxb1NiK2xQQVJJdy9WRGtjZkl6?=
 =?utf-8?B?VWFxdFJNejM4cm45Ny9xcE9Vd0ZsY3I0Rkk2cWNiSnJ0TEhVWmR4S0kweWtN?=
 =?utf-8?B?d09TbDg2QkZNbTMrNU1aQ2dUWHVaRmJ0bXU4MTRDRlhtakZNUUdydytvNkoz?=
 =?utf-8?B?S0NiMGhNN1NkSWxyYjRVWGdNN0ZSZ1lxZldxSURmRmlkeDhtRy9wNUM0alM3?=
 =?utf-8?B?WUMrdEF1dFFGdmxjMmhqdW1kVFllWHRRb0NvWkNXMXFQWHNhaDN5c3lDWVZE?=
 =?utf-8?B?aFowRzI4ZEswVWpLd2FCMHNHS3ZnQ0R3cjlHSC9zWnZaaHhxRlloM3hHdWxC?=
 =?utf-8?B?RnhIUlUzSlRqSGsrYVBNb3k1SUx1YjdLb2VUY3pDM0c5djdOeHhhM1dkWThJ?=
 =?utf-8?B?Vi9iTXF0aGFFTGlLTll6OUFNb0lDeG1sTm16WEVjZEZWTG9wbDJ3c2lhZnJT?=
 =?utf-8?B?OGN3L2Z5MWhjQlJkcmNCcXphcEZ0aTJRQUFVWFR2Uys3UlRrQzZ2VVFqQVFS?=
 =?utf-8?B?eUJVc2NMbHBGdVRHZmV1dlhnWVVXa1BQU25hZ1BobkdlWHBneGVOK3dvUmFn?=
 =?utf-8?B?Qm1aZTU0ZWtpQVdQUFA2a1YzTmE1MzdJRXZJV0o3NS8zcWI2bnZuVk9ocGZO?=
 =?utf-8?B?cENaTnQxSDJ1THh6MVhXM2EwcHo3UzFXczZ1VnlUUVMzY1VhQnNWZnpLaXZi?=
 =?utf-8?Q?ear+kYmP+fUZ1MB8=3D?=
X-OriginatorOrg: epam.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d6a454d8-6b67-4170-e591-08df512b86a4
X-MS-Exchange-CrossTenant-AuthSource: AM9PR03MB7526.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 10:52:29.6714
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: b41b72d0-4e9f-4c26-8a69-f949f367c91d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: yWxaTznCkdwzJAdqzWNqf2/yJvjaCCi3JjLn9MhCyF2/9lPBl4NMKyncEELEZYCOh3iTVK5hmZY39Vlo6ThC1qW8LxIYzrZnhmkNrW8u+Fs=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PR3PR03MB6652
X-purgate-ID: tlsNG-42698a/1796295155-188C99EA-9C848D48/0/0
X-purgate-type: clean
X-purgate-size: 1645
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_SANE_1 autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/3/26 09:51, Jan Beulich wrote:
> On 02.12.2026 19:08, Dmytro Prokopchuk wrote:
>> On 12/2/26 09:46, Jan Beulich wrote:
>>> On 01.12.2026 21:24, Dmytro Prokopchuk1 wrote:
>>>> MISRA C Rule 18.3 states: "The relational operators >, >=, < and <= shall
>>>> not be applied to objects of pointer type except where they point into
>>>> the same object".
>>>>
>>>> Comparisons against symbols defined by the linker (e.g. _stext/_etext
>>>> in is_kernel_text()) are used to check whether an address lies within
>>>> a given section. Such comparisons are safe, as section boundaries are
>>>> laid out by the linker.
>>>>
>>>> Deviate the rule for relational operators where at least one operand
>>>> refers to a linker symbol, in the same way as already done for
>>>> Rule 18.2.
>>>
>>> Imo covering all linker symbols goes too far. We have a number of cases
>>> where linker symbols denote array boundaries. I think those would better
>>> not be deviated.
>>
>> Agreed.
>>
>> Deviating all linker symbols was too broad. For array boundaries (e.g.
>> __setup_start/__setup_end, __initcall_*, etc.) the pointer being
>> compared is expected to point into the same array, so Eclair must show
>> such violations (if would be).
>>
>> For v2 I'd like to restrict the deviation to these is_kernel*() macros
>> only. Would that be acceptable?
> 
> I think so. Question is what, if any, violations then remain.
> 
> Jan

With v2 applied the remaining R18.3 violations (ARM64 and x86_64) are 
all unrelated to linker symbols, and they weren't covered by v1 either.

They should be addressed separately.

Dmytro.


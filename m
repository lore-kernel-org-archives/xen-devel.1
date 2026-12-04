Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AB08606A333
	for <xen-devel@archiver.kernel.org>; Fri,  4 Dec 2026 11:41:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=epam.com header.i=@epam.com header.a=rsa-sha256 header.s=selector1 header.b=uRXwwkv1
Received: from list by lists.xenproject.org with outflank-mailman.1514190.1705459 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZRep-0006Ox-CA; Fri, 04 Dec 2026 11:40:55 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1514190.1705459; Fri, 04 Dec 2026 11:40:55 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZRep-0006Oq-9X; Fri, 04 Dec 2026 11:40:55 +0000
Received: by outflank-mailman (input) for mailman id 1514190;
 Fri, 04 Dec 2026 11:40:54 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <dmytro_prokopchuk1@epam.com>) id 1xZReo-0006Ok-4v
 for xen-devel@lists.xenproject.org; Fri, 04 Dec 2026 11:40:54 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xZRen-000NPf-Hp
 for xen-devel@lists.xenproject.org; Fri, 04 Dec 2026 12:40:53 +0100
Received: from [10.42.69.12] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <dmytro_prokopchuk1@epam.com>)
 id 6b12a6c5-e002-0a2a0a5209dd-0a2a450c87ec-0
 for <xen-devel@lists.xenproject.org>; Fri, 04 Dec 2026 12:40:53 +0100
Received: from [40.107.130.125]
 (helo=MRWPR03CU001.outbound.protection.outlook.com)
 by tlsNG-d25034.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <dmytro_prokopchuk1@epam.com>)
 id 6b12a6c4-f479-0a2a450c0019-286b827d5886-3
 for <xen-devel@lists.xenproject.org>; Fri, 04 Dec 2026 12:40:53 +0100
Received: from AM9PR03MB7526.eurprd03.prod.outlook.com (2603:10a6:20b:3de::17)
 by MMZPR03MB151223.eurprd03.prod.outlook.com (2603:10a6:190:42::5)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Fri, 4 Dec
 2026 11:40:48 +0000
Received: from AM9PR03MB7526.eurprd03.prod.outlook.com
 ([fe80::904d:5820:80e1:41ba]) by AM9PR03MB7526.eurprd03.prod.outlook.com
 ([fe80::904d:5820:80e1:41ba%3]) with mapi id 15.21.0688.009; Fri, 4 Dec 2026
 11:40:48 +0000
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
 b=JF3Acx7hoK1KwN9IGYgnMvJgcTTyCEj5aiNnu1j+3dO0oFayRBoHov/y2esJwpRVOjixY4H4ai91aa3FwYgkNwMi2wtmOU5ABn9Cy/1jx1iZx0rs+n5LG570OUm2CFThrqW8EUK1zG3RNVycy7YCukYG1qv7/hds+wpl/sH3VjeIPymwRgbJ25kMMyIAUUyHotlvXuvToM9+AmuQ36cf1lSNB9sMfxbsW47ic8hbmwXKeS1HhFYa2+om+Cr0a748B/b4WpgdXOPR7SUATZC5MOc9zOZgk9VRwI2Nrk271jrrtyHhOgJByPjFUk5fCmItkFPkQNY56m7ag/eKwNQWYw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=hYk1xiZhegxzbPWyk7XF8hewCNtUZU7rVMaUTrae9hs=;
 b=J7xsGYE97gxXM4R1zlr2iVI2EKjqzO36Si3YnfBV+8T2imJmk8epFiXxqIcGyxFnt3hd3q3uv05h3RChvJE+caDkszWk7M7wTvMBSdsf84fY8popVjtKU6Hbdqo3QoQuevwbmE7lihjBZRj5ppOIscb2UsLz4Cg1HHPZitBP/6PZgwP17GvAR9j4thTxc4Qe17ia4dY6aAp/zJzhnERGEEcHh3kzczeIcmc9m7SwWUGxCi5fjaWkUAMeAZwdb5x/Xmcnf4nh5k+x80fuAMDvlrQzchBaR4I4X6MbllBKQclG85RomKaP97dIpuZtled3yDv2skT8cFyuSHtqghDvoA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=epam.com; dmarc=pass action=none header.from=epam.com;
 dkim=pass header.d=epam.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=epam.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=hYk1xiZhegxzbPWyk7XF8hewCNtUZU7rVMaUTrae9hs=;
 b=uRXwwkv1H1Owah3YgucwPGbUDg5GsJAW3+bLmkYN7FskOoGOPJ3g/50Bg4gtrLgoZ4vsgoB917+H+bzUhUr/b+e6mgM/q1IQtMhYpVXu03iEnvgPieJiszwFCOTB2RTIZBoW9qVfGam83UF3kdZTNFAH721DW973cI5wLcXRb1vak6NCgrFcb5Ly1zrNpyCOwEQMY2e0QKeZFBD2Hp3xCDp8bKJEa53ep3qUUujmLqFNiKBOJGPBpU75zP5ELqxSf/0M4sDMTSknLWDzQSnL3sodoGH/woGFABBuWV5z8l8e6pBv4qMWkovCdVSc/KuMVIYLslVIZ7EkmwM8VTZJSQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=epam.com;
Message-ID: <6900ce41-e34c-4d26-a25d-2a014705591c@epam.com>
Date: Fri, 4 Dec 2026 13:40:46 +0200
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] misra: deviate MISRA C Rule 18.3 for is_kernel*()
 macros
To: Jan Beulich <jbeulich@suse.com>
Cc: xen-devel@lists.xenproject.org, Doug Goldstein <cardoe@cardoe.com>,
 Stefano Stabellini <sstabellini@kernel.org>,
 Andrew Cooper <andrew.cooper3@citrix.com>,
 Anthony PERARD <anthony.perard@vates.tech>,
 Michal Orzel <michal.orzel@amd.com>, Julien Grall <julien@xen.org>,
 =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>,
 Nicola Vetrini <nicola.vetrini@bugseng.com>
References: <9a5e6e8a05ff6f0d5975ca71f25e6311cd092044.1796372428.git.dmytro_prokopchuk1@epam.com>
 <742eb6fe2f24abc084b97e163ffcc66e@bugseng.com>
 <6717bd19-ffb6-4cb8-802a-c90bed0089f3@epam.com>
 <e99dc029-f116-434c-acf1-17acc5fe69b5@suse.com>
Content-Language: en-US
From: Dmytro Prokopchuk <dmytro_prokopchuk1@epam.com>
In-Reply-To: <e99dc029-f116-434c-acf1-17acc5fe69b5@suse.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: CWLP265CA0485.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:400:18a::9) To AM9PR03MB7526.eurprd03.prod.outlook.com
 (2603:10a6:20b:3de::17)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: AM9PR03MB7526:EE_|MMZPR03MB151223:EE_
X-MS-Office365-Filtering-Correlation-Id: bfcd0090-cfe0-4471-00cb-08df51fb70d6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|376014|7416014|366016|23010399003|4143699003|6133799003|11063799006|22082099003|18002099003|261022115727099003|10067099003|261022105027099003|261021121427099003|261022075727099003|261021135927099003|261028144727099003|261026121527099003|261026140227099003|261102123227099003|56012099006;
X-Microsoft-Antispam-Message-Info:
	+X5Crt4NCG+X2qjEm58SCQ+5SmILgV2Lq7fzHtfxSALl9ri4wePt143vctNyCJSJNiy4uZHjwwKZ53avIZNdApx/bkXlgsPw8r6REXnoOuJz4x++PX3y06V5RLowoGB2Sx0xYJ5Xs4mcNtVb9XmXlXd0biR1vWQzB9I7/RPOnUONWoHpVz0DHnvORq0NcDT6sfYsotrXYLntLo2G/ShWMiMgsF6gGQEBGbQ0klTSfvZgwXiOZfeyghXcl8xhA5xWyRmmy5HmglvgdFU2Bt3YQKOo959rcN3KYIfvssiWYoOnw3wKxQeQkVm3s4PaDvqEI3pXGyvopwbJ+UUnS4MrCgYdUOEU9gCv774De7qMrOq4seutBHBc+H7E1M2oxtDkGHscMo4kygga3eRjQ/oENMmpjX/RNlFJZj2g8spzxTRus+xWx+Fhfs5nSgI7PPWUwP44D+MTj3pxJZmieQgpHnlLTQu8KJv57oLfadTLA3xuB9owanO1dpGHp1/FybDe+v6rOnmdiSdzmXBQ26CCye4RQRdjQMamVmpEWjkbosZw1mStNbjr5y9XsLILCh9bp/I4WX1ScIGXu7gi6hmtbslH5dLRb35ZlbZ4ftNZM0jIlpHMtvyM5mBflAuZQzKsusPbvgrARZOAiG3pdWpfXKzG2LYwWdhaML8eF86QiNM=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:AM9PR03MB7526.eurprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(7416014)(366016)(23010399003)(4143699003)(6133799003)(11063799006)(22082099003)(18002099003)(261022115727099003)(10067099003)(261022105027099003)(261021121427099003)(261022075727099003)(261021135927099003)(261028144727099003)(261026121527099003)(261026140227099003)(261102123227099003)(56012099006);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?LytKVFRDV3Vqd01FNk5WQUdXdi9iV2Q1ckJKQTY4TzFaMWt3cmlISmlzTWVl?=
 =?utf-8?B?M2xSSngzTllQaGp2RStUcDZvMGx4ZE53OVdMaUlXTnphTFVzWFNSRXorbWlT?=
 =?utf-8?B?ejE0TW9VMVdwbnoySDNMMk8zOE5VamhHM0p4ZE8wWXBLdmJreERjUGlVK253?=
 =?utf-8?B?STFNejExRjZ4bFJMOERNbG13d0xtM2FaSllBdnJwTmkvaktraG5wT0loWTN6?=
 =?utf-8?B?RlBnK2lUdG5QaVpIQVRRWmtobDIzYlhkVkNxZ0lVdnRWbVBvdzE1cEc2OFdr?=
 =?utf-8?B?SFF6dDVQWHhzR0JBL01SN2JTZ3VsNTRuRnRkdm9MZ2hHbkJuNzNQNTBqZHVR?=
 =?utf-8?B?Vzg5eWl0a0RSR3VyL2hCRXpIaDlkdTZsVUR1R1pPdUt1cWRMVlJUWFZubVRI?=
 =?utf-8?B?bVR2c1VBVFBCQWtrcndYTWoxV1ErUklUZVgxcWNKakFjWkRpbmZIL1d1ZmhE?=
 =?utf-8?B?Z0hQTGcvTlRsbEd0ZytKTmI3ZXYvakNOelArMHVIbzlKREs3RWZLeGR3WGZp?=
 =?utf-8?B?UDVLZlp6aG9WWmkvODNoOFhVenJwVXFZRE10UFlkN08wYkF1Y0JmejlLZk1X?=
 =?utf-8?B?QlZaZmx5SjdWdEN2bnZFTXNEUFVkZW4yNDRwNDVnRGlrZDJiRHlaeVM4MXMv?=
 =?utf-8?B?aTNYck11SXVzRlBhR1ZQNmJkMVNiVTUxY0dJQmZscmVHdkZYanFVcWVscDM3?=
 =?utf-8?B?STgrQXRreEZuMHAzZzBXMHV6SlZwb0ZWa3Z0aWVicXAxSWlCUWVvVitRWXpB?=
 =?utf-8?B?c04zM00zSkhpN2RaV0cyckNoN0xJbEFZN1dTOGJGQnRTb2YxZ0FHNzZWL1J4?=
 =?utf-8?B?OUhIT1JOelE4V1JKU1lrTGdnZUl3azUvbjFlSUN6TFRHbnFaWjdHYXF3VG9Z?=
 =?utf-8?B?L3g0c254Z3A4VklkSWp1QWR1NGo3aFp0RGZOSk9YNWkwL1NkYkgyVVRSOHlX?=
 =?utf-8?B?MVMveWkrTWpMQVA0Z1BDN1R3NDBpUzlLV1cwUmFVOEFSaGRMRnVrbUprU3B2?=
 =?utf-8?B?TXpVU2ZLZmVBbTlwVGR4bFRVV3lRRTd3QkJ3MHREeEszck9QSzU0NkVQeWg0?=
 =?utf-8?B?Mmo3TUZHSk9nSzFYbURwc0hXMTJjcnV0Z0RBU1ZrOEV0bDFTZFN5amVuN0lW?=
 =?utf-8?B?eVVKOVNCZlJkaGVZY1lJUXVDTVhmb05HNWRIa1lTL2c1Z3FwZHRva1BRK3V3?=
 =?utf-8?B?eFhrRkh0ckhRZzF4ZlVyWGpXMWUwcnMzUyticCswZGRiSnlNRTA0TU42c0pY?=
 =?utf-8?B?RDJtTDg0TFpBdTVSUlNnd3EyU3ZyM2lsMEk4VUgreEI1cGlXdVNnNlZSUkc1?=
 =?utf-8?B?SXFkTEFNZVRtN2t1S0hZWHo2Z21hS0gzckRTaWhrQ1BnR3BGR1hOMmdKdmlr?=
 =?utf-8?B?WXQ2WjAzSWw2SDBuM1lrN2R3dW0xLzE0eEp3T0FsTnM4dWF5T1hOQnorS0Zk?=
 =?utf-8?B?bjZTVWtkQmVsQ3habWM2Vzc3MzV4Q3B4dDd3YkFSQWRLMlJOWjNOWXlsYk9E?=
 =?utf-8?B?Tm05MU9SRDRmRW5PYU53a2Vnbm1PZEFhdGlyQWYzakdOem1EejFnVGJ2cmJa?=
 =?utf-8?B?L2YrK1d1ZUQ5WVA2QU5yVzVqK3gwZ1AxTjM1M2p6Y2Ywa1JFTWdzSWNCVDYz?=
 =?utf-8?B?R2dzdkVlbzYzN2NtYnd1MnRaOTVVK1NFdEp2TUdxUFE3YVl4ajdzS0E1eWFk?=
 =?utf-8?B?Szc0ZGJ2UXJGNEZ3MWpaaXdwdWRPS3QxWEFOWmlJVU95aC8rODlPWk84VjF6?=
 =?utf-8?B?bHRTSW1aOVhteC9va3lMdDhWQVBkK0pJeVFOMFUwdjFDODM0UDZ3UXhyRm9N?=
 =?utf-8?B?M2VKSnh2SlIvbDVzTS9kbGtmTVV2T0oyeGNuVEI3cVVNNTFFQWM0NjVQTFFz?=
 =?utf-8?B?S0p2R280bENGc2dtRSs5ZE81OGJqdmFiRTU5eHhZSzk3ZWhOcDQ0alRudnhx?=
 =?utf-8?B?QTNQUDlHRzB4Yi9qUjlPZFJJSnhBVjhqaTJ0SndpZ2FadlNJTUVzWENDa1NB?=
 =?utf-8?B?aVhXdUp4ZWtjSXJ0SjBXUStVQld4S25xcWNNdkNDbVFadHhqeFBzdmxlTjZo?=
 =?utf-8?B?VzVXRHdoZGJHWFNzWjdQSnpWMXVUUEwwMHIxZGc3cVVIREZ3ZWhrTzU3bkh2?=
 =?utf-8?B?VlZPNStlNnQ1bW1EQyt0d21xREpDQkU0dXJqSVZqWHpCNnlaRzk0cXhicitB?=
 =?utf-8?B?SENiV05sV1BkbDI2YlpmVk14Ny9hd1FXdXFCYkVWSFNXWnZlVDNoeWg5UnJr?=
 =?utf-8?B?TmM3YndOL01SV0Y0VFN0eHQ1aEx1dHFJbzNXZWNKSEpYZTJ0cG5JNEIyazJE?=
 =?utf-8?B?eGdLVHp2MW5WSjRnak5tZlFFWmdzZzZDc3Yxd2pyRi9LeXpQVElJaGY4SDVT?=
 =?utf-8?Q?cqGv+8XXDtRBnLD0=3D?=
X-OriginatorOrg: epam.com
X-MS-Exchange-CrossTenant-Network-Message-Id: bfcd0090-cfe0-4471-00cb-08df51fb70d6
X-MS-Exchange-CrossTenant-AuthSource: AM9PR03MB7526.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 11:40:48.4193
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: b41b72d0-4e9f-4c26-8a69-f949f367c91d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: bE6yA/c6jKUxTK3gXTNYAFDw3fPgU+HPWLcVADs75EBWEbFYM0HwyjmmvoSiQFIP6O+RGlQuuTVcsaAm5MSomwGGFP6KxvvNtJBOlPB+LAE=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MMZPR03MB151223
X-purgate-ID: tlsNG-d25034/1796384453-03AD4A5B-46F21CC0/0/0
X-purgate-type: clean
X-purgate-size: 2309
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_SANE_1 autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/4/26 13:17, Jan Beulich wrote:
> On 04.12.2026 12:15, Dmytro Prokopchuk wrote:
>>
>>
>> On 12/4/26 11:24, Nicola Vetrini wrote:
>>> On 2026-12-04 09:44, Dmytro Prokopchuk1 wrote:
>>>> MISRA C Rule 18.3 states: "The relational operators >, >=, < and <= shall
>>>> not be applied to objects of pointer type except where they point into
>>>> the same object".
>>>>
>>>> The is_kernel(), is_kernel_text(), is_kernel_rodata() and
>>>> is_kernel_inittext() macros check whether an arbitrary address lies
>>>> within a section of the Xen image by comparing it against linker-defined
>>>> section boundaries. A pointer outside the section is a legitimate input
>>>> for them and simply yields false, hence such comparisons are safe.
>>>>
>>>
>>> Why would this matter? The standard only guarantees defined behavior if
>>> you compare pointers inside the same array, no matter that the compiler
>>> doesn't take advantage of it (probably due to the cast on p). To me, it
>>> looks like a more reasonable approach would be to do the comparison in
>>> unsigned long and then rely on the assumption that no information is
>>> lost in the char* -> unsigned long conversion.
>>
>> Looks like Xen has this deviation established already:
>>
>> -doc_begin="Conversions from and to integral types are safe, in the
>> assumption that the target type has enough bits to store the value.
>> See also Section \"4.7 Arrays and Pointers\" of \"GCC_MANUAL\""
>> -config=MC3A2.R11.6,casts+={safe, ...
>>
>>>
>>> e.g.
>>>
>>> extern char _stext[], _etext[];
>>> #define is_kernel_text(p) ({                    \
>>>       unsigned long __p = (unsigned long)(p);     \
>>>       (__p >= (unsigned long)_stext) && (__p < (unsigned long)_etext);
>>>        \
>>> })
>>>
>>> in this way you avoid the violation at the root.
>>
>> And we can update macros without new violations.
>> And all four macros should be updated: is_kernel, is_kernel_text,
>> is_kernel_rodata, is_kernel_inittext, to be aligned.
>>
>> Well, let's wait someone else review.
> 
> I certainly agree with Nicola: Why add a deviation when we can easily get
> away without.

I agree. ( actually BUGSENG youtube videos say the same :) )
So, I will prepare V3.

> 
> Jan



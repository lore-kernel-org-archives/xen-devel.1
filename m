Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2B32606A31A
	for <xen-devel@archiver.kernel.org>; Sun, 20 Dec 2026 23:32:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=epam.com header.i=@epam.com header.a=rsa-sha256 header.s=selector1 header.b=qZtWefPV
Received: from list by lists.xenproject.org with outflank-mailman.1543500.1718923 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfQOF-0003TI-66; Sun, 20 Dec 2026 23:32:31 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1543500.1718923; Sun, 20 Dec 2026 23:32:31 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfQOF-0003TB-3E; Sun, 20 Dec 2026 23:32:31 +0000
Received: by outflank-mailman (input) for mailman id 1543500;
 Sun, 20 Dec 2026 23:32:30 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <milan_djokic@epam.com>) id 1xfQOE-0003T5-AA
 for xen-devel@lists.xenproject.org; Sun, 20 Dec 2026 23:32:30 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xfQOD-00G87B-NT
 for xen-devel@lists.xenproject.org; Mon, 21 Dec 2026 00:32:29 +0100
Received: from [10.42.69.8] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <milan_djokic@epam.com>)
 id 6b28656e-bab6-0a2a0a5309dd-0a2a4508930e-28
 for <xen-devel@lists.xenproject.org>; Mon, 21 Dec 2026 00:32:29 +0100
Received: from [52.101.66.72]
 (helo=DUZPR83CU001.outbound.protection.outlook.com)
 by tlsNG-c1860d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <milan_djokic@epam.com>)
 id 6b28658d-f659-0a2a45080019-34654248b260-3
 for <xen-devel@lists.xenproject.org>; Mon, 21 Dec 2026 00:32:29 +0100
Received: from AS2PR03MB9587.eurprd03.prod.outlook.com (2603:10a6:20b:595::7)
 by DU0PR03MB8912.eurprd03.prod.outlook.com with HTTP via P2P;
 Sun, 20 Dec 2026 23:32:27 +0000
Received: from AS2PR03MB9587.eurprd03.prod.outlook.com
 ([fe80::daa7:3b97:acb3:67d5]) by AS2PR03MB9587.eurprd03.prod.outlook.com
 ([fe80::daa7:3b97:acb3:67d5%6]) with mapi id 15.21.0731.011; Sun, 20 Dec 2026
 23:32:27 +0000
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
 b=moouiIumnQHdCLnClK21XhhLYZjA/E7Oj0b4D3xp33LUuL/F1O4N+qlfH5JWO34By64ORlcwAyWoVNYQfStEIwTiQ4spvbA5YPyViEZG5G/dHD8NWB1q6yo08xgJt93+YZvFq2WV1KzWf+16Y+JfBO7IruB53fkBozzZcK90Zxioz3T1QiFJej45vk07741LXQAd6zqIn6CYCd+Bk/qZ2da0nsd6owuoKYj9YXkB7v4+UxdQeRxdxOHUL5Fojn5nw0JHeN81sKy0OWqHHN8hKNMVMKpW3YMPm39N9pYh/uXde5RN5ieqLe+WeRmJ+ixk2qENAYN7++8G79XNZtyYow==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=sJiyKRPcDWfFfArrdozAeeNLPTxbs+JSWM2mbNWfViI=;
 b=Lj1AcxDJA4DPanmB9cYK9nZcKYRjW9IfXVfjdIymu4fOkqLFhieliRfBeZlSNsmb2By0BxeLBiIavWo5v0RwUweZwNpVS4mqNQtQ5z44Z78W0wP6CJpntXZRxvP1EqfqeeFz1Vl3rTtL3311e+Xunc66psruwhPbv4c+YyU0pp3NIjDhYI0j1fiWhz2ENQJOpxXpGlcNAnbqZPzyBYBaEB5QIh/tk4SdFa/Lx8yNhd9AWhMN6wlH/DuSCk/fX4W82jcPkj2iGwN2spnoDV5jTTY3pP7sBsGx5nFBNJPhwzYNwQMuPqlv7LnEVv1ZJyF8KdOk64l1ueiu35gQa2W2Bg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=epam.com; dmarc=pass action=none header.from=epam.com;
 dkim=pass header.d=epam.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=epam.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=sJiyKRPcDWfFfArrdozAeeNLPTxbs+JSWM2mbNWfViI=;
 b=qZtWefPVWMgnZ6Q6XHhzSFhHstg3FXpBwWXMEC3IYMGU7OrJUVlFHQkdRRZyilmCT2+xijQlK9xVREZCWap0l0KNJdxCpOziFsWvgTY9JxTY39p7lRRp9wKd1muCEx4vjvT89qMJwRTFbB7EBGTqOdDs512IhKCqLhYf2Ef2xmSvA6NroNBF7qEbi7/jQbqFVc7qv8R1ZQZYIVq74xSrOBpDyWaOmoiAtWOZPNvQgthZtN7uM1fKTYnX+dianxo5z90rZzipKrds0j2EHuXuKbMJgjtr0igkeTcUKMzE9jecuHuMUIaUitMNBVpk5VBjDWrNF1O7SnpVfryJ2BlGuA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=epam.com;
Message-ID: <de6da68e-1d00-408e-95b8-8e9ac72b9503@epam.com>
Date: Mon, 21 Dec 2026 00:32:25 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 18/22] libxl/arm: vIOMMU: Modify the partial device
 tree for iommus
To: Anthony PERARD <anthony.perard@vates.tech>
Cc: xen-devel@lists.xenproject.org, Rahul Singh <rahul.singh@arm.com>,
 Juergen Gross <jgross@suse.com>, Luca Fancellu <luca.fancellu@arm.com>
References: <cover.1793726692.git.milan_djokic@epam.com>
 <41dd6cb889d346b8c922a6cc4fee8ce69f58280c.1793726692.git.milan_djokic@epam.com>
 <1796206983.8631fc262581453bbf619ec5b2062170.1a236477761000637a@vates.tech>
Content-Language: en-US
From: Milan Djokic <milan_djokic@epam.com>
In-Reply-To: <1796206983.8631fc262581453bbf619ec5b2062170.1a236477761000637a@vates.tech>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: VI0P189CA0027.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:800:29b::16) To AS2PR03MB9587.eurprd03.prod.outlook.com
 (2603:10a6:20b:595::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AS2PR03MB9587:EE_|DU0PR03MB8912:EE_
X-MS-PublicTrafficType: Email
client-request-id: c0d49ba3-69b3-4623-ab8e-e4f1ae8ce7c7
request-id: c8243ce6-9f0c-40d9-ac89-08df5ef181ed
X-MS-Office365-Filtering-Correlation-Id: c8243ce6-9f0c-40d9-ac89-08df5ef181ed
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|18002099003|22082099003|10067099003|261028144727099003|261102123227099003|261022075727099003|261022105027099003|261026121527099003|261021121427099003|261026140227099003|261009223027099003|6133799003|4143699003|56012099006|5023799004|11063799006;
X-Microsoft-Antispam-Message-Info:
	RRjf73vrDi4W1arbf6/IoLxBQAvBJ6k479AnoKUkaKGa9RjrZD7OgglH+vZHL90gQsG+4Yu+m/46cGRc8dFacskNQY9REF5DF4mx8CNngFgCwIRTvbbH/dSd8ED1Jg4DkYxqL6xgdblQ7CL0ioumLjm1u/KR/hnKE7kTht+cs8Ng+pYuJgVWuKpCEvlNt3HcvXDgK+RY/ztZbD0viR45QgJ/SHA1ri2DA/sOqfU2tj/0dRFkfY2YerAnuYKg4PrIdwwW5WWh+64Fp++cchvPeq/h98zzAu77kjxCwkA4+QE4RW08sJXDUqFGtC+VuXKkD+l6yJZm97/a4pqxpfNlB/8wsjgtwggG5aaqf95rn6z4i9IAVTR1pt1vwJlbr09ze6xmMotBsbIn0IrfwbPDJ2h82v5sd12V8lo8xmYtUdMmF8OOjaLf446siXWFgloE/6kJfx0Nxao0ee/KGN19RHhDPzw04KU7ZhCPkaIn/2972g0bJHniPdhc0aERLnvVer3l1qzk7I10SBnUPHDR8A8Ierxc/bt9UNnjCX9wR8T56geJB5rDgbuW86y+4MqbCtUrj9IjlAZLc404I9xZGgROWWazLLdE2+T0cfCtapLaf6ot/bkTiptPOb68PTy3XBx+H1YcPMeGpIdea183S5WV3tyEJxp8SXhQeko0FUM=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(18002099003)(22082099003)(10067099003)(261028144727099003)(261102123227099003)(261022075727099003)(261022105027099003)(261026121527099003)(261021121427099003)(261026140227099003)(261009223027099003)(6133799003)(4143699003)(56012099006)(5023799004)(11063799006);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?Vzc3MDRmNWYyNEhxeW5kMlducmVQVzdkWVQ4Nm5PUmU5VWhoZWhkRXNXRzhL?=
 =?utf-8?B?ZmZKelB6WVVaMTV1dUJ5YUp5LzV1MDg1Z0R5Q3lzczdEazVvVUtRMlVML0V0?=
 =?utf-8?B?eU1kREhlU3lkU3YwMEcyYzFTRGhjdzhOa1p2TzZXRFpyakx6aXpFdmZCUnpD?=
 =?utf-8?B?T0EyWHJtSGZiTjV4eVlmQ3BWMlFoK2JGSGVuNDhGeldoQThnSWJXL2NyaVg3?=
 =?utf-8?B?S3JKcTFYSFJsWmdtbG5Ebk5nL3BSdXl4SEJkcTNvd3dSRlppYXo2Rm1UVHRZ?=
 =?utf-8?B?M2FLaXhKSTcwQ3N5R0FtSDlSY29BTXhwU2NDWWhBSG9oeVgwV0s1cHpwYlVL?=
 =?utf-8?B?WG1zSDF4ZUNhdmNCWDFLUi9NenJiQnhOMlc1bjVRRXpJT21Rd21PSWNWeVhG?=
 =?utf-8?B?U2F3UXJpY3dzNVgzUHU1VWt0bVhZNXJQZnU4KzA5dVpBSFF2SkQ4bUZ6QmhI?=
 =?utf-8?B?eDJGYXNMbmhCL3Jzc2psWkwyS0VmNjRvLzAvS1VDRnczTTdPSDE2VEdFOTVZ?=
 =?utf-8?B?aVRzVnJ6THNFSVNDYitkT1hIZUVhZE5CVks5UXVGY1hFeE5ORnJVR2k5a1ZJ?=
 =?utf-8?B?R3VxcEVFdVlIeVV1by9BZ2h5STBsQ1plOE5yRkpBMSt6eVgwQmxoRENxSGhO?=
 =?utf-8?B?VHpHZkZxRml6QjlXU3RXd2hYMVRBbW9OM25JSXpqUGIrVDJCU2hLZzlFSVhu?=
 =?utf-8?B?QXJrTlB6d052aURuUUJ3T1dCYUwyM2k0c3V5ZVBGZGFsMS9xcGo3UWlSb0pa?=
 =?utf-8?B?TU9HZ1hZdkNJNVJNbGxYTWJ5TE5hUndFYU9ScEI0enFtUUFMK2M5aTczK1Ux?=
 =?utf-8?B?S09NL0Q4K0UrZ0gxWDkvQWRpL1ZmWU1CaTBoY3VEWElaTDRiWmZVTGM4WmN6?=
 =?utf-8?B?SGFkL2ZvR0J0YjlWcmJtdzRvU3JITy9HbnRGQXQ5ZlcxUWZNdm9ERlJNZVFT?=
 =?utf-8?B?MWVpNzJTaEdLZmdCOVRXTTRkZFB0Z1UyUklKZ3ZwVGFZR1VKWUlNSGJkbFdR?=
 =?utf-8?B?d0R6VlRDY0VsaTNFRy9MbDNHMTU4Z0prZ0VlTWJmaE9RMy9NUWVPM1RjK2kz?=
 =?utf-8?B?WkowMnhvU1B3NmlycEtEWDFqbjJtMEoxa1lEbENuUGMwa1lvbnc4R0hlRHRM?=
 =?utf-8?B?TWV1ZkdlczU0NnZmZGN0ZG9lUDdxNGJUbFc1am1UTEF2c0ExTytpa0J1TjNW?=
 =?utf-8?B?OWdKcVFBajY0TUJ4WVlpbUw3bnhxbUF5OWhsbi9wZzJNeVc4ZGxUbXl5MmMw?=
 =?utf-8?B?RzBIRFFYUVJCMHFETnhaejB6S25ITTFGUHphdGw1aEU1UlU3Q1cycFA3KzJR?=
 =?utf-8?B?cnZHODdsQnZONXh6NnA1Y0RQWEFCdmpTTUxZS0NhMXJJZFRvc2NEK0UxMm1t?=
 =?utf-8?B?ZkE5ZnBhZjRLZU1YVmJ3Rnp5bW1ZY0QwaVBKbkRzVDdHMWdxcUUwbVJBVFph?=
 =?utf-8?B?N2JEdGFKNFJKb2lJZjNiNEVQbXFBaXBHWWlQY1RKZzI1VzJWU3BPYytwRmZL?=
 =?utf-8?B?bjl3d2Vhd0NVc3hKaUVkeGNMblhURkkxeUlGNk1qVFB4amJVcTdIK3lDQWFz?=
 =?utf-8?B?czRjVm4yWWVQc3NXWmdnQ2RsOFpVM1V5V0t3cGVSZFYrTkowMlJiZG1iY1pG?=
 =?utf-8?B?NXFvR0xzcHNPMzlZZmgxWFdoaXhZclpVNzRQM0t1cDE0MFFxV2JpbEZnNzJo?=
 =?utf-8?B?cUxRYllvV1JmMDVuTVZFUS96T051UVM5L2htb20vN0tydzk2bWlwMlNEZkdD?=
 =?utf-8?B?eXF2MExSTzBJQXVEcm1oaXo5VHN3QTBwdjhqNHoyZFhJV21lZk1tc1Q5dnR5?=
 =?utf-8?B?VitjSUVnSUZaSDZvUWsvMnV5TWkvK1ppK3Y3Z3FHWC9uUlRMLzN3ZWhVa1ND?=
 =?utf-8?B?ZTgxeldZY3NYQ3pPZis5SmZjenZhbkFYVGhKUVIrYWZBNVY0RWl4Z0QrVVFK?=
 =?utf-8?B?T1lYczdvbVNobXJmQUp6cnVSSFdra2N6aHprUmVWQ2NpbU9LZmJ1b3lmMkd6?=
 =?utf-8?B?MzRxUTJZNjE4MENEaTVFM1pIY1FUSldlc0h1SzBWMnRQK3A4TUNSdGFYUzFE?=
 =?utf-8?B?NzNxOVl4WUQ3SzFnMkM3N2FpSFZqbnlqdjFkL29QOUF4ZVBCNTA1cUZLRW9X?=
 =?utf-8?B?UHc2dVJCeFpZRjVLZDBTNjlTT0FZSU9mOVJKQWJRNHEvVEg5cDlETGczUmpl?=
 =?utf-8?B?VWx0K2wxK1loWEF1MERzYVlvOExvaEVTNmt2djcyWnQzUXJNTE1Da1V0Ym1N?=
 =?utf-8?B?dUx2UWhWZHB5cXhWSE9WZXM3ckV1YTNZUDB2MXNiWWRjYTY3Q1JHUm9zb0Zk?=
 =?utf-8?B?d1QvK1NwZU9RSnQ5OWx6UHFuUzYxODdwTWtjcFRyeEhSNGtMeWlIUT09?=
X-OriginatorOrg: epam.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c8243ce6-9f0c-40d9-ac89-08df5ef181ed
X-MS-Exchange-CrossTenant-AuthSource: AS2PR03MB9587.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 20 Dec 2026 23:32:27.1100
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: b41b72d0-4e9f-4c26-8a69-f949f367c91d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: vMbVe8XBl5x37u3nGJwUhl3akJOvaxAF/Xp2xqjju0p9YMoFKXHEaFtQnFsRlP+voCR/qcQIajKTpdeE94YDAg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU0PR03MB8912
X-purgate-ID: tlsNG-c1860d/1797809549-D4D7087B-C73BA401/0/0
X-purgate-type: clean
X-purgate-size: 4148
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Anthony,

On 12/2/26 11:22, Anthony PERARD wrote:
> Hi Milan,
> 
>> To configure IOMMU in guest for passthrough devices, user will need to
>> copy the unmodified "iommus" property from host device tree to partial
>> device tree. To enable the dom0 linux kernel to configure the IOMMU
>> correctly replace the phandle in partial device tree with virtual
>> IOMMU phandle when "iommus" property is set.
>>
>> Signed-off-by: Rahul Singh <rahul.singh@arm.com>
>> Singed-off-by: Milan Djokic <milan_djokic@epam.com>
> 
> A misspelled tag ;-)
> 

I'll fix it, thanks for noticing.

>> Reviewed-by: Luca Fancellu <luca.fancellu@arm.com>
>>
>> diff --git a/tools/libs/light/libxl_arm.c b/tools/libs/light/libxl_arm.c
>> index 72b19d68af10..0dc3789d08ea 100644
>> --- a/tools/libs/light/libxl_arm.c
>> +++ b/tools/libs/light/libxl_arm.c
>> @@ -1342,6 +1342,41 @@ static int copy_partial_fdt(libxl__gc *gc, void *fdt, void *pfdt)
>>       return 0;
>>   }
>>   
>> +static int modify_partial_fdt(libxl__gc *gc, void *pfdt)
>> +{
>> +    int nodeoff, proplen, i, r;
>> +    const fdt32_t *prop;
>> +    fdt32_t *prop_c;
>> +
>> +    nodeoff = fdt_path_offset(pfdt, "/passthrough");
>> +    if (nodeoff < 0)
>> +        return nodeoff;
>> +
>> +    for (nodeoff = fdt_first_subnode(pfdt, nodeoff);
>> +         nodeoff >= 0;
>> +         nodeoff = fdt_next_subnode(pfdt, nodeoff)) {
>> +
>> +        prop = fdt_getprop(pfdt, nodeoff, "iommus", &proplen);
>> +        if (!prop)
>> +            continue;
>> +
>> +        prop_c = libxl__zalloc(gc, proplen);
>> +
>> +        for (i = 0; i < proplen / 8; ++i) {
> 
> What happen if `proplen` isn't divisible by 8? Especially as `proplen`
> is used as is in the `fdt_setprop` call below.
> 

My understanding is that, for the IOMMU device configuration,
each `iommus` entry consists of a phandle and a Stream ID, making
each entry 8 bytes. Therefore, the property length must be divisible
by 8 to contain only complete entries.
A property with a length that does not meet this requirement would
be invalid in this case. The best we can do is explicitly check for
this and return an error (e.g. "Invalid iommus property") rather
than silently processing a malformed property.

>> +            prop_c[i * 2] = cpu_to_fdt32(GUEST_PHANDLE_VSMMUV3);
>> +            prop_c[i * 2 + 1] = prop[i * 2 + 1];
>> +        }
>> +
>> +        r = fdt_setprop(pfdt, nodeoff, "iommus", prop_c, proplen);
>> +        if (r) {
>> +            LOG(ERROR, "Can't set the iommus property in partial FDT");
>> +            return r;
>> +        }
>> +    }
>> +
>> +    return 0;
>> +}
>> +
>>   #else
>>   
>>   static int check_partial_fdt(libxl__gc *gc, void *fdt, size_t size)
>> @@ -1360,6 +1395,13 @@ static int copy_partial_fdt(libxl__gc *gc, void *fdt, void *pfdt)
>>       return -FDT_ERR_INTERNAL;
>>   }
>>   
>> +static int modify_partial_fdt(libxl__gc *gc, void *pfdt)
>> +{
>> +    LOG(ERROR, "partial device tree not supported");
>> +
>> +    return ERROR_FAIL;
> 
> That's a libxl error code, not an FDT_* one. You could return
> -FDT_ERR_INTERNAL like copy_partial_fdt() instead.
> 

I'll update this to return FDT error code.

>> +}
>> +
>>   #endif /* ENABLE_PARTIAL_DEVICE_TREE */
>>   
>>   #define FDT_MAX_SIZE (1<<20)
>> @@ -1482,8 +1524,11 @@ static int libxl__prepare_dtb(libxl__gc *gc, libxl_domain_config *d_config,
>>           if (d_config->num_pcidevs)
>>               FDT( make_vpci_node(gc, fdt, ainfo, dom) );
>>   
>> -        if (info->arch_arm.viommu_type == LIBXL_VIOMMU_TYPE_SMMUV3)
>> +        if (info->arch_arm.viommu_type == LIBXL_VIOMMU_TYPE_SMMUV3) {
>>               FDT( make_vsmmuv3_node(gc, fdt, ainfo, dom) );
>> +            if (pfdt)
>> +                FDT( modify_partial_fdt(gc, pfdt) );
> 
> What happens if you call this function repeatedly? Wouldn't it be better
> to call it once before the "next_resize" loop?
> 
Good point. Since pfdt is modified in place, I'll move the call before 
the resize loop to avoid processing it multiple times.

BR,
Milan


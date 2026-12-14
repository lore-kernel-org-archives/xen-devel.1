Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B4F2606A330
	for <xen-devel@archiver.kernel.org>; Mon, 14 Dec 2026 15:47:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=citrix.com header.i=@citrix.com header.a=rsa-sha256 header.s=selector1 header.b=fA69uOsd
Received: from list by lists.xenproject.org with outflank-mailman.1530191.1712875 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xd8Gv-0003Xf-I7; Mon, 14 Dec 2026 15:47:29 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1530191.1712875; Mon, 14 Dec 2026 15:47:29 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xd8Gv-0003XY-F4; Mon, 14 Dec 2026 15:47:29 +0000
Received: by outflank-mailman (input) for mailman id 1530191;
 Mon, 14 Dec 2026 15:47:28 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <andrew.cooper@citrix.com>) id 1xd8Gt-0003XS-TH
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 15:47:28 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xd8Gt-00C6Kl-9o
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 16:47:27 +0100
Received: from [10.42.69.5] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <andrew.cooper@citrix.com>)
 id 6b200f8a-2eae-0a2a0a5409dd-0a2a4505c42c-24
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 16:47:27 +0100
Received: from [40.107.201.71]
 (helo=CH4PR04CU002.outbound.protection.outlook.com)
 by tlsNG-c201ff.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <andrew.cooper@citrix.com>)
 id 6b200f8d-4cb1-0a2a45050019-286bc947bf5b-4
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 16:47:27 +0100
Received: from CH8PR03MB8275.namprd03.prod.outlook.com (2603:10b6:610:2b9::7)
 by CHBPR03MB174813.namprd03.prod.outlook.com (2603:10b6:610:400::20)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Mon, 14 Dec
 2026 15:47:24 +0000
Received: from CH8PR03MB8275.namprd03.prod.outlook.com
 ([fe80::a70d:dc32:bba8:ce37]) by CH8PR03MB8275.namprd03.prod.outlook.com
 ([fe80::a70d:dc32:bba8:ce37%4]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 15:47:24 +0000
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
 b=PlyhXxx+NG39+4nKW8lQ+I2/grIm3U5r8ks4xVhWwZ6K6wa6wAS9/Dfvy1UwGHvcTsnW7HOgNx08xivIxubkQ8/dFgxJ1a10V9yezPIu4WYV1KFx24WHhsPHTg/O7f5Ph1GP5xUWUWKFDT8Q+zzwmbbC+QAjUeCKeo3ee8Yfkc2RBcbMO8+GUKrAjPPAFbflqnHZMSnMYfA5PGOA8LK4EidEkF6+JNR9EvJUfEAiA03DRgA7jQPcLOuyxNpYrVrf4QUQ6U1UBIHenAsPgS8KPNwUYhscTlNTzz7JtSzxhCXHtTcVJVGf//6vGfU2RMLjwfiYhEeiQqbdEU4MVeaqIA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=BjEKIZCpjPcd+trFVvO53qeFyJ0eRc0KcW68Zf9VmwE=;
 b=nFzqG5NS5Spth1AO6+/MDZ7nlKErwv5hCtJARhSZHhMswDiFkkIz5regSWo6hkyo1i/pmbqG4HbjtB9CkqdGacMZpNbZ/IfDmrs5701TQtEbVEaRQheub/rmsjS/YkS6y9fSFOTS1vIwxBJwEnOGRXEhWIQFmM6mS+td7cSvjwqkqkrkiRERLl3rJO60h3vq76ajTQbNZz8vw9rdQcdTHVVGRHC43lKA2IEq617J4y/OhffdVyaf1PwZCySk84b4jkoqLznnmaIy8+mUo0baFiPzTTsX+OBWoFOmkw/EeMVpK8cI4xbSYiFTH3Qhsy0dIdtpVptfmSnxwcRl/LYvMQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=citrix.com; dmarc=pass action=none header.from=citrix.com;
 dkim=pass header.d=citrix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=citrix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=BjEKIZCpjPcd+trFVvO53qeFyJ0eRc0KcW68Zf9VmwE=;
 b=fA69uOsdFztCZtPTFbotq+HeDviUgdDyoUNmlDmRw3KbHKG2/H7p51d9Tu/gdf7aO8GimuB0kd+lc/sHat5bysucf3JaJaI8Gr83kJ2JzrlMvID52zBaXw6uL+ZYIvz2GAVe6UTjTFsz+3XolFk1O9RbScOFNUvMP3fpwyrBqxk=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=citrix.com;
Message-ID: <62c70091-29b8-4293-8209-93b5931b094c@citrix.com>
Date: Mon, 14 Dec 2026 15:47:20 +0000
User-Agent: Mozilla Thunderbird
Cc: Andrew Cooper <andrew.cooper3@citrix.com>,
 Teddy Astie <teddy.astie@vates.tech>, =?UTF-8?Q?Roger_Pau_Monn=C3=A9?=
 <roger.pau@amd.com>
Subject: Re: [PATCH] x86emul: VPSH{L,R}D{,V}W don't permit broadcast
To: Jan Beulich <jbeulich@suse.com>,
 "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
References: <d4b7826c-bcb3-48e2-85dc-0dd8d5742f48@suse.com>
Content-Language: en-GB
From: Andrew Cooper <andrew.cooper3@citrix.com>
Autocrypt: addr=andrew.cooper3@citrix.com; keydata=
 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
 6+ahAA==
In-Reply-To: <d4b7826c-bcb3-48e2-85dc-0dd8d5742f48@suse.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: PA7P264CA0338.FRAP264.PROD.OUTLOOK.COM
 (2603:10a6:102:39a::29) To CH8PR03MB8275.namprd03.prod.outlook.com
 (2603:10b6:610:2b9::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH8PR03MB8275:EE_|CHBPR03MB174813:EE_
X-MS-Office365-Filtering-Correlation-Id: a8ec8d5b-b1a9-4979-28aa-08df59f98c15
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|22082099003|18002099003|10067099003|261026140227099003|261028144727099003|261022105027099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info:
	kex+9pU4IAD7apZTQS6eAgh5iBy+jVaLin6AKBuJpL5EWS2C++DnDQcK11UJDRJYYzuwmDiQIJGET1WfGtttQPPcAIC1a0iCiAp6t9ZnEwVmOh/sT7OEG5F4ESatktIYav9v4A7mrHVXuvOkRksKzBCzj3DoBFPuj3GrddRwW5w8hyuzGd/RBaa2XKNTJdYp1x/ew/Xosb7Kg/j54/cszXVLyNqPfZWBaoWGS3Mt4SchyxPZAxX5N6PPpuKPcq+o6T3h0LmkMhOyNK7rhkJaD4qLXHk3ENrhJwl2wkMpyX/FE7sGN1YQvKAXfnMiMAfMI/wzNBPNzR5To/+AUlVIHwbLGNEeHwIiTtAIDdZXVqP+LR40uqTUVd8/SCwMXx2265jexpm9SBdVquECFFZnp0z5etKwWnLLON6Nk4ArSkEpSStSvEPOR9VPGDiu0ZJvICVAIWci1Z88nEuyV55vIgR3tDr/dLGalFFPnXZ5aXcYaKUVOGUshVJHEbwiW9LW9zz/59ajivOyX7FhCWKnniAdOXBsKnAi5yK56iWEVTnZ/CNh/57I6Py3TFkym7epEOpb6dXlw+tlZPE0SjjWGoUMxX+93M+6Iwskba03kJqo2NpXmZfuQSEciwSlIb+2L/uGldxMLH5aA19Esxr4oVirhpHMQb1N7uJfe3zi/Wc=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH8PR03MB8275.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(22082099003)(18002099003)(10067099003)(261026140227099003)(261028144727099003)(261022105027099003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?MjcvS3E3SlNPL1czbXlOQitPWGJNa0E0a0xNRktraXpFcy9MeGNUR2QzbURs?=
 =?utf-8?B?REIzRnNJUEUzWDBFeXdnQXNqQ2hpRW9lVnoxUllvNHhHY3BhRks1aEw4K1FH?=
 =?utf-8?B?eENQVU16bWtUQnBWZXlldWphV1VLRHc1ZndObU5UcllKaUo4Zk1ZdTlMNHcz?=
 =?utf-8?B?WXh4YWFjeFhCQUNSSEtDa2NnU29ES245dXdSQjNWZWxXSERQaURBanlBSXRh?=
 =?utf-8?B?MjcyMm9HbWkvL2FxUHBobmpwbmhRVGxFZDBBaVVkRUFzaDJWS2d4SktpOGE0?=
 =?utf-8?B?eU1Mc2JWeGxKcVlpQmlqcStJZHJaN2hlRWVIaThrVlNZNWNXeHFIVEFZODJW?=
 =?utf-8?B?LzJYbWRwb05GSDQrUlBoMFdRTWVwN2VOakJyQm1MOEREWVBNVjNxMjNPZHVT?=
 =?utf-8?B?T3RaSGJzTm1NV3FRaU9nR2Q0emVGa25xZG9hYnFyWHc1RU50MC9aVVZ3YkNt?=
 =?utf-8?B?eGwyd2J6RGlIajg5UTRBQ05pMW9vWWpabkpsYStXWi82LzQwUHl0SUkyWndN?=
 =?utf-8?B?QTdoNVQ2ZC9VRG5WcTZVbWRJQXBuWm5OT29EWkswWWJ5aGhBRGNvUVJoeHUw?=
 =?utf-8?B?eXJEaXlqL1JXZG5aUDdvZng0MUlPSVI4Rk82eGdJbis1NXJrR2lQR2t5dWVl?=
 =?utf-8?B?OXNsM3dpOWkzc2VhbDJqSXRVSVZlbVg4aFI1MnNQZjhGMTdNYmtUc1QxZWkw?=
 =?utf-8?B?UFdCdk1teFdxNExTaHpFV0VPVUYyNTNqWG53MTY5ZjhCc0xrbXRlSjJCdk1n?=
 =?utf-8?B?dTdoU1cwT1FPZlQ0YkwrSVYyRDdnYWRvRG1WdWxnbGV5eENKdnZOY1IxNkVC?=
 =?utf-8?B?bDRoVnV0cTlja3BoVFZCRzhKbjk0bUFFQ2VFV0I1WTdzYU5YRHJYVEkvYXZj?=
 =?utf-8?B?VVdyUFk0aVhrK01FYkJaQ1BjTU5KVVpHaDBORk4vSWxmR0JkYjZWTUlndnhp?=
 =?utf-8?B?L2pLdzJiMUxhZ2JYWU1XdW5CSG1JYzdlcitNNmt1YlFKcXNBNm5uNnIvc1Ji?=
 =?utf-8?B?LytiOFVUR2dYK0d5ayt1Z2VDUFhrQ3BlMFVZcHFldHlqRWgxUEhpUkdvbnR1?=
 =?utf-8?B?Uko3TjBDUDlOTlhnZGhQR2NvVCt4SWRIa2RFTXQwMUhhem5SR05OOWNhdEli?=
 =?utf-8?B?NTl4Wm1ST1IxNmkwd0ZWajJTNEU0S1dpVWNKNnVtU0dwWlRlNnNOczJJR1Q2?=
 =?utf-8?B?R1JlRHp2cktteWRrZVNNVXZ0aHJISm5wZTdHQkpybFFQOHZRcFYzQkZBMHdN?=
 =?utf-8?B?YThKSXBoNGpiWG94VmpHTHdZY1laVEJITDluemdjNDZJK3JhRUNTZDBEU3Zh?=
 =?utf-8?B?ak1iNnNiRHZFZXZDYmUvMUExSkZpOCsyWWNjdGI0L3k5elc3SGhCQWRBQ0Rh?=
 =?utf-8?B?cFlEdDR3Ukp2VmxRNURMY2ZoNjBWeVFJNTNzb0pKd043WjBCZFIwbHBMdmc2?=
 =?utf-8?B?enNaZkxmTVc1M2ZEYTc1VGswTUlhTmw3QVQvOVNBR0ZLbXhQY1N4c2NBNHVk?=
 =?utf-8?B?VFd4Mmtxc1BTUnZWUUJJN2czeXdkcHNYQ0hvdEdmRFZGRGpNOTBLWDk4SXNN?=
 =?utf-8?B?Rk1nTnZRaDJOTGg4ajVxdXh5U2hPUzlzZ3J6NEFIWitLOFl3UEhrMUp6NGlW?=
 =?utf-8?B?MnNoMFBJTzIvaGdqN1hZYng4SDR6L2Vaa0U0Wk92bG1NUndqWjVsNi8xdXlV?=
 =?utf-8?B?WkYzcmErZ3o4U3pPWHFmQXNTWmVWZjlLMEJTRy9hTEhzdk5zZjFxaXp1MmdL?=
 =?utf-8?B?Y3ZIM0tRelRmYURLY3JRbzdtTlluK2hwMFcvSENVOWNmYUxpcjJzNFRLSFBm?=
 =?utf-8?B?WE5abnBaMHVvdDhCT1RMdDNrOHY2SkNnbTV0OXh2RUs2b0RwOXJDaGJjcTlV?=
 =?utf-8?B?UGU2ZEhzcjJZM1J1MlBpZ3k4VjZHLys3dk1zdTU0b0w1NmlMd1hDT3MyUTJy?=
 =?utf-8?B?TVhlcU5BNXlCMnNKT2xKNXJKTExxTXJxL3k1ZGI0alUzNUFBWC9lbThxci9t?=
 =?utf-8?B?QmtHVGZrZTdIUFJBOWkza2JOTzBtVlE1dkZ3aHZwM2xETlppbDZWQVVjdGcz?=
 =?utf-8?B?SjZqSGY2cE1RaElDY213QTRGOVMzU3FCS3k2TENtdVFpK3VpSkkrNWdUZW54?=
 =?utf-8?B?eFJVZGlPYTJoZzFmaEdsbmQ5WXFlSFVKM1g5OWsyc3VzNXRzanMwTEl0ZlFC?=
 =?utf-8?B?c09pWFZLQThuVG1oeWZDYlBCTDZjYVR5NWt3dE1MOHFQUEpIU2FodkNZc2lq?=
 =?utf-8?B?UHk3aXgvNUltVjhnbzJTRHlvWXNjbElRS25mR3VDM0ZtdjBFckVVSWJuV080?=
 =?utf-8?B?WmZXVkNYQWE5Z1BScitkeEhSMkR5Y25zN1VsYVRVb1pjeUhxb0xIdHVSMW9o?=
 =?utf-8?Q?VgBdLlrOVQCED65s=3D?=
X-OriginatorOrg: citrix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a8ec8d5b-b1a9-4979-28aa-08df59f98c15
X-MS-Exchange-CrossTenant-AuthSource: CH8PR03MB8275.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 15:47:24.2614
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 335836de-42ef-43a2-b145-348c2ee9ca5b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: K8xevgfRPV70ATv3njvuPM6b2WfRgbrjkvGP6M/ZoBvbZcU0v4O0X2Tn0aoPsgrAVHNrg5+ZJKYwY55fGl3b1Bah0jpTXtwn96Hh7geh2eQ=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CHBPR03MB174813
X-purgate-ID: tlsNG-c201ff/1797263247-72EB12A1-BDFB7A6C/0/0
X-purgate-type: clean
X-purgate-size: 349
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 14/12/2026 12:05 pm, Jan Beulich wrote:
> Unlike VPSH{L,R}D{,V}{D,Q}, with which they otherwise share a path.
>
> Fixes: b31b92314cb5 ("x86emul: support remaining AVX512_VBMI2 insns")
> Reported-by: Roger Pau Monné <roger.pau@amd.com>
> Signed-off-by: Jan Beulich <jbeulich@suse.com>

Acked-by: Andrew Cooper <andrew.cooper3@citrix.com>


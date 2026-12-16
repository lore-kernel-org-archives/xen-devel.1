Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AABF5606A31F
	for <xen-devel@archiver.kernel.org>; Wed, 16 Dec 2026 09:54:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=citrix.com header.i=@citrix.com header.a=rsa-sha256 header.s=selector1 header.b=ePNI2OJF
Received: from list by lists.xenproject.org with outflank-mailman.1534023.1715588 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdlie-0001NP-T3; Wed, 16 Dec 2026 09:54:44 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1534023.1715588; Wed, 16 Dec 2026 09:54:44 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdlie-0001NI-QK; Wed, 16 Dec 2026 09:54:44 +0000
Received: by outflank-mailman (input) for mailman id 1534023;
 Wed, 16 Dec 2026 09:54:43 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <stephen.cheng@citrix.com>) id 1xdlid-0001Mr-Dj
 for xen-devel@lists.xenproject.org; Wed, 16 Dec 2026 09:54:43 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xdlic-003q3G-Qf
 for xen-devel@lists.xenproject.org; Wed, 16 Dec 2026 10:54:42 +0100
Received: from [10.42.69.3] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <stephen.cheng@citrix.com>)
 id 6b225fdd-8faa-0a2a0a5109dd-0a2a4503d4ce-28
 for <xen-devel@lists.xenproject.org>; Wed, 16 Dec 2026 10:54:42 +0100
Received: from [40.107.201.30]
 (helo=CH4PR04CU002.outbound.protection.outlook.com)
 by tlsNG-33051d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <stephen.cheng@citrix.com>)
 id 6b225fe1-fae8-0a2a45030019-286bc91e8921-3
 for <xen-devel@lists.xenproject.org>; Wed, 16 Dec 2026 10:54:42 +0100
Received: from CO1PR03MB7889.namprd03.prod.outlook.com (2603:10b6:303:275::14)
 by SA0PR03MB5483.namprd03.prod.outlook.com (2603:10b6:806:c0::14)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Wed, 16 Dec
 2026 09:54:40 +0000
Received: from CO1PR03MB7889.namprd03.prod.outlook.com
 ([fe80::2d02:5605:87a2:6767]) by CO1PR03MB7889.namprd03.prod.outlook.com
 ([fe80::2d02:5605:87a2:6767%4]) with mapi id 15.21.0709.014; Wed, 16 Dec 2026
 09:54:39 +0000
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
 b=EuZBjcGeBpMVsE5OpvqC6ijHd+TrlzsKmffU0WxWJvmYwh5ea+qwNaUG6ASNis1zbyRUv/Jtzv43nM/bnDz36dGEfTsBHTcpYk8DbJjo4y8JF1iQT4bChN+JFzgsat+OSO9ZlxD213VahcM4WSs8QoAllr+ER1IXKxiQLkKiK5KfLVryd1zCJUIWmozeKYPJGv3tlhMD4fjUFqdWbz/pqiB37FSOmHLprSu0s5bMw/oJbF7fVa8N8Ypn0N9w46e2vPxSD1WcH8bwENX/kHwRde49cj2tvchdDfvfrnAgHDkZKmNViwLYO8jPETSwD+KJvtJIiG7NIft1ZWbX1kJz6g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=x+jbIoq4gOrs+xFcd8DuCBBZIQgfR8YxjxKTnxd32W8=;
 b=aNwuse8bx+/tkd68/zt5UfhMOVRP7HzUYXb3S/V691N6BT7mCAkmzRrdpSO3rTioyNTZJRmt4MQ72WEhaJ/0njjmvggJYK7gAT7jvGIZIOFa/qNb0lrgM1InD+cetiinfTlvZvOmUpK3c5EX0mGz9Ftbs+r5g2oVbEwaM25nJIru9qtSFdobK/Ul9UtWJzXE8DolcFIfSaWuAPX7vv7eVTMKbVb9tdDPlGKssbwNaUioq1ryCokIHshiJ/yvI9vJf0U76WOzjzfHIL4A3hHZUfTUnlTb/XX2vPWA0AiN5A2hDpyTvnCd+kbSvj+4QqzdQN3nO4M76nOwSQImPEKJJQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=citrix.com; dmarc=pass action=none header.from=citrix.com;
 dkim=pass header.d=citrix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=citrix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=x+jbIoq4gOrs+xFcd8DuCBBZIQgfR8YxjxKTnxd32W8=;
 b=ePNI2OJFjFOkPKMv+qY2nl1jcYGQUvs6RID23yzbe7ymlaZHRLAFdY8k2AjV23vlX+LUZ5wnmC3sWkqPUjQF7CxDWPm9iKjmzWJbDRzJRtoCxOB5y78HIUIHEEz4DI9x+gbCY/S6svsxvFyTUWe8Ir6n2qwFucuQ/IkURF3cpv8=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=citrix.com;
From: Stephen Cheng <stephen.cheng@citrix.com>
To: xen-devel@lists.xenproject.org
Cc: Stephen Cheng <stephen.cheng@citrix.com>,
	Ross Lagerwall <ross.lagerwall@citrix.com>,
	Jan Beulich <jbeulich@suse.com>,
	Andrew Cooper <andrew.cooper3@citrix.com>,
	=?UTF-8?q?Roger=20Pau=20Monn=C3=A9?= <roger@xenproject.org>,
	Jason Andryuk <jason.andryuk@amd.com>,
	Teddy Astie <teddy.astie@vates.tech>
Subject: Re: [PATCH v2 5/6] x86/svm: Fix TPR subclass behaviour
Date: Wed, 16 Dec 2026 17:54:29 +0800
Message-ID: <20261216095432.186097-1-stephen.cheng@citrix.com>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <20261210091428.1754368-6-ross.lagerwall@citrix.com>
References: <20261210091428.1754368-1-ross.lagerwall@citrix.com> <20261210091428.1754368-6-ross.lagerwall@citrix.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: KU0P306CA0101.MYSP306.PROD.OUTLOOK.COM
 (2603:1096:d10:22::6) To CO1PR03MB7889.namprd03.prod.outlook.com
 (2603:10b6:303:275::14)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR03MB7889:EE_|SA0PR03MB5483:EE_
X-MS-Office365-Filtering-Correlation-Id: fc27d56b-ae6f-49cd-eb3c-08df5b5a99d6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|23010399003|376014|366016|22082099003|18002099003|10067099003|261028144727099003|261022105027099003|261026140227099003|261021123027099003|261021121427099003|261102123227099003|261022075727099003|4143699003|11063799006|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info:
	/rFKrqcum/zsi3KlWTcdeXoPXq/7r1nOpgwEtqh5cmhsxMJOAdfy8SEls0wDNIucykrMvroVKxJEFRbBPYF0jkvR+1XG9fIdAaZTiP9Oy7mfJgM1FPUXSSTL5Kw0wgcHswctTVp7SQ/om3bNJk5aLlPm76EjCumJC78/4nr8+SmG3v/Es3rW7Sr0a1ivISL9MR6QIXXhymBOeQC1emImn1eLGeM9NCV8w3CiMkmhnkNxD5khCRN7zV0InAQxlWkVYgJEP5BbJcYntw3sw5t4RUDRD7IM2hL2WWoIgDBsY7fmfipN4TiwN8qRBi+KUsOar/Wl1HeRK4muyeDCdHlfo09Ktt9oMFeTkE/Uq2Wcc1OM3+9viejUiT3pTHdWely+w4tPIIgFnQ0yJsTlxQjsaAdpJrw45vW7uxILwosEnGF2FuaakTFxP1SgLL99UPofd1Fd8xDCwmPe5kejDGRbV4PKpUwiGlWYbfl2BgU8eBHosKl+WPqReJlwTr7jNJ86dkJEh9kFJItpwOl8dG7lhAL3b4Id7LrsdsE024QAk2tEI7esAN0V2TxydKoCNkOPFKRDXnx6/SMptXUJc1M3RvKCbnWjYCS9uN8mgHkQeQ/lrOhsIeVtDXP8BBbpDdDgRlwOH98tBqvRQaXUQSdVEdAziTFhmfRa0WFJEgMODhw=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CO1PR03MB7889.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(376014)(366016)(22082099003)(18002099003)(10067099003)(261028144727099003)(261022105027099003)(261026140227099003)(261021123027099003)(261021121427099003)(261102123227099003)(261022075727099003)(4143699003)(11063799006)(56012099006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?bTgveTZTb1VITnpuSHRYaGF5cHJRbUV5d3pzb1k1UExNa2VKWnlxNlpwQmdm?=
 =?utf-8?B?bng1VnNUSGE0MkJObHNxMEtXNzZGNVVobTcxMlpFYzlHWlBtdDM3blI0U0JD?=
 =?utf-8?B?Q0w1UkZMbkRjWVpKSG00Q00zUmZ4OGljVE9tOXhlSktSOHpTRENlK29maXJT?=
 =?utf-8?B?dkRKTDYrZ2phTDI1NWJmTjFQWksvZHQzTjRCMHUxbjh2cHIyQjFGSUN0Z3BB?=
 =?utf-8?B?ckZXWjVKVCtLUUVKVC8wZ2JXV00wQWVvZU5wUGlyM0VraDZweEdySXV4NWY1?=
 =?utf-8?B?NmF6aFlNVWFOZnF2eGFkbVJKTy9WZkFNN1NReFZTU0VkM24vNURZVXRwWkI4?=
 =?utf-8?B?UGhVK25laHY2dDUyN1ZVN3pHRDNRUmxqRnpaQ3VoYmVTSkRMZjl5TElFcmtt?=
 =?utf-8?B?OTQ3Y2dOS3JHNjRIY0FGcHpWVlRVUUxkS1lMK0hVOWtYVVdnaENBdnRMWEpT?=
 =?utf-8?B?SGhkR1g0UEZaR1RkRm54ZUc5aGZyWFdaR0ZJbW1NbXFZR2hHdVdwNFpLL0JK?=
 =?utf-8?B?T2xJVDc1Rm1OV0k1YjNGMVY0ZlBWdlpqRGM1bTNBZ3dlaG9MZG8xSHh5K2V1?=
 =?utf-8?B?U0dpUUR1U1BiVFVQVUJyUTVRTU5XL1cySVB6NktGK1lveU9kS0NCdWw3eVNZ?=
 =?utf-8?B?dVg1a20yQWI1SGgxMlMyMGFrYWVWTHkyLzIydFhzQ1J6Wk1NSTgvdjZ3eGlW?=
 =?utf-8?B?em1KVnlHMVRuS2diY2l3VU1JbkdGRHF3amtBTnV3T3ZxZUkzOUdXMHYxdGRs?=
 =?utf-8?B?bEZNeTAxV2ZGYzVUSkF5RjNDL1ZWSnhuL2w1bE8wbCt5VkJud0U3d2N5ZlRr?=
 =?utf-8?B?OFZaNDY1Y2d6Q1pSbEFUNzE5cW8vbWpLTzRUTjloVEZ2SHZpOGk3OFFSSi90?=
 =?utf-8?B?T3c3K3VieW5GV1dROStFRjNvQnYyTjB1VG9lbFFOc29TaFowZXNSSlBCY2Fw?=
 =?utf-8?B?THowM09ieVRJMGl6dE54akFEYjZjSGFNRUpwaU1LaGlTc1dTZi9FRjNIR0pm?=
 =?utf-8?B?OGZuRzd3VGxnWWlLR3lHOFhvVnBsZERCcVRaMEhHdW9FSUVXSkp0TVZnSEI4?=
 =?utf-8?B?TmlFSDdqV3Y1UlMvakN0YXQwZ2VjdUxOMFNtcGEyTjBzVVl6a1lGeXkzTWQx?=
 =?utf-8?B?RVBsNmVLTWRNSm1mUGY2RklnK3ZXVkZOZjJVNDhqUDdYV3hZaVVIdk11RVBL?=
 =?utf-8?B?ejgzUGdIZkV0ck9iK0N0WjZ5K3NMM3I1TzFpa1JrNnB5dGhONncwUmJLZzJB?=
 =?utf-8?B?eGNIVDcyT2lXUkJwRTRNU04rMnMrQ3p2MXoyeHBCb0ZKSVArdHZkVmwvTGlZ?=
 =?utf-8?B?TTl0a2tpZ3ovYzhMMHZkSGZVNXhXUUY2NDNsREhRV2pXODV1UTBaU2xGODc0?=
 =?utf-8?B?TDVvUUtzY3Q5Y2dLZy9CZVBYRWdMRDZyRXE3YkVmWGlLVkIrWTBNazVubTBy?=
 =?utf-8?B?UzNnNHpKam1oRHo0eDNQZTdpQmJrbFdTaW80UnhadXgrMnVuZG9xeU55Slg4?=
 =?utf-8?B?UDRZeVNpaUMxWDRpdzlYR1NUTmNXWG9tNVBkTUFXOFJaVTlON2FwcFZrUzRR?=
 =?utf-8?B?ZWZQRGFWSkdmMGtXNWp3U0VzVXNWNGlOT3AyZTh2SDJkTitYK1dLMGxqM2V3?=
 =?utf-8?B?eHNDWWdUeFo0SVFEdzJWT1dxbzdTNjNwZDRoTU5VcEU3SHVGVmhIN3haSnEw?=
 =?utf-8?B?YU4xSitoVDEyNXFFMWpxZGdIcGRGRGU2ZFVPUGh6VS94S2hTY3E0R1NPeDMr?=
 =?utf-8?B?MjRqK3ZBWERLb0Y2enRZVUZVUlBvUGVuZjRoSWVtekpFVnM3cTQ4NGw0bjVP?=
 =?utf-8?B?QkZlMFpBcGFhQldoZGpZcHZhSFk1NGErTWRwN0htYnhrWWJXQXVVaEJuV3FS?=
 =?utf-8?B?V1IrVjZQUVdrcFpFcWYreFh3eTRSUEh4THE1K1IwOXdoMHhTb0NkOWdwRDV6?=
 =?utf-8?B?SWhGTnhZK2E2VG9KMmNIM1Y4SDhQei9MTUhYZDQ3eTBzU2lxazJtYms0SGxl?=
 =?utf-8?B?YlhqaElxVURlZmlkU2tCbzdGbDBXZjVJb0FOcFdUUGxQRWxuV3Exc2FjeENp?=
 =?utf-8?B?UlVrL1BWMzd6WVRSTjd5N1J0N041aytIeEhib2Vab3B2Snl3OTVaNmNZTmNh?=
 =?utf-8?B?KzBJM0tzWGlzTkNOUFIrbjFBdlUxSFhEbmJWYk1sejFmMjAvZTNKRk9RajJ5?=
 =?utf-8?B?UEgxQ0R2MFBqc0l6RFluTFBVSk9xZitGcFNrOVRDUEgzcHhSeXlNY3lTWG9t?=
 =?utf-8?B?S1hWQ09iWVlPY0Y3WVNBMXNVbEV0N1A4YWZzZkxwZ1NKQTBHRXdBTmZHTHE0?=
 =?utf-8?B?OUpLL29KMDRPTEp3OEx3NWZLTHBzUjB1ZURUbUREOXdCbDZtbHhYQT09?=
X-OriginatorOrg: citrix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: fc27d56b-ae6f-49cd-eb3c-08df5b5a99d6
X-MS-Exchange-CrossTenant-AuthSource: CO1PR03MB7889.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 09:54:39.8993
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 335836de-42ef-43a2-b145-348c2ee9ca5b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Q9fETe7XMQcIDFhfKubfbVRNU2b/t+LQZ9d30AFrXUNpFojx+zjOk3wYbFs3SwfggW+/FAFvRNXWY7oLUggjTtuuLeOaX7hFaNWGdRZnYP0=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA0PR03MB5483
X-purgate-ID: tlsNG-33051d/1797414882-6CEDA4E9-C6FADB37/0/0
X-purgate-type: clean
X-purgate-size: 875
X-Spam-Status: No, score=-10.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 10/12/2026 09:14, Ross Lagerwall wrote:
> As observed on real AMD hardware, the subclass is cleared when writing
> CR8 iff CR8 changes. Previously, Xen's behaviour was inconsistent. It
> would clear the subclass only if the instruction was emulated. This
> fixes it so that it behaves like real hardware for emulated and
> accelerated CR8 writes.

The APM seems to say the subclass is always cleared. AMD64 APM Vol 2
rev 3.46, section 16.6.4 "Selecting and Handling Interrupts", Figure
16-26 "Task Priority Register (APIC Offset 80h)":

  "This field is written with zero when TPR is written using the
  architectural CR8 register."

So I checked it on bare metal (AMD EPYC 8024P, family 19h model a0h,
x2APIC mode), and I see the same as you: with TPR = 0x25, a MOV to CR8
of 2 leaves TPR at 0x25, while a MOV to CR8 of 3 gives 0x30.

Thanks,
Stephen


Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 013C6606A31D
	for <xen-devel@archiver.kernel.org>; Mon, 14 Dec 2026 06:01:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=valinux.co.jp header.i=@valinux.co.jp header.a=rsa-sha256 header.s=selector1 header.b=MNIAfFh8
Received: from list by lists.xenproject.org with outflank-mailman.1529438.1712268 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xcz75-0000Md-J1; Mon, 14 Dec 2026 06:00:43 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1529438.1712268; Mon, 14 Dec 2026 06:00:43 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xcz75-0000MV-Fr; Mon, 14 Dec 2026 06:00:43 +0000
Received: by outflank-mailman (input) for mailman id 1529438;
 Mon, 14 Dec 2026 06:00:42 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <nishimura@valinux.co.jp>) id 1xcz73-0000MP-Oa
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 06:00:42 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xcz73-00BzHo-4G
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 07:00:41 +0100
Received: from [10.42.69.5] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <nishimura@valinux.co.jp>)
 id 6b1f8601-bab6-0a2a0a5309dd-0a2a4505c464-12
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 07:00:40 +0100
Received: from [52.101.125.104]
 (helo=TYVP286CU001.outbound.protection.outlook.com)
 by tlsNG-c201ff.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <nishimura@valinux.co.jp>)
 id 6b1f8605-4cb1-0a2a45050019-34657d68c233-3
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 07:00:39 +0100
Received: from TYCP286MB2019.JPNP286.PROD.OUTLOOK.COM (2603:1096:400:15b::9)
 by OS3P286MB2554.JPNP286.PROD.OUTLOOK.COM (2603:1096:604:1eb::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.11; Mon, 14 Dec
 2026 06:00:34 +0000
Received: from TYCP286MB2019.JPNP286.PROD.OUTLOOK.COM
 ([fe80::1150:c5cb:d781:8147]) by TYCP286MB2019.JPNP286.PROD.OUTLOOK.COM
 ([fe80::1150:c5cb:d781:8147%5]) with mapi id 15.21.0709.009; Mon, 14 Dec 2026
 06:00:33 +0000
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=selector1 header.d=valinux.co.jp header.i="@valinux.co.jp" header.h="From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck"
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=kqqv4bv7+rJc2ViBDfj9QFIpDRC0CUM2MUbs0g429ryQhSx2HnR+QqCYn8NyG4GBMApBAbI1DQ3vf2F4IBcSUAUExW5H6kVvhUhW+P+cDflV5GjULFBKkq29Or6zDU+VQFxGMA83e5IOREhNVovDBji9AUGBNPXZDdf0NAKIBTHEfYE2ciDzoDjebKHxfmV31Yf6JpsI94jLeEBTOGQ9LFgS6vtK6Rq25a5qZs9saZRkkEuxlbTFKUWO/1RwJCS6ppiqApgpaQKdnBYC0EyaAIlo7y7/opmF2Gm7dunxlbHopONc1AaOEs/Rx+wzmy0GyWko+2+vxwibygRd187hqQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=W4HfMigg2EAPS1M/M5Z5KWd2BaWDQqBHfpZAk9k1rkU=;
 b=QaTFR0BLUHMHjuxqQ6ZtYnO0wmTnFw2Wj6gcKXIhnAntKS6lV5R/RURUbYbj8zogt8e8B4DgbY0hRRk/rzxKMJNRHiXA05pqPs8c6JRhzY3IV58AgcSeuMKY6bJwPobQQITXD7wXjr+WeWKLfF48pJxUyZjvBr7CnTtsHSgo6xnlyQlrMUeHlM3LYSimdmPE5pg82/L57op5hhaFARYa2EEeKOP4C69vLXcEHa4srhwGGZ5CHL55T2YHdSYZc/zwEeYrJQ9/tiBW5mU5jCr2POFJydd0KLJ0qK2UHLfg2ojFMyyOUt7bXIlAPt3AtiSbmbCMpoaIYblgNDlsXrSfNw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=valinux.co.jp; dmarc=pass action=none
 header.from=valinux.co.jp; dkim=pass header.d=valinux.co.jp; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=valinux.co.jp;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=W4HfMigg2EAPS1M/M5Z5KWd2BaWDQqBHfpZAk9k1rkU=;
 b=MNIAfFh8pxMQVgPSijwHXnKrxgaEIw6S+9Ah6eSelZ8ICXzuspS/eGaOFbRMNPxqmM284njWruLRMo0YB4QC+gBpj6IlvYndDNmerWBZ3902YqHImvilh78iD+3JPrq90CzKpEO5bTu0WMicPqc7eXrG3DVqj337Q/AZbp/kBZs=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=valinux.co.jp;
Date: Mon, 14 Dec 2026 15:00:30 +0900
From: Daisuke Nishimura <nishimura@valinux.co.jp>
To: Stefano Stabellini <sstabellini@kernel.org>
Cc: xen-devel@lists.xenproject.org, Julien Grall <julien@xen.org>, Bertrand
 Marquis <bertrand.marquis@arm.com>, Michal Orzel <michal.orzel@amd.com>,
 Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>, Leonid Komarianskyi
 <leonid_komarianskyi@epam.com>, Daisuke Nishimura <nishimura@valinux.co.jp>
Subject: Re: [PATCH 2/2] xen/domain: Save PMU counters to mdcr_el2
Message-ID: <20261214150030.000023eb@valinux.co.jp>
In-Reply-To: <3e6de0ee-bf65-a4a7-17aa-b5eab683ff39@kernel.org>
References: <20261110140828.00001529@valinux.co.jp>
	<20261110143142.000049a1@valinux.co.jp>
	<3e6de0ee-bf65-a4a7-17aa-b5eab683ff39@kernel.org>
Organization: VA Linux Systems Japan K.K.
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.51; x86_64-w64-mingw32)
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: TY4P301CA0034.JPNP301.PROD.OUTLOOK.COM
 (2603:1096:405:2be::11) To TYCP286MB2019.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:400:15b::9)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: TYCP286MB2019:EE_|OS3P286MB2554:EE_
X-MS-Office365-Filtering-Correlation-Id: 86bb81c5-1b5d-486f-3a61-08df59a790ff
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|376014|23010399003|366016|18002099003|22082099003|10067099003|261022075727099003|261022115727099003|261026140227099003|261026121527099003|261022105027099003|261021121427099003|261028144727099003|261102123227099003|261009223027099003|6133799003|56012099006|4143699003;
X-Microsoft-Antispam-Message-Info:
	RNekaqAhIiLSpZ5KSFw18HnXFI2Ky1agh808NIPqQyUwCKDSK1GKaF0WEKbKWEWJmCkmUi2xvTsAIQ+suX1UlLHk82sPj0KXdGthuvLT3+7IqjFtWMvaVPDiNd1Bb4V+uN2V2+SVf86EvP689rDHr0UwTVzabUtFkSLbAVt+nlTuivpNSTyWzGhEiPKBCgOXQKWvWY26UxcxLGmTyl9TCiMMWrqetSAkNW6sGI9dS0MGezGadQ3MsurpVbTVn4Vr5Et9lJ5ERqBEsKqUVe/BZnH7gdBSNTDJS7PuAtRxXxq3zvQkR+13+FpmUyoDSMfFmvCqEkjMBD1Kswib2xHNn9aUduS2G2PmqMP7NOc86S/XdrBhIOlNr9AzscywcGarCgHBCwgTuxedVeEeK9VP7K4D+Y6Eo78lPoaKtSgy+VOO66R5kiJGZEGEKYLLwmiYYSPkDC6N0Rz4eGJ8X9igzEZUwmJBzHj8mSTv2+FP9oFEFj/qTYSo3bPI6AfdLQTVTx1Mq16sgnOJUToGCfqYSrM/CAsszjl8KArnaY7tOvuE/knEPM/5FJEf4fmTpOBO8BgUHkBsT7GmoTiVKIxAmgg7LPXMqKI2hRqtbFKCSI9oRdWvrUAtnvT/gsCHON1naSz8hxmYIf7ngYPTFkK9YpMyi7VWgbQItuzfR7SRILY=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:TYCP286MB2019.JPNP286.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(23010399003)(366016)(18002099003)(22082099003)(10067099003)(261022075727099003)(261022115727099003)(261026140227099003)(261026121527099003)(261022105027099003)(261021121427099003)(261028144727099003)(261102123227099003)(261009223027099003)(6133799003)(56012099006)(4143699003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?dmQ4K29MSjU4aExvNUJjRnhNWXlEZ2RHN096bEl5NGFUMzhMVVk2ems0Tng0?=
 =?utf-8?B?YUtVUmJmYThIWktYczdjZkdwbWw4aHI0eWFHL2pWR08vaWNPNXQxNzV2Z0Nx?=
 =?utf-8?B?UHRuSnA2Z0lHMGdwZ1B6TTJ3V1Q4ZHB5SW1WTXR1SkhlZ1d1dnE0V2xDTlRV?=
 =?utf-8?B?MDNBS01MeVVjWElPYTZzc01HdTYvRDgrNWYrQ3pacGlKUEdmSStjUDEzQkxS?=
 =?utf-8?B?NndwVEpGNVJudWpLNWRQWDNBR2hIa01tMXBubUZZRjdBNGRQUWM1OVhEa0pi?=
 =?utf-8?B?eUw2ODlXOElYVjVMSmY1TkVoMHNPc1hvcU84V3VzNkZpZDRFT3F2SjhWNHE5?=
 =?utf-8?B?d3NxVkJ5M2NYeHFsNzRvc2ZxMlI2T0ErZkwrdWVwV1lhaEg4NHFHQ2tDd3hE?=
 =?utf-8?B?eGpTMzd1OUJWTWg0Vnprd1M3UThEQS9WdFNuMEpuaXVzLzZjelp1NGllKzJa?=
 =?utf-8?B?enNPUGN2UktYeGlxQlRsSTJnaW9GR0lzcHJXK0czWG1SQml2ZzBqaWNMcXVv?=
 =?utf-8?B?aEZBenZzMk55aHpQeFFxVFpLdW1FNkFwc3pOM3lpekxDMGlrZndTSFczVTRX?=
 =?utf-8?B?d0tuOFVUN1JEZDVNQXJIUEFtRCtNK3dEeHBjcGNOdllIWVMvRnVxNG9uRi9E?=
 =?utf-8?B?T1RBZ0xvTFlxK1JsQlBoRkI2UDkxRkJmaytvNVhHZ0lrSE9VaVVPNmtZc0RS?=
 =?utf-8?B?Qk0zaVhYazFybG1tRU1XTEdHNlFzcEZEUWgzVFREZ1JTWlY3Z0kvaGoycUow?=
 =?utf-8?B?eml3dW9lLys0dnFHSFdkMW1TWVNscFB0aDU5ZWV0b3kvWmIvdGxOVUwwY2pC?=
 =?utf-8?B?SUFUaGRQdktpdmt5NlRYcWRqYy9xZ1VVZWNJTERVMjh2NVMrZXhyM0kyaTIv?=
 =?utf-8?B?dVk3TWg0RXhpYjlOaW9PWXJzQkRpdG1GTEtxNld6TldTOFVFUVlxTWx5bVU3?=
 =?utf-8?B?bE1vR20xZ0NRWXlJeGwxa1V4ZjFNelVnc010RC9LZ2FrUnhPR2h4YjhRWUJ0?=
 =?utf-8?B?VUluUGdhOUFLRVRHQS8ySW1lQ1NiaEM5bUV2NEllWjlWSTlOeGhXam1OOEpH?=
 =?utf-8?B?elkrVi9qYTZMcE5VSWFtTHQwV3RIQTNRNFdUT2liQ3NZd1NZSEVzV1k1Zm11?=
 =?utf-8?B?NDZtUldVNjhiOHpEUVJFQlgzSWpQZnJqT1BLYW1hbkNBRjYyNHh4ZHNvTFFv?=
 =?utf-8?B?NmdCNVlpUFpQNnhqVUFycWpRdmNaTkUwbzlVL09kZ3lweHhpZFNybnV3YmVo?=
 =?utf-8?B?eEl0Y0c4NU5PcmpJK3g4MFdrZmxmRytOVVRPNW45RU5ZaTdDWUxsOXNURDlQ?=
 =?utf-8?B?Qy9SWVgyNUxuSGlJQnJteS91d3RhWUozQVRtdnhSQ0dzbHZ5cU9ZcmhQbkJI?=
 =?utf-8?B?QW51dU1tTHlxTEgxU3oyVE5ZQmpBdUNUTm1FUDhCQmRlU1gxR1hDVWdWUkNs?=
 =?utf-8?B?eWNQVmIreE1YUzJ5RmRocENtMFMvWlpsbTZJQURCMUticUc1aEQ1K3VtR2Mz?=
 =?utf-8?B?ZkREYVVTUjNmcWs4dEsvU0xjWUlaKytVWTJSZUtZRW5pOFQ5M0xWMWx6dlM2?=
 =?utf-8?B?WFdUOWM5eDJkQloxL0FwQTJmM1hoVUllTC9GK0QxMW5hdXU5TUtTUkFGbXk3?=
 =?utf-8?B?ZVNnNCtLTzNoaTI1UXpJVlMwajl3YW5vaXAycHVEelpLZGZpV1hSRVgxeXhJ?=
 =?utf-8?B?STdrSWg3U21FTEg4WmkyVkpGWHhZUktvRXFCaDkyaUFUWmxmbyt3c2lvRVdF?=
 =?utf-8?B?RGpqQkFxdnF4YVdHL2pFdzhIWGkxWUVpNlBWalBZQjhlajlndjFML3F4eXZa?=
 =?utf-8?B?aVIwa0Qydzl1NVNSNS9jRkl6Mmtha240VHFyZmd0d2NKWFV0T1FvRktRU3k3?=
 =?utf-8?B?dTNXSGF1aVJvK0tDNFJ0ZElXOVVQOGZ3amIyME1xWjg1bHd6eUZsWWVtVHBP?=
 =?utf-8?B?d1pBN1FMMWszK242Y0ZidWZrZmwxRUxtVlU1ZmxyMXlrc2owQ2YxZlBRNzZL?=
 =?utf-8?B?SGM4UTVDVDNlUGJXRzNjRVZ2WG1KaVYzSkFBQTEvckFMY0gxd1RUeEFBYkZi?=
 =?utf-8?B?a2NFS2VNaTMybUN5SCsxQlNFK2JLbGFGalNzVENjdFk1OTFLckxNSzB0MVV6?=
 =?utf-8?B?L1ZyT05FZytnaVdIYTh5azBWN1Z6aXo4OGtOcUQzT1NNUkFHQ251NWl6YTNh?=
 =?utf-8?B?MW9FZGZDbnU4UFQramZMczBCZzZQWkhFNDJ3a0xkUjNjWGZhYVVmWXhhUHZi?=
 =?utf-8?B?Ky9PYUNvYmJNaUdGdGFqYXhtYlVtbGp0cEgwc1RoRGZxOGtvRjVMNld6WHdX?=
 =?utf-8?B?bFJGbHN0N1AyL1pRa0ZUenJIUlBYMW82b0IzMVVnSXgrdzQ5cHladz09?=
X-OriginatorOrg: valinux.co.jp
X-MS-Exchange-CrossTenant-Network-Message-Id: 86bb81c5-1b5d-486f-3a61-08df59a790ff
X-MS-Exchange-CrossTenant-AuthSource: TYCP286MB2019.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 06:00:33.8174
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 7a57bee8-f73d-4c5f-a4f7-d72c91c8c111
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ZazQahkN0yBQ4aJIph6bxlvj8w71BJ2OmS7UO7iNejgIIm0dNNBmRWhXsrWYoyrnJuPc6xX4vvmfCxCPTW6PTw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OS3P286MB2554
X-purgate-ID: tlsNG-c201ff/1797228039-F44A42A1-ABC13F97/0/0
X-purgate-type: clean
X-purgate-size: 5139
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_SANE_2 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi, Stefano,

Thanks for the review.

> What do you think of the below so that we don't need patch #1?

Your simplified version looks good to me =E2=80=94 I'll drop patch #1 and r=
espin
this as a single patch based on your sketch. Reading PMCR_EL0.N once on
the boot CPU under the cpu_has_pmu guard is simpler and also sidesteps
the UNDEFINED-access concern you raised on patch #1.

(For the record, the minimum-tracking in patch #1 was meant for systems
 where PMU counter counts differ between cores. I had not realized at
 v1 time that Xen only supports homogeneous systems =E2=80=94 all CPUs whos=
e
 MIDR differs from the boot CPU's are parked during boot. Under that
 current assumption your simpler approach is fine.)

For the respin I will also:

- use the xen/arm prefix and the suggested subject
- name PMCR_EL0.N explicitly in the commit message
- add Fixes: dbb948110a0e ("xen: Expose the PMU to the guests")
- resend with git send-email to fix the whitespace damage you noted on
  patch #1

I'll post v2 later.

Thanks,
Daisuke Nishimura

On Fri, 11 Dec 2026 17:48:37 -0800 (PST)
Stefano Stabellini <sstabellini@kernel.org> wrote:

> The change is Arm only (xen/arch/arm/domain.c), so the prefix should
> be xen/arm, something like:
>=20
> xen/arm: Set MDCR_EL2.HPMN for domains with vPMU enabled
>=20
> > According to arm documentation
> > "When EL2 is implemented and enabled for the current
> >  Security state, reads of this field from EL1
> >  and EL0 return the value of MDCR_EL2.HPMN."
>=20
> Please say which field this is (PMCR_EL0.N).
>=20
> > To be able to use PMU counters from guest domain, the
> > counters should be read from pmcr_el0 register and saved
> > to mdcr_el2.
>=20
> This is a bug fix, so it also wants:
>=20
> Fixes: dbb948110a0e ("xen: Expose the PMU to the guests")
>=20
> What do you think of the below so that we don't need patch #1?
>=20
>=20
> diff --git a/xen/arch/arm/domain.c b/xen/arch/arm/domain.c
> index 4c34f616e9a7..589dd480028d 100644
> --- a/xen/arch/arm/domain.c
> +++ b/xen/arch/arm/domain.c
> @@ -503,6 +503,8 @@ int arch_vcpu_create(struct vcpu *v)
>      v->arch.mdcr_el2 =3D HDCR_TDRA | HDCR_TDOSA | HDCR_TDA;
>      if ( !is_vpmu_domain(v->domain) )
>          v->arch.mdcr_el2 |=3D HDCR_TPM | HDCR_TPMCR;
> +    else
> +        v->arch.mdcr_el2 |=3D pmu_num_cntrs; /* MDCR_EL2.HPMN, bits [4:0=
] */
> =20
>      if ( (rc =3D vcpu_vgic_init(v)) !=3D 0 )
>          goto fail;
> diff --git a/xen/arch/arm/include/asm/cpregs.h b/xen/arch/arm/include/asm=
/cpregs.h
> index 7e559253d77d..0c534be5bc38 100644
> --- a/xen/arch/arm/include/asm/cpregs.h
> +++ b/xen/arch/arm/include/asm/cpregs.h
> @@ -480,6 +480,7 @@
>  #define MIDR_EL1                MIDR
>  #define MPIDR_EL1               MPIDR
>  #define PAR_EL1                 PAR
> +#define PMCR_EL0                PMCR
>  #define SCTLR_EL1               SCTLR
>  #define SCTLR_EL2               HSCTLR
>  #define TCR_EL1                 TTBCR
> diff --git a/xen/arch/arm/include/asm/cpufeature.h b/xen/arch/arm/include=
/asm/cpufeature.h
> index 1c5c6e022b80..3fa535a8d036 100644
> --- a/xen/arch/arm/include/asm/cpufeature.h
> +++ b/xen/arch/arm/include/asm/cpufeature.h
> @@ -466,6 +466,9 @@ struct cpuinfo_arm {
> =20
>  extern struct cpuinfo_arm system_cpuinfo;
> =20
> +/* Number of PMU event counters (PMCR_EL0.N) of the boot CPU. */
> +extern unsigned int pmu_num_cntrs;
> +
>  extern void identify_cpu(struct cpuinfo_arm *c);
> =20
>  #ifdef CONFIG_ARM_64
> diff --git a/xen/arch/arm/include/asm/processor.h b/xen/arch/arm/include/=
asm/processor.h
> index fe4125cd75be..c439dfa248b8 100644
> --- a/xen/arch/arm/include/asm/processor.h
> +++ b/xen/arch/arm/include/asm/processor.h
> @@ -446,6 +446,10 @@
>  #define HDCR_TPM        (_AC(1,U)<<6)           /* Trap Performance Moni=
tors accesses */
>  #define HDCR_TPMCR      (_AC(1,U)<<5)           /* Trap PMCR accesses */
> =20
> +/* PMCR_EL0/PMCR Number of event counters field, bits [15:11] */
> +#define PMCR_N_SHIFT       11
> +#define PMCR_N_MASK        0x1F
> +
>  #define HSR_EC_SHIFT                26
> =20
>  #define HSR_EC_UNKNOWN              0x00
> diff --git a/xen/arch/arm/setup.c b/xen/arch/arm/setup.c
> index c1aa06bd3191..318bbbabd6d7 100644
> --- a/xen/arch/arm/setup.c
> +++ b/xen/arch/arm/setup.c
> @@ -59,6 +59,9 @@
>   */
>  struct cpuinfo_arm __read_mostly system_cpuinfo;
> =20
> +/* Number of PMU event counters (PMCR_EL0.N) of the boot CPU. */
> +unsigned int __ro_after_init pmu_num_cntrs;
> +
>  #ifdef CONFIG_ACPI
>  bool __read_mostly acpi_disabled;
>  #endif
> @@ -435,6 +438,8 @@ void asmlinkage __init noreturn start_xen(unsigned lo=
ng fdt_paddr)
> =20
>      /* This should be done in a vpmu driver but we do not have one yet. =
*/
>      vpmu_is_available =3D cpu_has_pmu;
> +    if ( vpmu_is_available )
> +        pmu_num_cntrs =3D (READ_SYSREG(PMCR_EL0) >> PMCR_N_SHIFT) & PMCR=
_N_MASK;
> =20
>      /*
>       * The IOMMU subsystem must be initialized before P2M as we need



Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C058E606A682
	for <xen-devel@archiver.kernel.org>; Thu,  3 Dec 2026 04:37:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=citrix.com header.i=@citrix.com header.a=rsa-sha256 header.s=selector1 header.b=x1CsT0OQ
Received: from list by lists.xenproject.org with outflank-mailman.1511540.1703953 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYyYb-0004go-PR; Thu, 03 Dec 2026 04:36:33 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1511540.1703953; Thu, 03 Dec 2026 04:36:33 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYyYb-0004gg-MP; Thu, 03 Dec 2026 04:36:33 +0000
Received: by outflank-mailman (input) for mailman id 1511540;
 Thu, 03 Dec 2026 04:36:32 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <stephen.cheng@citrix.com>) id 1xYyYa-0004ga-Cg
 for xen-devel@lists.xenproject.org; Thu, 03 Dec 2026 04:36:32 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xYyYZ-000R3s-PQ
 for xen-devel@lists.xenproject.org; Thu, 03 Dec 2026 05:36:31 +0100
Received: from [10.42.69.12] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <stephen.cheng@citrix.com>)
 id 6b10f181-2eae-0a2a0a5409dd-0a2a450c9532-34
 for <xen-devel@lists.xenproject.org>; Thu, 03 Dec 2026 05:36:31 +0100
Received: from [52.101.61.31]
 (helo=DM1PR04CU001.outbound.protection.outlook.com)
 by tlsNG-d25034.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <stephen.cheng@citrix.com>)
 id 6b10f1ce-f479-0a2a450c0019-34653d1f2239-3
 for <xen-devel@lists.xenproject.org>; Thu, 03 Dec 2026 05:36:31 +0100
Received: from CO1PR03MB7889.namprd03.prod.outlook.com (2603:10b6:303:275::14)
 by DS1PR03MB7992.namprd03.prod.outlook.com (2603:10b6:8:21b::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Thu, 3 Dec
 2026 04:36:27 +0000
Received: from CO1PR03MB7889.namprd03.prod.outlook.com
 ([fe80::2d02:5605:87a2:6767]) by CO1PR03MB7889.namprd03.prod.outlook.com
 ([fe80::2d02:5605:87a2:6767%4]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 04:36:26 +0000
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
 b=XWbwiRWI6OH/xjPTPfwU2tAcxjXMyXKEDTZTIc4JxmPg4JhpdhoUOvinGRmgNvD0/r0mps74aumcesuj4KAQAkOaB+bVCnrM9l+g3Yl25vODwABVDktMeoQj89h+qDI2evQOQWDFJBIkgme0LIeIEYhZZ350tuncL42OovuzKn/IheQ95C/4DsQ8LZ0HWWG2cR7rsUYXP1bq8Reqp2i5Uo3WmSkSj+gR/Qi7iYizi0xmNqFrSy8DhBoKsQ/45GaS7yiiod1ax+G8YEEtPwqWRJ5M6T28Brc8dI87eJnKjsKRGjk/IeyoQN7zXj5ydCc6k9Fz7CcEM2s3a7JMC3K4oQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Z3lRp0WYa1R6k3fPhmQsSUbWEazIEPaTgHspTDMDxsI=;
 b=n9CmRNwHoUuOh7tARHAkojNM45dZ3tSQTeKxzTfYgow9fCko58grAlJENx/IHzy8Ha+fhAlx0k9Pvs1OYz2LCkOidbt3sXgC5EUOSanbByo1QcSCxny3B6CWKsR8VIjMUjUPU+3MKBncrXgoSrDCQMn6NMCR7ren33xDbsp+lsMwssh4ILxOHamCUTXmxhLKYIv359ryWXbRTs3wJxzNU1dMKaiJAyHaO3XMjRcaVecdlo6SaMnLViO5I1AIelpDFZ8E5KRHOWhbkE79bOWHhdIz0fsIKNuDIFcedKv8r2q6xZlN/hz2Idi0Z9xj9TiEwlaQw3ynurQXMIO5DOxJkA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=citrix.com; dmarc=pass action=none header.from=citrix.com;
 dkim=pass header.d=citrix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=citrix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Z3lRp0WYa1R6k3fPhmQsSUbWEazIEPaTgHspTDMDxsI=;
 b=x1CsT0OQQU9O/2I/T5PCKUrDOhSlVqO5++4i/v0q3Y8YIHVrgYpDxW7wu/A5wfBzZpEwV8s2pE6p38i5PnWnPakX4FolvjpoSJQo2GDBSOPOtLfoIshvWbE34RXsvkAhHuegbZNRhlJSMdz+qLHxOaSgHRL1WytdgsDv0aEO4vs=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=citrix.com;
From: Stephen Cheng <stephen.cheng@citrix.com>
To: balaandeguefrancoislionnel@gmail.com
Cc: anthony.perard@vates.tech,
	xen-devel@lists.xenproject.org,
	Stephen Cheng <stephen.cheng@citrix.com>
Subject: Re: [PATCH] tools/xenconsoled: fix detection of sscanf() failure in xs_gather()
Date: Thu,  3 Dec 2026 12:36:13 +0800
Message-ID: <20261203043613.238744-1-stephen.cheng@citrix.com>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <20261127222049.128481-1-balaandeguefrancoislionnel@gmail.com>
References: <20261127222049.128481-1-balaandeguefrancoislionnel@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: JN3P275CA0040.ZAFP275.PROD.OUTLOOK.COM (2603:1086:0:ca::9)
 To CO1PR03MB7889.namprd03.prod.outlook.com (2603:10b6:303:275::14)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR03MB7889:EE_|DS1PR03MB7992:EE_
X-MS-Office365-Filtering-Correlation-Id: 2effb1c1-3331-4ae7-2968-08df50f6fe2f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|366016|23010399003|1800799024|10067099003|56012099006|11063799006|18002099003|22082099003;
X-Microsoft-Antispam-Message-Info:
	YOpkT8M6pBjDrskjm6DHXy4hcrlPZOsZHNjMdzhkrJWY4/iHJr9SYYo2SCGG9xNtsJA44yZ3TMOPLn3SaRxrEOEr2iYxDdCU0sktjCClO1Su4OlqCnoPyMwN5QzeHhKeUQMDfFP3zjenafQ3HigiCyd6n33ochUpdCVaHXWQaKlzuxx4X38b3AUyPQCJNtHSeRZw858dWIP5cnx6WQKWb2sNw6NNALKKxb4C0yt8GE3WCW7tXOMP9GOLE27eUuQpyJ3755IPkCd7ZeSi6fiYdaWkWnfD7ul4LVkdhHHcZgsjdapHI5Hl6xos2mRmWGZLlcvn8/K133ntYynj3en8iNav4RnQ9B6ioU2j0vJ9TCsmGpNGB/CFa/TH3MpBfrI4a/GHsvx8cBcTehrUuVFNPp/oTFSI9BVFcL0V4SixqhBdB0dSXK047VKCPQvdJG+d7Gz8k7wPLk4N2Ik5uclfkLil8kwBdALaalChEVG/bWe2JnIns4ouaacQzKY0wKuR7euQZNxtJwiW2TrAYuc+g1qTUTMuyDSSzzzRq5dqXToYT7qNK7Icpl9HYsXlqh/LRwjaLzIN3CJT7vF4uBXEBZzIUZTsAugUPY1me0eWH+FjtVI+esspIrWcf396m1iZBZoCH4YUMmUHzp8LSFe38Use3WETLS+EMhwRP3EI8Tc=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CO1PR03MB7889.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(23010399003)(1800799024)(10067099003)(56012099006)(11063799006)(18002099003)(22082099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?Uk84N1E2eFVxMHo5cHh2dFFqWXpKZG1iVjZDVHJvK0kyNCtvUkt4dWVSTHZH?=
 =?utf-8?B?enhZQVpRWFVpWHI5U1pyMjJVMU96RXRvY0d6YTd1R2k1OGNGclUvWXFJU09T?=
 =?utf-8?B?dHZxbEdvRDZLWjBqcm5yOEJwQUlQMUVTRngwTHpTMlZDdUplNEp3OVVwYW1O?=
 =?utf-8?B?c0VnVXhLTFRBKzNERVVEWk5Yanc4ZlJTclZydjczYStuOGx4OFowTXhBWWJl?=
 =?utf-8?B?MUszQ0JMNWgxYnREcnVqL1hSRDlvcExFdW9SS3ZtWmRiaGFJZUJkSVE3WndJ?=
 =?utf-8?B?MFJjdy93cG01THpJR0lHdUdud0JWQUVZWmpwWGZ6b2ZISEF6MTZJWVZmUUZs?=
 =?utf-8?B?dDJKbHAxK0FNNUttK0dCc1dLSWdLRjN2K3lvdGp2dUlwSnpISHdEWHpjVlM0?=
 =?utf-8?B?dHBUTm5ERHYvV1JpWVVlbSs3YlFpS1F4UGxHVzVCV2trV0VjazY4TXA4WC90?=
 =?utf-8?B?WllUaWRBM1JieHZ0L012K1ZGUU4yekV6TEp4ZnJBMEpwYXF3d2Qrc3RsTkgr?=
 =?utf-8?B?blFXQi9GY2RDOThyam9RbWVDdnRkUGt0dERWTGJqZ3ZNSTVPU1krdGdlbnFh?=
 =?utf-8?B?V205QWkxWi81NmgvMElDcFlUcm9zVVR6NVNKY0pWYjFKWFVwZWlDc0RtblpY?=
 =?utf-8?B?WmFzTjNyUFk2OG5RTWdTL2JJQlNPdjlLM00wbmc0a3ZGSzdqaVh0YkhYb2ll?=
 =?utf-8?B?VXBIbnZXVXdPb08wcmVKT0tsWFhsa1E2Y05sQjRvMXQvN0xqcU82d3B1dVEv?=
 =?utf-8?B?SUI0S0hXUTR0RDlDVzVvemV6Z2N2UFg1S2c5Um9RUUV0VUVPNWQvUWs5TE8z?=
 =?utf-8?B?Z3RNcS9kUXBaYnZVV0NFdkU2YWNZc0VIcmorUzRLcC9uQ0pEc0pXazJqRm1o?=
 =?utf-8?B?RUVEYlc4d3lKa21mMU1IRFI0VnJxeTFMbTMyZ3oxVEtqcXF5ZjFtMTV0ZnVz?=
 =?utf-8?B?UDVTQVZOVnl0N1pENTdxUjhyWjB4dlViNWxlSmZ5Ty9hdms2LzJZM3pzQ0po?=
 =?utf-8?B?VldjV2FHSGtmMmxWajZEVnhvOTlYMW5XRmovbVl6UkJPNTJUV2VvQnM0WlZH?=
 =?utf-8?B?V3lSZG15d1FYREV2dWhzMEQ2VmRDT0tOMjdlOExVOHRQbzcrSjZQaVJBSFJj?=
 =?utf-8?B?UUs4THNScyt2djVWT3VoemhidEE1Rld5TFAwQ3pKbXM0eWFqSDhxQmxJM0NH?=
 =?utf-8?B?UVEveVd6ZzN5QTlMMUgyYm5JN3l0UVZHRlVtOE5wMHdlRmZKbmNtRXlPaGFL?=
 =?utf-8?B?NVFMOGxBSGNLUE5yU042anZvMWhuRWNGUGdWa2cxZW1pN2o3UkRhaitmeWJH?=
 =?utf-8?B?RlhjZVlHbGM5M0U1MzJHNFdDVmdidGszU3dKdEpMV3gzZUJ6S0pwc3FEdGoy?=
 =?utf-8?B?NFRPanNVYmtNdjdHMHlnNklXRWZjYWkvWGRNdzhuVUo1eXF4YkFjaW9oQlI1?=
 =?utf-8?B?dHNVVXRpbVA1aXNhdGVRYVQwTzVvcjdSQ2dEU0RxZ25IRlhDZHp4bGs3eEFO?=
 =?utf-8?B?dG03Q2NMMkkvRXowRkRrd3dmQ0p2LzVZMlplYndLMkF1S2tqOWFHRCtFaTU5?=
 =?utf-8?B?S0dqUXBzRE5lWWxNWVRRUUlJT0VSRDQxV3F3aUVWMXRyS2w1NnkvWWN4VWs4?=
 =?utf-8?B?OVhmM2hST1cvNzRyZHR1L3BsWC9iKzJNd004RVhtdHdlR3h5RlFlYzh1cDQz?=
 =?utf-8?B?VXdwS3J1UGtiWS84NnFGbzVsTGJacG5VZFVxcEt1N09sKzZ6bUJGbU1uSkND?=
 =?utf-8?B?OWVUTXIxTGFGZURxSGJUR0ZJd010OXh4cVVPQ1BUdWkwTVdZQ3luRjZ6QWpJ?=
 =?utf-8?B?b1F5YkErVlh2Q0pqbGQwM01yQkZYajVtK09NbW41NjJ3dmZnT045eEZHcjJG?=
 =?utf-8?B?VlkzMkc2KzBRRnluWk5ubWlBOGFBK2RTUnlxZkVFZHJWTklNaXdWbTdzeTZF?=
 =?utf-8?B?RDlaaFUyRCs2bmlBMEVkNjl1QzBXRGYyYUVlTlFYTGFxZmVrck12eEdsV3Zi?=
 =?utf-8?B?b3NoakFINHJGaVVGbzcyNjFGUUtKRkJKYkNUOW4rQjdieXdFVWhkVzZHL29O?=
 =?utf-8?B?ZVl4aFVHNlAvejhEKy9GOHFOVCtFWkRIN0VTZjlXR1ljVHB4c05tRmNwb1FI?=
 =?utf-8?B?ZUVkRHBITHpzTVo2OENhQk4vYnZPRXlNQ1c5TjlCd1JyaXZBTmxjMEMvQ3Ro?=
 =?utf-8?B?SVF5YmpUVGxTYTF5Tis3RzE1cDdSek1EdDJVei8rSmZpUFlROU9iSUtYVmsx?=
 =?utf-8?B?YlczNVdPZm1EYVQ2Q3dzYjlBK2dWVEJqczlCZGh0T1YxaTVWV3M3WGQ5em51?=
 =?utf-8?B?T1pSaDZUblFUMW9OenI2d0QyWk0rZURVVDhSWHVCanMyZEhxN2pnUT09?=
X-OriginatorOrg: citrix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2effb1c1-3331-4ae7-2968-08df50f6fe2f
X-MS-Exchange-CrossTenant-AuthSource: CO1PR03MB7889.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 04:36:26.8058
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 335836de-42ef-43a2-b145-348c2ee9ca5b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: KMUF6wPv5r1DB/QgjuvToIScY30iPXmnZKXjFTrHhc/2JHV4faVnfzYr4slNz3YnFnmFpn70Cvq8w+E32kLZxQNzDC/3wk0CppNZuLAdud4=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS1PR03MB7992
X-purgate-ID: tlsNG-d25034/1796272591-008CDA5B-B2099D89/0/0
X-purgate-type: clean
X-purgate-size: 589
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 27/11/2026 23:20, Bala Andegue François Lionnel wrote:
> [...]
>  		if (fmt) {
> -			if (sscanf(p, fmt, result) == 0)
> +			if (sscanf(p, fmt, result) != 1)
>  				ret = EINVAL;
>  			free(p);
>  		} else

An empty value should not happen in normal use, since libxl always
writes a number to these nodes and the guest can only read them. But
the fix is still correct: xs_gather() passes one result pointer to
each sscanf() call, so a format can only have one conversion and 1 is
the only success value.

Reviewed-by: Stephen Cheng <stephen.cheng@citrix.com>

Stephen


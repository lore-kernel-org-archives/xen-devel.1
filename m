Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02D4C606A31C
	for <xen-devel@archiver.kernel.org>; Mon, 30 Nov 2026 12:41:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=citrix.com header.i=@citrix.com header.a=rsa-sha256 header.s=selector1 header.b=bSsxBAuL
Received: from list by lists.xenproject.org with outflank-mailman.1507617.1700656 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xY0hN-0002IZ-PD; Mon, 30 Nov 2026 12:41:37 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1507617.1700656; Mon, 30 Nov 2026 12:41:37 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xY0hN-0002IR-Lu; Mon, 30 Nov 2026 12:41:37 +0000
Received: by outflank-mailman (input) for mailman id 1507617;
 Mon, 30 Nov 2026 12:41:36 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <andrew.cooper@citrix.com>) id 1xY0hM-0002IK-7n
 for xen-devel@lists.xen.org; Mon, 30 Nov 2026 12:41:36 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xY0hL-004HwA-9Q
 for xen-devel@lists.xen.org; Mon, 30 Nov 2026 13:41:35 +0100
Received: from [10.42.69.9] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <andrew.cooper@citrix.com>)
 id 6b0d6efb-8faa-0a2a0a5109dd-0a2a450984d4-16
 for <xen-devel@lists.xen.org>; Mon, 30 Nov 2026 13:41:35 +0100
Received: from [52.101.52.65]
 (helo=BL2PR02CU003.outbound.protection.outlook.com)
 by tlsNG-bad1c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <andrew.cooper@citrix.com>)
 id 6b0d6efe-be1a-0a2a45090019-346534414f37-3
 for <xen-devel@lists.xen.org>; Mon, 30 Nov 2026 13:41:34 +0100
Received: from CH8PR03MB8275.namprd03.prod.outlook.com (2603:10b6:610:2b9::7)
 by BLAPR03MB5476.namprd03.prod.outlook.com (2603:10b6:208:29b::19)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 12:41:31 +0000
Received: from CH8PR03MB8275.namprd03.prod.outlook.com
 ([fe80::a70d:dc32:bba8:ce37]) by CH8PR03MB8275.namprd03.prod.outlook.com
 ([fe80::a70d:dc32:bba8:ce37%4]) with mapi id 15.21.0662.012; Mon, 30 Nov 2026
 12:41:31 +0000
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
 b=iAjtqj/wtBGaGg7U80L18LvUbgJdFfIiSdNRVwUe2POa9g35yfSEAVI2SkWruNuPRaWAaMSfmzVHmnps3HEKoj9c4Z6DT28g9wcvg8YGMRiM1gPHZC332vt7w9vvbH6PLsl3Q5uCXkKXVZdtiMfHwOAEEXAZk7HbtKcHm2VwqZOKr0gYnP8zgrZC0luArPYFtLpbmacxMg07O5XEcLcK3V6xcmizghDSaA3YHBerKnhTzv9UzgNFaOiryKc2RsTtLjRQ6a0p15AXApCYNQKuxys2agL4l+EJQXIfsxXos8isdANJYGZuSNbivHMKjbD7ongXXtzNa/QxsbVF68BMxg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=N794WP1KokV3rPSf/0UWivs716nBiXJP3Ddq+0WDDoU=;
 b=V2AAeOx1o9IlqdahDCGAJk6xPjf+S71gyXbqmAVI4/DtqQAOfglwh4Afayv719COXryhYsEotPl0GtiUBmpkVvbM/Y5X8DrY447wgtWXEn2Bn7G/srhi1JhqDN5DJj4upPTeT3LPhykLCudJAwr+wd9Rh8XTLXLdV9ZYrPtDHTe83OZ3zXI39+YSqDlWtUDoyqgM8OdE05UjhYYhSt/PRt7ITPlkPBEJlSOQ4si1/Gs7YVaeiLKSxv9/hA4SA3sRlBxy73yXFs/mrAISFOMQdI5kuC+MjYHlAbJY2cuktP1FEtUd+hjN8lZMTSff/V83snjeJwMd4A47WwrvReozqg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=citrix.com; dmarc=pass action=none header.from=citrix.com;
 dkim=pass header.d=citrix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=citrix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=N794WP1KokV3rPSf/0UWivs716nBiXJP3Ddq+0WDDoU=;
 b=bSsxBAuLiEDm93cIkla5K7/NB9uflG/pS4yApDk1Tnl5cVOQVIphl1SnI8WX9KT/armPlh2bmJbTk74bo4y/2/CNYBekX2Hbdyat2xxwaNhoSatxZYYUumw36yPVr7PVV5am1VA/bS0ub3Zgzf6m0ZdmHOs+YYNPQGX0RsegNkY=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=citrix.com;
Message-ID: <db05687e-ccb4-499d-8ab4-11fca50d7b57@citrix.com>
Date: Mon, 30 Nov 2026 12:41:27 +0000
User-Agent: Mozilla Thunderbird
Cc: Andrew Cooper <andrew.cooper3@citrix.com>,
 =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>,
 Teddy Astie <teddy.astie@vates.tech>, Jason Andryuk <jason.andryuk@amd.com>,
 Soham Dandapat <soham.dandapat@amd.com>, xen-devel@lists.xen.org
Subject: Re: [BUG] Xen BUG at mce_amd.c:100 (mc_ec2type) on Zen 3; host left
 wedged, no reboot
To: Jan Beulich <jbeulich@suse.com>, Peter Deggendorfer <pd@cortex-media.de>
References: <b9a98b3b-d11e-4463-ac80-4145ca991925@cortex-media.de>
 <e32a3056-c025-4d89-a494-ad7e8b6e2580@citrix.com>
 <b35c6a2f-753c-4691-aa9f-f67f2f7f37ef@cortex-media.de>
 <eff24ce3-bb48-4d2b-993c-65974d3af00e@cortex-media.de>
 <ad48ac1c-176d-407f-87e1-ae303e8eb195@suse.com>
 <8138ed44-727f-45bc-9673-9684e922595b@cortex-media.de>
 <ecfac9d0-eb72-4bb4-8aab-879cfa5dffd9@suse.com>
 <2a44faa9-9a9f-4681-84d6-8267acbec9b0@cortex-media.de>
 <a1785adc-93e9-42dc-a3cb-9e8edf00289c@suse.com>
 <d39dd9e5-b58c-4504-b559-cc449a8f7f87@cortex-media.de>
 <0d3f95a2-6eb7-47d1-9910-bee2a048af22@suse.com>
 <044602ca-3665-47c9-b250-b1f19cb0b2bc@cortex-media.de>
 <a519d8af-262e-4630-afc0-e04bfbc8e5e6@suse.com>
 <cf2cb273-0dbc-4a21-8d86-73c6c4261e2c@cortex-media.de>
 <8d1b403f-bdd5-42b6-93a9-b6fdd8494428@cortex-media.de>
 <8bc97eec-8ae3-4d7f-b603-b7ed43f12960@suse.com>
Content-Language: en-GB
From: Andrew Cooper <andrew.cooper3@citrix.com>
Autocrypt: addr=andrew.cooper3@citrix.com; keydata=
 xsFNBFLhNn8BEADVhE+Hb8i0GV6mihnnr/uiQQdPF8kUoFzCOPXkf7jQ5sLYeJa0cQi6Penp
 VtiFYznTairnVsN5J+ujSTIb+OlMSJUWV4opS7WVNnxHbFTPYZVQ3erv7NKc2iVizCRZ2Kxn
 srM1oPXWRic8BIAdYOKOloF2300SL/bIpeD+x7h3w9B/qez7nOin5NzkxgFoaUeIal12pXSR
 Q354FKFoy6Vh96gc4VRqte3jw8mPuJQpfws+Pb+swvSf/i1q1+1I4jsRQQh2m6OTADHIqg2E
 ofTYAEh7R5HfPx0EXoEDMdRjOeKn8+vvkAwhviWXTHlG3R1QkbE5M/oywnZ83udJmi+lxjJ5
 YhQ5IzomvJ16H0Bq+TLyVLO/VRksp1VR9HxCzItLNCS8PdpYYz5TC204ViycobYU65WMpzWe
 LFAGn8jSS25XIpqv0Y9k87dLbctKKA14Ifw2kq5OIVu2FuX+3i446JOa2vpCI9GcjCzi3oHV
 e00bzYiHMIl0FICrNJU0Kjho8pdo0m2uxkn6SYEpogAy9pnatUlO+erL4LqFUO7GXSdBRbw5
 gNt25XTLdSFuZtMxkY3tq8MFss5QnjhehCVPEpE6y9ZjI4XB8ad1G4oBHVGK5LMsvg22PfMJ
 ISWFSHoF/B5+lHkCKWkFxZ0gZn33ju5n6/FOdEx4B8cMJt+cWwARAQABzSlBbmRyZXcgQ29v
 cGVyIDxhbmRyZXcuY29vcGVyM0BjaXRyaXguY29tPsLBegQTAQgAJAIbAwULCQgHAwUVCgkI
 CwUWAgMBAAIeAQIXgAUCWKD95wIZAQAKCRBlw/kGpdefoHbdD/9AIoR3k6fKl+RFiFpyAhvO
 59ttDFI7nIAnlYngev2XUR3acFElJATHSDO0ju+hqWqAb8kVijXLops0gOfqt3VPZq9cuHlh
 IMDquatGLzAadfFx2eQYIYT+FYuMoPZy/aTUazmJIDVxP7L383grjIkn+7tAv+qeDfE+txL4
 SAm1UHNvmdfgL2/lcmL3xRh7sub3nJilM93RWX1Pe5LBSDXO45uzCGEdst6uSlzYR/MEr+5Z
 JQQ32JV64zwvf/aKaagSQSQMYNX9JFgfZ3TKWC1KJQbX5ssoX/5hNLqxMcZV3TN7kU8I3kjK
 mPec9+1nECOjjJSO/h4P0sBZyIUGfguwzhEeGf4sMCuSEM4xjCnwiBwftR17sr0spYcOpqET
 ZGcAmyYcNjy6CYadNCnfR40vhhWuCfNCBzWnUW0lFoo12wb0YnzoOLjvfD6OL3JjIUJNOmJy
 RCsJ5IA/Iz33RhSVRmROu+TztwuThClw63g7+hoyewv7BemKyuU6FTVhjjW+XUWmS/FzknSi
 dAG+insr0746cTPpSkGl3KAXeWDGJzve7/SBBfyznWCMGaf8E2P1oOdIZRxHgWj0zNr1+ooF
 /PzgLPiCI4OMUttTlEKChgbUTQ+5o0P080JojqfXwbPAyumbaYcQNiH1/xYbJdOFSiBv9rpt
 TQTBLzDKXok86M7BTQRS4TZ/ARAAkgqudHsp+hd82UVkvgnlqZjzz2vyrYfz7bkPtXaGb9H4
 Rfo7mQsEQavEBdWWjbga6eMnDqtu+FC+qeTGYebToxEyp2lKDSoAsvt8w82tIlP/EbmRbDVn
 7bhjBlfRcFjVYw8uVDPptT0TV47vpoCVkTwcyb6OltJrvg/QzV9f07DJswuda1JH3/qvYu0p
 vjPnYvCq4NsqY2XSdAJ02HrdYPFtNyPEntu1n1KK+gJrstjtw7KsZ4ygXYrsm/oCBiVW/OgU
 g/XIlGErkrxe4vQvJyVwg6YH653YTX5hLLUEL1NS4TCo47RP+wi6y+TnuAL36UtK/uFyEuPy
 wwrDVcC4cIFhYSfsO0BumEI65yu7a8aHbGfq2lW251UcoU48Z27ZUUZd2Dr6O/n8poQHbaTd
 6bJJSjzGGHZVbRP9UQ3lkmkmc0+XCHmj5WhwNNYjgbbmML7y0fsJT5RgvefAIFfHBg7fTY/i
 kBEimoUsTEQz+N4hbKwo1hULfVxDJStE4sbPhjbsPCrlXf6W9CxSyQ0qmZ2bXsLQYRj2xqd1
 bpA+1o1j2N4/au1R/uSiUFjewJdT/LX1EklKDcQwpk06Af/N7VZtSfEJeRV04unbsKVXWZAk
 uAJyDDKN99ziC0Wz5kcPyVD1HNf8bgaqGDzrv3TfYjwqayRFcMf7xJaL9xXedMcAEQEAAcLB
 XwQYAQgACQUCUuE2fwIbDAAKCRBlw/kGpdefoG4XEACD1Qf/er8EA7g23HMxYWd3FXHThrVQ
 HgiGdk5Yh632vjOm9L4sd/GCEACVQKjsu98e8o3ysitFlznEns5EAAXEbITrgKWXDDUWGYxd
 pnjj2u+GkVdsOAGk0kxczX6s+VRBhpbBI2PWnOsRJgU2n10PZ3mZD4Xu9kU2IXYmuW+e5KCA
 vTArRUdCrAtIa1k01sPipPPw6dfxx2e5asy21YOytzxuWFfJTGnVxZZSCyLUO83sh6OZhJkk
 b9rxL9wPmpN/t2IPaEKoAc0FTQZS36wAMOXkBh24PQ9gaLJvfPKpNzGD8XWR5HHF0NLIJhgg
 4ZlEXQ2fVp3XrtocHqhu4UZR4koCijgB8sB7Tb0GCpwK+C4UePdFLfhKyRdSXuvY3AHJd4CP
 4JzW0Bzq/WXY3XMOzUTYApGQpnUpdOmuQSfpV9MQO+/jo7r6yPbxT7CwRS5dcQPzUiuHLK9i
 nvjREdh84qycnx0/6dDroYhp0DFv4udxuAvt1h4wGwTPRQZerSm4xaYegEFusyhbZrI0U9tJ
 B8WrhBLXDiYlyJT6zOV2yZFuW47VrLsjYnHwn27hmxTC/7tvG3euCklmkn9Sl9IAKFu29RSo
 d5bD8kMSCYsTqtTfT6W4A3qHGvIDta3ptLYpIAOD2sY3GYq2nf3Bbzx81wZK14JdDDHUX2Rs
 6+ahAA==
In-Reply-To: <8bc97eec-8ae3-4d7f-b603-b7ed43f12960@suse.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: LN2PEPF000202C9.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:608:1::586) To CH8PR03MB8275.namprd03.prod.outlook.com
 (2603:10b6:610:2b9::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH8PR03MB8275:EE_|BLAPR03MB5476:EE_
X-MS-Office365-Filtering-Correlation-Id: 3c9d0c19-c6f0-4639-aade-08df4edf42aa
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|376014|23010399003|10067099003|56012099006|261026121527099003|261026140227099003|261022105027099003|261022075727099003|261028144727099003|261021121427099003|261021135927099003|261102123227099003|261009223027099003|18002099003|22082099003|4143699003|5023799004|11063799006|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info:
	sFKHbKJcZ7Y6nDknCw3THK1aR+j6fOpQg5RLb+09Xq+Zw+38HkKOkAGZP/IpQUkFoKBlTjxJJX7QBExkBSLKVX0tzvWa4IjeZd8shdmrrmqN/sju1fUcSlSgiJYNutqcNORO4+VmFcg3ADTVubGLdchM9Q/jjtT9+Dt+Oj1f+iE1pEmHDZMYJ4aoUTwCPasy0dYq13UWtvy0wzpPZgm9xndCXvuYedtj0BizAk3a8KAcGcfvfL5t0kwn8xuFl9XHUc00+JJudahIooPEpsK889d2ih3IHpl5DKc5un83RjSf+AJuRJJQC4gmGFUAonrmx9JWY8PyndOScgv+nNnJ2vVgx4aEM108kz1/hTDfp9B6B1GgLpUbceuf0WrLFEKMwnkCojmRBMfadcplFkpgrW6rS7dIe7TjQbVVInNOxmsTDz+Qa8i2vfZJKfuN2PfZ4JN4mJpgJTMJCz0MBFaRpjm0aJl4wDK4DpuBLDJbDJ7AFc/4bwqaieWTLayH+hzMxHm/rRSKmBCJxNlhC++08WF20ZNfAB4MhDDceAN1IkSjwzQiQdbcX4dE2oOFIECYzXGJztlsOVw907odvC7ocz6/1Wl/xulND1j5BVhlzyZ6N6OrR/tnuCfBITQidT0U
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH8PR03MB8275.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(23010399003)(10067099003)(56012099006)(261026121527099003)(261026140227099003)(261022105027099003)(261022075727099003)(261028144727099003)(261021121427099003)(261021135927099003)(261102123227099003)(261009223027099003)(18002099003)(22082099003)(4143699003)(5023799004)(11063799006)(6133799003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?bjFkSSt2a1lDUW5WdFhUYkl4R25TelVvTGFhbnIzd1Urekk1NHdBMndyVFJ3?=
 =?utf-8?B?ZklpTVdHRTBRZ0ZOWlduUXJ6cFVqNVZXNDlpN3Y5blJsMXByV0VlN3BQejhK?=
 =?utf-8?B?MDM5aytRdTJpakRjRExucVZjM3Bwa0VSdDAwNFp3Z2NPb1pLU2gvNkNITmU0?=
 =?utf-8?B?UjdQbVNCajdTMGY1blN3OEdEeGVsV2t5U3hqQXB0cS9OaXFnMDBjWjBTbnk5?=
 =?utf-8?B?SjZvTE84dU0vcGpzNlF3RUluU2NNSGRBVVFBV0kwb1JJNjV3MFVvNWEvOEFq?=
 =?utf-8?B?TE9meUpRc3U4S05WSytFM08yODluZjJEUnF4Yi9JSnFHSkV1cjNNdGs0cVo2?=
 =?utf-8?B?am9YS0diWUdQMHQxQ1I1L1VSTndHU25QZ0x5M3ZDeG1CeHdvQU5WdmpoTUww?=
 =?utf-8?B?MDMxeXRNL1M2YlpPdHRVeW9QYS9KdExSbnJtVlI2ZlhaSktERUQ2MktJSHZp?=
 =?utf-8?B?OS9wclljN1krTXpwZElqbnFCaG9YNEg5bG04RnZNMUYxcXN2NGlZUVZ4WXdi?=
 =?utf-8?B?MlAxNGx0bC9wb2g5ZVpwWXdOcEtzek8vemdGemVyMVE4NDR0TE1DVFR0Tzda?=
 =?utf-8?B?K2ZlYm9IOW5tOHRyNlVrNXZUL0txU29tZExTZnBtSlgxN2JURjlPaHFKUHY0?=
 =?utf-8?B?Nzh1MVZmelNKVDVXclRrQm1zMkU3UEdwMFp2aHdSTmZ3K0txWkZHT1RWazhJ?=
 =?utf-8?B?NE8rZFVaRkVnUko1OWt1ZFEzbitnNWFCRW5xSllUOFM4bVhjL0dQNkFadVNz?=
 =?utf-8?B?YU1GaHpxK3QrbWcyaWY3QStsMDQ5VEcxOFZBV1Y2a2VFK29WY2VxWXc4QzZ1?=
 =?utf-8?B?RDV3NTRKTTF5bzlKMlNSRS8xdmJpOUpiZnFhQ0srQS9lSXBUWmlTaWRuTUlF?=
 =?utf-8?B?NWJRRnVlZW1ZbGhrQWYyREF2V2czOHRYZ1VwT3ZTNXBqeEdySFkwVFVYeklI?=
 =?utf-8?B?a3I1K0U4ZlZmRzFXUy9QbVdST01sT1Z4QzIxMG4zUmh2U3Y1MVc4NjB2a3Ay?=
 =?utf-8?B?bmcvcEgvWnpSRTlGblk4dEQydVhqalZsNXk3R2dyOXhocEt5S2RZQjJ4cUxO?=
 =?utf-8?B?TlhIalRYcll2b3NUN3lRY0xxRURLZ3piWU9NdkRHTTFvdC9jSTVXNE5heXNK?=
 =?utf-8?B?WFc0aDJxN0NuZVlBU3ZnM1JkUDdLVkdNZTZEdUp2eWp3N3krWVdPVE5vM3lX?=
 =?utf-8?B?SGhFYnNMUTEyRTlhSmpGVWptc3NJME8xbllGaWJkMHgxbTJ3K0lWMlFpYm9F?=
 =?utf-8?B?T3ZQb2tpbGVURUhWWmM5SCszT2RtUC9GcEZwSEFxT2JzdDBPOHpuYkROQ2dY?=
 =?utf-8?B?NDZlMkg1ZVZKWlFWQnByMGY0RUtnL2xGQS9jcjI3MHBOdzFzN01GeklScmtH?=
 =?utf-8?B?cExFOUZ2MFlCU0VCQmhEMkdoV1JoYkU5Z1F4cDFRR0FKZUxMU29UMG0wd0xV?=
 =?utf-8?B?ZEM4NW1JdVY5c01GZUtadmJUbHFLb254di9QRGQ0cG5FVlJJS3g3NWlXT1Fl?=
 =?utf-8?B?MkVWQ2EyNmx1ZjJzbWw1azYzanErdXdSZ2V2cmdQYVNURjBUUCtpSk9uSUZN?=
 =?utf-8?B?SzBHSnU1K0UvMWpFMk9xYjNQK2N1UkRJelJ2SWJWMmpob2ZySFVIajNLQXJq?=
 =?utf-8?B?UjgxUlhxVTZuTXZTM1dicHV0VFlMdi9Ucjlzd1hCbnV4Wm42dzhZaFl2NDND?=
 =?utf-8?B?SkhPVERFa2oxUW5aM3Y2US9XVWZta200T2dla0ZSMDVab1lCSjE1K2xJZmZJ?=
 =?utf-8?B?bzdKbWZLNmRMa1VKa0Z3T2x4MHNxK2dNc0Z1MU9NcmwwSDR3bk9MWjNkVWZw?=
 =?utf-8?B?Z3pIaldhb2hIbjd0M3hkM0Zsck9nQ3R4cTNaYjcxUFBVNHlibmV5MGpFbHVw?=
 =?utf-8?B?Unhzdkc3ellwVmtzRm16V2pHdDUxcUJYQTgvWS8wVkhISnRGd1hqRnB4bmVm?=
 =?utf-8?B?cDhhZDM2SjBDcHlvWUlZRTZFOXRleFJkQXVESkVnMVRhNWE5ek9PdXZucTZu?=
 =?utf-8?B?OHRCSlJYK0dpbE9kcXRtRkRVNTNpeStDR1VoOWpzbUI4KzA2RFdleFVROG4x?=
 =?utf-8?B?MmthTmZ5QzR5ZWZwaVlpdG5YaUwvU2lNUGZiMjFtU1lzRlJyMERpaW1sWk94?=
 =?utf-8?B?eTJiQWV3M2IwZDM1NXRBWTNLb0xtQUtsWHpram8vR2REUkRSNW1meGg3S3Yv?=
 =?utf-8?B?NE5rTWlja0tKSGJSeWl0blNjUWliOGNTUlh3VDk5SldTL3VnSTkxSDlmZHJi?=
 =?utf-8?B?Q2lPcS9uOVFiL3k2K0VBTS9OcTNQeThSZHFpd1lnSm5tb0NPZ2pyRC8zQTdt?=
 =?utf-8?B?MFJ3ZWZZeHpvcENqaEI0YVRMbmdnK0VOZzUzM3BIdmFQSzl5UlYvQT09?=
X-OriginatorOrg: citrix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3c9d0c19-c6f0-4639-aade-08df4edf42aa
X-MS-Exchange-CrossTenant-AuthSource: CH8PR03MB8275.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 12:41:31.4145
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 335836de-42ef-43a2-b145-348c2ee9ca5b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: GrxO9WPaMG0lHEWsjTDH50br6GDaDiqu9IQ+5h7nJMfmu0OWKldxT/DSdQRSkwOOGucs+ZXoO+WzGvA1EW0XUe15n7ZMPRqNXG/LtPJR4zY=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BLAPR03MB5476
X-purgate-ID: tlsNG-bad1c0/1796042495-39AC0034-66CEB53E/0/0
X-purgate-type: clean
X-purgate-size: 14791
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 30/11/2026 12:30 pm, Jan Beulich wrote:
> On 30.11.2026 13:09, Peter Deggendorfer wrote:
>> Am 30.11.2026 um 13:00 schrieb Peter Deggendorfer:
>>> Am 16.11.2026 um 16:41 schrieb Jan Beulich:
>>>> On 13.11.2026 08:08, Peter Deggendorfer wrote:
>>>>> Am 11.11.2026 um 08:41 schrieb Jan Beulich:
>>>>>> On 10.11.2026 10:59, Peter Deggendorfer wrote:
>>>>>>> Am 02.11.2026 um 13:54 schrieb Jan Beulich:
>>>>>>>> On 31.10.2026 14:44, Peter Deggendorfer wrote:
>>>>>>>>> As requested, I added a printk to mcheck_mca_logout(), and the 
>>>>>>>>> BUG() in
>>>>>>>>> mc_ec2type() is still replaced. These are the only changes 
>>>>>>>>> against the
>>>>>>>>> Debian package:
>>>>>>>>>
>>>>>>>>> --- a/xen/arch/x86/cpu/mcheck/mce_amd.c
>>>>>>>>> +++ b/xen/arch/x86/cpu/mcheck/mce_amd.c
>>>>>>>>> @@ -97,7 +97,7 @@
>>>>>>>>>          if ( errorcode & MC_EC_TLB_TYPE )
>>>>>>>>>              return MC_EC_TLB_TYPE;
>>>>>>>>>          /* Unreached */
>>>>>>>>> -    BUG();
>>>>>>>>> +    printk(XENLOG_WARNING "MCE: unknown AMD error code %#x\n", 
>>>>>>>>> errorcode);
>>>>>>>>>          return 0;
>>>>>>>>>      }
>>>>>>>>>
>>>>>>>>> --- a/xen/arch/x86/cpu/mcheck/mce.c
>>>>>>>>> +++ b/xen/arch/x86/cpu/mcheck/mce.c
>>>>>>>>> @@ -304,3 +304,6 @@
>>>>>>>>>              if ( !(status & MCi_STATUS_VAL) )
>>>>>>>>>                  continue; /* this bank has no valid telemetry */
>>>>>>>>>
>>>>>>>>> +        if ( who == MCA_POLLER )
>>>>>>>>> +            printk(XENLOG_WARNING "MCE: CPU%u bank %d status 
>>>>>>>>> %#"PRIx64"\n",
>>>>>>>>> +                   smp_processor_id(), i, status);
>>>>>>>>>
>>>>>>>>>
>>>>>>>>> We now have some data points:
>>>>>>>>>
>>>>>>>>> (XEN) [2026-10-27 13:42:10.588] MCE: CPU2 bank 23 status 
>>>>>>>>> 0x830824448b48ffff
>>>>>>>>> (XEN) [2026-10-27 18:19:55.593] MCE: CPU2 bank 23 status 
>>>>>>>>> 0xffffffffffffffff
>>>>>>>>> (XEN) [2026-10-27 22:11:10.596] MCE: CPU2 bank 17 status 
>>>>>>>>> 0xffff832036a40048
>>>>>>>>> (XEN) [2026-10-27 22:11:10.596] MCE: unknown AMD error code 0x48
>>>>>>>>> (XEN) [2026-10-28 00:33:55.597] MCE: CPU2 bank 10 status 
>>>>>>>>> 0xffff82d04022a8af
>>>>>>>>> (XEN) [2026-10-28 05:26:40.599] MCE: CPU2 bank 17 status 
>>>>>>>>> 0xffff82d0402408e3
>>>>>>>>> (XEN) [2026-10-29 23:17:25.618] MCE: CPU2 bank 17 status 
>>>>>>>>> 0xffff82d04022a8af
>>>>>>>>> (XEN) [2026-10-30 03:25:10.622] MCE: CPU2 bank 23 status 
>>>>>>>>> 0xffffffffffffffff
>>>>>>>>> (XEN) [2026-10-30 10:05:55.625] MCE: CPU2 bank 10 status 
>>>>>>>>> 0xffffffffffffffff
>>>>>>>>> (XEN) [2026-10-31 00:58:10.625] MCE: CPU2 bank 17 status 
>>>>>>>>> 0xffff888100b872e8
>>>>>>>>> (XEN) [2026-10-31 00:58:10.625] MCE: unknown AMD error code 0x72e8
>>>>>>>>> (XEN) [2026-10-31 04:17:55.632] MCE: CPU2 bank 23 status 
>>>>>>>>> 0xffff831f00006000
>>>>>>>>> (XEN) [2026-10-31 04:17:55.632] MCE: unknown AMD error code 0x6000
>>>>>>>>>
>>>>>>>>> Only 3 of these would have hit the BUG(); the others have UC 
>>>>>>>>> clear or
>>>>>>>>> an error code that happens to contain a type bit.
>>>>>>>>>
>>>>>>>>> The values look like pointers rather than status registers:
>>>>>>>>>
>>>>>>>>>       ffff82d040......  Xen text/data -- the prefix of every RIP 
>>>>>>>>> in my
>>>>>>>>>                         earlier panic dumps
>>>>>>>>>       ffff831f........ / ffff8320........  same range as rsp in 
>>>>>>>>> those
>>>>>>>>>                         dumps (e.g. ffff831fe6b3fc38, 
>>>>>>>>> ffff832036a87c38)
>>>>>>>>>       ffff888100b872e8  dom0 Linux range?
>>>>>>>> Plus the very first of the entries above is a pointer value 
>>>>>>>> rotated by 16 bits.
>>>>>>>>
>>>>>>>>> Two things that make me doubt these are real status values at all:
>>>>>>>>> 0xffff82d04022a8af appears twice, 47 hours apart, for two different
>>>>>>>>> banks (10 and 17). And all timestamps are congruent mod 15 seconds,
>>>>>>>>> i.e. this is the poller hitting it on a small fraction of passes.
>>>>>>>> There's no question that the values are garbage. We just need to 
>>>>>>>> find out why
>>>>>>>> that is. As we have to explore all (remote) possibilities, first 
>>>>>>>> of all - you
>>>>>>>> don't play any games involving the XEN_MC_msrinject hypercall, do 
>>>>>>>> you? For
>>>>>>>> the immediate purpose here, and since ...
>>>>>>> No, I never used XEN_MC_msrinject hypercall on this host; it's a
>>>>>>> plain Debian trixie installation.
>>>>>>>
>>>>>>>
>>>>>>>>> I don't know where the read goes wrong.
>>>>>>>> ... I can't make sense of the behavior either, I'm inclined to 
>>>>>>>> suggest that
>>>>>>>> you add this hunk to your debugging patch:
>>>>>>>>
>>>>>>>> --- a/xen/arch/x86/cpu/mcheck/mce.h
>>>>>>>> +++ b/xen/arch/x86/cpu/mcheck/mce.h
>>>>>>>> @@ -79,7 +79,6 @@
>>>>>>>>     static inline uint64_t mca_rdmsr(unsigned int msr)
>>>>>>>>     {
>>>>>>>>         uint64_t val;
>>>>>>>> -    if (intpose_lookup(smp_processor_id(), msr, &val) == NULL)
>>>>>>>>             rdmsrl(msr, val);
>>>>>>>>         return val;
>>>>>>>>     }
>>>>>> Can you please replace this by
>>>>>>
>>>>>> --- a/xen/arch/x86/cpu/mcheck/mce.h
>>>>>> +++ b/xen/arch/x86/cpu/mcheck/mce.h
>>>>>> @@ -79,8 +79,18 @@ extern bool intpose_inval(unsigned int c
>>>>>>    static inline uint64_t mca_rdmsr(unsigned int msr)
>>>>>>    {
>>>>>>        uint64_t val;
>>>>>> -    if (intpose_lookup(smp_processor_id(), msr, &val) == NULL)
>>>>>> -        rdmsrl(msr, val);
>>>>>> +
>>>>>> +    if ( !intpose_lookup(smp_processor_id(), msr, &val) )
>>>>>> +    {
>>>>>> +        unsigned long lo = 0x555555555555UL, hi = 0xaaaaaaaaU;
>>>>>> +
>>>>>> +        asm volatile ( "rdmsr"
>>>>>> +                       : "+a" (lo), "+d" (hi)
>>>>>> +                       : "c" (msr) );
>>>>>> +
>>>>>> +        val = (hi << 32) | lo;
>>>>>> +    }
>>>>>> +
>>>>>>        return val;
>>>>>>    }
>>>>> (XEN) [2026-11-12 17:31:32.982] MCE: CPU2 bank 10 status 
>>>>> 0xffff82d0402409a3
>>>>> (XEN) [2026-11-12 17:31:32.982] MCE: CPU2 bank 10 -> 0
>>>>> (XEN) [2026-11-12 20:37:02.988] MCE: CPU2 bank 23 status 
>>>>> 0xffff82d0402409a3
>>>>> (XEN) [2026-11-12 20:37:02.988] MCE: CPU2 bank 23 -> 0
>>>>> (XEN) [2026-11-13 05:18:02.990] MCE: CPU2 bank 10 status 
>>>>> 0xffff8315c0010000
>>>>> (XEN) [2026-11-13 05:18:02.990] MCE: CPU2 bank 10 -> 0
>>>>>
>>>>> The sentinel values never show up; RAX/RDX do get overwritten, just not
>>>>> with the MSR contents. Against this build's xen-syms.map,
>>>>> 0xffff82d0402409a3 is softirq.c#__do_softirq+0x73.
>>>> We've discussed this again among maintainers, and despite ...
>>>>
>>>>>>>>> /dev/mcelog records match the log lines one-to-one (same banks,
>>>>>>>>> same order, all CPU 2), but carry status zero in every case. The 
>>>>>>>>> record's
>>>>>>>>> status comes from the second read in mca_init_bank(), before
>>>>>>>>> mcabank_clear(), so that second read returned 0.
>>>>>>>> Based on this observation, another thing you may want to try is 
>>>>>>>> extend the
>>>>>>>> existing hunk you have to
>>>>>>>>
>>>>>>>> --- a/xen/arch/x86/cpu/mcheck/mce.c
>>>>>>>> +++ b/xen/arch/x86/cpu/mcheck/mce.c
>>>>>>>> @@ -304,6 +304,17 @@
>>>>>>>>              if ( !(status & MCi_STATUS_VAL) )
>>>>>>>>                  continue; /* this bank has no valid telemetry */
>>>>>>>>
>>>>>>>> +        if ( who == MCA_POLLER )
>>>>>>>> +        {
>>>>>>>> +            printk("MCE: CPU%u bank %d status %#"PRIx64"\n",
>>>>>>>> +                   smp_processor_id(), i, status);
>>>>>>>> +            status = mca_rdmsr(MSR_IA32_MCx_STATUS(i));
>>>>>>>> +            printk("MCE: CPU%u bank %d -> %#"PRIx64"\n",
>>>>>>>> +                   smp_processor_id(), i, status);
>>>>>>>> +            if ( !(status & MCi_STATUS_VAL) )
>>>>>>>> +                continue;
>>>>>>>> +        }
>>>>>>>> +
>>>>>>>>             /*
>>>>>>>>              * For Intel Latest CPU CMCI/MCE Handler caller, we 
>>>>>>>> need to
>>>>>>>>              * decide whether to clear bank by MCi_STATUS bit 
>>>>>>>> value such as
>>>>>>>>
>>>>>>> Since 2026-11-03 the host runs Xen 4.20.5-pre (Debian
>>>>>>> 4.20.4+39-gf1e1321c87-0+deb13u1) with your two debugging hunks
>>>>>>> (intpose_lookup() removed from mca_rdmsr(), re-read in the poller) 
>>>>>>> and
>>>>>>> your "x86/MCE: reduce redundant code" series (both patches). In 7 
>>>>>>> days:
>>>>>>>
>>>>>>>
>>>>>>> (XEN) [2026-11-03 13:54:50.378] MCE: CPU2 bank 25 status 
>>>>>>> 0x8000001fe67e1163
>>>>>>> (XEN) [2026-11-03 13:54:50.378] MCE: CPU2 bank 25 -> 0
>>>>>>> (XEN) [2026-11-03 14:52:20.360] MCE: CPU2 bank 7 status 
>>>>>>> 0x8000000080000000
>>>>>>> (XEN) [2026-11-03 14:52:20.360] MCE: CPU2 bank 7 -> 0
>>>>>>> (XEN) [2026-11-03 20:01:20.264] MCE: CPU2 bank 25 status 
>>>>>>> 0xffff82d04022a8ef
>>>>>>> (XEN) [2026-11-03 20:01:20.264] MCE: CPU2 bank 25 -> 0
>>>>>>> (XEN) [2026-11-05 14:31:19.276] MCE: CPU2 bank 25 status 
>>>>>>> 0x8000001fe67e1163
>>>>>>> (XEN) [2026-11-05 14:31:19.276] MCE: CPU2 bank 25 -> 0
>>>>>>> (XEN) [2026-11-06 11:27:18.812] MCE: CPU2 bank 24 status 
>>>>>>> 0xffff832036a754c0
>>>>>>> (XEN) [2026-11-06 11:27:18.812] MCE: CPU2 bank 24 -> 0
>>>>>>> (XEN) [2026-11-06 18:26:48.671] MCE: CPU2 bank 7 status 
>>>>>>> 0xffff831fe6b154c0
>>>>>>> (XEN) [2026-11-06 18:26:48.671] MCE: CPU2 bank 7 -> 0
>>>>>>> (XEN) [2026-11-07 06:31:48.345] MCE: CPU2 bank 16 status 
>>>>>>> 0xffff8313f11d2010
>>>>>>> (XEN) [2026-11-07 06:31:48.345] MCE: CPU2 bank 16 -> 0
>>>>>>> (XEN) [2026-11-07 09:41:48.243] MCE: CPU2 bank 16 status 
>>>>>>> 0xffffffffffffffff
>>>>>>> (XEN) [2026-11-07 09:41:48.243] MCE: CPU2 bank 16 -> 0
>>>>>>> (XEN) [2026-11-07 21:32:17.875] MCE: CPU2 bank 7 status 
>>>>>>> 0xffff83203a5ea2d0
>>>>>>> (XEN) [2026-11-07 21:32:17.875] MCE: CPU2 bank 7 -> 0
>>>>>>> (XEN) [2026-11-08 06:25:47.633] MCE: CPU2 bank 16 status 
>>>>>>> 0xffffffffffffffff
>>>>>>> (XEN) [2026-11-08 06:25:47.633] MCE: CPU2 bank 16 -> 0
>>>>>>> (XEN) [2026-11-08 15:11:17.390] MCE: CPU2 bank 16 status 
>>>>>>> 0xffff82d040588f80
>>>>>>> (XEN) [2026-11-08 15:11:17.390] MCE: CPU2 bank 16 -> 0
>>>>>>> (XEN) [2026-11-09 07:29:46.980] MCE: CPU2 bank 16 status 
>>>>>>> 0xffffffffffffffff
>>>>>>> (XEN) [2026-11-09 07:29:46.980] MCE: CPU2 bank 16 -> 0
>>>>>>> (XEN) [2026-11-09 10:49:46.880] MCE: CPU2 bank 7 status 
>>>>>>> 0xffffffffffffffff
>>>>>>> (XEN) [2026-11-09 10:49:46.880] MCE: CPU2 bank 7 -> 0
>>>>>>> (XEN) [2026-11-09 13:09:16.822] MCE: CPU2 bank 7 status 
>>>>>>> 0xffffffffffffffff
>>>>>>> (XEN) [2026-11-09 13:09:16.822] MCE: CPU2 bank 7 -> 0
>>>>>> ... this it almost looks as if the first RDMSR is "skipped" 
>>>>>> altogether. The
>>>>>> changed debugging hunk might further confirm that, at which point I 
>>>>>> think
>>>>>> we need to assume that there is some issue with the hardware here 
>>>>>> (which is
>>>>>> already suggested by all instances being confined to CPU2).
>>>>> So the first RDMSR isn't being skipped after all.
>>>>>
>>>>> Still puzzles me that the full hardware replacement in October changed
>>>>> nothing, if this is CPU-specific.
>>>> ... this being pretty much inexplicable (albeit aiui it's still only 
>>>> a single
>>>> system where you observe this), we don't really see what else we can 
>>>> do on
>>>> the software side. You may now want to talk to AMD.
>>>>
>>>> One further thought was raised for the software side, though: Did you 
>>>> ever
>>>> run plain Linux (under comparable load) on this hardware? If not, 
>>>> could you
>>>> maybe try to, to see whether similar artifacts appear there?
>>>
>>> Thank you, Jan -- and thanks to the other maintainers for discussing
>>> this. I really appreciate the time you've put into looking at it.
>>>
>>> Two updates:
>>>
>>> We have now upgraded a second host to 4.20 and see exactly the same
>>> behaviour there: garbage values on the first read, 0 on the re-read,
>>> CPU 2. So it is no longer a single system.
>>>
>>> While searching around, I found several reports that look closely
>>> related, all on Zen 3:
>>>
>>> https://forum.proxmox.com/threads/184025/
>>>   Ryzen 9 5950X, same cpuid (0x00a20f12), same mcgcap (0x11c),
>>>   status values such as 0xffffffffffffffff and 0xffffffff980d9d10,
>>>   with the kernel reporting "Bank 27 is reserved" / "Bank 18 is
>>>   reserved".
>>>
>>> https://github.com/8do-abehn/lab/issues/435
>>>   Three Ryzen 9 5900X hosts. Five events on five different banks, all
>>>   reported as reserved, four of them carrying the identical status
>>>   value 0xffffffff89c0b000, with Error Addr, IPID and Syndrome all
>>>   zero.
>>>
>>> That last one matches what I saw with 0xffff82d04022a8af appearing for
>>> two different banks. In all those cases Linux recognises the bank as
>>> reserved and logs it; it doesn't act on it.
>>>
>>> On your question: we have run plain Debian on this hardware and never
>>> saw any problems there.
>>>
>>> One practical question. Would you consider the re-read hunk acceptable
>>> to keep running in production for now?
> I wouldn't call doing so outright risky, but anything like this cannot
> really be answered without first understanding what's going on. Which ...
>
>>> Peter
>> Right after sending that, I came across a patch on linux-edac from
>> 2026-11-07 that explains the mechanism:
>>
>>    [PATCH] x86/mce/amd: Don't poll unpopulated SMCA banks
>> https://lore.kernel.org/linux-edac/20261107111211.578991-1-zakbrightonknight@gmail.com/ 
> ... we're now a fair bit closer to. Albeit I still don't see why it would
> only ever be CPU2 where this issue is seen. From the description there,
> (at least) all secondary threads should exhibit the same behavior.

I can't find an erratum matching this description in the Revision
Guide.  But that doesn't mean much; AMD are rather slow at keeping their
docs up to date.

It looks suspiciously like the STATUS regs are wired into a bus they
shouldn't be on.  There's clearly some other trigger seeing as it
started after an update.

The fun part is that this is probably a vulnerability.  Your system,
Vermeer, supports encrypted VMs, and we're clearly getting instruction
stream contents amongst other things.

~Andrew


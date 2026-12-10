Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29785606A682
	for <xen-devel@archiver.kernel.org>; Thu, 10 Dec 2026 18:04:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=citrix.com header.i=@citrix.com header.a=rsa-sha256 header.s=selector1 header.b=S6BpLWAo
Received: from list by lists.xenproject.org with outflank-mailman.1522617.1709747 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbiVB-0005g5-Vq; Thu, 10 Dec 2026 18:04:21 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1522617.1709747; Thu, 10 Dec 2026 18:04:21 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbiVB-0005fy-SV; Thu, 10 Dec 2026 18:04:21 +0000
Received: by outflank-mailman (input) for mailman id 1522617;
 Thu, 10 Dec 2026 18:04:20 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <andrew.cooper@citrix.com>) id 1xbiVA-0005fq-Ei
 for xen-devel@lists.xenproject.org; Thu, 10 Dec 2026 18:04:20 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xbiV9-0041iH-RU
 for xen-devel@lists.xenproject.org; Thu, 10 Dec 2026 19:04:19 +0100
Received: from [10.42.69.11] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <andrew.cooper@citrix.com>)
 id 6b1ae99b-2eae-0a2a0a5409dd-0a2a450ba2ce-18
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 19:04:19 +0100
Received: from [40.107.208.59]
 (helo=PH0PR06CU001.outbound.protection.outlook.com)
 by tlsNG-42698a.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <andrew.cooper@citrix.com>)
 id 6b1ae9a1-b7e8-0a2a450b0019-286bd03b4ea8-4
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 19:04:19 +0100
Received: from CH8PR03MB8275.namprd03.prod.outlook.com (2603:10b6:610:2b9::7)
 by SA3PR03MB7186.namprd03.prod.outlook.com (2603:10b6:806:2f5::6)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Thu, 10 Dec
 2026 18:04:06 +0000
Received: from CH8PR03MB8275.namprd03.prod.outlook.com
 ([fe80::a70d:dc32:bba8:ce37]) by CH8PR03MB8275.namprd03.prod.outlook.com
 ([fe80::a70d:dc32:bba8:ce37%4]) with mapi id 15.21.0688.013; Thu, 10 Dec 2026
 18:04:00 +0000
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
 b=p82QI4T53UUKawb02oBaAJcXHpiczDVr9cyNHWDSM07j/T0fbCHCJN9Y9riDyDDULi7zAk6CEV6vBa+mW3QbpXeo/YQmeIqxW85csk+j0PV+g3b1hbs3MrSD0ta106G/M2dTUHzJRmleQD5G91fs67cscwaUaeFqIqvnXcE8iFikvy37THjdCIQRjQXpjgjGPbMAe5QZ0jtHVZOKmMApnAOPhxuYn9+csP0dcOAqfJAt4YuFHxaC1t/Gfs+RzwZR2LQN7TwWR+iH4qvgpcfd8NSgIHe1FoHIZO4HrNO1uI8TmqYOJ3ArTs0h4P50XcX+kh9TRNwc6lsRCvUqc4uc2A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Ud/SQFGMVjzotqtQhIA2Vfro0mMGEJWZQvy+BvTsegk=;
 b=RTj9baz7qgaYvWBhP6l1Cg/pdNs4bGkoWJ3imW3UyIwsmu0OCw9KeFAbYbxGAjy35ROeoWu0u6/GSfPfx24NDKOHNJSljCy4KjQ37LdzCOi52OMns5QN2lPZ60+/t5T71amLbjOIwsiXE7v7+nIXAG5S5D0soigeFoLg5g2xMVK38mf6YYIAL8QeGfDUOApWIEzdC0fgOSaddC9EVOoVVeP9PEG6x9X6ROxorb1W9cRFcINVqFNTengnYPF2oyCLBEF4oXTGsHtg5E4esHt9Pg5jyYW95HmJZOfwqgJokzLFw3rUzoblNJ+OyHa3kFc1T+KQjCOfrHVGJCBJcCc5XQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=citrix.com; dmarc=pass action=none header.from=citrix.com;
 dkim=pass header.d=citrix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=citrix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Ud/SQFGMVjzotqtQhIA2Vfro0mMGEJWZQvy+BvTsegk=;
 b=S6BpLWAoGo/ubfh+HB3/ozAqDbLfXx/mphWHf8R1L/Fo/ONCWC/qd0UHT3VWTNKEXoBtKHY6qsDRP3IcEbYWUylU2Q5sv00thKlbACy9EskMqBavZqyob9ubvGn7bfaCpwfhrOhW7l8mStqIaEF27NVaHQrM8XuVuy3Y49ZNBeg=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=citrix.com;
Message-ID: <0748335b-3a95-4970-89a2-519781e4588c@citrix.com>
Date: Thu, 10 Dec 2026 18:03:56 +0000
User-Agent: Mozilla Thunderbird
Cc: Andrew Cooper <andrew.cooper3@citrix.com>
Subject: Re: Xen 4.22.1: CONFIG_LIVEPATCH=n with CONFIG_XSM=y crash
To: "dpsmith.dev" <dpsmith.dev@gmail.com>,
 Teddy Astie <teddy.astie@vates.tech>,
 James Dingwall <james-xen@dingwall.me.uk>, xen-devel@lists.xenproject.org
References: <axHLiID9QfpHFKlS@dingwall.me.uk>
 <1796333333.8631fc262581453bbf619ec5b2062170.1a23dcf6b21000c7df@vates.tech>
 <24694473-dbab-4bc2-b7b6-c0452b1cb791@citrix.com>
 <60b2261b-abe9-4d01-8e22-639ebe14aead@gmail.com>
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
In-Reply-To: <60b2261b-abe9-4d01-8e22-639ebe14aead@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: LO4P123CA0503.GBRP123.PROD.OUTLOOK.COM
 (2603:10a6:600:1ab::22) To CH8PR03MB8275.namprd03.prod.outlook.com
 (2603:10b6:610:2b9::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH8PR03MB8275:EE_|SA3PR03MB7186:EE_
X-MS-Office365-Filtering-Correlation-Id: e8551193-52cc-4767-8ca6-08df56e7f7bf
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|56012099006|11063799006|4143699003|18002099003|22082099003|261022105027099003|10067099003|261028144727099003|261026140227099003|261021123027099003|261009223027099003;
X-Microsoft-Antispam-Message-Info:
	O79I7bwPP17SYyYWRipQEiVk4QQIgYr7JcEw9G1ul+KAqU2wEVDLFm0kd9biB7fHNAoAnNjl72/XI53S+Hrlhpdo/76zwor5HMW81gcde8NoxNOOiPgxt/MKDovoF1K+RWPjVL5pxKpAwaknIlxMoHmd4VZCSkKHN0a91B6neEnEi5QnwUGy5kXgbSFA87KAUrfHzkq//xNTykVDt0HXG4NaYlvOWDl4INfxXRm1TAxfJHtq+4FGsFHDNErfY/gx6kB5iZ//UM+ZuFLM83e6YScV7VYcGMK9eIWNXBIDz5/9hjBudH93yePkMCzYvdUUKE5dGOOcHuQOCM9zss4JbgIV7dwF3V7BztJ5sQyK8qCsS7LBBm/SrDcRdd0E95RklQPikxxVN4fLSq5UJGtYpy1/EeSSmINFPXL4ySI8NOiBNZWVKfAbzd2vUNAEQFR9RYmEtKTmYxR6upyZAtUUiR1U378ENVskKT/ahjtdEJXnFduF756+0X7LtEsM9b4JcxWu6wqUJ9jSsBcdgqp81v1WjEfQPI08/uZ930Yh4h6kugGu98w1/NFF8tIkwtfGYWbCp460PHdOwxkiUBGRSMYaR1aRn2GGNiaKi0SvzYRzrFf1kvX82h8tfL0QH83v
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH8PR03MB8275.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(56012099006)(11063799006)(4143699003)(18002099003)(22082099003)(261022105027099003)(10067099003)(261028144727099003)(261026140227099003)(261021123027099003)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?Z0xwdjF0ZVB4MVc2UnIzREJXSHlBbUpjdEowZnc0TjlwczR6c1VDY3VtcFpi?=
 =?utf-8?B?cjNQWnBHYjVubkxpQXZ3NG12ZWFSNHNHNGxyS1FxS3RPelR6K3FHY1RwWU5w?=
 =?utf-8?B?d210N0hVMGRXc1Y4clR1MzcyQnlUTEdtWEJPY0Njd05jdjdBUmJJWk1CWU85?=
 =?utf-8?B?bFNmbCtSUGxENEswV2hsaUIrWTMxUm9yYjdOTXY4cHZTWS9hdFlJZUg2YWhr?=
 =?utf-8?B?Sk5WQTBmbTRrQURwS2V6NGxyWS8xMTlvWmtJRm1xc01PVzRaV0YrbnoyKy9B?=
 =?utf-8?B?NnA1ejE1cmlpbDM4N05IV2lZK0dSK09nSDZUYzVGakVET0swbERoYklYYnh2?=
 =?utf-8?B?ZGpOWmFxb2tHY2Nla2xnL3hnSlYrQTBIWGx6ZS9QMy9RdHA5S21WcEh5VkhS?=
 =?utf-8?B?Z0hwSWo5QzlhRW5hTFEvVTY3c2lBZmVZTEN0eXBNTXhnOWdvKzRIb3JGK1hl?=
 =?utf-8?B?QkpZRU5PbmtkclRwaHNVbldjTTF6NXN6aGlhMUk3L1BLZGlxVkdpbGVZc01F?=
 =?utf-8?B?VnJ0bnc1ckVQeUxScDFoRGgyVXd1T2N3Wk9ua3AxUUoxcEwreWRNV3BTRU53?=
 =?utf-8?B?K2kvNVU5ZnpDTnlFaE9nZEd2emk0QkxsUGZScG5OYjY1eVE1OThCTEtyWlJF?=
 =?utf-8?B?V1VzS05EMXVSSXNvNW9RaWdrT0J3VFQxZHdIQmxURDNtWkVXZjl4VStXcXN6?=
 =?utf-8?B?TG1xczgxSWp1S3V4ZDZVaHdtaGlTT3BLNGtEZ1lsV1BESENWM0FXTUxzWkY5?=
 =?utf-8?B?OGQwTzJ4NEtMRkVUZ2kzL2VFMUE2V1Q0TStGazhPblN3RTJVOHdDWkIwYTlm?=
 =?utf-8?B?VjRLcTNCR2pId2huVEtIUTVDUnFLMTI0Y0hQbEhNTmdYRHZUZUJTNHFrRG54?=
 =?utf-8?B?a2t3RjRycWJVZXRONFJWN0JxV3gvbmdRaXhpcHZKSDBKK29KTm5mMHBVMUph?=
 =?utf-8?B?Qmx1aUNRNXpXYmFtc3l1T2NDVU9NTUZCcWIrcWgzckdhTUwwY1RWVVY2Mk00?=
 =?utf-8?B?dXRHMFN0Z0NVbmFrQVdrT2Vlek5ZNWlPYTBaeWJXMlN1SW9ZVWhGdHRQMits?=
 =?utf-8?B?VVY4NFJ4bkVSNUJoaFNxN2R0WFdkMWxBRlFacGZOeTFERFZGaUdFUEpkRk5v?=
 =?utf-8?B?ZkdvY0MwYlc1bk55U0dyUFdCdlF1cDc0UDR2M1R0cGpmWnNCRGVmekJkUHpu?=
 =?utf-8?B?MTZDMXBJYVgwZXRlK2lsalF1dDM0SGJZNnVJZXowczVIK3Yzd2xhOHdoQkJj?=
 =?utf-8?B?bmxuSmVwclV5bXdGUVdlLzBvdU83aFNLNWpZbmJlbXJXQy95bjRtVWlCQ3Er?=
 =?utf-8?B?TkdJeEVXRzRDZEE0MUMvZFFGckpTcUFwNFVLekNxbis5S1VVVkFnZFJyVE5L?=
 =?utf-8?B?ZUlVWE05Q2lXRmx1cG5rbWF2MzhXOXNSS1NpZXU3LzYrcHB1R0ZkWSttbTls?=
 =?utf-8?B?Z1J4UlcxV2xqZ1NjR2dYMkMwbHY0Q2x3SWI5ZDNQR25KaGh6cUdZQ1QzUklx?=
 =?utf-8?B?alZBamdlcm9KWW9ta3IvZVlxdWxVb2Y3Nlp2ZVhTRzEyNHJFeG85NzMzOVl0?=
 =?utf-8?B?a3liRG1Cb0x2dXpDTWp0L0VsSjQ4L2xhb1lPSEtzVmxSdFVWdTJWUmZIR2sy?=
 =?utf-8?B?eXJzUDNNbzZTak1uTkV4TTRCOE5TWDVIVmxXVHE5V1EzTnp6N3lsbFY3Y1Z3?=
 =?utf-8?B?bVNQY05lOEpPNDRER2d5dXo2TS9WdUZzR0ZRK3g2S0hZOHQrTi9WUEluTlM3?=
 =?utf-8?B?SFRzWTI3U25ITVk5a3J3UkdnT3BNZk45bXlheVdtckdKOWpDYXoyQ29RL2gx?=
 =?utf-8?B?SEYra2Fnck50WVBmYzYrUEEzelJKZUtiRXNxVm9VQUEyTWNZZ3JwdEtFVmdu?=
 =?utf-8?B?NHNrMkptc01zTitaRkVOUHZicDcvY3kwQmk4c24vd2o5S3NoSkVuL1F2T3pt?=
 =?utf-8?B?WVduZ09jMTBpQTFrMXF6enFmazRaaU43cTExbTd3cE9ndjl0R2FvbHV1Qk42?=
 =?utf-8?B?eVVJZ3V6aUlqNU03QnJYVng3SThnL3pJbTVKeG5CeWZCTWtjcEhRMm56OVpM?=
 =?utf-8?B?WTNIRkNhNjEvd2VrWGZ1Uzc5MEppWjYxMmsxVTY4enI0UGIya0o0SWI5UXAy?=
 =?utf-8?B?cjljSHIyQkxhTy9pbW5iak9IVHpFSkhFZzkvR1RqbjAwZlAwTURDUXUyWldv?=
 =?utf-8?B?OW1TcDNGblJ3WFI2Z1JIakord3RSMEJoMVBjV05pNXg0OUZwQ09LbkoxQVJs?=
 =?utf-8?B?UnMwdzBaeGpCeFRmQzl3YmZ4UlF1YVRvNnU1WHlEYXJGZ1BZSS9TRWtDZVU1?=
 =?utf-8?B?TWRmRTZJWWFnZW9sWm5XYU9oOUZ3SURhT1BmYXBaQ09zNm9WUjlSWTVTRkwr?=
 =?utf-8?Q?D7l/bn0Fgd3q5V00=3D?=
X-OriginatorOrg: citrix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e8551193-52cc-4767-8ca6-08df56e7f7bf
X-MS-Exchange-CrossTenant-AuthSource: CH8PR03MB8275.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 18:04:00.5579
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 335836de-42ef-43a2-b145-348c2ee9ca5b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 9BeY9RO79OUqkFwW1SfGObojh0a8v5iP4clGWodOEIKXSxo5Pv8HGvbabzMS+4utPoJ0IJAyGxNQ0bj8J88am1AQXMkUQK/oqId9hseGZ8g=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA3PR03MB7186
X-purgate-ID: tlsNG-42698a/1796925859-1AEDE9EA-91227255/0/0
X-purgate-type: clean
X-purgate-size: 1636
X-Spam-Status: No, score=-8.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 10/12/2026 6:01 pm, dpsmith.dev wrote:
> On 12/3/26 4:50 PM, Andrew Cooper wrote:
>>
>>
>> To explain this for more than the 5s I did to Teddy, I agree with
>> Teddy's analysis that the "g" is probably the cause of this bug, with
>> the compiler deciding to manifest it as "r".
>>
>> The reason why the constraint is here is to tell the compiler that this
>> asm block references func.  This matters for optimisation when trying to
>> figure out whether func ends up ultimately referenced or not.
>>
>> But in this case I'm pretty sure it provides no information beyond the
>> [addr] "i" (&(func)) constraint, because that is a captured pointer
>> which means func must be considered referenced too.  Hence why I think
>> it's safe to delete the constraint.
>>
>> I am intrigued as to why your compiler tried to manifest the "g"
>> constraint in a register, but it is a valid transformation of the asm()
>> statement as given.
> Just stumbled onto this looking for another thread, as I wasn't
> copied. I ran into this with 4.21 and implemented a quick fix. AI
> analysis claims this was an issue specifically for GCC15, which seems
> plausible as I was in the middle of upreving OpenXT to build on new
> distros and was not the only GCC15 issue I ran into.
>
> Will there be a bug fix coming that can be back-ported to 4.12?

https://xenbits.xen.org/gitweb/?p=xen.git;a=commitdiff;h=2bf7118ea80ad18452a3d56dec2a12204eedb98c

Current top of staging, as it happens.

The bug is latent before 4.21.  Prior to that, the macro was in a
different header, but backporting shouldn't be hard.

~Andrew


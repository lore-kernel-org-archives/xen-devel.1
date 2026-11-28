Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC2B4606A31C
	for <xen-devel@archiver.kernel.org>; Sat, 28 Nov 2026 19:09:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=citrix.com header.i=@citrix.com header.a=rsa-sha256 header.s=selector1 header.b=vu/QCqgD
Received: from list by lists.xenproject.org with outflank-mailman.1506682.1700225 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xXNnX-0001IK-JS; Sat, 28 Nov 2026 19:09:23 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1506682.1700225; Sat, 28 Nov 2026 19:09:23 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xXNnX-0001IC-FI; Sat, 28 Nov 2026 19:09:23 +0000
Received: by outflank-mailman (input) for mailman id 1506682;
 Sat, 28 Nov 2026 19:09:22 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <andrew.cooper@citrix.com>) id 1xXNnW-0001I6-75
 for xen-devel@lists.xenproject.org; Sat, 28 Nov 2026 19:09:22 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xXNnV-00H11j-4b
 for xen-devel@lists.xenproject.org; Sat, 28 Nov 2026 20:09:21 +0100
Received: from [10.42.69.1] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <andrew.cooper@citrix.com>)
 id 6b0b26b7-2eae-0a2a0a5409dd-0a2a4501df78-20
 for <xen-devel@lists.xenproject.org>; Sat, 28 Nov 2026 20:09:20 +0100
Received: from [52.101.57.30]
 (helo=BN8PR05CU002.outbound.protection.outlook.com)
 by tlsNG-d62444.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <andrew.cooper@citrix.com>)
 id 6b0b26df-5bcc-0a2a45010019-3465391e32bc-4
 for <xen-devel@lists.xenproject.org>; Sat, 28 Nov 2026 20:09:20 +0100
Received: from CH8PR03MB8275.namprd03.prod.outlook.com (2603:10b6:610:2b9::7)
 by SA0PR03MB5481.namprd03.prod.outlook.com (2603:10b6:806:b4::19)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.7; Sat, 28 Nov
 2026 19:09:17 +0000
Received: from CH8PR03MB8275.namprd03.prod.outlook.com
 ([fe80::a70d:dc32:bba8:ce37]) by CH8PR03MB8275.namprd03.prod.outlook.com
 ([fe80::a70d:dc32:bba8:ce37%4]) with mapi id 15.21.0662.007; Sat, 28 Nov 2026
 19:09:16 +0000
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
 b=ONsubJrJsM5Awf0yY9zaz+yTLIuLeThBGM7kIumnE9sfDXtAYvWmJQFNQViZALmrS/Fu/SiDZUibz91JMHKrXgGpW9BYBdKUOIDJFMdSGJKu0hAt3vj10u2SjIOKHaDvOim7oOBLgOKGri+1N6wNUkqHa7Ruxhx958Pnoq367JV0CAL6nzUttkNOJyCjZLIGL33vnKWyb++KYCYgLwBVG8IbZEFGnEtpOsItlr+gRWGfaTjfS4U4sHoTM2Vx8CIPlvZvz5g+UQcwd5f9/wXOH3w1VAhT/HL2VLigZ9D56xQE/G3EwhHF70lzC4etfha8FGfAmwjURzORLyJcY3qmwg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=YLzionL5hU/zgC5FOYZBf30yxE9qTYEB5mbN1IWXOGw=;
 b=PYfFm9L0el+vVdTq8zou9N+RpIOitxXPzgeHgPQIDG4qRj3d2z2wE+ZoW79Rldub7Aivr3RYay8riQYWNclG2S57L6C736qDB5tp5XHeoqmFSvsgZ9LygG3NNAeYE89J3P99LRi9UKxOG892VpeR77CzikQQu7pP6sRlJVUL0nMYP+rVaDqrdpPQpAmSZEITP2DsM9/YwyA2GdbP/8qAgOpzu8c4430wOzja3NDn7LMbEikdHYsg+fFcRQZmrDYbDCQHe2FPGROP+640CUBSRJMOoUpkJt+7SsraDEdz61DjDyf5/IikNLs5ZEA3qSCfvm4P4EJ8y66cfR30V7FvIQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=citrix.com; dmarc=pass action=none header.from=citrix.com;
 dkim=pass header.d=citrix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=citrix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=YLzionL5hU/zgC5FOYZBf30yxE9qTYEB5mbN1IWXOGw=;
 b=vu/QCqgDt0VoDv4aqde5CnNmqtM+j9DGFJXWNvUSvSp4Ai+jFzZ4Litd/J/iv7DvSR++8Z39l/MqjMeEeUykaFLgFGisZcu6JyEnIjjq45MMVTOGxd5+2e0aSkkJXiGBTr1OAwBc26OxZrZCrU9AuksXGYzTZmEPKYuhunkNIHE=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=citrix.com;
Message-ID: <ba16c9af-f04c-403a-8409-beefbdc3de56@citrix.com>
Date: Sat, 28 Nov 2026 19:09:13 +0000
User-Agent: Mozilla Thunderbird
Cc: Andrew Cooper <andrew.cooper3@citrix.com>, sstabellini@kernel.org,
 "Orzel, Michal" <michal.orzel@amd.com>, bertrand.marquis@arm.com,
 julien@xen.org, Volodymyr_Babchuk@epam.com, stewart.hildebrand@amd.com
Subject: Re: [RFC] xen/arm: guard pages and overflow detection for vCPU stacks
To: =?UTF-8?Q?Gabriel_Quint=C3=A1ns_Souto?= <gabi.qs.mail@gmail.com>,
 xen-devel@lists.xenproject.org
References: <CAJ9nuZRFa+Tb1oMbAFGz=WV6=JOBkSoiDEOpX3hSNQVqoDARFw@mail.gmail.com>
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
In-Reply-To: <CAJ9nuZRFa+Tb1oMbAFGz=WV6=JOBkSoiDEOpX3hSNQVqoDARFw@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: LO6P265CA0015.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:600:339::8) To CH8PR03MB8275.namprd03.prod.outlook.com
 (2603:10b6:610:2b9::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH8PR03MB8275:EE_|SA0PR03MB5481:EE_
X-MS-Office365-Filtering-Correlation-Id: cd007162-4ae1-4a7a-ee01-08df4d831917
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|376014|366016|1800799024|10067099003|11063799006|5023799004|56012099006|261021123027099003|261102123227099003|261021121427099003|261102124227099003|261026121527099003|261022105027099003|261026140227099003|261028144727099003|22082099003|18002099003|261021135927099003|6133799003;
X-Microsoft-Antispam-Message-Info:
	eQJdxNUln42buwzEsCwqjdhmwxLMoQP0Uwn2Y2huyaiuzFYL12GlVUD92qyxygfp4b5YJeA75fnp3mtKNk4FrROuh+3n4SZ6HfskfSLd8fqZyFymXt0kX5WrfpfSIYEoFvBj19cnCeS6lNt/zhlGdR3KEw3J18kjo3pmmgVxWxd+PK7HALTlPR3WTyqem4ecqLZyAvDZu7NFfW+yl+7bI4Dsr8Ffrm3vowApNpRoG9gCFCj/KOyyPzzxJTm6cpEEYGPGkHq9VBtAf8PfXVP1G4f/wIUy9DNiheU9OdiEMd462o4Rdz8rp/SQgg/WZjzO9iw8UBG2qMp9UYiYZIGOwrRwuRK0i3GdRcH7V9k3EHMCJgqZNcg6UbbMJL/qwo+ocEfMX3JpSHt14xq9Yv0qoZGeZqNrYThAWPGi2ScMNFKio4SnwOUfpJ2Z9gB/EIy1pQfPWByARREv9KYI9blHyNShjP7gjwaL7D0mI7rOhqtdp66K/SUHwoHzm4zECNkC1CrZHJAH8c7wchDkYquKO01daADh3U/dtrvNjOtjh1I6tzs3j2jqNmG1S0QAyPmaWBmNjSGIUFQriEC/ozcCVjYEGIY42rgrxRr7WIkKj+PQ/fxZ5c1rlnG+AY6+tXXGyrplc/ZfIhkwf3NXBqLxdSBmuXFId/VTj8Wg7Xs1208=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH8PR03MB8275.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(376014)(366016)(1800799024)(10067099003)(11063799006)(5023799004)(56012099006)(261021123027099003)(261102123227099003)(261021121427099003)(261102124227099003)(261026121527099003)(261022105027099003)(261026140227099003)(261028144727099003)(22082099003)(18002099003)(261021135927099003)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?TXlYWlRzbVlJZVFveGhDNytSN0V1dmpLaDdUQ1p1cDhLSlZNQnl2SVJ2aTRZ?=
 =?utf-8?B?ZFZjNEtJTDl6ZVZ6YTFFeUcydDNOaFJ5WEVMMkhLakpBUFdvQ09wQWFmZTFB?=
 =?utf-8?B?TDRubVRHNFpRVXREMFV3Y040WUNwWDBScHlXVVZ2RW55alJXL3FnR1RsamY0?=
 =?utf-8?B?UHhFbk9CakxDQm51WmM4anVQckpKRGMrWG8zbnFuQ2JEZlU1Q3Y2dklDWUZl?=
 =?utf-8?B?alNycmJYU0NteWxXUlF3OFRTK2NEMHkza0hQVVRtbU8rS3gyWUhVUTcwVHRT?=
 =?utf-8?B?cWx1OVlNcFMvYzdVb3QzcWhkWC85ZXp2MnNXeHhuSFZLc0xXaWd4bFRtV28y?=
 =?utf-8?B?WW5VMExHNFEzWWs3SWY3bkZLckE4a3k5U1pJQ3ZOY2dZSDNqMGxNN0tEM3U2?=
 =?utf-8?B?SklTMVJtNExzdWJTVGE2Wld6TWIzUGd0QXYwaHZLZmJJM1NtWkRSc2xLUXdE?=
 =?utf-8?B?SnRINVhIbFdCVkxKYlRIVVA1anhxT0F3ZW9ZVm9mMTZLQ0pIQWxhUHFnRlRy?=
 =?utf-8?B?bHpqRHFkWmRhZ0JUQThTaFdlYlhBSHJCQy9haGgxUjV1OE85UzBHYlhqVU44?=
 =?utf-8?B?dkNEZUNsaTM2bU9yT3JNL3M5ODlIelR0R1VUcWFvNTlId2lFeUNyM0FnQXZE?=
 =?utf-8?B?ZjYydDFtNkUySXB4SWFjTEIvYS94UDc1N1l2eHhMbExMdkhqWXd3L1VHTlly?=
 =?utf-8?B?bm1VZEFwSmJlaDlUMlNBdUVKVHhacTFWTWx0a1dabkFVbVFwNWxFZVdPbjR3?=
 =?utf-8?B?cUh1S0lRV1N1bGd5TjNOU3pRalA2WTk1Qi93TlZPY21vRXpsaGxwMnZXTXhI?=
 =?utf-8?B?VEJ1ckFIMk5Vdk9IaHlNKzNHZ0MyQmxoSkh4VVFyWHBWRzJDYlpseHVkTEZu?=
 =?utf-8?B?L0JOZHd6cXkrdUh6ZzJaaGR5ZEVpMmNIZVlFb3FNcmZsMzRBdTNRMHI2U2Vx?=
 =?utf-8?B?MnZrczFHRGpDeFVMcStRZkF0ZEZ6Vnp2emZnNzFuZ2ladHNnZGx4eXhsWElJ?=
 =?utf-8?B?WWxJdm9Yb0pPakhORXBPZExGVDVaVGNUSlF6YnAyR3ZENHRPeVJWeTdlYy9Z?=
 =?utf-8?B?ei9NM1lsNWhtOThlN29FVW5yc0pFSVIrbmZYa1l6OEVIRzl0TTdEVVB0WE1K?=
 =?utf-8?B?d25ETDVIL3MycDlmZmZYWnA1OUwwS3FmN1JoYnhNL2RCOENFNHhsdHY4RFNt?=
 =?utf-8?B?SE1rQVB3ckRsUFBHdXJlVnliakJLeThLMEZaWlVieFZSM0dvb1JpaHQ4bkJK?=
 =?utf-8?B?R0I5ZSsxbElOWGlnSWxYNUNJZTZtU2MrdTB3SURLVlpHZ0plZWJMWTVyYkhB?=
 =?utf-8?B?UEZCeXBHWUt4WXg5OW5Vd0ZER0QzR0JpV3ZVRlV2cmFZdWdqc0RoeEdmcjIv?=
 =?utf-8?B?VlFoSEVBWGE5OVRMOEE3WnZkOUNwdG1wNzFDR05OcFQybDY5VkhYaVEvc2Zk?=
 =?utf-8?B?UGhucTVjR3U5WWxSNFk3THZsdDJwOXpLd2pGUm5rR2RDNTBneVhPV3JDMnNL?=
 =?utf-8?B?RlR1ei9HZmxGZFBkbithdzBOUmZoN29RVjNmc3JTY0pkeGVhYmZaMC8rb0I1?=
 =?utf-8?B?a2c4b0dFdjdBN3VtMXhJS3V3SEdiQkRUWjBFbGY3L0NkNmszUXRVWm95WGVC?=
 =?utf-8?B?ODFFeUh5aWFUOWxBMDJtcUxiWFhLY0tBdVFlRm82dGxQdnlwcytQZ3VybTVw?=
 =?utf-8?B?d1FYYlpwRzFORjE0eG8xWGpScUcraE40OHFveURKRUVyOHlzQW5YdmF1R3Js?=
 =?utf-8?B?ODhYeTB3azR0Y0txWC9raUZ6NjBFaDFwaXJ1WUVjRU94OVhkMDFwV0tvck1Z?=
 =?utf-8?B?OGhLRFNORzkyT1N2bmNibkRRWEI1emRrN1o0TGh5aEFHWmtyaGRLVWl2ZjNJ?=
 =?utf-8?B?dXd1MjF6NlZaOUJ4N0VpL0ZMZDNuR21aU0FHdFl1QlRVU2dUb2U1Mk5wR0VC?=
 =?utf-8?B?eVZHV0tiQXZUc09STFE1Y053cmJITlhOODBZeHhiM2FHc2ZDd3JvYlhETTNu?=
 =?utf-8?B?T3hLbkg2ZDRDVm1SaW1CVUEzSWNhUjhLaGF0UDFFMnYxelk3dUx6UTg0WGpN?=
 =?utf-8?B?MEdVQjBkR2N6K2JSREFObkhBK0dBdTdUNkt1Q1R5RWkwS2Rhd0J1c0dXYkxU?=
 =?utf-8?B?YTFUbjJ2azQ0emFqRitqbFlRY2djQ2c4U2xlUmx4L2lRUHloNlNjZ1FDWXZW?=
 =?utf-8?B?VnhqT3dDUW1rQXl5Vm5EYUtnaDU4bk4ra3ZacWhZZHV3ZE9JUXNXRU1LSVFh?=
 =?utf-8?B?YWNQMGhYMzJVNHlzakNOOThiTTZTRXZmNi9DeDlMcUxMM1g1aDZmYTRsZWdC?=
 =?utf-8?B?a0FjeCtRYjlOQXNucWQ4bkh1ZU9XSGtyLy9lTEl3REh6N1RwMUtRaTJoQ093?=
 =?utf-8?Q?7GWGR17jAd/jHT2Y=3D?=
X-OriginatorOrg: citrix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: cd007162-4ae1-4a7a-ee01-08df4d831917
X-MS-Exchange-CrossTenant-AuthSource: CH8PR03MB8275.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Nov 2026 19:09:16.7780
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 335836de-42ef-43a2-b145-348c2ee9ca5b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Alh3UQQDa9FGfn0uoq7JLlOLQs1DhvMCcbvDh5UfsBlSRgn2XRZ6MRiFSQu8S/ACgOe8HpTevuy+A3yGYNWhHm4bh1ouSagqIW6oXAOtuNw=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA0PR03MB5481
X-purgate-ID: tlsNG-d62444/1795892960-4CF505FD-46987748/0/0
X-purgate-type: clean
X-purgate-size: 4813
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_SANE_1 autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 28/11/2026 5:58 pm, Gabriel Quintáns Souto wrote:
> Hi all,
>
> In the "Stack checking on Arm" thread [1], Julien suggested, and
> Stefano agreed, that we eventually want stack guards on Arm. As far
> as I can see in current staging, nothing like this has landed yet.
> This is complementary to the stack protector work [2].
>
> I'd like to work on this, and agree on the approach before writing
> patches.
>
> Proposal:
>
> Part 1: vCPU stacks in the vmap area, with a guard page
>
>    arch_vcpu_create() keeps allocating STACK_ORDER physically
>    contiguous pages, but switches from alloc_xenheap_pages() to
>    alloc_domheap_pages(). It then maps them with __vmap(), asking for
>    an alignment of 2 * STACK_SIZE. The vmap allocator always leaves
>    at least one unmapped page below each allocation, so every stack
>    gets a guard page right below it.
>
>    The physical layout of the stack is the same as today. Only the
>    virtual address changes. get_cpu_info(), show_trace() and
>    guest_mode() mask with STACK_SIZE, and they keep working because
>    the stack is still STACK_SIZE aligned.
>
>    cpu0_boot_stack is only used until start_xen() switches to idle
>    vCPU 0, so it stays as it is.
>
> Part 2: Overflow detection on arm64
>
>    On its own, a guard page turns an overflow into a recursive data
>    abort, because entry.S pushes the frame on the same stack. I would
>    follow what KVM does for the nVHE hypervisor [3][4]. Because the
>    stack is aligned to twice its size, bit log2(STACK_SIZE) of SP is
>    clear while SP is inside the stack and set once it has dropped
>    below it. In the EL2h vectors, I'd test that bit before saving any
>    state and without clobbering a GPR. On overflow, the handler
>    switches to a small per-CPU overflow stack and panics. Traps from
>    the guest go through the lower-EL vectors and start on an empty
>    stack, and therefore skip the check and get no extra overhead.
>
>    The bit test is the only reason for aligning to 2 * STACK_SIZE
>    rather than just STACK_SIZE.
>
>    Part 1 already covers arm32. For this part, I'd start with arm64
>    and look at arm32 afterwards.
>
> So far I've looked at what could break with a vmap'ed stack.
>
> virt_to_page() only works on directmap addresses, but the only place
> that uses it on a stack address is the free_xenheap_pages() in
> arch_vcpu_destroy(), and that goes away anyway.
>
> I didn't find anything that hands the physical address of a stack
> buffer to hardware or firmware. Even if there were, the allocation
> stays physically contiguous.
>
> On arm32 each CPU has its own root table. prepare_secondary_mm()
> copies all of CPU0's entries into it (except the domheap ones). The
> vmap area is below 1GB, under a second-level table that all CPUs
> share, so a stack mapped after the copy is visible on every CPU.
>
> Two things I'd like your opinion on:
>
> -  Aligning each stack to 64K costs up to 32K of extra VA per vCPU.
>    The 1GB arm64 vmap area then fits about 16k stacks, shared with
>    ioremap and the other vmap users. Is that acceptable, or would you
>    prefer a dedicated region?
> -  Always on for MMU builds, or behind a Kconfig option?
>
> If the direction looks fine, I'll send part 1 first, and part 2 as a
> separate series.

I'm the last person to work on the x86 stacks, but I'm not terribly
familiar with the ARM ones.  Apologies if I've overlooked anything.

ARM uses a stack order of 3, meaning 32k stacks.  It has been this way
since the very outset (2b36ebd4a2f), having been copied from x86.

On x86 we fit 8 separate stacks (of differing size between 1k and 8k)
into that space, but ARM appears to have no such subdivision within it. 
32k is almost certainly overly-large for what Xen needs.

ARM does have a cpu_info block but this was also copied from x86 in the
same commit.

For historic reasons, the x86 register normally used as the thread-local
pointer (%gs) is owned by PV guest kernels under Xen.  This is why the
stacks have an alignment requirement on their size, so the ANDs and ORs
in get_cpu_info() can work with nothing but the stack pointer somewhere
within the designated stack.

AIUI, ARM always has a good TPIDR_EL2 so does not actually need to copy
the same trick x86 uses.  In fact, ARM's get_cpu_info() should probably
be simply:

    return (void *)current->arch.stack + STACK_SIZE - sizeof(struct cpu_info);


which removes all alignment requirement I believe.

Anyway, you can probably use an order 2 allocation and make one of those
pages be the guard page, for a 12k stack.  That gets you your main stack
and safety stack in the same space as the stacks currently occupy.

~Andrew


Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09EA1606A31D
	for <xen-devel@archiver.kernel.org>; Wed,  9 Dec 2026 12:02:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=citrix.com header.i=@citrix.com header.a=rsa-sha256 header.s=selector1 header.b=famYGvi4
Received: from list by lists.xenproject.org with outflank-mailman.1519349.1707773 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbGNE-00072b-9j; Wed, 09 Dec 2026 12:02:16 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1519349.1707773; Wed, 09 Dec 2026 12:02:16 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbGNE-00072U-6x; Wed, 09 Dec 2026 12:02:16 +0000
Received: by outflank-mailman (input) for mailman id 1519349;
 Wed, 09 Dec 2026 12:02:15 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92) id 1xbGNC-00072O-TR
 for xen-devel@lists.xenproject.org; Wed, 09 Dec 2026 12:02:15 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xbGNC-00GoD0-34
 for xen-devel@lists.xenproject.org; Wed, 09 Dec 2026 13:02:14 +0100
Received: from [10.42.69.12] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <andrew.cooper@citrix.com>)
 id 6b19433e-bab6-0a2a0a5309dd-0a2a450cc40c-38
 for <xen-devel@lists.xenproject.org>; Wed, 09 Dec 2026 13:02:14 +0100
Received: from [40.93.195.39]
 (helo=SN4PR2101CU001.outbound.protection.outlook.com)
 by tlsNG-d25034.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <andrew.cooper@citrix.com>)
 id 6b194344-f479-0a2a450c0019-285dc327f090-3
 for <xen-devel@lists.xenproject.org>; Wed, 09 Dec 2026 13:02:13 +0100
Received: from CH8PR03MB8275.namprd03.prod.outlook.com (2603:10b6:610:2b9::7)
 by MW5PR03MB6960.namprd03.prod.outlook.com (2603:10b6:303:1ab::6)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Wed, 9 Dec 2026
 12:02:08 +0000
Received: from CH8PR03MB8275.namprd03.prod.outlook.com
 ([fe80::a70d:dc32:bba8:ce37]) by CH8PR03MB8275.namprd03.prod.outlook.com
 ([fe80::a70d:dc32:bba8:ce37%4]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 12:02:08 +0000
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
 b=LOeau5u4BwF2UXMdKQFkbFQvWF1scMryiCym/b99UNx6VW+WPz19h9UFYy9UnFVX8KvvNz68B1/CuqTHYtD10wAo8veKgahwB0o0hX/FgbFyTvcJpdvjGPqAOdugCWwHdD7jtQ6V11mbkL/R+tsOLXpC0PrwmuKwfcjT8RgdvWnKbWezh7f4lR4BYzgdZgA6bSC4k9xu26t3/+Qpzzmxmn7odCYaI7+Es2ctEiiaaNAj43tzkyRhkzw0CX/630kllhHVO6eXBxPIof802nKnXvqtCW+eWhAN4zxyQ1oioOSTjRZ2fmvWW+of2We6GF4XEarv94DpZqpNGj9PQ0yqoA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=aUgEi5bgEsRIrf2tQk5LP4CP/KdoXwy1iSh1nVFCe6k=;
 b=n1rjAjMFVnta3mHTn8QoKVh5aAVVbYzzliFuzXKXvxpWtJ1goO58fUHf/fgsoY6FYF+/95xfqLVqiXvBqEFEXzOcbnwHs80ccY5WgeFX+KmHq/KhijAWZ99nX2Pnx7W92bthmR2bBudN7ngFsQ2mwmNrRg3Pw3qVSMlM6oebKIXZm8+OenXvCiNZWbN26D5r+mIs/Ck/vn1+AnOsWZ/xoP5ach907ueJau3EgKZCQHzBEpnjmiUW8KOVPhp6GbIhCUhINpVdOXVGdXRq//z5O5pR9c92KzwmscxSCcksc+hwmzV678Ov63XnX8NtmxKb/Ay6gw3uKSnhxcR46K6R0Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=citrix.com; dmarc=pass action=none header.from=citrix.com;
 dkim=pass header.d=citrix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=citrix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=aUgEi5bgEsRIrf2tQk5LP4CP/KdoXwy1iSh1nVFCe6k=;
 b=famYGvi4Gfgml3+TWxTFWrZYkYMTgIF0qbV4KcXClHRpFRlChm/71bRy0gPXTkNhUTk5ddOz4fK6YcRzCU76jyPvM/GM++vNrJ7txsJyC0nLiryKVIx45sbKNm1bEALpji4NgeMTz9V0KI95vAFK7+VjwtiQ1x7oD+An/SS05sk=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=citrix.com;
Message-ID: <5d7ef959-3c96-4960-9a84-97fe05bca003@citrix.com>
Date: Wed, 9 Dec 2026 12:02:04 +0000
User-Agent: Mozilla Thunderbird
Cc: Andrew Cooper <andrew.cooper3@citrix.com>,
 Baptiste Le Duc <baptiste.le-duc@vates.tech>,
 Alistair Francis <alistair.francis@wdc.com>,
 Connor Davis <connojdavis@gmail.com>,
 Anthony PERARD <anthony.perard@vates.tech>,
 Michal Orzel <michal.orzel@amd.com>, Jan Beulich <jbeulich@suse.com>,
 Julien Grall <julien@xen.org>, =?UTF-8?Q?Roger_Pau_Monn=C3=A9?=
 <roger@xenproject.org>, Stefano Stabellini <sstabellini@kernel.org>
Subject: Re: [PATCH] xen/riscv: drop the assembler flavour of ASM_EXTABLE()
To: Oleksii Kurochko <oleksii.kurochko@gmail.com>,
 xen-devel@lists.xenproject.org
References: <20261209114847.95344-1-oleksii.kurochko@gmail.com>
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
In-Reply-To: <20261209114847.95344-1-oleksii.kurochko@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: LO4P265CA0158.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:600:2c7::17) To CH8PR03MB8275.namprd03.prod.outlook.com
 (2603:10b6:610:2b9::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH8PR03MB8275:EE_|MW5PR03MB6960:EE_
X-MS-Office365-Filtering-Correlation-Id: 126596c6-aed7-474b-242c-08df55ec4010
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|376014|7416014|366016|23010399003|11063799006|56012099006|18002099003|22082099003|261022075727099003|261028144727099003|261021123027099003|261026140227099003|10067099003|261009223027099003|261022105027099003;
X-Microsoft-Antispam-Message-Info:
	U9OUZJD8mEqUOuguACsshtxnFqzeawZ4jAR+t4mBlr/8VG0m7Ql2BogamW77fgq95+1S1av4BC9SFPQZTdc+kTvCF8nV1guOf+qsU1JJYSNiH7ZX4uIFkgaG8HDz4z9xR4m5OaWFYCFD66VBwKgki3T2alE4XUrUahISgaR/Ls08LYt4oWxTKJr3aDKoDLPdKy13mdRHaPnKLEzEL4bytz2k0bDgj1hfW9Tpdon5kGDf/uwjmnj99FEJH1iirJQc9Nym+4l60cHRtBqWjGIqy0X8yiA3tWzAJLLCceJ0fnUtUP8VurLalYTpMKfOoKEsTEEmOC81sfcSxXRxLgODRWEoZWOhvEuhNiGy1IxsAU2F1LyyxQl2mz06GHlSD7MGD4j4b5I2eEMHfvw+RR9FKoJOENyq5x6UMfg5E30kX+HBOHbig4lX6b/oCVstBpxc2ErFbInYxVkM4/iS8b3KzlL8WNwS+RbbLmfo/xA+aXomgQW2pPcTzggtIrxlCMKypLu9CTLHG+/lNbTgKCpCjVdh+rOAJOnoUcncaWqyt5ZqPGZWzWr1J50B8tbNOoVl+bnr9fxHIU6UwQ51L6KIZPKRo9TlBJEU3Ic5+gOeNkSldQt/qahElVqESiXP7VHaAatM/wYJ+9GHAF7UTBJmhOL9MyDLDI1x59QX2nbhSdg=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH8PR03MB8275.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(7416014)(366016)(23010399003)(11063799006)(56012099006)(18002099003)(22082099003)(261022075727099003)(261028144727099003)(261021123027099003)(261026140227099003)(10067099003)(261009223027099003)(261022105027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?dW5KY1FZekF1OGFMalhvUjg0c0ZITG1EMVJqQ1ZvOUU3cGpBQXhOZmw0MGFB?=
 =?utf-8?B?SU9pWlpUdWlzV3EwNEg4ZCsrWHlWbWVYQzJ0V0cxTjRyYkgrT0xPQzgvdnBk?=
 =?utf-8?B?N042eU9rUE9tdEdvUnpYS29UblBLUEVOQU1WbzdWQkllVlk1L1NEWkpYL1FR?=
 =?utf-8?B?Z3RDTktUYnprZVVSWEdTNGZhV2NiYW9FWHdRWk96Z1I0a3BCRnZpMm5DQWNF?=
 =?utf-8?B?QzBEaFBzbEpISG1vUWloSUh6eXE4ck1kZTVHT0hZMDE1REhCcmt4SGlsMW1a?=
 =?utf-8?B?QjJpWll6c1dNcWplZkhWazEwTDl2T2p2RVZTMjZwRlFGaWtNTEZ1UTZYV05W?=
 =?utf-8?B?M1M5SDdtRmlXcklXUGVWYjc5eWswdmVGV0NObXpld0VRVU82aHlaaUdvTGhp?=
 =?utf-8?B?blNHZ2FTUUpTMjFMcVhkVkticFpaamJubGdEUm8xREhtRXZsdHBMZUQwZWFw?=
 =?utf-8?B?cTZaMTZWbGVTemV5bzdNdlY4TDJhN0phUGtLWUVuVGtydC9lN0tjQzhneFhu?=
 =?utf-8?B?VGVTTzZUUkVhRml2VXI4T2wreENhTHdIeFUrM0J4bXNyRVYvdmJlbmNMSGdv?=
 =?utf-8?B?RWdiRVllb09nbGdjMzZxemZ6VzBiTkF5L0ZkMVh1TDJMUFQrb3NwS0s3UDBQ?=
 =?utf-8?B?dlR2VFk3MjNwK0dqaWM0dnBCcTR1Y3JKZ0dFT3BWaS9UOXlFUU5sVHd4N2Rq?=
 =?utf-8?B?cmlkYUdCc3pNNTRHOVZaa3dwV0FuSXZFOUpiQVZWRmFvdlVKeEtxMDFGYllL?=
 =?utf-8?B?WExCT0NKdGxpTUVMaCszZ2NKVzYrcEEvV25vamI4L2JiTnB2MFA0YmlKTG01?=
 =?utf-8?B?dUYrNDNqS3pQM1dHaVlxSC85d3U3ek1PNXVUamU1cHRHMG5FaC8vQ1d6WEVS?=
 =?utf-8?B?WnlKc3JwZXZnUGk1RVFEci9aV0kwYTBVNWs0bnltZGkxZHlPWEZnVkZuU1lF?=
 =?utf-8?B?Mm5aaFNyMmJpSERTYkpUOExUOUVBMzRmZkNVSXE0Uk1ZRktqdkxqVUpLb1pT?=
 =?utf-8?B?SHNBZlp3RlJQay9tVWFMZ2t3aGxZenFsSFRtSmNiRmFjazFYQkljK3E5bkRk?=
 =?utf-8?B?bU1IOUlZekhtNXJZd1lZZVFQY1Zxb1BsaDl0VXA0VUJCSGQzRFBpN3N6a1Np?=
 =?utf-8?B?V2lUL3BsSWxSNmVsblRncS9zMDZKU0haR1RTUWJFZDBwc3NXVHJPY3dFbWRp?=
 =?utf-8?B?OStTbUtSWWVXU1FRdFhVZzJuVFhockxxYTAxOEFVcStFUnZ0T0xoYmhWQklV?=
 =?utf-8?B?UVRoV0x0VllaczEvdjJmUzFTbU05TG53M1UrdWdmejJDRUJVU28xT1cwN1dl?=
 =?utf-8?B?N2k2RXF5WGtranZGM20xdHhPSk1ESU1XWjdhWGJKZXpaOGZGeVV3aU1LVGZ3?=
 =?utf-8?B?bGUyVEFpMmtxMDUvSERwSFhrd0dndDBVZEszakh4L2syQi9LRXNJd0hRZVZw?=
 =?utf-8?B?UTV1UlhMSlJjTXFzdFdSZVVMZzc4T28ydzh5c3JLa2tYbW5kYTNyS1p0NHl6?=
 =?utf-8?B?cTJIK3IrTjE2OHNueW5XNUFMT1lxM3h3blFUd0JoNmhMSHBoclppVEFtN1Zo?=
 =?utf-8?B?MEFKQ29OQWg2YnhVOTNNNUhvYUZ0K0hqbXZLTWxpODVjL0V6L3ViMG1EL0xp?=
 =?utf-8?B?OHZPNWIrVTZlK00xaEY1QU04SjFncWlPWEZaRkNWV3Vrb2tiYVFHTldNcTBv?=
 =?utf-8?B?dHVKSjN2TlMzRkV4WFBEZ3pwZzl0dEUvaTBIbUU0bng5WTZSREdKSmtaM2dO?=
 =?utf-8?B?ank0VUROWDRrcDkxYnNuaXdtUU9rY2Y4V2J4c0UzUE5aZnppb0tmU0NHZzFT?=
 =?utf-8?B?K08xVC9kY0EyNU80RVpZKzlQdytIdWxKZUlJSU5XU1JTVldlM0hlOTMrYXVF?=
 =?utf-8?B?azJReGRnWmxQWVNXeEh3ZENSV2VZQ09yKzZrMC9aYS83aXpxZ0g1cmt4Nmwz?=
 =?utf-8?B?VFh0RVc1NU5GWFVrNzNLUXgzbTAxV0ZiakFmalRaQVlONmIyVWZjRjI4cEc1?=
 =?utf-8?B?QlM2RWNvbGtKWnM4N3ZoeHQ0S2R6b2UxUVpyTFJMbGdLM1BaVDlFM0VyNDVR?=
 =?utf-8?B?VHM0Y1E0WUpvRFJUOHlDb2JXSHlzOUhPbW9pNURGYXVleU9sbVhMcjJITTFl?=
 =?utf-8?B?ZEQxQ0tMMlhPU2hGZHkxVkZ6Nk5FdmE4WDBUcWJmZG5mWEZybmxoUHlzbXJH?=
 =?utf-8?B?bFBzMG5pSVdVZDF5NEEzVUFBMEl2eXZaNGN1MTdMZjdVeUNLSXZ2QlozdFpt?=
 =?utf-8?B?L09rVWhnNXYzeURGSXMyRFRzZU9XSEFXWExhVE54bkVnQS9HT3U0NDRKS00x?=
 =?utf-8?B?c0lDdDZYU1NGdGM2d3d3ZmIwVGVkVFFpcHA5WU9jc091SHJRMVV0T0hkUy9F?=
 =?utf-8?Q?wJwtUCkxNCgPCtFo=3D?=
X-OriginatorOrg: citrix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 126596c6-aed7-474b-242c-08df55ec4010
X-MS-Exchange-CrossTenant-AuthSource: CH8PR03MB8275.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 12:02:08.7151
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 335836de-42ef-43a2-b145-348c2ee9ca5b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: IgZEohbgXwWHkshtu60kdukYJqJ8aKY2w9ZrpEsJT/qpQrU4OeAfVYJXfHLYCDPRMvFxinEWKCivjA7BjMgjxesinjmCxefaJUTO+Id+9l8=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW5PR03MB6960
X-purgate-ID: tlsNG-d25034/1796817733-014C7A5B-D165BC52/10/73395122804
X-purgate-type: spam
X-purgate-size: 1868
X-Spam-Status: No, score=-18.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 09/12/2026 11:48 am, Oleksii Kurochko wrote:
> <asm/extable.h> provides ASM_EXTABLE() and the asm_extable assembler
> macro for use from assembly files, but no assembly file includes the
> header, neither directly nor through another header, and neither has
> had a user since its introduction in commit a651dabf873d ("xen/riscv:
> add exception table support").
>
> Drop the __ASSEMBLER__ part of the header, leaving the C one only.
>
> No functional change.
>
> Reported-by: Baptiste Le Duc <baptiste.le-duc@vates.tech>
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Oleksii Kurochko <oleksii.kurochko@gmail.com>
> ---
>  xen/arch/riscv/include/asm/extable.h | 17 -----------------
>  1 file changed, 17 deletions(-)
>
> diff --git a/xen/arch/riscv/include/asm/extable.h b/xen/arch/riscv/include/asm/extable.h
> index 0209b2f3bfa5..2a77a6330f83 100644
> --- a/xen/arch/riscv/include/asm/extable.h
> +++ b/xen/arch/riscv/include/asm/extable.h
> @@ -3,21 +3,6 @@
>  #ifndef RISCV_EXTABLE_H
>  #define RISCV_EXTABLE_H
>  
> -#ifdef __ASSEMBLER__
> -
> -#define ASM_EXTABLE(insn, fixup) \
> -    .pushsection .ex_table, "a"; \
> -    .balign     4;               \
> -    .word       (insn) - .;      \
> -    .word       (fixup) - .;     \
> -    .popsection
> -
> -.macro asm_extable, insn, fixup
> -    ASM_EXTABLE(\insn, \fixup)
> -.endm
> -
> -#else /* __ASSEMBLER__ */
> -
>  #include <xen/stringify.h>
>  #include <xen/types.h>
>  
> @@ -53,6 +38,4 @@ extern struct exception_table_entry __stop___ex_table[];
>  void sort_exception_tables(void);
>  bool fixup_exception(struct cpu_user_regs *regs);
>  
> -#endif /* __ASSEMBLY__ */
> -
>  #endif /* RISCV_EXTABLE_H */

I think this is short-sighted.  I think it's unrealistic to expect that
you won't gain a user of it in due course.

~Andrew



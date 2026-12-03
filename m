Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 018D3606A322
	for <xen-devel@archiver.kernel.org>; Thu,  3 Dec 2026 21:53:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=citrix.com header.i=@citrix.com header.a=rsa-sha256 header.s=selector1 header.b=M08RTUi4
Received: from list by lists.xenproject.org with outflank-mailman.1513260.1704933 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZEkK-00077g-1f; Thu, 03 Dec 2026 21:53:44 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1513260.1704933; Thu, 03 Dec 2026 21:53:44 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZEkJ-00077Z-Ud; Thu, 03 Dec 2026 21:53:43 +0000
Received: by outflank-mailman (input) for mailman id 1513260;
 Thu, 03 Dec 2026 21:53:42 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <andrew.cooper@citrix.com>) id 1xZEkI-00077T-IU
 for xen-devel@lists.xenproject.org; Thu, 03 Dec 2026 21:53:42 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xZEkH-00HOyQ-Hc
 for xen-devel@lists.xenproject.org; Thu, 03 Dec 2026 22:53:41 +0100
Received: from [10.42.69.10] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <andrew.cooper@citrix.com>)
 id 6b11e472-bab6-0a2a0a5309dd-0a2a450accce-40
 for <xen-devel@lists.xenproject.org>; Thu, 03 Dec 2026 22:53:41 +0100
Received: from [52.101.53.31]
 (helo=BL0PR03CU003.outbound.protection.outlook.com)
 by tlsNG-4011c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <andrew.cooper@citrix.com>)
 id 6b11e4e4-f2d2-0a2a450a0019-3465351f5995-3
 for <xen-devel@lists.xenproject.org>; Thu, 03 Dec 2026 22:53:41 +0100
Received: from CH8PR03MB8275.namprd03.prod.outlook.com (2603:10b6:610:2b9::7)
 by SN4PR03MB989348.namprd03.prod.outlook.com (2603:10b6:806:216::15)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Thu, 3 Dec
 2026 21:53:38 +0000
Received: from CH8PR03MB8275.namprd03.prod.outlook.com
 ([fe80::a70d:dc32:bba8:ce37]) by CH8PR03MB8275.namprd03.prod.outlook.com
 ([fe80::a70d:dc32:bba8:ce37%4]) with mapi id 15.21.0688.011; Thu, 3 Dec 2026
 21:53:38 +0000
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
 b=WbQsxmc44qipVW7Ntko2DQ6BuRb9WqyrMmMUHchPFdV194TclJ6jYWQJ4u/a6ggUG+a5ee6ps1NQ/fvBSduL+1sQOp8e0vJxBLaYYiWT35gdVkktkV5GheIBzRgBZXI3Jm0W7/u7HzLWWuVuf5SDOy0+REz4fae7R6REQk0CcFBOj+LbxUHugPAY6ZttPq61VAfBVJULjLhZgEzhvE8QbULwVpVdojLVuHq5OXLYM/ghVDDOniCJ4xgqdrZJ68d48HiHaGuSNHCaSEtInaUOda5mk7ilYGtlWKzETs9xzn8V7iRH5HvfvkSU4DrgPnwdpJE5/7rxZ6w9Xpd/059rmw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=6aFEP35BxPy1keAhi6AnFH4SsqlV5ZoEfer+Yvguq/k=;
 b=TiZUxgVM/OJBdB5ERP2YW1v/B2GY/Kt3EKPLKZswY3k2QFws8wE9h6Po5aNbIOH2jBjWSGt0eZXH5sLOyyVJ2FArjfelJFcrzXJj2bXED4s7gCiNh9Mu2wcjgu9hucUlquTm3w6ykCy5IgN1LLhCupgeO8z/DxrFDM6SqkRezMsWcrSTsifTIVN99+11kYLIAM6OMJ2n4bODc/Zs4uOk2oKM/vjnwnSp0NtwVi8kjW3loJk8dMdr5vFW3rVRoVeyqXzXPT+f+qZuwatjS1bP/hompuuV18AsydITytrBIQaK0fZGUOq0mePJslL78BCPBfOcRswvkcwejkeef35u6g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=citrix.com; dmarc=pass action=none header.from=citrix.com;
 dkim=pass header.d=citrix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=citrix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=6aFEP35BxPy1keAhi6AnFH4SsqlV5ZoEfer+Yvguq/k=;
 b=M08RTUi4e17MMvum7XkjuvN7mio95FpruhbX8oWok0QUY7sNXsTKHrt5WTqo39UKajVSSZE9RNqGu4l5M+P/63BvXDcZcv/46PJQayY0gH7U2u6CEjYz/Z8A3YCc+fSLexJDpCU5baRRtfmm6w6KoqNT8/sK8p0Ufm7yXF/ayUo=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=citrix.com;
Message-ID: <fcc19409-9a60-4ff9-b420-c90f3c117508@citrix.com>
Date: Thu, 3 Dec 2026 21:53:34 +0000
User-Agent: Mozilla Thunderbird
Cc: Andrew Cooper <andrew.cooper3@citrix.com>,
 Oleksii Kurochko <oleksii.kurochko@gmail.com>,
 Baptiste Le Duc <baptiste.le-duc@vates.tech>
Content-Language: en-GB
To: xen-devel <xen-devel@lists.xenproject.org>
From: Andrew Cooper <andrew.cooper3@citrix.com>
Subject: RISC-V bugs from scanning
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: LO4P123CA0523.GBRP123.PROD.OUTLOOK.COM
 (2603:10a6:600:2c5::7) To CH8PR03MB8275.namprd03.prod.outlook.com
 (2603:10b6:610:2b9::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH8PR03MB8275:EE_|SN4PR03MB989348:EE_
X-MS-Office365-Filtering-Correlation-Id: ddc91132-1932-4edb-7c18-08df5187e2df
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|18002099003|10067099003|260925021311599003|260925022911599003|56012099006|261026121527099003|260925021911599003|261026140227099003|261028144727099003|261021121427099003|261021135927099003|261022113327099003|261022105027099003|261022075727099003|261102123227099003|261009223027099003|11063799006|5023799004|6133799003;
X-Microsoft-Antispam-Message-Info:
	5IixDNAggJyo+ECVCb08hwonL04+AiUxn/aMOXbn+d8mBjHOlxsnPtb2evx/i3jiyG83D3eYtYgcO4Nh7ffclQ0JQCOflP15t/tJ8f7sS/L3/b4aA9TibPkgtDgeCiyHgUEJjLuzQFQ/m/b8GV2xP5CeX4UNd2z+gmSVHO0J+I42nYjg6GYLQZt2HbAgEj/nbeJpsBcf3elO2k22/Y2yMBxtSSOLQH+GUeB4+ccVXjjPwXdmAThDwwiGtcbXaOwgD4xF3UQAwMB5sW5CNmXRqiAHnD49vUKqaMnqrxoMXxH89e9E4zzylcWyxkKgAYapeEOmQpbFW1K6Zbaee+w4z/rzyE+R+Zd/CGjYh3tgMhaCvH3z8jbRQOy5cVYsIW5WTZl3YwyYa6+q9vZFUHhOucRjV3M9aACxK1onbOGDdWlmj/Tj3GJxplAMj31uQJ/EgVxmCwG6v+fL2IDPtTl4Mlwz91V4XS6SvRuD7De5y0Z36sq5dSoSNArus5/lvBCOT7IU2LB+jYtQF9wR/pbsV3AD9j6/FitXsvF/1AxNLNgtVoBO30tp5DOChveVSHMK1cn3JJbh2OPNl2u66bEzpjS/reYQgPEUHn1cP60DbpVc0mVRXFi56X/dyf2itBld
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH8PR03MB8275.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(18002099003)(10067099003)(260925021311599003)(260925022911599003)(56012099006)(261026121527099003)(260925021911599003)(261026140227099003)(261028144727099003)(261021121427099003)(261021135927099003)(261022113327099003)(261022105027099003)(261022075727099003)(261102123227099003)(261009223027099003)(11063799006)(5023799004)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?QWZrSkE1aWlVRmxPZ21Ud3BZcWY5c3g3elhTdCtVZmtTQUExWDlRSVh0NGtG?=
 =?utf-8?B?R05od2pFai9UclVQZXp0R0U4M2k2K3EzRUp3Y1RQbTdlZ2h0ZG8vajRWbmFx?=
 =?utf-8?B?UW51MnNPYXBrRUxUQUJ0ZDkrckowQnJ6cWRmUktxZFBBbGtvQzJHSXpqejZP?=
 =?utf-8?B?cWtiWWN1SC9DWmM0eGk4Y083ZXNxQlBBck90MWlNUHhpSFpjVVh0OFlubVNt?=
 =?utf-8?B?NUhNbUhER2xjOGt1aUpWcTZaMVEwOTJGWWxDQTNSODBCNHhITTJoM1NzOHJK?=
 =?utf-8?B?OUorbVdhU1BhbWFSZVNBeU4vVVRNbXB5azFia3lQVElmSjBadnpNZmhVZHIz?=
 =?utf-8?B?YU1UbVQwN2UvSnIweWFSZlJnem9VaVVkQm1GWGo5OUNLUk5leTFyQ3Exdk4v?=
 =?utf-8?B?eDRXWGpMOXdoeUk2UGpoa1V3Wk5xaTVwb0RmU0NpUEF5VFFKd3FGd2QzME5G?=
 =?utf-8?B?VStJMnM2WXl3SjRIT2V6Y2pzM3d1Nm9mVi9BMXJDUkE2eDQzOU5BK2NTUXEx?=
 =?utf-8?B?ejQwRU1VSWxaRXhmNTFkbDFZYjlsb3N6UDdQM3d4OTZTT01NTTl1aENiakdE?=
 =?utf-8?B?ZUlRanVTYXNJWG9nUndpUzIwOW93dUNwejVRL1dBdUh2TG5WWU10ZjNsMU03?=
 =?utf-8?B?SmpoVUNiMjRzUmRIYWdTUVY2anpmNFN4UFZwanJjTFQyTmNEN3I4UlZHQ29u?=
 =?utf-8?B?ZXNSbWlBcEQ5VE40NVFBVi9OUk16bXBrWE9iZ0xSMUxyOFQ2Y0huTUVXM2t3?=
 =?utf-8?B?WDN6QlZWUG4vb3BiUjQ3NjNiVFRrLzlKdU94Z2pWbkZMWEUwaUdBd3ROR2la?=
 =?utf-8?B?SXc4b3hBYmduZVhYYk5WNDZVVU9OdWFoOUZVZmdkZ3RDRFd2OW1iZW5FVlhT?=
 =?utf-8?B?ak14UVYrc3krTGQvajRYdFpLNHI0UVpGdWZ3U0JwYUZvV00rNFRWTUtPWjVi?=
 =?utf-8?B?SFVDTGhaUWNLRHVRcjI4ZlBGblJkWjhIMjlGblNSQWRGbXFuU1VjcXdvU3c2?=
 =?utf-8?B?WEV1TEdhVXk0K01IUm55T3ZJbHhzZ2J6WktXbVhQNm9pU2NwSEd2Nko1YndB?=
 =?utf-8?B?ZThNTU53TlFJbVgzZFdtVWJ1a3VqQjhqNjY0SHN3ZktrTnVQVnJWUzhzSzFv?=
 =?utf-8?B?TGNNMkc1ci96Sm9sNVNZYWhySU53ZGIzV1FPSWxyd2NGa2xaMzN3SklkeUJB?=
 =?utf-8?B?V1hjVS9FMHJNWjZHMCtaOC9tbW4vZGZ2T3NwSU9GWmJ1NDR6Z1FiMEJkOTdt?=
 =?utf-8?B?Zks0emkzUnV1ZWpSc0oxTnVGSlFyek9vOWxKQm9vSnNzSDUra2xvWFY0anNj?=
 =?utf-8?B?SVJFRkVocVhxbVU3RTJXOVpPc2lUMnppOVB0d0hSbEVuUEtjRXFiUjNYNDdB?=
 =?utf-8?B?R2g2bGp2SERCZDRnVGpwaXBaUWlnSVZKWXV5QStQcmJWUGhDdnFKcXNsR3kr?=
 =?utf-8?B?alZTUmltVDVNTERnYkduNlNTdm9xVDJQUjVuQlNCWGxlb1UxNENESnR1UEoy?=
 =?utf-8?B?OHBvYmtJem1Ic3dDMi9GZzlac2czbGNLSjlObUNlU2dRdHdzaDl5OTFRaEVt?=
 =?utf-8?B?RjVMeUlQd0YyS1IwQVRsMGdGTndZY0dHV2NJL2I5SXNvR3dIaUN4bmlicTla?=
 =?utf-8?B?TlA1S0pTSjViSnFNcSs2dG1COHNWOStJN0VKbWpEMmlGd3UxcDZZeXBhd0lj?=
 =?utf-8?B?QkNGRHE0bU03dWRHMVpEMmdGY0FtRmNsaEFJM2xTcnEzTG9NTS85Mk9ZbGo0?=
 =?utf-8?B?QTRadWRrYmFRcXlLaVFxcFZGUGlTTnZmdEV3RFd1ZUJSS1BkUXZ6QW9IUmdX?=
 =?utf-8?B?YUNWYmV4UnpXSFB4VDBINmx5NVFRNTlGMW1rekNNT2lDdjVCV052NDZzU05S?=
 =?utf-8?B?emdnMUdPR0hYZzlId1JzY3lhRTNpaTg0TVNyUzlKZ2tvM3gwMm1kejcxdVB5?=
 =?utf-8?B?L2Q0S2JtY25KV3lBVVJnMTFUVzRySExJbXFqcHE2dkJXVDZ6K2VPTzQ2RFp3?=
 =?utf-8?B?c2xZRkxDdUozSnBVVUhRaURKdkZYNXZYOE9acHNnQklCM3dJbks2aTBWWnB5?=
 =?utf-8?B?Q3A2M2xNNi8zWWpCU3FPVGd0V0tGTFVwb0NXY0t4VlNSRmdNTzF4cHZlZ1FH?=
 =?utf-8?B?MU5kaTgrYVhQWndWMjRsTmtlbjBMeDI0aWxwYXVaL1AwMEtWc0k3cHc0TTdi?=
 =?utf-8?B?L2N5aUVNSzFnVXlrVGhxdGsvbEhLblpmZTk3Z1QwNi9IcVhvdURXYVUxcTJT?=
 =?utf-8?B?bGg1ZEs5TU9uZytuZ2RCSktGWGF4MFNUbGRHNjlHaW1SbncwWGh5c3R2clk5?=
 =?utf-8?B?ZE9Oa2NrSFFQS052ZldPeGtlaTYzMmZnT0lKQTVscThSR0hmNmRPSmcybm1p?=
 =?utf-8?Q?Z+w/9wLYrt3ZBgRs=3D?=
X-OriginatorOrg: citrix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ddc91132-1932-4edb-7c18-08df5187e2df
X-MS-Exchange-CrossTenant-AuthSource: CH8PR03MB8275.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 21:53:38.0208
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 335836de-42ef-43a2-b145-348c2ee9ca5b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: hOykQhzKSsKaSvTYUzazNG5EahNpMYlQfJBX9xkCIJTTElrTHWVPOdNWqbZzYAyW47pSV5b4uq8xTLZbcPWe8rxmeFSxld3WuFI77d2m7iw=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN4PR03MB989348
X-purgate-ID: tlsNG-4011c0/1796334821-59DDFCFC-5539AE6A/0/0
X-purgate-type: clean
X-purgate-size: 9642
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_SANE_1 autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello,

As per the call earlier, here are the bugs reports:

1. [#64] 4c6718375829 - riscv: a timebase-frequency below 500Hz makes cpu_khz
   zero (pre-existing, from 025a9858fe69)

   Severity: medium

   preinit_dt_xen_time() in xen/arch/riscv/time.c sets cpu_khz =
   DIV_ROUND(rate, 1000) without checking the result, which is 0 for a device
   tree timebase-frequency below 500Hz (and for one within 500Hz of
   UINT32_MAX). ticks_to_ns() and ns_to_ticks() then divide by zero, which
   does not trap on RISC-V but makes NOW() constant and every timer deadline
   appear to lie in the past, so Xen does not get through boot in a usable
   state; Arm panics on a timer frequency below 1kHz instead. Host device tree
   input only, not guest-triggerable; RISC-V is not security supported (it is
   not mentioned in SUPPORT.md).

2. [#13] c7e36fc130b8 - riscv: IMSIC device tree properties allow undefined
   shifts (pre-existing, from c9bd8b322ecb)

   Severity: low

   imsic_parse_node() in xen/arch/riscv/imsic.c accepts guest-index-bits up to
   52 although IMSIC_HART_SIZE() shifts a 32-bit value by it (now also used as
   a divisor), accepts guest + hart index bits of 52, giving BIT(64, UL) for
   the group size, checks group-index-bits + group-index-shift - 1 in 32-bit
   arithmetic so that a huge shift wraps and passes, and does not require
   group-index-shift to be at least guest + hart index bits + 12. Only device
   trees with values outside the riscv,imsics binding are affected, and the
   result is a mis-parsed or rejected node at boot. Firmware-provided data
   only; not guest-triggerable. The xen-devel discussion of the introducing
   commit could only be checked in part.

3. [#15] c7e36fc130b8 - riscv/imsic: MMIO regset validation is looser than the
   former exact-size check

   Severity: low

   Validation is looser than the former exact-size check: regsets of size 0,
   sizes not a multiple of the per-hart size, and overlapping/duplicate
   regsets within a group are now accepted. Harmless today (regsets are not
   mapped anywhere yet), but will matter once guest interrupt files get mapped
   from these ranges. It depends on host device tree / firmware provided data
   processed at boot; not guest-exploitable.

4. [#123] 13d4a6776b93 - riscv/p2m: p2m_set_type() swallows a failed metadata
   page allocation, and its callers install inconsistent PTEs (pre-existing,
   from df31e3163d6e)

   Severity: low

   p2m_set_type() in xen/arch/riscv/p2m.c returns void and, when
   p2m_alloc_page() cannot supply the metadata page needed for a type stored
   outside the PTE (p2m_map_foreign_rw/_ro), only calls domain_crash() and
   returns, so its callers continue as if the type had been recorded.
   p2m_split_superpage() then writes all 512 entries of the new table with the
   p2m_ext_storage type bits copied from the superpage although the table has
   no metadata page, reports success, and p2m_set_entry() in the same call
   passes the replaced entry to p2m_free_subtree(), where p2m_get_type() maps
   the NULL metadata page pointer (an ASSERT failure in debug builds, a wild
   read otherwise). For a new leaf p2m_pte_from_mfn() produces a valid PTE
   with the requested permissions but type p2m_invalid, and p2m_set_entry()
   returns 0. This is latent: at this revision nothing built for RISC-V
   creates foreign mappings, start_xen() creates no guest domain, and
   domain_crash() itself ends in the unimplemented arch_domain_shutdown(), so
   it cannot be triggered, by a guest or otherwise. RISC-V is not mentioned in
   SUPPORT.md and so is not security supported.

5. [#124] 13d4a6776b93 - riscv/paging: paging_ret_to_domheap() returns false,
   i.e. success, when the pool holds fewer pages than requested (pre-existing,
   from 824ec513843b)

   Severity: low

   paging_ret_to_domheap() in xen/arch/riscv/paging.c returns int (0 on
   success, -errno on failure) but uses "return false" when the pool holds
   fewer pages than requested, which its only caller, p2m_alloc_root_table(),
   takes as success. With a P2M pool smaller than the four root table pages
   (for example "xen,domain-p2m-mem-mb = <0>") the root table is therefore
   allocated from the domheap without being accounted against the pool,
   instead of the pool setup failing with -ENOMEM. The effect is limited to
   this accounting, the pool size is chosen by the host administrator or the
   toolstack, and at this revision no code path creates a domain on RISC-V:
   not guest-triggerable, no security impact.

6. [#125] 13d4a6776b93 - riscv/paging: total_pages tracks only the free pages
   of the P2M pool, but is used as the pool size when resizing and reporting
   (known) (pre-existing, from af87a609c79d and 6f7881e331ea and a8606445b129)

   Severity: low

   d->arch.paging.total_pages is decremented by paging_alloc_page() and
   incremented by paging_free_page() in xen/arch/riscv/paging.c, so it counts
   only the pages currently on the free list, yet paging_freelist_adjust()
   compares it with the requested total pool size and
   arch_get_paging_mempool_size() in xen/arch/riscv/p2m.c returns it as "the
   size of the pool". Once P2M pages are in use, every
   arch_set_paging_mempool_size(d, N) therefore tops the free list up to N,
   leaving the pool larger than requested by the number of pages in use, and
   the reported size excludes the pages in use; no counter of in-use pages
   exists to compensate. Only the toolstack's
   XEN_DOMCTL_{get,set}_paging_mempool_size can expose this, which is not
   reachable on RISC-V at this revision (no hypercall entry, no domain is
   created): a latent accounting bug, not guest-triggerable and without
   security impact.

   Already raised on xen-devel (review of the root table allocation:
   total_pages should include pages in use; the effect on resizing and
   reporting is not discussed):
   https://lore.kernel.org/xen-devel/7491c934-f847-4fe2-9d9b-a500f0888198@suse.com/

   Already raised on xen-devel (same point, follow-up):
   https://lore.kernel.org/xen-devel/2aa2135f-e422-417f-a509-74f61c3b19de@suse.com/

   Already raised on xen-devel (author's answer: total_pages is present only
   for the freelist):
   https://lore.kernel.org/xen-devel/6f9714f7-3b65-4903-acbf-a0aa537bb3f5@gmail.com/

7. [#152] f0de6e9b8b66 - riscv: hartid_to_cpuid() matches pcpu_info[] entries
   whose hart ID was never set (pre-existing, from c9bd8b322ecb and
   f8b21e5a5ee6)

   Severity: low

   hartid_to_cpuid() in xen/arch/riscv/include/asm/smp.h compares only the
   hart_id field of all NR_CPUS entries of pcpu_info[], without checking that
   the entry's processor_id is valid, although the comment next to the array
   in xen/arch/riscv/smp.c says that hart_id is meaningful only then. The
   array is statically initialised with hart_id 0 everywhere, and only entry 0
   is ever given a real hart ID, that of the boot hart. In a build with
   CONFIG_NR_CPUS of 2 or more (the RISC-V default is 1) which is started on a
   hart whose ID is not 0, a lookup of hart 0 therefore returns CPU 1 instead
   of CPU_NONE. The only caller, imsic_init() in xen/arch/riscv/imsic.c,
   checks the result against nr_cpu_ids only, records hart 0's interrupt file
   in msi[1] for a CPU which Xen does not have, and counts it as a handler: a
   device tree in which the boot hart itself has no usable IMSIC entry then no
   longer fails with "No CPU handlers found", and hart 0 is not reported as
   unsupported like the other harts Xen does not use. Otherwise the effect is
   latent while Xen runs on a single CPU. It happens once at boot and depends
   only on the build configuration and the firmware's hart numbering; it is
   not guest-triggerable.

8. [#157] 193f78719f5a - riscv/aplic: the source number check in
   intc_route_irq_to_xen() is off by one, and source 0 is not rejected before
   it indexes sourcecfg[] (pre-existing, from 8b5887d8cdda and a8b85fabf609)

   Severity: low

   intc_route_irq_to_xen() in xen/arch/riscv/intc.c asserts desc->irq <
   num_irqs, while APLIC sources are numbered from 1 to num_irqs, the value of
   riscv,num-sources, as the assertion which the reviewed commit adds to
   aplic_set_irq_affinity() has it. With a valid host device tree whose
   console UART uses the highest source number, a debug build fails the
   assertion at boot when ns16550 sets up its interrupt; release builds work.
   Apart from that assertion nothing validates the source number taken from
   the device tree: aplic_irq_xlate() and platform_get_irq() pass source 0 on,
   intc_route_irq_to_guest() has no check, and aplic_set_irq_type() in
   xen/arch/riscv/aplic.c computes desc->irq - 1 as an unsigned index, so that
   source 0 would write sourcecfg[0xffffffff], 16GiB beyond the mapped
   registers, in debug and release builds alike. This second part is latent:
   ns16550, the only user of setup_irq() on RISC-V, does not request IRQ 0,
   and the guest routing path has no caller as long as RISC-V does not build
   domains. The number comes from the host device tree only, so neither part
   is guest-triggerable. RISC-V is not mentioned in SUPPORT.md, so it is not
   security supported.



Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 441AD606A31F
	for <xen-devel@archiver.kernel.org>; Wed, 30 Dec 2026 12:40:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i+TbLe5M
Received: from list by lists.xenproject.org with outflank-mailman.1552605.1724097 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xisyO-0003iF-9g; Wed, 30 Dec 2026 12:40:08 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1552605.1724097; Wed, 30 Dec 2026 12:40:08 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xisyO-0003i7-69; Wed, 30 Dec 2026 12:40:08 +0000
Received: by outflank-mailman (input) for mailman id 1552605;
 Wed, 30 Dec 2026 12:40:06 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <oleksii.kurochko@gmail.com>) id 1xisyM-0003Yj-8X
 for xen-devel@lists.xenproject.org; Wed, 30 Dec 2026 12:40:06 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xisyL-009ZnR-5m
 for xen-devel@lists.xenproject.org; Wed, 30 Dec 2026 13:40:05 +0100
Received: from [10.42.69.4] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b34fb80-02d0-0a2a0a5309dd-0a2a45048302-36
 for <xen-devel@lists.xenproject.org>; Wed, 30 Dec 2026 13:40:05 +0100
Received: from [209.85.221.42] (helo=mail-wr1-f42.google.com)
 by tlsNG-ebf023.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b34fba4-b57f-0a2a45040019-d155dd2ae447-3
 for <xen-devel@lists.xenproject.org>; Wed, 30 Dec 2026 13:40:05 +0100
Received: by mail-wr1-f42.google.com with SMTP id
 ffacd0b85a97d-4f15bc78ad7so2257298f8f.0
 for <xen-devel@lists.xenproject.org>; Wed, 30 Dec 2026 04:40:04 -0800 (PST)
Received: from [192.168.1.6] (user-109-243-65-71.play-internet.pl.
 [109.243.65.71]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4eff8a077ccsm57359209f8f.26.2026.12.30.04.40.03
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 30 Dec 2026 04:40:04 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=20260707 header.d=gmail.com header.i="@gmail.com" header.h="Content-Transfer-Encoding:Content-Type:In-Reply-To:From:Content-Language:References:Cc:To:Subject:User-Agent:MIME-Version:Date:Message-ID"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798634404; x=1799239204; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Fw4T5CzCbZL8QEWF4JMQBB6U3rylgiy0PylQuNXPMUM=;
        b=i+TbLe5MQ3r42bnFZ74PXL2u0z5HsUOQbVea6Qra2I2JeIDu7/3MCcDbeSHI8S+hCS
         S327DrW0qcHX3Drw7BTDikh8l90aVcoYEHgJBw0fs/enTX0XQZqTQgbkMrdzBoRl9qnt
         pmzYa0b+JCCbv62YyTzVDIu//bT8Uu5uOsxpXdqENRumRnRUWxG12vL8FaWHMEZaUtnF
         7YN97LCuBQm35GGHTdeNqZR9aNQXaMSt+F4NDHBHbM7SXwfd3uCXlvmuFf0tzifIjTVe
         L6bPN1EV0TsAphwD/ec0u/RLery/FASMnK2pNlKTr8Zhxzvm80ZT7KxjAbkL9/0vE5Uq
         ctJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798634404; x=1799239204;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Fw4T5CzCbZL8QEWF4JMQBB6U3rylgiy0PylQuNXPMUM=;
        b=pzDJdkbJe0PfopHtuv5GY79P7cI/EcU39t1+H785/PIngqvowypMuwg3++3yKGp/Or
         jKNmrQ+WylLr6PpfqLyLlPPYPzBXClzgW6qTeh5cP0m1PKf0QXItvLbi1lPre8pw9YMj
         7AO4sFOnyXOhAD/Q2ifNl4XrdmyB9dnQepP0wBrFRoMac0zrkRz2ShpyhtjvmZDPCYAT
         v9wp03BuvXnOsyhYE9vDnIGRbzRFb1mglL2k1Q/FpvdIhvo+eX/4EmjME6XNslaJdM0U
         l9uAG0PG/HFCSQhMjDfd+c3DYrA5HqxgZt8hUVoYlwVI8f9ZmJcSCGaOQLgOVc8b0KHi
         zTGg==
X-Forwarded-Encrypted: i=1; AL+hErEpS96xbgKM/NGP91akWaKKwbC7BU6h5YDw7tFXuT+7ToYaocA8Ol0G3nJtJ3MIDVsDptzQXH3uVJk=@lists.xenproject.org
X-Gm-Message-State: AB4q+uFd15TVjhZnZT4jGR5QZEEMaX5p9CrI/L+kErxPySRwyCb9Gku1
	Act5xx/O3x82qydnRwkz15uaS3P2F1RNXjj4T+uN27H7RpBdWHWH/ISk
X-Gm-Gg: AZFdTZcKpsRnrxHZG33e3elwlnkqMqkya6SdpodCKj5tOjpEuLzfSns/3cmqR5s0I7D
	XgD1sSj+IdG+koqBxhMii/ZWgv4+IGfdRVu2x5WFKh3EJWWerk1CkMtqVHUpe2EBoEZeFsJjy10
	kO8lkG6Lno4f4Ab/kg5hVn5PWq41zcwmpVus9rICcB50cRHAo9Z+mLUcKh1SI7Bhy7ox6+dZU/q
	U8+yY8AeY5/B+NPv07hDVxcDkU7rpV5lqpfgSV0ZWAo+8Y62T7u5zwNvwfad1bCnz4FCVB68RAd
	FF1tHzW7pOswChg9y9zezmuuBlIwg5x+AY5H2WjSlvJW2jYcPUgG7JbxfX9DdLfHfulvFK8qatQ
	yiwZwJKYPd0Dwgu/3mQKXR8YWIAfiT4nY2SxYFDj7Uf/86nkpRChh0Y2wc2zDWMjUwGjP100z+V
	QMnDfx0sHMIjCMjVANLGXr9HbIrmCRQMimg8wG+7gILgh5yAaJ1bxgahgfJ97KTi35von/XvBoG
	PV/7FXQJIcD7yovvTrzIMCdVjYGSg1/VotQv3FaTqDzoCwbJrnRIrdVKAWOveXI1YyhY3BPiK5R
	h/FpbOmih7cFUVfDecwa79VR+1yEYuSiCIzaI75mkB5rOtP8RuDwmApsFTWBSAuquVoWfzo2Ycw
	kJNZ0G7CBBUfKO1qdBGIS4VA=
X-Received: by 2002:a5d:5f46:0:b0:4ef:9d48:116b with SMTP id ffacd0b85a97d-4f00dbfa426mr43100628f8f.51.1798634404459;
        Wed, 30 Dec 2026 04:40:04 -0800 (PST)
Message-ID: <ca5ed238-2a84-4087-b3ac-25b62be1a941@gmail.com>
Date: Wed, 30 Dec 2026 13:40:03 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] xen/public: Correct the SPDX license identifier in
 arch-riscv.h
To: TOKITA Hiroshi <tokita.hiroshi@gmail.com>, xen-devel@lists.xenproject.org
Cc: Andrew Cooper <andrew.cooper3@citrix.com>,
 Anthony PERARD <anthony.perard@vates.tech>,
 Michal Orzel <michal.orzel@amd.com>, Jan Beulich <jan@xenproject.org>,
 Julien Grall <julien@xen.org>, =?UTF-8?Q?Roger_Pau_Monn=C3=A9?=
 <roger.pau@amd.com>, Stefano Stabellini <sstabellini@kernel.org>
References: <20261230123234.236155-1-tokita.hiroshi@gmail.com>
Content-Language: en-US
From: Oleksii Kurochko <oleksii.kurochko@gmail.com>
In-Reply-To: <20261230123234.236155-1-tokita.hiroshi@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-purgate-ID: tlsNG-ebf023/1798634405-C08D9B50-427BDF2F/0/0
X-purgate-type: clean
X-purgate-size: 794
X-Spam-Status: No, score=-8.4 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/30/26 1:32 PM, TOKITA Hiroshi wrote:
> arch-riscv.h was introduced with a GPL-2.0-or-later SPDX identifier.
> This conflicts with the MIT license specified in CONTRIBUTING for
> Xen public headers and caused uncertainty about whether Zephyr could
> reuse the header.
> 
> The original author confirmed that the header should be licensed
> under MIT. Update the SPDX identifier accordingly.
> 

Probably, it is needed here:

Fixes: fa469c5a8601 ("xen/riscv: add public arch-riscv.h")

> Signed-off-by: TOKITA Hiroshi <tokita.hiroshi@gmail.com>

Changes itself looks good to me:

Reviewed-by: Oleksii Kurochko <oleksii.kurochko@gmail.com>

Probably there is no sense to send v2 because of Fixes tag which could 
be added during the commit.

Thanks.

~ Oleksii


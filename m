Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82A3A606A322
	for <xen-devel@archiver.kernel.org>; Wed,  2 Dec 2026 20:18:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=eyqE3WLY
Received: from list by lists.xenproject.org with outflank-mailman.1511058.1703553 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYqm1-00073Q-0R; Wed, 02 Dec 2026 20:17:53 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1511058.1703553; Wed, 02 Dec 2026 20:17:52 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYqm0-00073J-SL; Wed, 02 Dec 2026 20:17:52 +0000
Received: by outflank-mailman (input) for mailman id 1511058;
 Wed, 02 Dec 2026 20:17:51 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <richard.henderson@linaro.org>) id 1xYqlz-00073D-8H
 for xen-devel@lists.xenproject.org; Wed, 02 Dec 2026 20:17:51 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xYqly-009pvY-Kt
 for xen-devel@lists.xenproject.org; Wed, 02 Dec 2026 21:17:50 +0100
Received: from [10.42.69.7] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <richard.henderson@linaro.org>)
 id 6b107cee-e002-0a2a0a5209dd-0a2a4507e002-0
 for <xen-devel@lists.xenproject.org>; Wed, 02 Dec 2026 21:17:50 +0100
Received: from [209.85.216.47] (helo=mail-pj1-f47.google.com)
 by tlsNG-ef75cf.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <richard.henderson@linaro.org>)
 id 6b107ced-b4ea-0a2a45070019-d155d82fb97a-3
 for <xen-devel@lists.xenproject.org>; Wed, 02 Dec 2026 21:17:50 +0100
Received: by mail-pj1-f47.google.com with SMTP id
 98e67ed59e1d1-3b439e37813so7348260a91.3
 for <xen-devel@lists.xenproject.org>; Wed, 02 Dec 2026 12:17:50 -0800 (PST)
Received: from [192.168.0.4] (174-21-68-150.tukw.qwest.net. [174.21.68.150])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b5c78821a4sm698675a91.12.2026.12.02.12.17.47
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 02 Dec 2026 12:17:47 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=google header.d=linaro.org header.i="@linaro.org" header.h="Content-Transfer-Encoding:Content-Type:In-Reply-To:Content-Language:From:References:Cc:To:Subject:User-Agent:MIME-Version:Date:Message-ID"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796242668; x=1796847468; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=HsslcPZkoD1w/rt+dJlANTNGAXvamxH8oE5C40gP2AQ=;
        b=eyqE3WLYXUfaaLb4gskICoNrnOisKPrfsApQwMWsa5jpXY/C9x2rZM8uNwUYpRSZFN
         qQWuSOC9Cf73fToR+QskmeQ7Xk4ffLjYQn0WdEedPc6WX1Lu4qA6ngsaaBXPINYYRmtJ
         Ik26C3lZpCnI2OZEKv8T3hq1y7KQbdPjVeG2XXrCeEGxLvvwh/lzxSajFx7qvuJyWE7S
         Nu39h7A+9T/ATZfpnLrofOjougIAq2D7gFcBmrMBW3P2YiDj2T28zZuhZY2fmrEvjjAT
         lWirQfXRo2x78Ykctfo4AWwX8TUYZ0ru+lOUWoGS77gmjA/N4liFLZ5Rp8R17zwlpnUE
         Sy/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796242668; x=1796847468;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HsslcPZkoD1w/rt+dJlANTNGAXvamxH8oE5C40gP2AQ=;
        b=tKnfXdt/elq2XmnnWxw67HanyBUjwGFcr9JzZFnz5+YiGlleX1B+tc/NXPzqdmx1Th
         PWvYV8MRLCm8FFngz6/S73Q+msGHbc2BzzxyPocyJkq3LgUkHYow2Nrib0KtyhrpGRTi
         m/Fhg/goG1r+WDPQS3SN1HkL4WqwKYD+YrJ4+3sX0cXSbgM0Pv7Ls10ZyYmzUNjLCQ+B
         dxQdVWSOJJj9cqxVRoPZgoWB0dtgUbMlUQxOTFWsT3mcBeJHvb1XhC5VVavW5YlXEcjC
         Rcq+aOtFTfxQTTPnJ7YpqrzdahfARf33CAv460DczL2NfRJknll97HMKaIVHl6bOGIYb
         VZ+A==
X-Gm-Message-State: APuU4Z994wthYZs3zys4iemuEnrcMkYMu6ZCelZ+KuKiwdNCsoWgUyOR
	DhQoDV5AhoOh7UnokRrJUZODhkIAA09VfjJcRz4KPQ7PgYHpmWNUIyG+Psi5BMVZw64=
X-Gm-Gg: AZFdTZdTZoiqA/XJFI7pZfPAvo1YuIot3Dwl67ObjFT82jCXLeXD2ZtOyMpgCRWWHzc
	dquylS/4HZd3JXONGV93SJ3Ml8wKve/0aNlkA3OA5Qwmo5c2goPY1uYqy5GHp5W/dInz3meBOVD
	BT/yiUmRQ+wHj3S6FngjGTL/9vbN0LmehoFkKfKefztwszhErC3rUf1r3cnvGKLX0yRWREcSR4S
	j15djWB6VqXo0JuUZI9ZbRrISJOdcoqCyAQYOu9aD4mFuYGKP3v2esOnZmkmmbdct93tmRmAEtr
	pTq9U3/o3UtQbX/wth5KIMu2rqCFSGdArlDrRGmHSpYxUZyquchFdvsqXWvqjL66dfIUT69t+wx
	xHBvpGnvJM411e0oZ2Yf4mPAnpOgDXOsIqty7shii4OgrZwi5juTlI5mTdEuMQmzM4UxnvQtu0X
	v0m8emlkfskk1CeLmwx1NMZ8z5dRwI/vpZNpSl1BdzxzoK9OqPpzQI46eU0Mhw5tZ13Esysqbw6
	hihr6JnHeM9E/3rrg7b21v8uQ6CI1SvcHhx1CyuSY5zJRjxaRuQ5VYaTMTwT4Sos3U9T+B4iuuy
	42qC+E0LCWbbHNC+CbkKMKv8Iz2CfWZsGUCVnsAymZ6a5kCGIRHO1hiezvnhR5LVUekoAw==
X-Received: by 2002:a17:90b:17cd:b0:3ac:9599:a689 with SMTP id 98e67ed59e1d1-3b41c9d3111mr36507383a91.34.1796242668343;
        Wed, 02 Dec 2026 12:17:48 -0800 (PST)
Message-ID: <956092b9-f784-4591-b238-6d90eddac15f@linaro.org>
Date: Wed, 2 Dec 2026 12:17:46 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PULL 00/21] xen queue
To: David Woodhouse <dwmw2@infradead.org>, qemu-devel@nongnu.org
Cc: xen-devel@lists.xenproject.org
References: <20261130143619.219423-1-dwmw2@infradead.org>
From: Richard Henderson <richard.henderson@linaro.org>
Content-Language: en-US
In-Reply-To: <20261130143619.219423-1-dwmw2@infradead.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-ef75cf/1796242670-A52CCAE4-80F6CD3A/0/0
X-purgate-type: clean
X-purgate-size: 2309
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PULL_REQUEST,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/30/26 06:35, David Woodhouse wrote:
> From: David Woodhouse<dwmw@amazon.co.uk>
> 
> The following changes since commit 9cda597a1a3903d090e8e55e23f5b8a859da88ab:
> 
>    Merge tag 'pbouvier/pr/fixes_11.2-20261127' ofhttps://gitlab.com/p-b-o/qemu into staging (2026-11-29 13:42:36 -0800)
> 
> are available in the Git repository at:
> 
>    git://git.infradead.org/users/dwmw2/qemu.git tags/pull-xen-20261130-1
> 
> for you to fetch changes up to 48dd923e01abb4afd56dda31596455df5c5888a6:
> 
>    hw/i386/kvm/xen_evtchn: Allow unmapping an emulated MSI PIRQ (2026-11-30 13:50:20 +0000)
> 
> ----------------------------------------------------------------
> KVM/Xen fixes for 11.2
> 
> Round up a bunch of open tickets in time for the 11.2 release. As noted in
> https://lore.kernel.org/all/20261124232247.23169-1-dwmw2@infradead.org/ I
> used AI for almost all of this. I was hoping the policy change would go in
> first, but I'm offering these for inclusion in time for 11.2 anyway.
> 
> Most notably, this fixes:
> 
>   • CVE-2026-61403: xen_xenstore get_req() copies a full header length
>     regardless of how much was already consumed, so a guest feeding the
>     header in two parts overshoots req_offset and the next length
>     calculation underflows: a guest-controlled linear heap overwrite.
>   • CVE-2026-123069: the per-vCPU Xen timers survive ACPI ejection of
>     their vCPU, with the freed CPUState as the callback opaque.
>   • CVE-2026-123070: PHYSDEVOP_eoi and irq_status_query index the PIRQ
>     tables with no bounds check (OOB read).
>   • CVE-2026-123071: the xen-console output trim underflows when the
>     frontend sets a small enough 'limit' — up to ~2 KiB of
>     guest-controlled bytes written*before* the buffer.
>   • CVE-2026-123072: xen-9p-backend re-reads the guest's ring indices
>     after validating the request, so the iovecs can reach up to 1 MiB
>     past the end of the ring mapping (OOB read, disclosable via Twrite).
>   • CVE-2026-123074: grant copy segments weren't validated against the
>     page size. I don't believe this one is guest-reachable in-tree
>     (xen-block already bounds its segments), so this is hardening to
>     match Xen's GNTST_bad_copy_arg.

Applied, thanks.

r~


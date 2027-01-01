Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C681606A31F
	for <xen-devel@archiver.kernel.org>; Fri,  1 Jan 2027 09:45:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xQYbeNM4
Received: from list by lists.xenproject.org with outflank-mailman.1554203.1725051 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xjZC5-0007Zv-20; Fri, 01 Jan 2027 09:45:05 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1554203.1725051; Fri, 01 Jan 2027 09:45:05 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xjZC4-0007Zk-TI; Fri, 01 Jan 2027 09:45:04 +0000
Received: by outflank-mailman (input) for mailman id 1554203;
 Fri, 01 Jan 2027 09:45:04 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <oleksii.kurochko@gmail.com>) id 1xjZC4-0007Ze-CS
 for xen-devel@lists.xenproject.org; Fri, 01 Jan 2027 09:45:04 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xjZC3-00FjBi-Hm
 for xen-devel@lists.xenproject.org; Fri, 01 Jan 2027 10:45:03 +0100
Received: from [10.42.69.6] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b377590-e002-0a2a0a5209dd-0a2a4506da3e-4
 for <xen-devel@lists.xenproject.org>; Fri, 01 Jan 2027 10:45:03 +0100
Received: from [209.85.218.53] (helo=mail-ej1-f53.google.com)
 by tlsNG-16d1c6.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b37759f-3eaf-0a2a45060019-d155da35b516-3
 for <xen-devel@lists.xenproject.org>; Fri, 01 Jan 2027 10:45:03 +0100
Received: by mail-ej1-f53.google.com with SMTP id
 a640c23a62f3a-c59f95a796eso1051887066b.1
 for <xen-devel@lists.xenproject.org>; Fri, 01 Jan 2027 01:45:03 -0800 (PST)
Received: from [192.168.1.6] (user-109-243-65-71.play-internet.pl.
 [109.243.65.71]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c5a41ce89bfsm602172366b.75.2027.01.01.01.45.01
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 01 Jan 2027 01:45:02 -0800 (PST)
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
        d=gmail.com; s=20260707; t=1798796703; x=1799401503; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jrKtvxhyvSBZV6dvvJ8MZbWRKaHF+yCrw9+GQokGzBM=;
        b=xQYbeNM4kU4nlDsDYSdVHW4h3m9LxJBtMRC9P5e9f2qW+OHJ2C1m0k+da138FNb/41
         p1DosdZW373JW9QDv+u5TvhV47B2ro82tTbbZn2erNIGw+3+jFK7SZ3mK7TSbcGz+tMk
         Ef6dpnHQxfqHV1GlkqletY94iXyjWuhBQrIJBEcIJT1kP8EN+sFYz6Ks0SxPzyPk1cF7
         X4U4Wsj1pEk2oDXN1xMx0v6zRHgL/OjntEarq0Fx1rOsHLR/CXHLIrE52jM4z8Iw0huG
         l+zfPI5o2dgAM6lhsgoIiG+fyT7zuoo1UJxPs4IjLdSmRhX7Pq+9cMgp864FnJKECeeP
         cXiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798796703; x=1799401503;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jrKtvxhyvSBZV6dvvJ8MZbWRKaHF+yCrw9+GQokGzBM=;
        b=C2J/BoRzKWogLEXYJyVrKJ2QmcwRarkaDvDpzdf98908lyxtPtf/6306ibKfJRRKTM
         zj5wC7juB1afJ6bxK/BWZuITMr1d9rkB2f3bOncEX5GSGOi9n6KtPwS8+I77ELNEvFJE
         FNJ5K9eTrfTDQh5lqWHANexoOZVWk+0uSmztsg6fJ1zjiKJPEH1q2GqK5rUFPfdG9IE4
         opz2b14Z8qxt807lTkwn/rwF3WjGzUXB/0k3Re5y+WWivY5l8FQV/IC/fEQivNAZmUkX
         jiXF5tamQLLazt9wf36uRenI2fjc3oa1WgK3xU5MqKg9HvQ9G9ptZ3D+nNk/ufKQAW9W
         kF3A==
X-Forwarded-Encrypted: i=1; AL+hErE/BvlLohmPfs6D1FRixbIvsl879HjeKAUGx3pL9xneKPTVhQ2zE+kpR4NTw4SBUDcgs3AEj5qRC1I=@lists.xenproject.org
X-Gm-Message-State: AB4q+uFU3/LLUNHjlWJdJzZNPVI8V33TMz4NE70Ql8SQJyqPqe2U/D7k
	NhxLRe4+6R/0WLUy/Lw74R5Q5dSm7AsLfthTwwvNg1irHHGX4kRogT7X
X-Gm-Gg: AZFdTZfPStWRE4M2VyvfZ/xUk6+HDULfb6gZ98Y+1ckUdfxJmciFszQQPh4p87iwQSR
	fvbalTVXBptWkEkznC2DPsj2ybXgCHErAPKQtQti0Yp7Wsr7aV/zkIEOZh+l23KCnxwTGZT4dUx
	vV7r4zlhPwrzS56TG5hZOYqYTe6XV6yUDoAwTzsJWEl/+WpczwasldB4g5LfKAV96/mxlwBC+Tx
	axwkXfXhNung2ujJMbicYi89nFDEnDeXnwbfHyk3RmFBq1C8Ik0jId/VxMl1CnrSB74c5faU3ar
	JQsHU4fCD7DhICmSa2XO2cRh/fj5KRerO1pIK00BsHVftJeO1KnGVDaxo2BzY0BOk+zmbfy4bH5
	msIsKQfEQO+xf9Qy3GyXn9G3W5YCUaC78bitNuzSuMN3KHpJCP26FJyE54MIYmlIv4GO+c3YqbJ
	FKylI/6y6cuHRrydfvRnaaANkXAVJ6ZINAPsDqBz7T0Gi4xsaaYD/pWLKDmLlG/x8TpFug9UDHz
	aBSofgoCmi2jdSIZa7n1558VPdRS2GhDzTu+14l+2J1Nxk/3aNVyUGsCCcUcqGSrbPpfbDEk9aR
	MNB9oy54I6l7K4SFpz5hyWuvQjo8ec8QdmvJGC1v9XYKwbxDa6P0wVLzmTGNF8u+RR463FbLU+f
	Q+rr8yrjFdCdg8ElwIC/+gHVxrJKq7zDSczwsdZVOQNI=
X-Received: by 2002:a17:907:c613:20b0:c59:b602:7c94 with SMTP id a640c23a62f3a-c5a7e230dd8mr360372166b.22.1798796702842;
        Fri, 01 Jan 2027 01:45:02 -0800 (PST)
Message-ID: <de8661b7-808b-4923-9881-070f4678b836@gmail.com>
Date: Fri, 1 Jan 2027 10:45:00 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [XTF][PATCH v2 1/8] build: pass -fno-pic to the assembler too
To: Baptiste Le Duc <baptiste.le-duc@vates.tech>,
 xen-devel@lists.xenproject.org
Cc: Andrew Cooper <andrew.cooper3@citrix.com>,
 Anthony PERARD <anthony.perard@vates.tech>,
 Michal Orzel <michal.orzel@amd.com>, Jan Beulich <jan@xenproject.org>,
 Julien Grall <julien@xen.org>, =?UTF-8?Q?Roger_Pau_Monn=C3=A9?=
 <roger.pau@amd.com>, Stefano Stabellini <sstabellini@kernel.org>,
 Alistair Francis <alistair.francis@wdc.com>,
 Connor Davis <connojdavis@gmail.com>, Hiago De Franco <hfranco@baylibre.com>
References: <1798454137.8631fc262581453bbf619ec5b2062170.1a2bc3851060005ffa@vates.tech>
 <1798454463.8631fc262581453bbf619ec5b2062170.1a2bc3d4b740005ffa@vates.tech>
Content-Language: en-US
From: Oleksii Kurochko <oleksii.kurochko@gmail.com>
In-Reply-To: <1798454463.8631fc262581453bbf619ec5b2062170.1a2bc3d4b740005ffa@vates.tech>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-purgate-ID: tlsNG-16d1c6/1798796703-85949099-4A4A137B/0/0
X-purgate-type: clean
X-purgate-size: 1070
X-Spam-Status: No, score=-9.4 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/28/26 11:40 AM, Baptiste Le Duc wrote:
> COMMON_CFLAGS carries -fno-pic, but nothing passes it when assembling .S
> files. On toolchains configured with --enable-default-pie, the default on
> Debian, Ubuntu and Arch, the RISC-V compiler driver then hands -fpic to the
> assembler.
> 
> This makes no difference to the code generated on x86. On RISC-V it changes
> how pseudo-instructions expand: in PIC mode, la loads the address from the
> GOT instead of computing it PC-relatively. XTF tests are linked at a fixed
> address and have no loader, so they never need PIC.
> 
> Move -fno-pic from COMMON_CFLAGS to COMMON_FLAGS so it applies to C and
> assembly alike.
> 
> No functional change on x86.

Nit: with the first paragraph now saying only the RISC-V driver passes
-fpic, one of these two x86 sentences could go.

> 
> Signed-off-by: Baptiste Le Duc <baptiste.le-duc@vates.tech>
> Reviewed-by: Hiago De Franco <hfranco@baylibre.com>
> ---
With Nit fixed:

Reviewed-by: Oleksii Kurochko <oleksii.kurochko@gmail.com>

~ Oleksii


Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43970606A322
	for <xen-devel@archiver.kernel.org>; Thu,  3 Dec 2026 08:20:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UsuYt7Z0
Received: from list by lists.xenproject.org with outflank-mailman.1511785.1704163 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZ22l-0006m6-4O; Thu, 03 Dec 2026 08:19:55 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1511785.1704163; Thu, 03 Dec 2026 08:19:55 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZ22l-0006lz-1O; Thu, 03 Dec 2026 08:19:55 +0000
Received: by outflank-mailman (input) for mailman id 1511785;
 Thu, 03 Dec 2026 08:19:54 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92) id 1xZ22k-0006ls-CA
 for xen-devel@lists.xenproject.org; Thu, 03 Dec 2026 08:19:54 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xZ22j-00BDIj-E0
 for xen-devel@lists.xenproject.org; Thu, 03 Dec 2026 09:19:53 +0100
Received: from [10.42.69.10] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b112606-bab6-0a2a0a5309dd-0a2a450ad22e-38
 for <xen-devel@lists.xenproject.org>; Thu, 03 Dec 2026 09:19:53 +0100
Received: from [209.85.128.51] (helo=mail-wm1-f51.google.com)
 by tlsNG-4011c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b112629-f2d2-0a2a450a0019-d1558033ecc0-3
 for <xen-devel@lists.xenproject.org>; Thu, 03 Dec 2026 09:19:53 +0100
Received: by mail-wm1-f51.google.com with SMTP id
 5b1f17b1804b1-4a2d6d01ecbso74622775e9.0
 for <xen-devel@lists.xenproject.org>; Thu, 03 Dec 2026 00:19:53 -0800 (PST)
Received: from [192.168.1.6] (user-109-243-65-71.play-internet.pl.
 [109.243.65.71]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab65cb41f4sm80272533f8f.7.2026.12.03.00.19.52
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 03 Dec 2026 00:19:52 -0800 (PST)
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
        d=gmail.com; s=20260707; t=1796285993; x=1796890793; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1YARNTlMmH72s8+CZcqcRWiwF6KoCxKT01eOwrE+LBw=;
        b=UsuYt7Z0FPi+izF04ZbZs5aU3LZjjutZbAs47rKiAar4d464iAj+N2kR7rX8Ae5R9g
         0UXWeg4ktks+xauDalw8yeTafQ/8j6N283WIcTsbbOP2QSZBMwK/izVgF/RCDSfZUBiv
         VBz1jmksV2H9B92lVCPgln3v7bbGmjkUlX23ADlH08eCkMevKxCh/TnB/ZikujSlje+A
         2UwPs0wDwf1VJcNJxZcVuEdO92XBBq/j+2QgYIs6PdOpt8kqcwsHSYBWON4g1pfQXxZh
         mYL3Gcs6T0SC5mNelTjRpeKzc0n2gys5R9JRDTI8eZS70StH5gp6SmM0KJZOQeyxbFiB
         nOHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796285993; x=1796890793;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1YARNTlMmH72s8+CZcqcRWiwF6KoCxKT01eOwrE+LBw=;
        b=xsMmNEJghkDYOzwtJd3AASaQft4zihfXdrmLMjoKuTWJGBzFIvHx+9EF3KWl+euDNy
         ZQDOinhR/qFPiN2KGAtQdGaGl5bY646rtp/sblzbmuI0OrSMvdihBXkbtxjK7V8UQ9Gi
         F35L7r20tHiKLrfP22hIuo5XY5bnny0BwPoVVS/9F13gE3tblrYEgu1vRwMSGRvL7usG
         212sDLyKPVxo+W2Gq4Wl52RHO1kJsb0eknLapbUAGbFGiEk+zjjE/XArAcCCUeAStMtx
         O5tuDmhaeNiT0GAHUfykTrnlV1BoDoGdLtDMVjODwjY9KpdVBGLtDTs/yEVdRjZllbzu
         FSIQ==
X-Forwarded-Encrypted: i=1; AL+hErEgKbklBHRcV+IHR8hhUYh2GOIYs19bsnjrZxY3s2NBOinxZ3rRTqBMu58chgNSLALZYb8Yp6sX+EE=@lists.xenproject.org
X-Gm-Message-State: APuU4Z+LwgnmKyaOhaxGX2FwkJmcyeHkjJoZh0kVFF35nBWsYZssWV90
	5ijyIPLpvR3PuawgdRXSqMl+6xX/vd8+XD3nGAbufLnPUsnkpO9cWN4l
X-Gm-Gg: AZFdTZcEfCQG2QMWmp5AxvPPbXtrPW31vthsMaabg41SzlKFDbM3kFOKmSpnvpz3ys6
	dEtsBJSc8X0wtKaLDp2p6xOzhpf9bPxzR5XDFHusuf+EsG0ThAt6mYQ1XL5oWyLVWvk6+iuTXJo
	oGpG1EbHxjBF1UbitXVUnDjMs3qpkFel8hS366Q9Wm+l3o1h0Dh9KVExrKNpA9YFtF9laO5by77
	9wDy66zaMzIP0YWnENVxsMzxau66mcUoWSBDDdJff3zbIoyxTZklArTPp++1TdhyulX5HegpnZJ
	KY9uNbkNtXSiiHCEOFXTdS9Ek15NCoHb4P8QXuDIJIjv1hga5m19utZ73XQk6i0T3Vh8oRTBKcX
	Gp5MolOnlHkCG3ZOJMMmIsUI3WZCexi4SGe8oXpI0Cs/+Qw5+anCC4xCnZrdilGvMHekb0BV+Tb
	XwWnFgk7AGuY5ukcJBjuegXNykZ8skS/QjlM6fBgHb5nv+Bur++Ndt8jCvauwoueZ4xyFP/dduv
	0UABwhz91aDmzjIvWtuRKwLXMS09Iu4z0nn7l3VOJWFd8NJbSqAUUIq1QYvyfspzLss9/XSZFPq
	IQE5h82eW1udu6a0pEjWKXmyCDv4LUncSsnBimbQEJgHDHvJh38aWrY5nubf8GBO5fJPLNuMXEZ
	h
X-Received: by 2002:a05:600c:4f50:b0:4a2:1612:637a with SMTP id 5b1f17b1804b1-4bb888063f3mr1064061545e9.16.1796285992742;
        Thu, 03 Dec 2026 00:19:52 -0800 (PST)
Message-ID: <008f2792-228f-437b-8bb1-7dc44228e214@gmail.com>
Date: Thu, 3 Dec 2026 09:19:51 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] xen/riscv: remove duplicate fdt-kernel.h include
To: Hiago De Franco <hfranco@baylibre.com>, xen-devel@lists.xenproject.org
Cc: Alistair Francis <alistair.francis@wdc.com>,
 Baptiste Le Duc <baptiste.le-duc@vates.tech>,
 Connor Davis <connojdavis@gmail.com>,
 Andrew Cooper <andrew.cooper3@citrix.com>
References: <20261202-riscv-drop-dup-include-v1-1-1f422aa178a7@baylibre.com>
Content-Language: en-US
From: Oleksii Kurochko <oleksii.kurochko@gmail.com>
In-Reply-To: <20261202-riscv-drop-dup-include-v1-1-1f422aa178a7@baylibre.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-purgate-ID: tlsNG-4011c0/1796285993-502F0CFC-E20F20CA/10/73395122804
X-purgate-type: spam
X-purgate-size: 360
X-Spam-Status: No, score=-9.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/2/26 3:47 PM, Hiago De Franco wrote:
> domain-build.c includes <xen/fdt-kernel.h> twice. Drop the second one.
> 
> No functional change.
> 
> Fixes: 913cf380cf ("xen/riscv: implement make_timer_node()")
> Signed-off-by: Hiago De Franco <hfranco@baylibre.com>
Reviewed-by: Oleksii Kurochko <oleksii.kurochko@gmail.com>

Thanks.

~ Oleksii


Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AAAE606A31A
	for <xen-devel@archiver.kernel.org>; Fri, 25 Dec 2026 13:50:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bsjgunxR
Received: from list by lists.xenproject.org with outflank-mailman.1549824.1722961 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xh5gH-0003wG-8z; Fri, 25 Dec 2026 13:50:01 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1549824.1722961; Fri, 25 Dec 2026 13:50:01 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xh5gH-0003w7-3h; Fri, 25 Dec 2026 13:50:01 +0000
Received: by outflank-mailman (input) for mailman id 1549824;
 Fri, 25 Dec 2026 13:49:59 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <oleksii.kurochko@gmail.com>) id 1xh5gF-0003vx-MA
 for xen-devel@lists.xenproject.org; Fri, 25 Dec 2026 13:49:59 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xh5gF-00Fx8C-32
 for xen-devel@lists.xenproject.org; Fri, 25 Dec 2026 14:49:59 +0100
Received: from [10.42.69.8] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b2e7487-8faa-0a2a0a5109dd-0a2a45088e1e-0
 for <xen-devel@lists.xenproject.org>; Fri, 25 Dec 2026 14:49:59 +0100
Received: from [209.85.218.43] (helo=mail-ej1-f43.google.com)
 by tlsNG-c1860d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b2e7486-f659-0a2a45080019-d155da2bc91f-3
 for <xen-devel@lists.xenproject.org>; Fri, 25 Dec 2026 14:49:59 +0100
Received: by mail-ej1-f43.google.com with SMTP id
 a640c23a62f3a-c55abbe80d3so519854366b.3
 for <xen-devel@lists.xenproject.org>; Fri, 25 Dec 2026 05:49:59 -0800 (PST)
Received: from [192.168.1.6] (user-109-243-65-71.play-internet.pl.
 [109.243.65.71]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c599a6376e8sm535906566b.58.2026.12.25.05.49.57
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 25 Dec 2026 05:49:58 -0800 (PST)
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
        d=gmail.com; s=20260707; t=1798206598; x=1798811398; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4ZN1OtYkByKylygJm/nxy7bVifPKxwNMbwEvCotf39A=;
        b=bsjgunxRJaCmbvdk6Hy0EiwfitvaaQ2Zwqxi8Aa8b2knlNz6DjeM3ZssCya59AROYg
         N5mBz1UYUGH1lL8wEvQajwxJhJxmciicKs7h/KkQs+R8g/CPhnCDJw03tvY2ZcTRP1Z2
         e4HAi1Xn9w6KgCGWxkxsfg/V27/IyhqbmDOD/7JSVgoiHfJ0RHva2gtxkuimIASN53aF
         xg535ML37oqYlaYeNXZ9uxfqt/p9gGqdAr1RdrI2biNgXYEY7bHZKSXReg87zEAdfgZj
         /c71n6oH+qJhazwQ6+ZWhFzISQJHOzV55EJ2U4fKDFz7hsdK7eOYPZ05NfzPNj7SGoRx
         erLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798206598; x=1798811398;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4ZN1OtYkByKylygJm/nxy7bVifPKxwNMbwEvCotf39A=;
        b=U5V8Mqry28kmuTmoWOfVrGuf51K9JzNjh8PqJhIo2wbEw0o5JxTV5g2RN6eaLgCKPp
         S8tcWGYY5tevL0as9QKpgOlP4dWanq9xyzuPWHvZkoba8iXAwrQ2F2Fi8ylsquyvK7dE
         d9168fkiGfQNLdoUYKBSDrr3+YcttKx5c7xZQCPTNzVXO6Bkkz2vDOCvYMaR5gYy80Og
         TdZna8sI4pZUYyaP8lOvzxzIl3RtdiLxPZRS5ogXY1VgS5wzB2IULMC0X8XcgLsJkiFZ
         dl5kCcRnEdxXiYU4KXVTUUyaSoQl3jegvViTnzQymFU0KqnyqWEFbT1x9oUpe85UrhwU
         FtnA==
X-Forwarded-Encrypted: i=1; AL+hErHWie/BYqbI9ZKuutMj+4cTtXnbOdoVNEsKDiH67P8DeuiN4W3Zt1hoSIVh2+5A6ZQR2RL/SB9/KC4=@lists.xenproject.org
X-Gm-Message-State: AB4q+uEsJhjOhk5xE+lK6KTRIECvVen2vy2zSY8LekzxQ0fe8vq2rlQS
	57rTMk1kp8zS2iGhtlr9zs7gRZQNhldyRgPZ+WRHhvoe8WZJ4VyCzVvdJgCyZA==
X-Gm-Gg: AZFdTZecKJC3azdWhbtKiM3SuESREhKF7o9gYZsdiRsGLl2usKLu+7OQMLUACt0Eri9
	+l/ae2EEcWbsu4JOw+22y5E6XyBclqe3kOuEMHFIYFEip1klAmexLfHc22amPjoGU2YdwD9s6a/
	zKmn1kwqLRb27ezzznh35a8l0v3BusakjJ3PwzZ9ggv6i34qYBfYK8g9sxmQatL+/4QGDziTsy+
	8py/yYHA+DjHYVu3G+LwRu0zb1MpaXEXTHIuXW7vCIdzq0TZb2nEUM4BfZIVq0X8k1lRBQ3swRn
	lQmGytUO6e3Eah9ZKMOZ9S7Hrf+rEfbIYTEz06rsDijiQEL6yijDdpgoOmhGdQbOUQZG2T1y2+o
	JTanzYxcIq0z2c+/4wO0+U9qG6Vu7JaWi4VhQ4MIwj/h7IyNMUz4dw7LRqpTPde6XiUjL5JKgX+
	UbtIlaC7SBN4L2pMrxw1wuu9xElKlDxPIrMLO6yTuLzYNQ435Bmv6zMd0zNKVRF8L2n8QTmg2Y8
	aiGj/b0i1khPyHQs8nVhYhFTWj2AnpKRz5Hkkngtjr9BWJJ06zw3asvwS/M4WlLH/Ir9paf+4SW
	NHKBE9+NzhSg+8NlbjXPze0PN9N+ryLxTAzq5t+JJs0HealLpZJ/U0tPOxsE02Ebyw5wwSP0y67
	i3dWelv69mNDoROFwi28GZvY=
X-Received: by 2002:a17:906:9c93:b0:c51:c6e1:3cf4 with SMTP id a640c23a62f3a-c59ea5ff5b2mr767261766b.6.1798206598527;
        Fri, 25 Dec 2026 05:49:58 -0800 (PST)
Message-ID: <81ae1220-01ad-4d5a-b0ec-e2680ef16eb6@gmail.com>
Date: Fri, 25 Dec 2026 14:49:57 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 1/2] xen/riscv: mask sub-word values in emulated
 xchg/cmpxchg
To: Yang Wang <wangyang25@otcaix.iscas.ac.cn>, xen-devel@lists.xenproject.org
Cc: Alistair Francis <alistair.francis@wdc.com>,
 Baptiste Le Duc <baptiste.le-duc@vates.tech>,
 Connor Davis <connojdavis@gmail.com>
References: <179818170345.483489.16704613739660927601@otcaix.iscas.ac.cn>
 <179818170345.483489.14463512214059737833@otcaix.iscas.ac.cn>
Content-Language: en-US
From: Oleksii Kurochko <oleksii.kurochko@gmail.com>
In-Reply-To: <179818170345.483489.14463512214059737833@otcaix.iscas.ac.cn>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-purgate-ID: tlsNG-c1860d/1798206599-D694287B-36C3E00A/0/0
X-purgate-type: clean
X-purgate-size: 2161
X-Spam-Status: No, score=-9.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/25/26 7:55 AM, Yang Wang wrote:
> In xchg() and cmpxchg(), signed 8-bit and 16-bit values are converted to
> unsigned long before __xchg() and __cmpxchg() are called, sign-extending
> negative inputs (e.g. (int8_t)-1) across the upper bits.
> 
> emulate_xchg_1_2() and emulate_cmpxchg_1_2() shift `new` and `old` left
> by `new_val_bit` without masking them with `mask`:
> 
> - In emulate_xchg_1_2() and emulate_cmpxchg_1_2(), unmasked upper 1-bits
>    in `new_` corrupt adjacent bytes in the containing 32-bit word via
>    `or %[scratch], %[scratch], %z[new_]`.
> - In emulate_cmpxchg_1_2(), `old_val` is masked with `mask` while `old_`
>    retains the upper sign-extension bits, so `bne %[old_val], %z[old_], 1f`
>    is taken and nothing is stored. Because emulate_cmpxchg_1_2() still
>    returns `old_val` (which equals `old` after casting back to the type
>    of `*ptr`), the caller observes an apparent success while memory is
>    left unchanged.
> 
> Mask `new_` and `old_` with `mask` and use `unsigned long` for the
> shifted/masked temporaries (`new_`, `old_`, `old`, `old_val`, `scratch`)
> so that both operands of `bne` remain zero-extended on RV64 (avoiding
> 32-bit `sllw` sign-extension when bit 31 is set, such as uint8_t >= 0x80
> at offset 3 or uint16_t >= 0x8000 at offset 2).

Nit: the current code doesn't use sllw there, so the parenthesis reads
as if it described an existing bug. Maybe something like:

   Mask `new_` and `old_` with `mask`, and use unsigned long for them
   and for the other locals of the two macros (`old`, `old_val`,
   `scratch`): bne compares full 64-bit registers and `old_val` is
   zero-extended by `mask`, whereas a 32-bit `old_` may be held
   sign-extended on RV64 (e.g. when computed with sllw), which would
   make the comparison fail whenever bit 31 is set, i.e. for a uint8_t
   >= 0x80 at offset 3 or a uint16_t >= 0x8000 at offset 2.

> 
> Fixes: 51dabd6312ce ("xen/riscv: introduce cmpxchg.h")
> Signed-off-by: Yang Wang <wangyang25@otcaix.iscas.ac.cn>
With Nit: fixed:

Reviewed-by: Oleksii Kurochko <oleksii.kurochko@gmail.com>

~ Oleksii


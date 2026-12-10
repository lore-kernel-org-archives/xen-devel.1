Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AAA5606A32D
	for <xen-devel@archiver.kernel.org>; Thu, 10 Dec 2026 12:18:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XRLPo1u5
Received: from list by lists.xenproject.org with outflank-mailman.1521453.1708994 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbd5s-0003Hg-2X; Thu, 10 Dec 2026 12:17:52 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1521453.1708994; Thu, 10 Dec 2026 12:17:52 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbd5r-0003HZ-W0; Thu, 10 Dec 2026 12:17:51 +0000
Received: by outflank-mailman (input) for mailman id 1521453;
 Thu, 10 Dec 2026 12:17:50 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92) id 1xbd5q-0003HT-CW
 for xen-devel@lists.xenproject.org; Thu, 10 Dec 2026 12:17:50 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xbd5p-001HzP-PT
 for xen-devel@lists.xenproject.org; Thu, 10 Dec 2026 13:17:49 +0100
Received: from [10.42.69.12] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b1a9864-8faa-0a2a0a5109dd-0a2a450c920c-34
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 13:17:49 +0100
Received: from [209.85.221.52] (helo=mail-wr1-f52.google.com)
 by tlsNG-d25034.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b1a986d-f479-0a2a450c0019-d155dd34f1bd-3
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 13:17:49 +0100
Received: by mail-wr1-f52.google.com with SMTP id
 ffacd0b85a97d-4ac08f4a0b2so518317f8f.3
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 04:17:49 -0800 (PST)
Received: from [192.168.1.6] (user-109-243-65-71.play-internet.pl.
 [109.243.65.71]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc24306bf5sm9741335e9.11.2026.12.10.04.17.48
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 10 Dec 2026 04:17:48 -0800 (PST)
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
        d=gmail.com; s=20260707; t=1796905069; x=1797509869; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1rCri4rxSd1J7HkoJ7cuKf4p94OpzOkCTinDCqnyNKs=;
        b=XRLPo1u5mK5JRxQq8jvOZpI1I6oBPK+R+9bbIVjjcWNxxZqbLI3KEZqgqHH26ouBm7
         OBtLWtzL6dmufZieD1L2zY5y4MYTK5wbtlgToqlCB4nMsoHYWS/Lt/PFIENCTR0g7XhA
         Ho0yhGtNKcTgt5nkrujmDsS68Ydpu/Hp5elcF4zFeQbHnsbulEJuCJ0S1jnNeMjtDAEg
         UhJCJh9Td+7rsSZF2Ysx3ky+hE5vTlAPbIStusqpUqMztzXuemZvyzXS1FTYm1uvmB6E
         fRjzCKS8J4wp88B1YXr90jka7nWnJC11f+G52ylJGQq1vNXu+RC4qJVlTk5qqWIeWa+Z
         ladw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796905069; x=1797509869;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1rCri4rxSd1J7HkoJ7cuKf4p94OpzOkCTinDCqnyNKs=;
        b=MfMQjTagJfNhOLXd0DjbI+ID+XQiKGn0GlehYj2gUfjD7yb+8Hx1iEA9SU9hdhqa6w
         WJDRwFYFgLUI+5MafHlai4I+rho3O3jJxWc+pjXN4gS+hP95a+gh17m9e8rZNA2ZsceM
         RTcC8H6vHHTDBaz7D8k2SA6AfbWb/Swl9xEW43EkgVLYTVyVxcNZelhEMQUbfEpH/Hz8
         r0rdKJyxjaNrFpuWzJAY7AyQjuZpQDiihBVkCHo4QYJ56CMHMUWFP937tcrjg8xq6564
         WCX8yGDw7JVF68xM+SB7t8vkC3EnvdPHIRkOpTAG0zMHY1ZAv7dKTAipUjVnFmHKR0R9
         AFsg==
X-Forwarded-Encrypted: i=1; AL+hErGnjTEg/h/dgyF+SwY75MjUiK47L5RIKFgMAzGBJ6cGMfSmnH5Xe0wG13CMpvQU7CCOdqCwiZDbm/c=@lists.xenproject.org
X-Gm-Message-State: APuU4Z+5Zxip0flf+UbXclkNE4c3KteAYfFyhK5ReQLytG8UfHJ4hkIT
	wmhcABY0i2O8/CpWojizFnO8gG9vJLMGdlYghFlXhSdoM3g5Xd249u/s
X-Gm-Gg: AZFdTZftKmOjCarAUR4bNdhALymJdQ1OyUXUrigpxliXmdqC9tF3fO5JWjp0idWp0mE
	9McNKzrMjtWciMI9RHeGrTRhgZ9TLQDqjIs261RDKr7kb8ATAJWTKOZTfvfAIg9Gj59vLsEsiIs
	sEz66IK2GamWZHOmI9oXHXXB7j8lQB3Btbavh/fziPaRUfJhjbct36myMMukA+4mG+cyAVs24vA
	XlUP+lfvuC8L/sjXItBhIyTnvAQfQcgswF2ZColrqFu6xWrvdYfDrFRgxjrg3nPH+EtNKldvBOW
	LKpDuyXzI6hLbZDqifn0T4UrL7XV0ifW5okntLYjS0O9YK1ww7ATqZGfGQmKF34VzjChbXxf9UW
	d4NmzxbuJsWXvwT5HKbS59LUOUD4+b5qwd0I4/Vj7cfV/nZn3Xau5BkrJrsmBQAeG1TZqr16D+Z
	0bqCJjIkSDwNk5o5KUgAVb3x7ymZ9sXiDswFp5Y3RxsDGIfAthYuMxqEvGQqypMjjFuNEL081Oc
	bnAdt81cb9sz89is/+jIPSJ7Cno8FydBkY6jfS6GPVrX6D37yI4i/oVEMOFo5h5E7HFVgJ0znOn
	j9jizh4kggYMhYvm2qBHxYmoZSQ0deaZHFoL7Xs8LGJCvjRg5+AO0iobvkVzIDKh+I+HYSfRgkc
	VoQ==
X-Received: by 2002:a05:600c:a49:b0:4b1:4017:c4f4 with SMTP id 5b1f17b1804b1-4bc0ed410eemr104964425e9.20.1796905068994;
        Thu, 10 Dec 2026 04:17:48 -0800 (PST)
Message-ID: <a9d6523b-1854-45b5-a410-68740dd1b095@gmail.com>
Date: Thu, 10 Dec 2026 13:17:47 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] xen/riscv: don't expose Smaia to guests
To: Carlo Caione <ccaione@baylibre.com>, xen-devel@lists.xenproject.org
Cc: Alistair Francis <alistair.francis@wdc.com>,
 Baptiste Le Duc <baptiste.le-duc@vates.tech>,
 Connor Davis <connojdavis@gmail.com>,
 Andrew Cooper <andrew.cooper3@citrix.com>,
 Anthony PERARD <anthony.perard@vates.tech>,
 Michal Orzel <michal.orzel@amd.com>, Jan Beulich <jbeulich@suse.com>,
 Julien Grall <julien@xen.org>, =?UTF-8?Q?Roger_Pau_Monn=C3=A9?=
 <roger@xenproject.org>, Stefano Stabellini <sstabellini@kernel.org>
References: <20261210-riscv-guest-no-smaia-v1-1-cd53648b12e9@baylibre.com>
Content-Language: en-US
From: Oleksii Kurochko <oleksii.kurochko@gmail.com>
In-Reply-To: <20261210-riscv-guest-no-smaia-v1-1-cd53648b12e9@baylibre.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-purgate-ID: tlsNG-d25034/1796905069-778D5A5B-1B82FC23/10/73395122804
X-purgate-type: spam
X-purgate-size: 1544
X-Spam-Status: No, score=-14.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/10/26 11:02 AM, Carlo Caione wrote:
> Smaia is the machine-level part of AIA: all it adds over Ssaia are
> M-mode CSRs and interrupt files, none of which a guest, running in
> VS/VU-mode, can access. Yet it is listed in the "riscv,isa" handed to
> guests whenever the host implements it.
> 
> Fixes: 282bbc3cabf9 ("xen/riscv: introduce guest riscv,isa string")
> Signed-off-by: Carlo Caione <ccaione@baylibre.com>


> ---
>   xen/arch/riscv/cpufeature.c | 2 +-
>   1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/xen/arch/riscv/cpufeature.c b/xen/arch/riscv/cpufeature.c
> index b1c614867c..7b8d048f62 100644
> --- a/xen/arch/riscv/cpufeature.c
> +++ b/xen/arch/riscv/cpufeature.c
> @@ -196,7 +196,7 @@ static const struct riscv_isa_ext_entry __initconstrel riscv_isa_ext[] = {
>       RISCV_ISA_EXT_ENTRY(zba,            ANY),
>       RISCV_ISA_EXT_ENTRY(zbb,            ANY),
>       RISCV_ISA_EXT_ENTRY(zbs,            ANY),
> -    RISCV_ISA_EXT_ENTRY(smaia,          ANY),
> +    RISCV_ISA_EXT_ENTRY(smaia,          NONE),
>       RISCV_ISA_EXT_ENTRY(smstateen,      ANY),
>       RISCV_ISA_EXT_ENTRY(ssaia,          ANY),
>       RISCV_ISA_EXT_ENTRY(sstc,           NONE),
> 
> ---

Reviewed-by: Oleksii Kurochko <oleksii.kurochko@gmail.com>

Doesn't the same apply to Smstateen, though? Its S-level counterpart is
Ssstateen, and as hstateen0.SE0 isn't set by Xen, a guest acting on
"smstateen" and touching sstateen0 would take a virtual instruction
exception.

~ Oleksii



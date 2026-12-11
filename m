Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3500606A329
	for <xen-devel@archiver.kernel.org>; Fri, 11 Dec 2026 15:01:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jaT4M38F
Received: from list by lists.xenproject.org with outflank-mailman.1524143.1710694 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xc27C-0005Zx-L4; Fri, 11 Dec 2026 15:00:54 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1524143.1710694; Fri, 11 Dec 2026 15:00:54 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xc27C-0005Zq-HU; Fri, 11 Dec 2026 15:00:54 +0000
Received: by outflank-mailman (input) for mailman id 1524143;
 Fri, 11 Dec 2026 15:00:53 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <oleksii.kurochko@gmail.com>) id 1xc27B-0005Zk-9u
 for xen-devel@lists.xenproject.org; Fri, 11 Dec 2026 15:00:53 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xc27A-00GcZc-N1
 for xen-devel@lists.xenproject.org; Fri, 11 Dec 2026 16:00:52 +0100
Received: from [10.42.69.12] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b1c1017-bab6-0a2a0a5309dd-0a2a450cca5c-36
 for <xen-devel@lists.xenproject.org>; Fri, 11 Dec 2026 16:00:52 +0100
Received: from [209.85.221.46] (helo=mail-wr1-f46.google.com)
 by tlsNG-d25034.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b1c1024-f479-0a2a450c0019-d155dd2ee5c7-3
 for <xen-devel@lists.xenproject.org>; Fri, 11 Dec 2026 16:00:52 +0100
Received: by mail-wr1-f46.google.com with SMTP id
 ffacd0b85a97d-4c84abcb7bdso613557f8f.1
 for <xen-devel@lists.xenproject.org>; Fri, 11 Dec 2026 07:00:52 -0800 (PST)
Received: from [192.168.1.6] (user-109-243-65-71.play-internet.pl.
 [109.243.65.71]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc2a774a88sm62718245e9.5.2026.12.11.07.00.50
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 11 Dec 2026 07:00:51 -0800 (PST)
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
        d=gmail.com; s=20260707; t=1797001252; x=1797606052; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lqNPOZFYSftqNbojHRVdxIIO6MZsIm/z8VgRuGEtqsA=;
        b=jaT4M38FxUAOcXEyUTcacLxKGd02Ojlhebx9q7MrnO3zU12MKCA/v/ldOeiouIDZx8
         Gdg3ezWsf61uU62SXk7dnnchoXL9h3RVJgCIXdS8B3dD/0CAdCgGxPMwa3Vw5XQWovYF
         njM+fEDwrs+irypDxLVhs5Pf1spSGqky/gdzO+pf6N9c7QdsXb1KjWVIVVmvqOQlpdNh
         P4LabZnrA+1D9kMG5qjZMJnk76I0BUuiZnKpYos+gMD4ay7zrESAbE+A8Clr3a078VD0
         0sLZqsXyFScdXcUeldB/3mYicpSTVbrYJV+UcFwdXjA/0NUhm10pUsE9lxxBn/4lhhyd
         mF2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797001252; x=1797606052;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lqNPOZFYSftqNbojHRVdxIIO6MZsIm/z8VgRuGEtqsA=;
        b=WpnXIm4pzcVvyi4MIWTOUrXipLgeZv/iFWc43nUX/CSoZ7kue9SERxlrPwYb1tQn/g
         w3Iw6T0vJEISAT9SztF0+RShMWvJwMccWjqzr6rKRGxJ4zvNaQNcPIn5l0J1bb4LbEId
         w41dkBCD3U8g0LPhXTRAS6krR0Yev5rf6ntF20fgr82QoXw+CdQprBEPtlXpEPnG9WYT
         NUnC723RHizCOLiQBcBCBEL0Sz34vpMmp9PENmxW3lJdR3HzEoRv0AVsFCvd1bGo3P/0
         qsFjkJLG1FAAro7b7EHGLKxnH9PmmwCgjQnW0xz9lz0z9DeP9RyDTCzHWzE/2qnyo83r
         i3+w==
X-Forwarded-Encrypted: i=1; AL+hErHj6sQu8y1Bytxmkp6RhRn+5e4IWr32iXc7AyadS1OgufwVcMnjFAD17+g210ZR7UeS3h6SocZF19o=@lists.xenproject.org
X-Gm-Message-State: APuU4Z9bGMcH5dnuv6NAQLL6Se4XnV8vJiwOOBRA9xhjeePBUF+fzuLd
	fmxRC/3xCBqRhvG6Zl443cPPi1aPMXM0l6g+8VkwYrDVDS3NVIxCzAPW
X-Gm-Gg: AZFdTZfcbvqzz903lqZWhgNNnZDQsiPKs1r90Rcn7wy360+ttlqIHncoBCyD0gRNk1X
	85EZXvjLzRBa1NV63Q43TU9UNsxBirm/m+nx4N+x6jE3GTN9XFfVjZurX8qh+0esXqf3TXZ/cxz
	gFFl/FJZ691Bij/Ev3c9SGiVQRAwhTRvJJr3Dy0u5yJnCch2lOfpWF7Jdq452t4zzCqsX/+3os1
	+kiyHBakfWuiGPnsf4RMEWPJ/BKwtafIBOhjI/AfDjWU7xOjkVZ0Pllmz/hMGQFPkrLDNprTaZ3
	T6Gt/lZWMfeMbI5WsCcBveXgNOzoxLeKG3+YT6vmKJZzjFZ4ARfE0WkOcbg9CZkxrESYKLTsLZ7
	UJgrgmFaqJjAVFS0QCC5zqscXeDhYRGZkQB549Mo49OBLYtGhUdfhoTsHre8L9A0KRvGASc/IhS
	9cfNbERJ1QJZWP3jfjOB9//1Im/M/6xITdB60NhumZdclZ87Y2TkLfjtUHj/cA/ExTuD/mpv5EB
	7Q6CVE+CG7Joo6Zyv5tQCgJOC13MgJNQiImecrtIZLXSulXe/wxoxXkULy+v6XKm2I/fIcP1xYp
	57I1C9CUsiUiL90XVm+sQXlH4OEs++uc59tGItz+AldsZZ8iLcjMa1If5hTrbg2/DEVg4BSULI/
	Q0A==
X-Received: by 2002:a05:600c:a46:b0:4bc:2e67:cad4 with SMTP id 5b1f17b1804b1-4bc2e67ce9dmr30985215e9.33.1797001251552;
        Fri, 11 Dec 2026 07:00:51 -0800 (PST)
Message-ID: <35df2fed-50ec-42d6-bf97-ccc506638ce8@gmail.com>
Date: Fri, 11 Dec 2026 16:00:48 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 2/2] xen/riscv: don't expose Smstateen to guests
To: Carlo Caione <ccaione@baylibre.com>, xen-devel@lists.xenproject.org
Cc: Alistair Francis <alistair.francis@wdc.com>,
 Baptiste Le Duc <baptiste.le-duc@vates.tech>,
 Connor Davis <connojdavis@gmail.com>,
 Andrew Cooper <andrew.cooper3@citrix.com>,
 Anthony PERARD <anthony.perard@vates.tech>,
 Michal Orzel <michal.orzel@amd.com>, Jan Beulich <jbeulich@suse.com>,
 Julien Grall <julien@xen.org>, =?UTF-8?Q?Roger_Pau_Monn=C3=A9?=
 <roger@xenproject.org>, Stefano Stabellini <sstabellini@kernel.org>,
 =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger.pau@amd.com>
References: <20261211-riscv-guest-stateen-v3-0-d75649d5b54d@baylibre.com>
 <20261211-riscv-guest-stateen-v3-2-d75649d5b54d@baylibre.com>
Content-Language: en-US
From: Oleksii Kurochko <oleksii.kurochko@gmail.com>
In-Reply-To: <20261211-riscv-guest-stateen-v3-2-d75649d5b54d@baylibre.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-purgate-ID: tlsNG-d25034/1797001252-5073FA5B-7BD3BFAB/0/0
X-purgate-type: clean
X-purgate-size: 1503
X-Spam-Status: No, score=-14.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/11/26 1:07 PM, Carlo Caione wrote:
> Guests are told about Smstateen in "riscv,isa" whenever the host has it,
> yet Xen never sets hstateen0-3.SE, so any guest access to sstateen0-3
> raises a virtual instruction exception, delivered to the guest as an
> illegal instruction one. Nothing these CSRs could enable for a guest's
> user mode (Zfinx, Zcmt, custom state) is supported for guests either.
> 
> Fixes: 282bbc3cabf9 ("xen/riscv: introduce guest riscv,isa string")
> Suggested-by: Oleksii Kurochko <oleksii.kurochko@gmail.com>
> Signed-off-by: Carlo Caione <ccaione@baylibre.com>
> ---
>   xen/arch/riscv/cpufeature.c | 2 +-
>   1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/xen/arch/riscv/cpufeature.c b/xen/arch/riscv/cpufeature.c
> index 855f69d9c3..228fe58f4a 100644
> --- a/xen/arch/riscv/cpufeature.c
> +++ b/xen/arch/riscv/cpufeature.c
> @@ -197,7 +197,7 @@ static const struct riscv_isa_ext_entry __initconstrel riscv_isa_ext[] = {
>       RISCV_ISA_EXT_ENTRY(zbb,            ANY),
>       RISCV_ISA_EXT_ENTRY(zbs,            ANY),
>       RISCV_ISA_EXT_ENTRY(smaia,          ANY),
> -    RISCV_ISA_EXT_ENTRY(smstateen,      ANY),
> +    RISCV_ISA_EXT_ENTRY(smstateen,      NONE),
>       RISCV_ISA_EXT_ENTRY(ssaia,          ANY),
>       RISCV_ISA_EXT_ENTRY(sstc,           NONE),
>       RISCV_ISA_EXT_ENTRY(svade,          NONE),
> 

LGTM:

Reviewed-by: Oleksii Kurochko <oleksii.kurochko@gmail.com>

Thanks.

~ Oleksii



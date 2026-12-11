Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 161EC606A681
	for <xen-devel@archiver.kernel.org>; Fri, 11 Dec 2026 14:52:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tWpbCWZH
Received: from list by lists.xenproject.org with outflank-mailman.1524128.1710676 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xc1yg-0003am-QJ; Fri, 11 Dec 2026 14:52:06 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1524128.1710676; Fri, 11 Dec 2026 14:52:06 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xc1yg-0003af-NB; Fri, 11 Dec 2026 14:52:06 +0000
Received: by outflank-mailman (input) for mailman id 1524128;
 Fri, 11 Dec 2026 14:52:06 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <oleksii.kurochko@gmail.com>) id 1xc1yg-0003aZ-8t
 for xen-devel@lists.xenproject.org; Fri, 11 Dec 2026 14:52:06 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xc1yf-00GasJ-Lz
 for xen-devel@lists.xenproject.org; Fri, 11 Dec 2026 15:52:05 +0100
Received: from [10.42.69.2] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b1c0df2-8faa-0a2a0a5109dd-0a2a4502d6a6-38
 for <xen-devel@lists.xenproject.org>; Fri, 11 Dec 2026 15:52:05 +0100
Received: from [209.85.221.52] (helo=mail-wr1-f52.google.com)
 by tlsNG-720697.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b1c0e15-4900-0a2a45020019-d155dd34f098-3
 for <xen-devel@lists.xenproject.org>; Fri, 11 Dec 2026 15:52:05 +0100
Received: by mail-wr1-f52.google.com with SMTP id
 ffacd0b85a97d-491971ac844so776941f8f.2
 for <xen-devel@lists.xenproject.org>; Fri, 11 Dec 2026 06:52:05 -0800 (PST)
Received: from [192.168.1.6] (user-109-243-65-71.play-internet.pl.
 [109.243.65.71]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e34243cad9sm5590638f8f.38.2026.12.11.06.52.04
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 11 Dec 2026 06:52:04 -0800 (PST)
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
        d=gmail.com; s=20260707; t=1797000725; x=1797605525; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=p7Dyk9r2D8YIO/8VbkiYno2gp4eWlG9QCvSJOA1WaSA=;
        b=tWpbCWZHN9Q1gfALF7ZK6XQimM0zBZ5TosS17a+6Ui0Jpgu4EZ+Z0YP5EaqkcaLYPY
         15Ug4gohbKyXOJpXnOu6M+Vi9i/3oliz5Fc2uu6cyzncuGB2b80lzreku4JtK7xqAeSj
         0M6XF/GgaH3uC9O2Qe012hhEB2qXbHZA3e9hUKknLGuqgMFaBtBBpvMwc4E14RftR+fX
         SCIKhwU1Jew3a1JR1AxZ3gJmJGlLzAKYA5okeXw5ANvh+VULK19FyGGYB+Gqmf218oTR
         JVfMIFSoJSsTiUKbndecdOGq1EHjaCLhk/+nTZoOX3ntZ/H0BeLtX39gMHMNoaGyZxOM
         aQHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797000725; x=1797605525;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=p7Dyk9r2D8YIO/8VbkiYno2gp4eWlG9QCvSJOA1WaSA=;
        b=Bv2QDTfa4iWg5Ef0DQIMBcjzJebDZXDCFK1a0wzcLVz+CM6hJpTdftdhjk3Xp1b2Fm
         ij+iIdrR0nVH03wI2goTtpB1TMV0dmKKuRMGhfH+Bv3CCXTX6AzD5gvlKlCgfuaVGhse
         OrldZ0DXhjz58yoekrWEij4wm6ym5eOmM9X5XQ45i2a3aLJYb9iqku2C/fGNWKuYKX6Z
         81E3Ko6EPlpAM7+EFjwvBoOjfdMq/RyjsGP9L3YUWbTSHGpoq2+rJPyDTqGfYtNsVSQt
         waGDOICNuudz7hngc8kRIYjH9fA/uUkZdw7xn7lM/LQXWZVPWJ0yaspL09jO/CPzBJvv
         JkIQ==
X-Forwarded-Encrypted: i=1; AL+hErEHiHKkhArWRMZ8AZ/rvrtqGuGVfct6uiMweVAnYJSahPpu6Astn0FRIR1jliDTGY9JE7fN2bfTMtU=@lists.xenproject.org
X-Gm-Message-State: AB4q+uE8yKZH7vn4TSy9RjYlURwedu38Ow2/Oq31VEjE5eP7JmgZZ98M
	ldQkbph9GH5+3jBR2LDyIAsk7JYFEYM7f+uUguKkt4eAwVApTQFHX6EF
X-Gm-Gg: AZFdTZdwnRg1QGsSUMWjGwG6jAKlTlA5mbVpPwLqmqhVGAgqjAlRuVMZW/NhqwGx0oa
	n8I1fxHW5g0mjbPRMDYwglkkZUrqh/iDa4VcWRq27MkwKyIGORSnrzck0Lg8NZ9NqN98y8JoAF0
	FpCTcHYStZGJXXuObNO7hOa9C72ZiO+NPrPzTNbO/ScRQbJv1itcmGFGNuHr9W2kHQmPkPYR4IM
	H+m7DagKnEBTyE4bzE/j59MtOmQI372S7h6d9bZrn8N2EOKMV8wp96XlPWnBUJoiYpP4jTBZRHD
	A7ZG4QS44qVcG1qOMZR7S4chg2wFtTSowjjcb6nYXGLjAFnaW/YwBvnSOaZxNtGQr0z5/6yIUd2
	X0khYAigurIKJb8g9K294FrTtkdz8LG3eU3Qvi2anDoev2gm93X/iwx6iYDVY/TFF55RXPHmczc
	dApMEpcrYk38DVR9cuMz7DSA1D/eoiNsuEpC1BhVUCPM5n0iS0z9AqtSLqWrHqiaCqjQBhH7jAf
	XMHLDphgz5j5DYlaeqC8tJU+zVJASAgJulOVH68rLy6Lo2Ww7pkJVVNAgLIpsjhQ6wb0MxkuREk
	AloX1Kp+pFyF5r7fb/Jx7QuwoXRHBywB8IyDA4UNgoelrsEpf/dIRmKqQtc+UN8+hZdjY2JT7BW
	HKg==
X-Received: by 2002:a5d:588f:0:b0:4a4:7328:21f1 with SMTP id ffacd0b85a97d-4e33e3b4f1emr5594661f8f.24.1797000724964;
        Fri, 11 Dec 2026 06:52:04 -0800 (PST)
Message-ID: <1ced40ae-901e-4515-b7a6-045c56d05c9c@gmail.com>
Date: Fri, 11 Dec 2026 15:52:03 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 1/2] xen/riscv: panic if hstateen0 isn't accessible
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
 <20261211-riscv-guest-stateen-v3-1-d75649d5b54d@baylibre.com>
Content-Language: en-US
From: Oleksii Kurochko <oleksii.kurochko@gmail.com>
In-Reply-To: <20261211-riscv-guest-stateen-v3-1-d75649d5b54d@baylibre.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-purgate-ID: tlsNG-720697/1797000725-33D986C6-744F1405/0/0
X-purgate-type: clean
X-purgate-size: 2775
X-Spam-Status: No, score=-13.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/11/26 1:07 PM, Carlo Caione wrote:
> "riscv,isa" describes the hardware, not what M-mode has delegated. If

Just a small remark. It's true that "riscv,isa" describes the hardware
rather than what M-mode has enabled for the lower privilege modes. 
Still, I'd expect firmware to enable for the next stage everything 
listed there, and that is effectively what OpenSBI does: it doesn't read 
"riscv,isa", but probes the CSRs and enables what it detects (e.g. it 
sets mstateen0.SE0 whenever it detects Smstateen). However, I couldn't 
find anything in the SBI spec guaranteeing this, so firmware leaving 
something disabled while the DT advertises it wouldn't strictly violate 
the spec. Hence I think it's right for the hypervisor to double-check, 
by probing the relevant CSRs.

> firmware leaves mstateen0.SE0 clear, any access to hstateen0 from
> HS-mode raises an illegal instruction exception, and Xen crashes during
> boot in init_csr_masks(), the first place to touch the register, with
> no hint at the cause.
> 
> Xen can't work around it either: the other hstateen0 bits keep applying
> to guests, with a value Xen can neither read nor set.
> 
> Fixes: 8149f72c0cbf ("xen/riscv: detect and store supported hypervisor CSR bits at boot")
> Suggested-by: Oleksii Kurochko <oleksii.kurochko@gmail.com>

Thanks for that, but I think that, in the context of this patch, it was 
more of a review process, so adding Suggested-by might be a bit too much.

> Signed-off-by: Carlo Caione <ccaione@baylibre.com>
> ---

In the future, please add a changelog here, saying what changed since 
the previous version: it makes the review easier.

>   xen/arch/riscv/cpufeature.c | 7 +++++++
>   1 file changed, 7 insertions(+)
> 
> diff --git a/xen/arch/riscv/cpufeature.c b/xen/arch/riscv/cpufeature.c
> index b1c614867c..855f69d9c3 100644
> --- a/xen/arch/riscv/cpufeature.c
> +++ b/xen/arch/riscv/cpufeature.c
> @@ -716,6 +716,13 @@ void __init riscv_fill_hwcap(void)
>           __set_bit(RISCV_ISA_EXT_sstc, riscv_isa);
>       }
>   
> +    /* hstateen0 is accessible only if M-mode has set mstateen0.SE0 */
> +    if ( riscv_isa_extension_available(NULL, RISCV_ISA_EXT_smstateen) &&
> +         !csr_read_safe(CSR_HSTATEEN0, &tmp) )
> +        panic("Smstateen: hstateen0 is not accessible from HS-mode\n"
> +              "Firmware (M-mode) left mstateen0.SE0 (bit 63) clear\n"
> +              "Please update OpenSBI / M-mode firmware\n");
> +
>       /*
>        * Zihintpause isn't mandatory: the encoding used by cpu_relax() is a
>        * HINT which executes as a no-op on hardware without the extension.
> 

LGTM:

Reviewed-by: Oleksii Kurochko <oleksii.kurochko@gmail.com>

Thanks.

~ Oleksii



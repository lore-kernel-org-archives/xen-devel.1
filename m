Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2320606A31F
	for <xen-devel@archiver.kernel.org>; Fri,  1 Jan 2027 13:25:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TajY6d9v
Received: from list by lists.xenproject.org with outflank-mailman.1554335.1725080 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xjccd-0006cn-Fl; Fri, 01 Jan 2027 13:24:43 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1554335.1725080; Fri, 01 Jan 2027 13:24:43 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xjccd-0006ce-AY; Fri, 01 Jan 2027 13:24:43 +0000
Received: by outflank-mailman (input) for mailman id 1554335;
 Fri, 01 Jan 2027 13:24:42 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <olekstysh@gmail.com>) id 1xjccc-0006cY-8w
 for xen-devel@lists.xenproject.org; Fri, 01 Jan 2027 13:24:42 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xjccb-004FOO-MG
 for xen-devel@lists.xenproject.org; Fri, 01 Jan 2027 14:24:41 +0100
Received: from [10.42.69.1] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <olekstysh@gmail.com>)
 id 6b37a8f2-2eae-0a2a0a5409dd-0a2a4501b408-32
 for <xen-devel@lists.xenproject.org>; Fri, 01 Jan 2027 14:24:41 +0100
Received: from [209.85.208.176] (helo=mail-lj1-f176.google.com)
 by tlsNG-d62444.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <olekstysh@gmail.com>)
 id 6b37a919-5bcc-0a2a45010019-d155d0b0ecc3-3
 for <xen-devel@lists.xenproject.org>; Fri, 01 Jan 2027 14:24:41 +0100
Received: by mail-lj1-f176.google.com with SMTP id
 38308e7fff4ca-3bec6810a57so78794051fa.0
 for <xen-devel@lists.xenproject.org>; Fri, 01 Jan 2027 05:24:41 -0800 (PST)
Received: from [192.168.0.114] ([91.123.155.29])
 by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5c5d85690d9sm4331847e87.29.2027.01.01.05.24.39
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 01 Jan 2027 05:24:40 -0800 (PST)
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
        d=gmail.com; s=20260707; t=1798809881; x=1799414681; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gJSx4IZ93ohTzF5dyc7Kk25AOIfn9xmsvCAW1oxs0qM=;
        b=TajY6d9vAP54WPOIj06nPT5U55XPrYV7cZTlQOkW+HEYzr9y1n1AyOmuFMPBBT23HT
         GVdnV1WOLX2aS722Pcv2z0PDe7b5a68dF40gzasaKCVoH4vr77exy+B6k3Td8N2yc0jB
         WWhJpcsOVBFT68L/rK3gspdJhbd4GreFOcDKDbgjVi7i1pQszsMkjz8I1WjvCILMC3Y6
         R3xvc74mVmC6LzI9MPZj5+PPgBsExis1hsXsl9OEIk4Eaaro+XBVQh2mQiQRwflJzlyH
         ePAJ8uxNxkXAtd7vIidgZC9Cmlx/vEzFCQPruTgAMvG3XE5voVntP9lZP7L5MqZPej3j
         JvRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798809881; x=1799414681;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gJSx4IZ93ohTzF5dyc7Kk25AOIfn9xmsvCAW1oxs0qM=;
        b=wTMmzPxsQwc3irLNVMED4QNsVwrKgA+4m/mcwLSKOCRcqV4fkY3NaFPDHn4CTRaMHK
         gyhdyRMwMcpCx06kOEd74hxr7D8WnQUy7IUlljWbh0W6vHLyi/fJhxHph2xSdr7UvFrT
         39E1aB7SX7N+O1rWMU7/s+Wn/PMM0KYOrSLW89QlezhvW6p7jvLdJuYsG0RygM3n+b1w
         ZHd/jqHfYRMdn6D6RYDAkKKLc/3h44IV8HnF+jNzQOgXCxeDMA6UP/Qu/wj4q0/jILI/
         4yBRFdbiGHkVKEE8zgbOznfSUiZl9hfEZGNsdprWsm5JDvyxKnjD+1wgQMQhryfyzoYw
         /Agg==
X-Forwarded-Encrypted: i=1; AL+hErG4B0jAPGhxbqrMujeEfEZe0cQRGgb7kp0/TA6t9eCIhf3Lt2tOv+Da/k6UcYf1GUTTRNKkfFyMRoA=@lists.xenproject.org
X-Gm-Message-State: AB4q+uFTG8dtoxAKSsp2+cS5ZpEoeGqXJemy1lLMgoF4TCwM35JmLCiH
	R8+BIPRjfy3wXsH0bttu3MW25T9le4d7Vo7YHIqDiSVBgg95RQbGnqfx
X-Gm-Gg: AZFdTZeoh8CALnTQN5fPYYBEhjSAL0KGa0nG5/hg0wUJvWxzkb2AjfO5n+9/h/0ou22
	UUekdjPzK/etD0B6uAEr5Vy1IU7dUafUVrLk9hw/Advzj/6Sx+GTlNeXCK27VLHUAI1/w+uMTxz
	u+Qai85k6IjuoApKuZXsGhK8wdcO9VCbg8Xo8Z01CgbW8SjodYuucwwl78gYJkvQNnKntFRV0yD
	rcQY9Mm4ZBDRe+isnBdvXiIsR9EOQSinO5wmXgRoB1fN3pMuTo8ZRiwOET9WnY0Ynjtc9j2UQvD
	kbyZFjiDTWLa5wfmlygIsttTlRvkxyzbVUeYxtHqJUFqb/CK/cBA+PytThEtYht9YZ6FQHGUn7x
	EwIb7k+OIeAGf4yz5G3/ZTW7oV3HjBe+rBce/8E5DU04soy/bVWgkUMkv/Ub7QwhH3/KM6qSNQR
	o1cAWGi0GZXBL94di2uLpbE0H3fMW4eyRP3CQ+V65v+lompfRfFaSQWH0yf6fxuTMEbMeT0WKPi
	BGB50azdJvlbcjvmV4WhcLvIAD8xxxVOntGGSbzIwQ/frtgxAQHFrK8Fc/lppIL/RRxQTFkj20M
	UKmHZCHhEXkVcmGwCgFT6wm54bM5o12kGRy4qVK+UI/+Np4ITHE=
X-Received: by 2002:a05:6512:3c95:b0:5c5:cf8a:b0f3 with SMTP id 2adb3069b0e04-5c5cf8ab3d2mr6097696e87.14.1798809880797;
        Fri, 01 Jan 2027 05:24:40 -0800 (PST)
Message-ID: <49019547-1e18-4432-9b43-fef528563175@gmail.com>
Date: Fri, 1 Jan 2027 15:24:39 +0200
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] xen/arm: Run self-tests only at boot
To: Mykola Kvach <Mykola_Kvach@epam.com>,
 "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
Cc: Stefano Stabellini <sstabellini@kernel.org>, Julien Grall
 <julien@xen.org>, Bertrand Marquis <bertrand.marquis@arm.com>,
 "michal.orzel | Guest" <michal.orzel@amd.com>,
 Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>,
 "ayan.kumar.halder | Guest" <ayan.kumar.halder@amd.com>,
 "Daniel P. Smith" <dpsmith@apertussolutions.com>,
 Jan Beulich <jan@xenproject.org>
References: <20261224192855.133871-1-mykola_kvach@epam.com>
Content-Language: ru
From: Oleksandr Tyshchenko <olekstysh@gmail.com>
In-Reply-To: <20261224192855.133871-1-mykola_kvach@epam.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-d62444/1798809881-BE4D75FD-937F46B1/0/0
X-purgate-type: clean
X-purgate-size: 2384
X-Spam-Status: No, score=-14.4 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



24.12.2026 21:29, Mykola Kvach пишет:

Hello Mykola


> Xen calls start_secondary() at boot and when CPU hotplug brings a CPU
> back online. Xen also takes secondary CPUs offline during suspend and
> calls start_secondary() again to bring them back on resume.
> 
> With CONFIG_BOOT_SELFTEST=y, start_secondary() always calls
> do_init_boottests(). Xen frees the test table in .init.data and the
> test code in .init.text after boot. Reading the table later can crash
> Xen even without 'gic-test' on the command line. Xen reads the table
> before the GIC test can check this option.
> 
> Run the self-tests on secondary CPUs only while Xen is booting.
> The only other caller, start_xen(), is already __init. Mark
> do_init_boottests() as __init so Xen can free it with the tests.
> 
> Fixes: 24bd190cd994 ("xen/arm: gic: Add GIC SGI boot/self tests in Xen")
> Signed-off-by: Mykola Kvach <mykola_kvach@epam.com>
> ---
> Changes in v2:
> - Mark do_init_boottests() as __init (Jan).
> 
>   xen/arch/arm/setup.c   | 2 +-
>   xen/arch/arm/smpboot.c | 4 +++-
>   2 files changed, 4 insertions(+), 2 deletions(-)
> 
> diff --git a/xen/arch/arm/setup.c b/xen/arch/arm/setup.c
> index 328f51b774f6..42cdd28ae2d2 100644
> --- a/xen/arch/arm/setup.c
> +++ b/xen/arch/arm/setup.c
> @@ -89,7 +89,7 @@ static void __init init_idle_domain(void)
>   extern const initcall_t __initcall_boot_test_start[],
>       __initcall_boot_test_end[];
>   
> -void do_init_boottests(void)
> +void __init do_init_boottests(void)
>   {
>       const initcall_t *call;
>   
> diff --git a/xen/arch/arm/smpboot.c b/xen/arch/arm/smpboot.c
> index 93e3245ae4c4..7da8efbd0221 100644
> --- a/xen/arch/arm/smpboot.c
> +++ b/xen/arch/arm/smpboot.c
> @@ -477,7 +477,9 @@ void asmlinkage noreturn start_secondary(void)
>   
>       printk(XENLOG_DEBUG "CPU %u booted.\n", smp_processor_id());
>   
> -    do_init_boottests();
> +    /* Xen frees the self-tests and their table after boot. */
> +    if ( system_state < SYS_STATE_active )
> +        do_init_boottests();

So the CPU hotplug and resume paths no longer touch the freed test 
table. The fix looks correct to me.

Reviewed-by: Oleksandr Tyshchenko <oleksandr_tyshchenko@epam.com>

>   
>       startup_cpu_idle_loop();
>   }
> 
> base-commit: a98c766891fd47d513570b8bce8fd40cbeb1fa40



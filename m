Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90C77606A31F
	for <xen-devel@archiver.kernel.org>; Mon,  7 Dec 2026 10:32:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=CyCyJ3oX
Received: from list by lists.xenproject.org with outflank-mailman.1517132.1705896 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xaW0y-0003f3-3V; Mon, 07 Dec 2026 10:32:12 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1517132.1705896; Mon, 07 Dec 2026 10:32:12 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xaW0y-0003ew-0l; Mon, 07 Dec 2026 10:32:12 +0000
Received: by outflank-mailman (input) for mailman id 1517132;
 Mon, 07 Dec 2026 10:32:10 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@suse.com>) id 1xaW0w-0003ek-J6
 for xen-devel@lists.xenproject.org; Mon, 07 Dec 2026 10:32:10 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xaW0v-009tvU-SQ
 for xen-devel@lists.xenproject.org; Mon, 07 Dec 2026 11:32:09 +0100
Received: from [10.42.69.7] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b168b29-bab6-0a2a0a5309dd-0a2a4507a4da-8
 for <xen-devel@lists.xenproject.org>; Mon, 07 Dec 2026 11:32:09 +0100
Received: from [209.85.128.45] (helo=mail-wm1-f45.google.com)
 by tlsNG-ef75cf.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b168b29-b4ea-0a2a45070019-d155802dc462-3
 for <xen-devel@lists.xenproject.org>; Mon, 07 Dec 2026 11:32:09 +0100
Received: by mail-wm1-f45.google.com with SMTP id
 5b1f17b1804b1-4bb6adaf0f1so24267095e9.0
 for <xen-devel@lists.xenproject.org>; Mon, 07 Dec 2026 02:32:09 -0800 (PST)
Received: from [10.156.60.236] (ip-037-024-206-209.um08.pools.vodafone-ip.de.
 [37.24.206.209]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbf17c5c11sm176323835e9.3.2026.12.07.02.32.08
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 07 Dec 2026 02:32:08 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=google header.d=suse.com header.i="@suse.com" header.h="Content-Transfer-Encoding:Content-Type:In-Reply-To:Autocrypt:From:Content-Language:References:Cc:To:Subject:User-Agent:MIME-Version:Date:Message-ID"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796639529; x=1797244329; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=86cAIXcrGXnaMyp/PQs5lAnz2rUDIEAVsnfLwAa3Q3g=;
        b=CyCyJ3oXzZPskAfNeeWChIIiC+CoVCvnrXBL0Hhw4aZ956NWA/y4Z5sKjvYnFnT0qP
         p4/asccAYcAL58LLlBXbfc4SJ+RuwmZERjqgTtFCNLSER1rNyPC69Wx1gqBFDre8jAPS
         ehRUJzQLFPdPKnhAXKTEpZpl9AzNeJbPyYH+ydoznidf3Hvefsnlzt66RWk7SA36kYgm
         TtKO7I3FQ5MByhcyrnfBbuXsv+bgHrQygRaHmIuaXe7pJ8MFoZRobB823SNcG6f8MGLV
         lavhH2PQlPSpxue+SgxG9ZPOlnhwB16kg14ha0f70S8n4N71aVH9fom/DeJOYL6oJG4C
         aD3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796639529; x=1797244329;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=86cAIXcrGXnaMyp/PQs5lAnz2rUDIEAVsnfLwAa3Q3g=;
        b=1WpCqWNdIcbdWxTBKlURQh8YkdPC7MAhON6azE2mMuQWEz7Grgy/zH54OZu8Yh+iZp
         AQdpGjpdB9NDIw1U8kvWEgbguEyxHFhJMtIjF8A8F4otXAc4BvlNw1SPeXhIQB5AotKt
         rEWkls0mQPZ/X84+umgPG0B/Bwcyig9V4uE68P/rF9ENzo2wLpgne9rWU1/5nSLiSjy5
         ljFeS/CksxKjwBQlffEy2aU9SDXuvxrW4bkahJGZahmSCEBIMY4iZ5uEO96ukTRrvf/Q
         JJiUKIqJWe/XBDw5jcOdGHVMoHTkNACRkEua97pF8+PqK71PdRmZnNlCttvSz2W5Z6a7
         emnA==
X-Forwarded-Encrypted: i=1; AL+hErEW5m5U2IeZeDPxdZkPFh3T6ABuquExVyviy8d6OKzS+Mkb+FByrcSt9puppkcqHxOV5JOJh1VjAU0=@lists.xenproject.org
X-Gm-Message-State: APuU4Z9k9j2h/9drZUGpnRDEF92am2RFdaF1bzdZMq1wHskeIoQRuUUT
	BOKk73PnpvXdoeXYGHxd3IPp8n0Jdz1+WAPZ5S9P1o8AkbvFvHkQkEC0ClxvvtzctQ==
X-Gm-Gg: AZFdTZeujadqMqTp9OoJLGOr831rl2tvWbihqJSs4cY7SMUQ4CE9tDmEvUGLNrBn4uu
	WOZdMlHUHx4Nt9DNKAcbz/AVhQhZCQY93hh13jgzmC/R1lqkmSJujSdYqgCCpdunBYKjwUDtSgs
	72HPlCG1WQ+BAROxj9T3XpiI9y84OOetwqmNTLb2tR/w7Xnq1GDIvvftK92lrAQXd2GqCneOo6O
	MAMOg+fQLvamKIOE+dM52EVc8z4jvxi2Ffro4cDKJY+MS3r4rL9BykPjNYlj6176cevLGzP9MXw
	pqb6dWRKycO9ePhRIxuZtgCEG4ykuhhRuwldF2Lb7aPNf4W/tXhR6lJsS5hIfduCoHc5Z3Xcdga
	HLNxaAFykfQaOQw73NB7+iqU2ungP/cs8szThDSr/kjLwDFa88Qc/aBlMPDTMTZI57hpCD42NMR
	e0hdXEL/q9CoM3ZStGHf5WveUkLvvz/zH6csnz0smFY2ANKF0CB6HCpHoIk/mHGOq1sdk0PYlmf
	asVlm7hncExxM3sKeATn1me8YaZbsxvwtq/MuzVtGyBUWtnhqIv2xRYjSRAaLioBQzW6r/2eA/5
	LP7ip63ELLM2HfA9KuXz0xzqKTuW5wuogBvptzTCIEhWr8renlhZBNAd0oignEWBXRPtaf9GQJh
	3wmzA4O4BY0o7uhqIosZswWMRqXS0fdUNsePB
X-Received: by 2002:a05:600c:8b5c:b0:4bb:6f45:2a79 with SMTP id 5b1f17b1804b1-4bbeb8bd828mr185558545e9.22.1796639529045;
        Mon, 07 Dec 2026 02:32:09 -0800 (PST)
Message-ID: <7b9449bd-6ff8-4fab-81f1-4fd9fc33ffe9@suse.com>
Date: Mon, 7 Dec 2026 11:32:10 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v11 1/2] Do not attempt to workaround older binutils
To: Frediano Ziglio <freddy77@gmail.com>
Cc: Frediano Ziglio <frediano.ziglio@cloud.com>,
 Andrew Cooper <andrew.cooper3@citrix.com>,
 Anthony PERARD <anthony.perard@vates.tech>,
 Michal Orzel <michal.orzel@amd.com>, Julien Grall <julien@xen.org>,
 =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>,
 Stefano Stabellini <sstabellini@kernel.org>,
 Demi Marie Obenour <demiobenour@gmail.com>,
 =?UTF-8?Q?Marek_Marczykowski-G=C3=B3recki?=
 <marmarek@invisiblethingslab.com>,
 Stewart Hildebrand <stewart.hildebrand@amd.com>,
 Oleksii Kurochko <oleksii.kurochko@gmail.com>, xen-devel@lists.xenproject.org
References: <20261207102135.30148-1-freddy77@gmail.com>
 <20261207102135.30148-2-freddy77@gmail.com>
Content-Language: en-US
From: Jan Beulich <jbeulich@suse.com>
Autocrypt: addr=jbeulich@suse.com; keydata=
 xsDiBFk3nEQRBADAEaSw6zC/EJkiwGPXbWtPxl2xCdSoeepS07jW8UgcHNurfHvUzogEq5xk
 hu507c3BarVjyWCJOylMNR98Yd8VqD9UfmX0Hb8/BrA+Hl6/DB/eqGptrf4BSRwcZQM32aZK
 7Pj2XbGWIUrZrd70x1eAP9QE3P79Y2oLrsCgbZJfEwCgvz9JjGmQqQkRiTVzlZVCJYcyGGsD
 /0tbFCzD2h20ahe8rC1gbb3K3qk+LpBtvjBu1RY9drYk0NymiGbJWZgab6t1jM7sk2vuf0Py
 O9Hf9XBmK0uE9IgMaiCpc32XV9oASz6UJebwkX+zF2jG5I1BfnO9g7KlotcA/v5ClMjgo6Gl
 MDY4HxoSRu3i1cqqSDtVlt+AOVBJBACrZcnHAUSuCXBPy0jOlBhxPqRWv6ND4c9PH1xjQ3NP
 nxJuMBS8rnNg22uyfAgmBKNLpLgAGVRMZGaGoJObGf72s6TeIqKJo/LtggAS9qAUiuKVnygo
 3wjfkS9A3DRO+SpU7JqWdsveeIQyeyEJ/8PTowmSQLakF+3fote9ybzd880fSmFuIEJldWxp
 Y2ggPGpiZXVsaWNoQHN1c2UuY29tPsJgBBMRAgAgBQJZN5xEAhsDBgsJCAcDAgQVAggDBBYC
 AwECHgECF4AACgkQoDSui/t3IH4J+wCfQ5jHdEjCRHj23O/5ttg9r9OIruwAn3103WUITZee
 e7Sbg12UgcQ5lv7SzsFNBFk3nEQQCACCuTjCjFOUdi5Nm244F+78kLghRcin/awv+IrTcIWF
 hUpSs1Y91iQQ7KItirz5uwCPlwejSJDQJLIS+QtJHaXDXeV6NI0Uef1hP20+y8qydDiVkv6l
 IreXjTb7DvksRgJNvCkWtYnlS3mYvQ9NzS9PhyALWbXnH6sIJd2O9lKS1Mrfq+y0IXCP10eS
 FFGg+Av3IQeFatkJAyju0PPthyTqxSI4lZYuJVPknzgaeuJv/2NccrPvmeDg6Coe7ZIeQ8Yj
 t0ARxu2xytAkkLCel1Lz1WLmwLstV30g80nkgZf/wr+/BXJW/oIvRlonUkxv+IbBM3dX2OV8
 AmRv1ySWPTP7AAMFB/9PQK/VtlNUJvg8GXj9ootzrteGfVZVVT4XBJkfwBcpC/XcPzldjv+3
 HYudvpdNK3lLujXeA5fLOH+Z/G9WBc5pFVSMocI71I8bT8lIAzreg0WvkWg5V2WZsUMlnDL9
 mpwIGFhlbM3gfDMs7MPMu8YQRFVdUvtSpaAs8OFfGQ0ia3LGZcjA6Ik2+xcqscEJzNH+qh8V
 m5jjp28yZgaqTaRbg3M/+MTbMpicpZuqF4rnB0AQD12/3BNWDR6bmh+EkYSMcEIpQmBM51qM
 EKYTQGybRCjpnKHGOxG0rfFY1085mBDZCH5Kx0cl0HVJuQKC+dV2ZY5AqjcKwAxpE75MLFkr
 wkkEGBECAAkFAlk3nEQCGwwACgkQoDSui/t3IH7nnwCfcJWUDUFKdCsBH/E5d+0ZnMQi+G0A
 nAuWpQkjM1ASeQwSHEeAWPgskBQL
In-Reply-To: <20261207102135.30148-2-freddy77@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-purgate-ID: tlsNG-ef75cf/1796639529-A5AC0AE4-9B020302/0/0
X-purgate-type: clean
X-purgate-size: 1850
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 07.12.2026 11:21, Frediano Ziglio wrote:
> From: Frediano Ziglio <frediano.ziglio@cloud.com>
> 
> Older binutils versions do not handle correctly PE files.
> It looks like they could work if they don't produce debug information
> but they mess the PE file in other way like putting invalid
> flags in sections.
> For instance they set IMAGE_SCN_LNK_NRELOC_OVFL flag which should be
> set only if the number of relocations are more than 64K and not on
> executable (while xen.efi is an executable).

I think this is a misleading description. Yes, that flag may end up
being set by older ld. But that wasn't intentional, it was the
alignment field spilling into the next bit(s). I think it also wants
describing this way then.

And then - how is that bug fix tied to the one addressing the relocs
issue? Did that happen to be in the same binutils release? If not,
you're now kind of inferring one from the other?

> --- a/xen/arch/x86/arch.mk
> +++ b/xen/arch/x86/arch.mk
> @@ -95,13 +95,6 @@ EFI_LDFLAGS := $(patsubst -m%,-mi386pep,$(LDFLAGS)) --subsystem=10 --enable-long
>  LD_PE_check_cmd = $(call ld-option,$(EFI_LDFLAGS) --image-base=0x100000000 -o $(efi-check).efi $(efi-check).o)
>  XEN_BUILD_PE := $(LD_PE_check_cmd)
>  
> -# If the above failed, it may be merely because of the linker not dealing well
> -# with debug info. Try again with stripping it.
> -ifeq ($(CONFIG_DEBUG_INFO)-$(XEN_BUILD_PE),y-n)
> -EFI_LDFLAGS += --strip-debug
> -XEN_BUILD_PE := $(LD_PE_check_cmd)
> -endif

Shouldn't this change be accompanied by an update to
docs/misc/efi.pandoc, to put down what the minimum binutils version
now is? And how would people using a version in [2.25, 2.xy) deal
with the resulting build problem? Are you meaning to have them turn
debug info off globally, i.e. also affecting xen-syms?

Jan


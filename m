Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E27A606A31F
	for <xen-devel@archiver.kernel.org>; Wed, 30 Dec 2026 16:14:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jn1ik/Ni
Received: from list by lists.xenproject.org with outflank-mailman.1552714.1724213 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xiwJn-0003TC-Iw; Wed, 30 Dec 2026 16:14:27 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1552714.1724213; Wed, 30 Dec 2026 16:14:27 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xiwJn-0003T5-GL; Wed, 30 Dec 2026 16:14:27 +0000
Received: by outflank-mailman (input) for mailman id 1552714;
 Wed, 30 Dec 2026 16:14:25 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <oleksii.kurochko@gmail.com>) id 1xiwJl-0003Sz-NS
 for xen-devel@lists.xenproject.org; Wed, 30 Dec 2026 16:14:25 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xiwJl-00DdQ9-4d
 for xen-devel@lists.xenproject.org; Wed, 30 Dec 2026 17:14:25 +0100
Received: from [10.42.69.1] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b352dd2-e002-0a2a0a5209dd-0a2a4501c728-16
 for <xen-devel@lists.xenproject.org>; Wed, 30 Dec 2026 17:14:25 +0100
Received: from [209.85.128.53] (helo=mail-wm1-f53.google.com)
 by tlsNG-d62444.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b352de0-5bcc-0a2a45010019-d1558035e8d9-3
 for <xen-devel@lists.xenproject.org>; Wed, 30 Dec 2026 17:14:25 +0100
Received: by mail-wm1-f53.google.com with SMTP id
 5b1f17b1804b1-49d05d51553so52134505e9.2
 for <xen-devel@lists.xenproject.org>; Wed, 30 Dec 2026 08:14:25 -0800 (PST)
Received: from [192.168.1.6] (user-109-243-65-71.play-internet.pl.
 [109.243.65.71]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdcc57fe06sm730865225e9.1.2026.12.30.08.14.23
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 30 Dec 2026 08:14:24 -0800 (PST)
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
        d=gmail.com; s=20260707; t=1798647264; x=1799252064; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ROlUgVNzUWWZjMzL2uAhA7OfslQXji5KzqM5pnLxB+c=;
        b=jn1ik/NioeqdJFj2XSrbuTc7DdSG1YAPb/HwlRYMZSoTlH1fVcaVfpyHscrb7QyhYJ
         /Yi5NwcSp+9xd7A8aC5EBnl95ejUDhHSknCfzQ4vJxCnoeKkW79RRF1tHr4K2P0mjNLT
         yw1GSlClK7zLX5gQzgwDX/dX8ITdt5PVN2159pRNKEq2Hb5EcUVWr7Awew6Jvvpt+ClL
         TLCll48ey87STjKfN4NZzJYVGv4gHk4V3mgHciLcZ6nhtrcTDwoAvfrdb2FThkh2ioMw
         a92oj55QnfIqsIZlyjXnZCligpQeA3OylSViq6NKyWgVQ8JmHLV7N7SUb2xtRV/J/YN+
         wP0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798647264; x=1799252064;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ROlUgVNzUWWZjMzL2uAhA7OfslQXji5KzqM5pnLxB+c=;
        b=KbMNw7rYZw/243EW4zed/lJ8b9D9re+FiYfdJIwSMq+5uEEd50B/X+P5LEFGGq4aoP
         EX1mRqzQXZh8r5k594DApkXnvvr1yh86oUsVWoedzmcwAtCuiDcngbD/jcwwrDqGzK/f
         yn2V81oLSNhzhxaLv79iWXmymfm9YrrxetFaIR52D3KXfJyPxlwHCg6cD9BYDZggdfyo
         z+Wrb2reZcWxDXBqdn4LD0H4mL7D3yvniJfKi34JsjpHTRsstzrjND1OW/QYzmUTg96d
         N4l+FAfQyH14ieCHwsPWhxhCUc/pu2xWEcOj00m2OX1j4S/RO/V50BPJ4W39d3JDcfAB
         8EXQ==
X-Forwarded-Encrypted: i=1; AL+hErF5jn6MIOatyz2y6JyM+OwOJS9vLJ7MInUpp7eeotBzZNOEVhNgOcjveYiBIbigt0q6LNWAHkuBoAM=@lists.xenproject.org
X-Gm-Message-State: AB4q+uF/ww8VDA0FbBLObOLzuTTyb6V8JkiXiJ9Qq7KCDEYALFiD32u2
	L5FEBRNCUfn7MI9KDl1uhRUt6vV8LTRAHdGh6hqrGf9E7YO0jOMFTgdk
X-Gm-Gg: AZFdTZcPPMRg7iHUHJ9l2uz6ephWV8w1L0TQbLgb0yuYbxDu37aheEqhd0ARkydI+to
	w1rUqeC9ff+YsYodAzQbkAdbhu2G5xQD8W+A/JyJmUE7VUsjFMUY0aYJ5BFa8xA8Z4Bl2ppKJPU
	Gwa1e0TgHCrclA5hoPm0dyirxIodFD3ikyozmlad+4P3kKTLDo52LcloxUdqTaMh4mImKHcktXt
	t9JmQ2IEWFWJ0BY4FuZOgOeQgZ0I+LdcMSu1PTpdbIygNvFLWlaNAGmIQlSaiVhidG3ZHKUFDt8
	47SXlvMZVYT/7t7xMdozpo/+pXr8cAP2i4dSslLZGKPtV384RoauGlzutcf+oacWQk5zy9QNWYy
	wVE6cmpwRtIN5sG8SwVyC859Nx1K1aGBFi/xUhIi5ywUUMLHQsDoVNJY7NWWKugxZWtHb8sr8i+
	hBcLVyIz4uQobt1rS0pPTavQEU4DIVJ9YQ/H+pTHBKb/ZRVVU73LiHGA1koUJIuutvcCo29eGAi
	Xle+HyozsqvYp9zw2nWQ7MyA6OPwGuufH3Oc91QGeQrPgDbi9OWre9LjbhpZBaA+i7l1a0CjqSs
	k/Nch5CFAXc9velSDVt1Q19U800KhGDOzJbNLIIDUA87lKI4QW3D5tGMJL6CpTsLhC3F8KMYPD0
	nugAayvYBZjMokhTyoaeEgnzWOquTSw/DeIsHE09D3fKD
X-Received: by 2002:a05:600c:4ecd:b0:4bd:c862:b807 with SMTP id 5b1f17b1804b1-4bdcf8ba12emr402334485e9.8.1798647264327;
        Wed, 30 Dec 2026 08:14:24 -0800 (PST)
Message-ID: <f20e557f-5ec3-4624-92e4-244262fc65e0@gmail.com>
Date: Wed, 30 Dec 2026 17:14:22 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [XTF][PATCH v2 6/8] tests: add a minimal RISC-V stub test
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
 <1798454465.8631fc262581453bbf619ec5b2062170.1a2bc3d54d10005ffa@vates.tech>
Content-Language: en-US
From: Oleksii Kurochko <oleksii.kurochko@gmail.com>
In-Reply-To: <1798454465.8631fc262581453bbf619ec5b2062170.1a2bc3d54d10005ffa@vates.tech>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-purgate-ID: tlsNG-d62444/1798647265-CBB4E5FD-02E0D279/0/0
X-purgate-type: clean
X-purgate-size: 3984
X-Spam-Status: No, score=-14.4 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/28/26 11:40 AM, Baptiste Le Duc wrote:
> There is no libxtf support for RISC-V yet. Add a stand-alone test to check
> the toolchain, the build system and the guest image layout end to end.
> 
> Xen on RISC-V has no hypercall support yet: every guest ecall goes to its
> virtual SBI. The test therefore prints a message, then the test result line
> harnesses look for, with the legacy SBI console putchar extension, which
> Xen implements. It has no way to shut the domain down cleanly yet, so it
> spins once done. For the same reason, leave xtf-runner support for later.
> 
> It belongs to the special category, like the example test, and is only
> built for riscv64.
> 
> Signed-off-by: Baptiste Le Duc <baptiste.le-duc@vates.tech>
> Reviewed-by: Hiago De Franco <hfranco@baylibre.com>
> ---
> Changes in v2:
> - Drop the newline from test_title, and print it separately.
> - Don't mention hypercalls as the only way to shut the domain down in the
>    commit message.
> - List the test in docs/all-tests.dox.
> - Mention in the commit message that xtf-runner support is left for later.
> ---
>   docs/all-tests.dox       |  2 ++
>   tests/stubriscv/Makefile |  9 +++++++++
>   tests/stubriscv/main.c   | 46 ++++++++++++++++++++++++++++++++++++++++++++++
>   3 files changed, 57 insertions(+)
> 
> diff --git a/docs/all-tests.dox b/docs/all-tests.dox
> index 0dc8660..9cfe90c 100644
> --- a/docs/all-tests.dox
> +++ b/docs/all-tests.dox
> @@ -13,6 +13,8 @@ than useful test.
>   @subpage test-selftest - A set of sanity tests of the framework environment
>   and functionality.
>   
> +@subpage test-stubriscv - A minimal RISC-V stub, checking the
> +toolchain, the build system and the guest image layout.
>   
>   @section index-functional Functional tests

Nit: the other sections are separated by two blank lines.

>   
> diff --git a/tests/stubriscv/Makefile b/tests/stubriscv/Makefile
> new file mode 100644
> index 0000000..f348a50
> --- /dev/null
> +++ b/tests/stubriscv/Makefile
> @@ -0,0 +1,9 @@
> +include $(ROOT)/build/common.mk
> +
> +NAME      := stubriscv
> +CATEGORY  := special
> +TEST-ENVS := riscv64
> +
> +obj-perenv += main.o
> +
> +include $(ROOT)/build/gen.mk
> diff --git a/tests/stubriscv/main.c b/tests/stubriscv/main.c
> new file mode 100644
> index 0000000..1a21180
> --- /dev/null
> +++ b/tests/stubriscv/main.c
> @@ -0,0 +1,46 @@
> +/**
> + * @file tests/stubriscv/main.c
> + * @ref test-stubriscv - Minimal RISC-V stub.
> + *
> + * @page test-stubriscv RISC-V stub
> + *
> + * Print a message and the test result through the legacy SBI console putchar
> + * extension, without any hypercall.
> + *
> + * @see tests/stubriscv/main.c
> + */
> +
> +#define SBI_EXT_0_1_CONSOLE_PUTCHAR 1
> +
> +const char test_title[] = "Hello from XTF guest";

Nit: could this include <xtf/test.h>? head.S calls test_main(), and
test.h declares both test_main() and test_title[], so including it lets
the compiler check the definitions against the declarations the
framework relies on, like for the other tests. It builds fine on RISC-V
as is.

> +
> +static void sbi_putchar(char c)
> +{
> +    register unsigned long a0 asm ("a0") = c;
> +    register unsigned long a7 asm ("a7") = SBI_EXT_0_1_CONSOLE_PUTCHAR;
> +
> +    asm volatile ("ecall" : "+r" (a0) : "r" (a7) : "memory");
> +}
> +
> +static void sbi_puts(const char *s)
> +{
> +    for ( ; *s; s++ )
> +        sbi_putchar(*s);
> +}
> +
> +void test_main(void)
> +{
> +    sbi_puts(test_title);
> +    sbi_puts("\n");
> +    sbi_puts("Test result: SUCCESS\n");
> +}
> +
> +/*
> + * Local variables:
> + * mode: C
> + * c-file-style: "BSD"
> + * c-basic-offset: 4
> + * tab-width: 4
> + * indent-tabs-mode: nil
> + * End:
> + */
> 

With or without Nits fixed patch generally looks okay to me:

Reviewed-by: Oleksii Kurochko <oleksii.kurochko@gmail.com>

Thanks.

~ Oleksii


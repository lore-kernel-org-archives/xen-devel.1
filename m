Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 338FB606A32E
	for <xen-devel@archiver.kernel.org>; Fri, 18 Dec 2026 21:31:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eZa2O2BR
Received: from list by lists.xenproject.org with outflank-mailman.1540977.1718333 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xefXM-0008HH-F6; Fri, 18 Dec 2026 21:30:48 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1540977.1718333; Fri, 18 Dec 2026 21:30:48 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xefXM-0008HA-CH; Fri, 18 Dec 2026 21:30:48 +0000
Received: by outflank-mailman (input) for mailman id 1540977;
 Fri, 18 Dec 2026 21:30:47 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <sstabellini@kernel.org>) id 1xefXL-0008H4-Jx
 for xen-devel@lists.xenproject.org; Fri, 18 Dec 2026 21:30:47 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xefXK-009x52-AO
 for xen-devel@lists.xenproject.org; Fri, 18 Dec 2026 22:30:46 +0100
Received: from [10.42.69.6] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b25a5f5-e002-0a2a0a5209dd-0a2a4506bd0e-22
 for <xen-devel@lists.xenproject.org>; Fri, 18 Dec 2026 22:30:46 +0100
Received: from [172.234.252.31] (helo=sea.source.kernel.org)
 by tlsNG-16d1c6.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b25a604-195a-0a2a45060019-aceafc1f8974-3
 for <xen-devel@lists.xenproject.org>; Fri, 18 Dec 2026 22:30:45 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id CE55E406CA;
 Fri, 18 Dec 2026 21:30:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6C1E91F000D9;
 Fri, 18 Dec 2026 21:30:41 +0000 (UTC)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=k20260515 header.d=kernel.org header.i="@kernel.org" header.h="Date:From:To:cc:Subject:In-Reply-To:References"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797629443;
	bh=29xds+2Pgp1JRj8BSesEbM4ctVioh4hAE24aAiskLMU=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=eZa2O2BRt93wMm4V4V8BLbfvaAysR17SVxrz5ipdmXIp1qEm1wVyQJVuYQKfqYJaE
	 yDrus4w0EYcWRPYvbzkw/ulifa2UGkPHzBI8Ofq0AD1gObPZiZIAmKhoQxZU42Na1/
	 qlAX0BETkpRSAyH4c9BdW9AbNnim15xOz5k9JlWey06Pmvn/mskn7+w/j1+5YAj5Ye
	 hWqnn1xQ2rdvOUbh2drontj5W2zdufLNfSEiUtjvgDmb/f/wIlgNw8xm7XEW4zegoL
	 E7O8HMEFRc2d+dtKZjH/NPcN1UFcVEGNYDXvTe3AJkA2wyRkZKtTrFKGbn9XKxRygD
	 h1KxD9XqGWKrQ==
Date: Fri, 18 Dec 2026 13:30:40 -0800 (PST)
From: Stefano Stabellini <sstabellini@kernel.org>
To: Hiago De Franco <hfranco@baylibre.com>
cc: xen-devel@lists.xenproject.org, 
    Alistair Francis <alistair.francis@wdc.com>, 
    Baptiste Le Duc <baptiste.le-duc@vates.tech>, 
    Connor Davis <connojdavis@gmail.com>, 
    Oleksii Kurochko <oleksii.kurochko@gmail.com>, 
    Andrew Cooper <andrew.cooper3@citrix.com>, 
    Anthony PERARD <anthony.perard@vates.tech>, 
    Michal Orzel <michal.orzel@amd.com>, Jan Beulich <jan@xenproject.org>, 
    Julien Grall <julien@xen.org>, 
    =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger.pau@amd.com>, 
    Stefano Stabellini <sstabellini@kernel.org>, 
    Ronaldo Nunez <rnunez@baylibre.com>
Subject: Re: [PATCH 2/2] xen/riscv: add SBI DBCN console write and report
 SBI v2.0
In-Reply-To: <20261217-riscv-vsbi-v02-exts-v1-2-ddaedaee14dc@baylibre.com>
Message-ID: <3baca7ca-699f-de92-6115-b9bc4061f6d8@kernel.org>
References: <20261217-riscv-vsbi-v02-exts-v1-0-ddaedaee14dc@baylibre.com> <20261217-riscv-vsbi-v02-exts-v1-2-ddaedaee14dc@baylibre.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
X-purgate-ID: tlsNG-16d1c6/1797629446-FE27077B-4FB5F8FA/0/0
X-purgate-type: clean
X-purgate-size: 11834
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 17 Dec 2026, Hiago De Franco wrote:
> Linux guests can use the SBI Debug Console (DBCN) extension instead of
> the deprecated SBI v0.1 putchar call to write to the console.
> 
> Add the DBCN extension IDs and implement CONSOLE_WRITE and
> CONSOLE_WRITE_BYTE. The write handler copies the guest buffer from guest
> physical memory in chunks and feeds it to the vSBI console helper.
> Console input is not supported, so CONSOLE_READ always succeeds with
> zero bytes read.
> 
> Introduce copy_from_guest_phys() for the bulk write, and move
> vsbi_print_char() from the legacy extension to the vSBI core so that
> both the legacy putchar and DBCN can share it.
> 
> Report SBI v2.0 to guests, as Linux only probes DBCN when the SBI
> specification version is at least 2.0. Without it, DBCN would never be
> used and the guest would fall back to the v0.1 console calls.
> 
> Assisted-by: DeepSeek:v4.1-flash
> Signed-off-by: Hiago De Franco <hfranco@baylibre.com>
> ---
>  xen/arch/riscv/guestcopy.c                |  7 ++++
>  xen/arch/riscv/include/asm/guest_access.h |  3 ++
>  xen/arch/riscv/include/asm/sbi.h          |  6 +++
>  xen/arch/riscv/include/asm/vsbi.h         |  2 +
>  xen/arch/riscv/vsbi/Makefile              |  1 +
>  xen/arch/riscv/vsbi/base-extension.c      |  4 +-
>  xen/arch/riscv/vsbi/core.c                | 22 ++++++++++
>  xen/arch/riscv/vsbi/dbcn-extension.c      | 67 +++++++++++++++++++++++++++++++
>  xen/arch/riscv/vsbi/legacy-extension.c    | 22 ----------
>  9 files changed, 110 insertions(+), 24 deletions(-)
> 
> diff --git a/xen/arch/riscv/guestcopy.c b/xen/arch/riscv/guestcopy.c
> index 8a89212e0bea11c476912bfd1db00fc31a4fb8f0..ef1b76024ff31a38b53060aee22b2a7b19a03531 100644
> --- a/xen/arch/riscv/guestcopy.c
> +++ b/xen/arch/riscv/guestcopy.c
> @@ -114,3 +114,10 @@ unsigned long copy_to_guest_phys(struct domain *d, paddr_t gpa, void *buf,
>      return copy_guest(buf, gpa, len, GPA_INFO(d),
>                        COPY_to_guest | COPY_gpa);
>  }
> +
> +unsigned long copy_from_guest_phys(struct domain *d, void *buf, paddr_t gpa,
> +                                   unsigned long len)
> +{
> +    return copy_guest(buf, gpa, len, GPA_INFO(d),
> +                      COPY_from_guest | COPY_gpa);
> +}
> diff --git a/xen/arch/riscv/include/asm/guest_access.h b/xen/arch/riscv/include/asm/guest_access.h
> index e94aa838a3e752382ce5a95b94737cb475f7dbdf..8d44272e616d5b8de2adf29d91aa362bf6a8b371 100644
> --- a/xen/arch/riscv/include/asm/guest_access.h
> +++ b/xen/arch/riscv/include/asm/guest_access.h
> @@ -25,6 +25,9 @@ unsigned long raw_clear_guest(void *to, unsigned int len);
>  unsigned long copy_to_guest_phys(struct domain *d, paddr_t gpa, void *buf,
>                                   unsigned long len);
>  
> +unsigned long copy_from_guest_phys(struct domain *d, void *buf, paddr_t gpa,
> +                                   unsigned long len);
> +
>  #endif /* RISCV_GUEST_ACCESS_H */
>  /*
>   * Local variables:
> diff --git a/xen/arch/riscv/include/asm/sbi.h b/xen/arch/riscv/include/asm/sbi.h
> index 5b56c6b072839e51f812c6fc143cd5f16b03af02..921019ae59f99d8ae94a3bf3c2833cf1c1c3d01f 100644
> --- a/xen/arch/riscv/include/asm/sbi.h
> +++ b/xen/arch/riscv/include/asm/sbi.h
> @@ -31,6 +31,7 @@
>  #define SBI_EXT_RFENCE                  0x52464E43
>  #define SBI_EXT_SRST                    0x53525354
>  #define SBI_EXT_TIME                    0x54494D45
> +#define SBI_EXT_DBCN                    0x4442434E
>  
>  /* SBI function IDs for BASE extension */
>  #define SBI_EXT_BASE_GET_SPEC_VERSION   0x0
> @@ -62,6 +63,11 @@
>  /* SBI function IDs for TIME extension */
>  #define SBI_EXT_TIME_SET_TIMER          0x0
>  
> +/* SBI function IDs for DBCN extension */
> +#define SBI_EXT_DBCN_CONSOLE_WRITE      0x0
> +#define SBI_EXT_DBCN_CONSOLE_READ       0x1
> +#define SBI_EXT_DBCN_CONSOLE_WRITE_BYTE 0x2
> +
>  #define SBI_SPEC_VERSION_MAJOR_MASK     0x7f000000
>  #define SBI_SPEC_VERSION_MINOR_MASK     0x00ffffff
>  
> diff --git a/xen/arch/riscv/include/asm/vsbi.h b/xen/arch/riscv/include/asm/vsbi.h
> index c39dfbbe3b557eeb0d84ca793ca424b2e1391c27..034fe0e1fa74745072f66bac00c3968329763655 100644
> --- a/xen/arch/riscv/include/asm/vsbi.h
> +++ b/xen/arch/riscv/include/asm/vsbi.h
> @@ -28,4 +28,6 @@ const struct vsbi_ext *vsbi_find_extension(unsigned long eid);
>  
>  void check_vsbi_ext_ranges(void);
>  
> +void vsbi_print_char(char c);
> +
>  #endif /* RISCV_VSBI_H */
> diff --git a/xen/arch/riscv/vsbi/Makefile b/xen/arch/riscv/vsbi/Makefile
> index 31ff8e86d1a20500b9321c826c1e48c0f84cde84..1bfeab0f20ab386ca44a0b3b2da377ac89f56542 100644
> --- a/xen/arch/riscv/vsbi/Makefile
> +++ b/xen/arch/riscv/vsbi/Makefile
> @@ -1,4 +1,5 @@
>  obj-y += base-extension.o
>  obj-y += core.o
> +obj-y += dbcn-extension.o
>  obj-y += legacy-extension.o
>  obj-y += time-extension.o
> diff --git a/xen/arch/riscv/vsbi/base-extension.c b/xen/arch/riscv/vsbi/base-extension.c
> index 41a95ae188ddcdef589fa3f4c312fcf4ca8c71dd..e55b101112fed481084ed259065732bcf558b884 100644
> --- a/xen/arch/riscv/vsbi/base-extension.c
> +++ b/xen/arch/riscv/vsbi/base-extension.c
> @@ -10,8 +10,8 @@
>  #include <asm/vsbi.h>
>  
>  /* Xen-controlled SBI version reported to guests */
> -#define XEN_SBI_VER_MAJOR 0
> -#define XEN_SBI_VER_MINOR 2
> +#define XEN_SBI_VER_MAJOR 2
> +#define XEN_SBI_VER_MINOR 0
>  
>  static int vsbi_base_ecall_handler(unsigned long eid, unsigned long fid,
>                                     struct cpu_user_regs *regs)
> diff --git a/xen/arch/riscv/vsbi/core.c b/xen/arch/riscv/vsbi/core.c
> index 943f73a776f2e79366059ce78eb0d3bf540609e6..a5572d13752acbee51ea3b69fc9c6f6cb29108eb 100644
> --- a/xen/arch/riscv/vsbi/core.c
> +++ b/xen/arch/riscv/vsbi/core.c
> @@ -1,5 +1,6 @@
>  /* SPDX-License-Identifier: GPL-2.0-only */
>  
> +#include <xen/console.h>
>  #include <xen/sched.h>
>  
>  #include <asm/processor.h>
> @@ -55,3 +56,24 @@ void vsbi_handle_ecall(struct cpu_user_regs *regs)
>      regs->sepc += 4;
>      regs->a0 = ret;
>  }
> +
> +void vsbi_print_char(char c)
> +{
> +    struct domain *currd = current->domain;
> +    struct domain_console *cons = currd->console;
> +
> +    if ( !is_console_printable(c) )
> +        return;
> +
> +    spin_lock(&cons->lock);
> +    ASSERT(cons->idx < ARRAY_SIZE(cons->buf));
> +    if ( c != '\n' )
> +        cons->buf[cons->idx++] = c;
> +    if ( (cons->idx == (ARRAY_SIZE(cons->buf) - 1)) || (c == '\n') )
> +    {
> +        cons->buf[cons->idx] = '\0';
> +        guest_printk(currd, XENLOG_G_DEBUG "%s\n", cons->buf);
> +        cons->idx = 0;
> +    }
> +    spin_unlock(&cons->lock);
> +}
> diff --git a/xen/arch/riscv/vsbi/dbcn-extension.c b/xen/arch/riscv/vsbi/dbcn-extension.c
> new file mode 100644
> index 0000000000000000000000000000000000000000..a00cf63cb85d63733c47e9b80f11e80e07a353bb
> --- /dev/null
> +++ b/xen/arch/riscv/vsbi/dbcn-extension.c
> @@ -0,0 +1,67 @@
> +/* SPDX-License-Identifier: GPL-2.0-only */
> +
> +#include <xen/guest_access.h>
> +#include <xen/lib.h>
> +#include <xen/sched.h>
> +
> +#include <asm/current.h>
> +#include <asm/guest_access.h>
> +#include <asm/processor.h>
> +#include <asm/sbi.h>
> +#include <asm/vsbi.h>
> +
> +#define DBCN_CHUNK_SIZE 64
> +
> +static int dbcn_write(struct cpu_user_regs *regs)
> +{
> +    struct domain *d = current->domain;
> +    unsigned long count = regs->a0;

count is guest controlled and unbounded, and the loop is not
preemptible: a guest can keep a pCPU in Xen for seconds by passing very
large values. We should cap it, for instance:

  unsigned long count = min(regs->a0, (unsigned long)PAGE_SIZE);

Another idea, given that the spec allows partial writes (Linux never
crosses a page and retries the rest), would be to stop at the end of the
first page:
  
  unsigned long count = min(regs->a0, PAGE_SIZE - PAGE_OFFSET(regs->a1));
      
Then the whole write is in one page, and a failed copy can only
happen before anything was printed. It also simplifies the loop below.


> +    paddr_t gpa = (paddr_t)regs->a1 | ((paddr_t)regs->a2 << 32);

On RV64, a1 holds the whole buffer address and a2 is only needed on
RV32, where the address is split across two registers. Linux passes
a2 = 0 on RV64. Shifting a2 into bits 32-63 gives a wrong address if
a2 is not 0. I think we should return SBI_ERR_INVALID_PARAM if a2 != 0


> +    unsigned long done = 0;
> +    char buf[DBCN_CHUNK_SIZE];
> +
> +    while ( done < count )
> +    {
> +        unsigned long chunk = min(count - done, (unsigned long)sizeof(buf));
> +
> +        if ( copy_from_guest_phys(d, buf, gpa + done, chunk) != 0 )

Here we don't page align the address initially, we could cross page
boundary. If a chunk crosses into an unreadable page, it fails as a
whole, so the readable bytes before the boundary are never printed. I
think we should keep chunks within one page:
    
    chunk = min(chunk, PAGE_SIZE - PAGE_OFFSET(gpa + done));

But the issue goes away if we page align initially or we only do one
page at a time.


> +        {
> +            regs->a1 = done;
> +            return SBI_ERR_FAILURE;

should this be SBI_ERR_INVALID_PARAM?


> +        }
> +
> +        for ( unsigned long i = 0; i < chunk; i++ )
> +            vsbi_print_char(buf[i]);
> +
> +        done += chunk;
> +    }
> +
> +    regs->a1 = done;
> +
> +    return SBI_SUCCESS;
> +}
> +
> +static int vsbi_dbcn_ecall_handler(unsigned long eid, unsigned long fid,
> +                                   struct cpu_user_regs *regs)
> +{
> +    ASSERT(eid == SBI_EXT_DBCN);
> +
> +    switch ( fid )
> +    {
> +    case SBI_EXT_DBCN_CONSOLE_WRITE:
> +        return dbcn_write(regs);
> +
> +    case SBI_EXT_DBCN_CONSOLE_WRITE_BYTE:
> +        vsbi_print_char(regs->a0);
> +        return SBI_SUCCESS;

The spec says this call returns 0 in sbiret.value (a1), but a1 is
left as the guest set it. Add regs->a1 = 0, as you do for
CONSOLE_READ


> +    case SBI_EXT_DBCN_CONSOLE_READ:
> +        regs->a1 = 0;
> +        return SBI_SUCCESS;
> +
> +    default:
> +        return SBI_ERR_NOT_SUPPORTED;
> +    }
> +}
> +
> +VSBI_EXT(dbcn, SBI_EXT_DBCN, SBI_EXT_DBCN, vsbi_dbcn_ecall_handler);

The macro has already ; at the end


> diff --git a/xen/arch/riscv/vsbi/legacy-extension.c b/xen/arch/riscv/vsbi/legacy-extension.c
> index 090c23440cea497cb8f097d15c2053cd21797336..13980ee192346f2c031f39fdfe9f3386c94e9ae0 100644
> --- a/xen/arch/riscv/vsbi/legacy-extension.c
> +++ b/xen/arch/riscv/vsbi/legacy-extension.c
> @@ -1,7 +1,6 @@
>  
>  /* SPDX-License-Identifier: GPL-2.0-only */
>  
> -#include <xen/console.h>
>  #include <xen/lib.h>
>  #include <xen/sched.h>
>  
> @@ -9,27 +8,6 @@
>  #include <asm/vsbi.h>
>  #include <asm/vtimer.h>
>  
> -static void vsbi_print_char(char c)
> -{
> -    struct domain *currd = current->domain;
> -    struct domain_console *cons = currd->console;
> -
> -    if ( !is_console_printable(c) )
> -        return;
> -
> -    spin_lock(&cons->lock);
> -    ASSERT(cons->idx < ARRAY_SIZE(cons->buf));
> -    if ( c != '\n' )
> -        cons->buf[cons->idx++] = c;
> -    if ( (cons->idx == (ARRAY_SIZE(cons->buf) - 1)) || (c == '\n') )
> -    {
> -        cons->buf[cons->idx] = '\0';
> -        guest_printk(currd, XENLOG_G_DEBUG "%s\n", cons->buf);
> -        cons->idx = 0;
> -    }
> -    spin_unlock(&cons->lock);
> -}
> -
>  static int vsbi_legacy_ecall_handler(unsigned long eid, unsigned long fid,
>                                       struct cpu_user_regs *regs)
>  {
> 
> -- 
> 2.53.0
> 


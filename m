Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EABC5606A32D
	for <xen-devel@archiver.kernel.org>; Fri, 18 Dec 2026 23:47:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h8aSh1bO
Received: from list by lists.xenproject.org with outflank-mailman.1541166.1718472 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xehff-0006aD-TO; Fri, 18 Dec 2026 23:47:31 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1541166.1718472; Fri, 18 Dec 2026 23:47:31 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xehff-0006a4-QI; Fri, 18 Dec 2026 23:47:31 +0000
Received: by outflank-mailman (input) for mailman id 1541166;
 Fri, 18 Dec 2026 23:47:30 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <sstabellini@kernel.org>) id 1xehfe-0006Zg-Nr
 for xen-devel@lists.xenproject.org; Fri, 18 Dec 2026 23:47:30 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xehfe-00EM3P-53
 for xen-devel@lists.xenproject.org; Sat, 19 Dec 2026 00:47:30 +0100
Received: from [10.42.69.11] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b25c5bb-8faa-0a2a0a5109dd-0a2a450b9234-38
 for <xen-devel@lists.xenproject.org>; Sat, 19 Dec 2026 00:47:30 +0100
Received: from [172.105.4.254] (helo=tor.source.kernel.org)
 by tlsNG-42698a.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b25c611-b7e8-0a2a450b0019-ac6904fe8c40-3
 for <xen-devel@lists.xenproject.org>; Sat, 19 Dec 2026 00:47:30 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 7F28F6182B;
 Fri, 18 Dec 2026 23:47:28 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9DC0A1F000D9;
 Fri, 18 Dec 2026 23:47:26 +0000 (UTC)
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
	s=k20260515; t=1797637648;
	bh=Y+HiLhWgRqyy+scGQDqeY0zcUAOa2KXIZfYo1yuXNXk=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=h8aSh1bOPfK1Q7UkPDQIqBSZfN/fuvoRWRaPmzHdhNlvk6Hczm1PvRxljoeYe+JFH
	 NJBHDyTeszvMH7E0Jhf+tsB0LdjE/lvjVOMIC6CIn4HBhE1jJcQqMiv+0kDJI11NTj
	 fOLsOv8KJorYMCoLKCZY/b9Jcq2YUNNwAhsgNuFyaR7VkeSGY7IdOfDQGmVqV4/qad
	 Bfb9HKt/Mqb466UQWJodJA9tFSdRsTqs6g/AOOuaiqvtkSOd8FHKTdPzq1wIEOULz2
	 G4UvS+yhcVwcRZokp31DnGDDKowvTb2MmH9J/jwnSz/R5aoauYk3sCBnF8nvSAO7BI
	 aZe1pDVf1ncvg==
Date: Fri, 18 Dec 2026 15:47:25 -0800 (PST)
From: Stefano Stabellini <sstabellini@kernel.org>
To: Carlo Caione <ccaione@baylibre.com>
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
    Stefano Stabellini <sstabellini@kernel.org>
Subject: Re: [PATCH 2/2] xen/riscv: implement guest_mode()
In-Reply-To: <20261218-riscv-debug-key-v1-2-a2f5fceeb838@baylibre.com>
Message-ID: <5c531643-f22c-6fe0-61f3-a73fce226d7d@kernel.org>
References: <20261218-riscv-debug-key-v1-0-a2f5fceeb838@baylibre.com> <20261218-riscv-debug-key-v1-2-a2f5fceeb838@baylibre.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
X-purgate-ID: tlsNG-42698a/1797637650-1ACDF9EA-26F598A0/0/0
X-purgate-type: clean
X-purgate-size: 1130
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 18 Dec 2026, Carlo Caione wrote:
> guest_mode() is still a BUG_ON("unimplemented") stub. Its only caller is
> dump_execstate(), so Xen crashes when the 'd' debug key is pressed.
> 
> Signed-off-by: Carlo Caione <ccaione@baylibre.com>

Reviewed-by: Stefano Stabellini <sstabellini@kernel.org>


> ---
>  xen/arch/riscv/include/asm/regs.h | 9 +++++----
>  1 file changed, 5 insertions(+), 4 deletions(-)
> 
> diff --git a/xen/arch/riscv/include/asm/regs.h b/xen/arch/riscv/include/asm/regs.h
> index 24674d37cf..7f6a64786d 100644
> --- a/xen/arch/riscv/include/asm/regs.h
> +++ b/xen/arch/riscv/include/asm/regs.h
> @@ -4,15 +4,16 @@
>  
>  #ifndef __ASSEMBLER__
>  
> -#include <xen/bug.h>
> +#include <xen/types.h>
>  
> -#define hyp_mode(r)     (0)
> +#include <asm/processor.h>
> +#include <asm/riscv_encoding.h>
>  
> -struct cpu_user_regs;
> +#define hyp_mode(r)     (0)
>  
>  static inline bool guest_mode(const struct cpu_user_regs *r)
>  {
> -    BUG_ON("unimplemented");
> +    return r->hstatus & HSTATUS_SPV;
>  }
>  
>  #endif /* __ASSEMBLER__ */
> 
> -- 
> 2.43.0
> 


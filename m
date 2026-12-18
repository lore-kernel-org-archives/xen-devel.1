Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 514C8606A32D
	for <xen-devel@archiver.kernel.org>; Fri, 18 Dec 2026 22:42:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XnDL4q9V
Received: from list by lists.xenproject.org with outflank-mailman.1541048.1718383 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xege2-0007tg-F9; Fri, 18 Dec 2026 22:41:46 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1541048.1718383; Fri, 18 Dec 2026 22:41:46 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xege2-0007tZ-Bo; Fri, 18 Dec 2026 22:41:46 +0000
Received: by outflank-mailman (input) for mailman id 1541048;
 Fri, 18 Dec 2026 22:41:45 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <sstabellini@kernel.org>) id 1xege1-0007tT-GS
 for xen-devel@lists.xenproject.org; Fri, 18 Dec 2026 22:41:45 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xege0-00A4Ly-Tq
 for xen-devel@lists.xenproject.org; Fri, 18 Dec 2026 23:41:44 +0100
Received: from [10.42.69.5] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b25b678-2eae-0a2a0a5409dd-0a2a4505c69a-24
 for <xen-devel@lists.xenproject.org>; Fri, 18 Dec 2026 23:41:44 +0100
Received: from [172.105.4.254] (helo=tor.source.kernel.org)
 by tlsNG-c201ff.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b25b6a7-4cb1-0a2a45050019-ac6904feb8ba-3
 for <xen-devel@lists.xenproject.org>; Fri, 18 Dec 2026 23:41:44 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 08E9D601E1;
 Fri, 18 Dec 2026 22:41:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 782D41F000D9;
 Fri, 18 Dec 2026 22:41:41 +0000 (UTC)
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
	s=k20260515; t=1797633702;
	bh=stuiawxxZHovXyI/372gASDC31eOcj59Z3nWiCUf7Rc=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=XnDL4q9VXAKipFebUSFBxj4ZERId4BWyW4NSytT77uv2M4uoWIiyX6JouGxTd5uEj
	 534yDFhnqjpz1L65HaRrb8s+hb6q3TAgbvLDqJgIML/ndXfDa3sgKOUfUt6mNQtgyv
	 yLvQ6QNZ4iev2/sxnkdP6uuyg1HuzJfHz0yZDCUzMAXSbRY8ECSb2DbNOFVTVWcwCH
	 Xbq31vA9oOgKRFPA5U1stAl90F/WXoBQM26ucp2RoeGbKBj+nj1E1/3ErHrlYYHJ5q
	 6E/4aWji0FE/Uwf6ehsllcjSM/ktdK3tXbhIiPhUjsByXFxPl19koC5DZsToIYE12E
	 qxD6Ya/e121mg==
Date: Fri, 18 Dec 2026 14:41:40 -0800 (PST)
From: Stefano Stabellini <sstabellini@kernel.org>
To: Roger Pau Monne <roger.pau@amd.com>
cc: xen-devel@lists.xenproject.org, 
    Weiqi Wang <weiqi.wang-2@postgrad.manchester.ac.uk>, 
    Anthony PERARD <anthony.perard@vates.tech>, 
    Andrew Cooper <andrew.cooper3@citrix.com>, 
    Michal Orzel <michal.orzel@amd.com>, Jan Beulich <jan@xenproject.org>, 
    Julien Grall <julien@xen.org>, Stefano Stabellini <sstabellini@kernel.org>
Subject: Re: [PATCH v4 2/2] xen/pdx: reject regions crossing a lookup table
 index
In-Reply-To: <2e3dafb00ccafd71743ca518bf26af83829f442a.1797604516.git.roger.pau@amd.com>
Message-ID: <141fb2f5-1776-531d-03d0-9112fb121719@kernel.org>
References: <cover.1797604516.git.roger.pau@amd.com> <2e3dafb00ccafd71743ca518bf26af83829f442a.1797604516.git.roger.pau@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
X-purgate-ID: tlsNG-c201ff/1797633704-F70B22A1-237746BF/0/0
X-purgate-type: clean
X-purgate-size: 7381
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 18 Dec 2026, Roger Pau Monne wrote:
> From: Weiqi Wang <weiqi.wang-2@postgrad.manchester.ac.uk>
> 
> pdx_is_region_compressible() only looks up the table entry of the first
> page, and checks the region against [pfn_base, pfn_base +
> pdx_region_size).  pfn_base need not be aligned to the table index
> granularity, so that window can extend into the next index, which belongs
> to a different range with a different offset.  A region whose tail lies
> there is reported compressible, yet its tail is translated through the
> offset of the next index.  The last page is then either not compressible
> on its own, or the region is not contiguous in PDX space.
> 
> Require the table entry of the last page of the region to have the same
> base as the entry of the first page.  The bases are compared, and not the
> table indexes, because every region must stay compressible when
> compression is not in use: the index shift is 0 then.
> 
> This can be reached from the coverage check in srat_parse_regions() when an
> e820 RAM range is not covered by the SRAT ranges, which is the case that
> check is meant to catch.

In addition to srat_parse_regions(), also init_pdx() on Arm (with
CONFIG_PDX_OFFSET_COMPRESSION) has the same coverage check.
mem_hotadd_check() can accept a range whose tail is in the next index,
and efi_init_memory() can map such a range in the directmap as if it was
contiguous in PDX space.


> Make the test check every range of every example.  The range itself

Patch 1 already does that. Maybe: "Add two checks on every range of
every example to the test."


> must be compressible.  When a region of a power of two size that starts
> at the range is reported compressible, it must be contiguous in PDX space
> up to its last page.
> Add two examples where such a region reaches into the table index of the
> next range.  In the first one the region ends in the hole before that
> range, in the second one inside that range.  The test fails without this
> change.
> 
> Found with the ESBMC bounded model checker, and confirmed by running the
> failing case natively against the unmodified code.
> 
> Fixes: c5c45bcbd6a1 ("pdx: introduce a new compression algorithm based on region offsets")
> Assisted-by: Claude Code:claude-opus-5-5 # finding the issue with ESBMC, patch creation

please remove


> Signed-off-by: Weiqi Wang <weiqi.wang-2@postgrad.manchester.ac.uk>
> Signed-off-by: Roger Pau Monne <roger.pau@amd.com>
> ---
> Changes since v3:
>  - Compare the bases of the two table entries and not the table indexes.
>    The v3 check rejected almost every region when offset compression is
>    built in but not in use, as the index shift is 0 then.
>  - Replace the hardcoded test with checks done for every range of every
>    example, and add two examples.
>  - Drop Jan's Reviewed-by, as the fix has changed.
> 
>  tools/tests/pdx/test-pdx.c | 57 ++++++++++++++++++++++++++++++++++++++
>  xen/common/pdx.c           |  3 +-
>  2 files changed, 59 insertions(+), 1 deletion(-)
> 
> diff --git a/tools/tests/pdx/test-pdx.c b/tools/tests/pdx/test-pdx.c
> index fcfd2a74c601..22387c6ca182 100644
> --- a/tools/tests/pdx/test-pdx.c
> +++ b/tools/tests/pdx/test-pdx.c
> @@ -104,6 +104,32 @@ int main(int argc, char **argv)
>              .compress = false,
>  #endif
>          },
> +        /* PDX region of the first range crosses into the next table index. */
> +        {
> +            .ranges = {
> +                { .start = (1UL << MAX_ORDER) * 1,
> +                  .end   = (1UL << MAX_ORDER) * 4 },
> +                { .start = (1UL << MAX_ORDER) * 5,
> +                  .end   = (1UL << MAX_ORDER) * 6 },
> +            },
> +#ifdef CONFIG_PDX_OFFSET_COMPRESSION
> +            .compress = true,
> +#else
> +            .compress = false,
> +#endif
> +        },
> +        /* PDX region of the first range overlaps the range in the next index. */
> +        {
> +            .ranges = {
> +                { .start = (1UL << MAX_ORDER) * 1,
> +                  .end   = (1UL << MAX_ORDER) * 2 },
> +                { .start = (1UL << MAX_ORDER) * 4,
> +                  .end   = (1UL << MAX_ORDER) * 7 },
> +                { .start = (1UL << MAX_ORDER) * 32,
> +                  .end   = (1UL << MAX_ORDER) * 33 },
> +            },
> +            .compress = true,
> +        },
>          /* PDX compression, 2 ranges covered by the lower mask. */
>          {
>              .ranges = {
> @@ -256,6 +282,7 @@ int main(int argc, char **argv)
>          {
>              unsigned long start = tests[i].ranges[j].start;
>              unsigned long end = tests[i].ranges[j].end;
> +            unsigned long size;
>  
>              if ( !start && !end )
>                  break;
> @@ -282,6 +309,36 @@ int main(int argc, char **argv)
>                  print_ranges(tests[i].ranges);
>                  ret_code = EXIT_FAILURE;
>              }
> +
> +            if ( !pdx_is_region_compressible(pfn_to_paddr(start), end - start) )

this line is over 80 chars


> +            {
> +                printf("[%#lx, %#lx) should be compressible\n", start, end);
> +                print_ranges(tests[i].ranges);
> +                ret_code = EXIT_FAILURE;
> +            }
> +
> +            /*
> +             * Check regions of increasing size that start at the range.  A
> +             * compressible one is contiguous in PDX space up to its last page.
> +             */
> +            for ( size = 1UL << MAX_ORDER; size && start + size > start;
> +                  size <<= 1 )
> +            {
> +                unsigned long last = start + size - 1;
> +
> +                if ( !pdx_is_region_compressible(pfn_to_paddr(start), size) )
> +                    break;
> +
> +                if ( pdx_is_region_compressible(pfn_to_paddr(last), 1) &&
> +                     last == pdx_to_pfn(pfn_to_pdx(last)) &&
> +                     pfn_to_pdx(last) - pfn_to_pdx(start) == size - 1 )
> +                    continue;
> +
> +                printf("[%#lx, %#lx] wrongly reported compressible\n",
> +                       start, last);
> +                print_ranges(tests[i].ranges);
> +                ret_code = EXIT_FAILURE;
> +            }
>          }
>      }
>  
> diff --git a/xen/common/pdx.c b/xen/common/pdx.c
> index 23655ef3bd85..bdcfd7ae0421 100644
> --- a/xen/common/pdx.c
> +++ b/xen/common/pdx.c
> @@ -324,7 +324,8 @@ bool pdx_is_region_compressible(paddr_t base, unsigned long npages)
>      unsigned long pfn_base = pfn_bases[PFN_TBL_IDX(pfn)];
>  
>      return pfn >= pfn_base &&
> -           pfn + npages <= pfn_base + pdx_region_size;
> +           pfn + npages <= pfn_base + pdx_region_size &&
> +           pfn_base == pfn_bases[PFN_TBL_IDX(pfn + npages - 1)];

With npages == 0 this looks up pfn - 1, so an empty region at the
start of a range now returns false (it returned true before). Guard
it:
           (!npages ||
            pfn_base == pfn_bases[PFN_TBL_IDX(pfn + npages - 1)]);
           
With those addressed:
            
Reviewed-by: Stefano Stabellini <sstabellini@kernel.org>
  


>  }
>  
>  static int __init cf_check cmp_node(const void *a, const void *b)
> -- 
> 2.47.3
> 
> 


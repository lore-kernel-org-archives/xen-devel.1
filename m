Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5A47606A31D
	for <xen-devel@archiver.kernel.org>; Thu, 17 Dec 2026 02:25:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FLTedbqf
Received: from list by lists.xenproject.org with outflank-mailman.1535835.1716455 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xe1Ay-0002J5-9r; Thu, 17 Dec 2026 02:25:00 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1535835.1716455; Thu, 17 Dec 2026 02:25:00 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xe1Ay-0002Iy-7C; Thu, 17 Dec 2026 02:25:00 +0000
Received: by outflank-mailman (input) for mailman id 1535835;
 Thu, 17 Dec 2026 02:24:59 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <sstabellini@kernel.org>) id 1xe1Ax-0002Is-6H
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 02:24:59 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xe1Aw-005RWj-JZ
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 03:24:58 +0100
Received: from [10.42.69.5] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b2347f8-bab6-0a2a0a5309dd-0a2a4505e942-2
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 03:24:58 +0100
Received: from [172.234.252.31] (helo=sea.source.kernel.org)
 by tlsNG-c201ff.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b2347f8-4cb1-0a2a45050019-aceafc1fca3c-3
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 03:24:58 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 6CD5F45C9E;
 Thu, 17 Dec 2026 02:24:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CE2D21F01569;
 Thu, 17 Dec 2026 02:24:54 +0000 (UTC)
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
	s=k20260515; t=1797474296;
	bh=lMa2hVgQg5aMvhLok99XpTMvJudIYN9ZvaWO3izKvWE=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=FLTedbqfR15Z9Si0tOb/u8euKqs9fgHwLbjd9jcBP9ZDGMi/4dnkPt5uPPWlQPXEb
	 79Ro0s1301bqkeQmVfcV4WyxG3RdcwNvlB2uzR0+WW0QjiBWyhuWPqzSMLKUKO6pFm
	 GDphf19nnuJTmHPdM5YNOjsIP9LoLDVDe+SicZ/K5thTEOrnUG7SQUHZ/BE6VGtSXm
	 s821X6mQTFQ1tjmZ3Vtv17+FbDAZwsdTsMMRccWe1OMmv9YYO6H4uA10dmcExG9+tL
	 GNQxyWu0j/yXtR7pM2+tlXxt4whnr3mpFU0ZmYFNKGm88yF9HKjDXz5BuLcnNT81nm
	 llWBAX7HlcXqQ==
Date: Wed, 16 Dec 2026 18:24:53 -0800 (PST)
From: Stefano Stabellini <sstabellini@kernel.org>
To: Ryo Takakura <takakura@valinux.co.jp>
cc: xen-devel@lists.xenproject.org, andrew.cooper3@citrix.com, 
    anthony.perard@vates.tech, michal.orzel@amd.com, jbeulich@suse.com, 
    julien@xen.org, roger@xenproject.org, sstabellini@kernel.org, 
    ross.lagerwall@citrix.com, bernhard.kaindl@citrix.com
Subject: Re: [RFC v2 1/5] xen: livepatch: enable attaching callbacks
In-Reply-To: <20261216010004.34418-1-takakura@valinux.co.jp>
Message-ID: <05b24caa-3c04-1c4f-95a8-310d90ef0d12@kernel.org>
References: <20261216005713.33645-1-takakura@valinux.co.jp> <20261216010004.34418-1-takakura@valinux.co.jp>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
X-purgate-ID: tlsNG-c201ff/1797474298-730B22A1-E9A2A451/0/0
X-purgate-type: clean
X-purgate-size: 7817
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 16 Dec 2026, Ryo Takakura wrote:
> Linux ftrace allows registering callbacks which is useful
> for debugging and tracing events. On Linux, it is done by
> reserving NOPs at function entry at compile time which
> can later be patched with a branch instruction to a trampoline.
> 
> This patch introduces similar callback feature adopting
> linux-like approach of reserving NOPs at function entry.
> When user requests the feature, the reserved NOPs will be
> livepatched with a branch instruction to livepatch_trace_caller,
> which serves as a trampoline for saving the general purpose
> registers and passing arguments to the callbacks.
> 
> Callbacks receive two arguments:
> 
>   ip: Address of the traced function
>   parent_ip: Address where the traced function was called
> 
> The feature can be selected by PATCHABLE_FUNCTION_ENTRY.
> And user can use the feature by specifying the section name
> for struct livepatch_func as .livepatch.traces. The rest of
> the procedure is the same as for regular livepatch.
> 
> Signed-off-by: Ryo Takakura <takakura@valinux.co.jp>
> ---
>  xen/Kconfig                         |  11 ++
>  xen/common/Kconfig                  |  14 +++
>  xen/common/livepatch.c              | 168 +++++++++++++++++++++++++++-
>  xen/include/xen/livepatch.h         |  15 +++
>  xen/include/xen/livepatch_payload.h |   7 +-
>  5 files changed, 209 insertions(+), 6 deletions(-)
> 
> diff --git a/xen/Kconfig b/xen/Kconfig
> index fe5f1179f4..5190f7e92d 100644
> --- a/xen/Kconfig
> +++ b/xen/Kconfig
> @@ -56,6 +56,17 @@ config CC_HAS_MCDC
>  	# GCC >= 14, or Clang >= 18
>  	def_bool $(cc-option,-fcondition-coverage) || $(cc-option,-fprofile-instr-generate -fcoverage-mapping -fcoverage-mcdc)
>  
> +# Compiler supports -fpatchable-function-entry.
> +config CC_HAS_PATCHABLE_FUNCTION_ENTRY
> +	def_bool $(cc-option,-fpatchable-function-entry=0,0)
> +
> +# Fixed in GCC 11. Clang works properly since its introduction in 10.
> +# https://gcc.gnu.org/bugzilla/show_bug.cgi?id=93492
> +config GCC_PATCHABLE_FUNCTION_ENTRY_BROKEN
> +	bool
> +	depends on CC_IS_GCC
> +	default y if GCC_VERSION < 110000
> +
>  # Set code alignment.
>  #
>  # Allow setting on a boolean basis, and then convert such selection to an
> diff --git a/xen/common/Kconfig b/xen/common/Kconfig
> index b203a4f12a..759f14431d 100644
> --- a/xen/common/Kconfig
> +++ b/xen/common/Kconfig
> @@ -611,6 +611,20 @@ config TRACEBUFFER
>  	  to be collected at run time for debugging or performance analysis.
>  	  Memory and execution overhead when not active is minimal.
>  
> +config HAS_PATCHABLE_FUNCTION_ENTRY
> +	bool
> +
> +config PATCHABLE_FUNCTION_ENTRY
> +	bool "Livepatch function callbacks"
> +	depends on HAS_PATCHABLE_FUNCTION_ENTRY && CC_HAS_PATCHABLE_FUNCTION_ENTRY
> +	depends on !GCC_PATCHABLE_FUNCTION_ENTRY_BROKEN
> +	depends on LIVEPATCH
> +	help
> +	  Reserve space at function entries so that livepatch can attach
> +	  callbacks using uploaded .livepatch.traces payloads.
> +
> +	  This support is also used by the HypFS livepatch tracer.
> +
>  config LLC_COLORING
>  	bool "Last Level Cache (LLC) coloring" if EXPERT
>  	depends on HAS_LLC_COLORING
> diff --git a/xen/common/livepatch.c b/xen/common/livepatch.c
> index 38d0cf8635..c5718225ab 100644
> --- a/xen/common/livepatch.c
> +++ b/xen/common/livepatch.c
> @@ -7,6 +7,7 @@
>  #include <xen/elf.h>
>  #include <xen/err.h>
>  #include <xen/guest_access.h>
> +#include <xen/kernel.h>
>  #include <xen/keyhandler.h>
>  #include <xen/lib.h>
>  #include <xen/list.h>
> @@ -198,6 +199,76 @@ static const char *cf_check livepatch_symbols_lookup(
>      return n;
>  }
>  
> +#ifdef CONFIG_PATCHABLE_FUNCTION_ENTRY
> +/* Avoid recursive tracing. */
> +static DEFINE_PER_CPU(bool, livepatch_trace_recursing);
> +
> +void __attribute__((patchable_function_entry(0, 0)))
> +livepatch_trace_dispatcher(unsigned long ip, unsigned long parent_ip)
> +{
> +    const struct payload *data;
> +    unsigned int i;
> +    const struct livepatch_func *f;
> +
> +    if ( this_cpu(livepatch_trace_recursing) )
> +        return;
> +
> +    this_cpu(livepatch_trace_recursing) = true;
> +
> +    rcu_read_lock(&rcu_payload_lock);
> +
> +    list_for_each_entry_rcu ( data, &payload_list, list )
> +    {
> +        if ( data->state != LIVEPATCH_STATE_APPLIED || !data->is_trace )
> +            continue;
> +
> +        for ( i = 0; i < data->nfuncs; ++i )
> +        {
> +            f = &data->funcs[i];
> +
> +            if ( arch_livepatch_trace_entry((unsigned long)f->old_addr) != ip )
> +                continue;
> +
> +            ASSERT(f->new_addr);
> +            ((livepatch_trace_func_t)(unsigned long)f->new_addr)((unsigned long)f->old_addr, parent_ip);
> +
> +            goto out;
> +        }
> +    }
> +
> +out:
> +    rcu_read_unlock(&rcu_payload_lock);
> +
> +    this_cpu(livepatch_trace_recursing) = false;
> +}
> +
> +/* Table of functions whose entries have been reserved for tracing. */
> +extern const unsigned long __start_patchable_function_entries[];
> +extern const unsigned long __stop_patchable_function_entries[];
> +
> +bool __attribute__((patchable_function_entry(0, 0)))
> +livepatch_is_patchable_trace_entry(unsigned long addr)
> +{
> +    const unsigned long *p;
> +    unsigned long site;
> +
> +    /* The table contains init functions. Reject them. */
> +    if ( !is_active_kernel_text(addr) )
> +        return false;
> +
> +    site = arch_livepatch_trace_entry(addr);
> +
> +    for ( p = __start_patchable_function_entries;
> +          p < __stop_patchable_function_entries; p++ )
> +    {
> +        if ( *p == site )
> +            return true;
> +    }
> +
> +    return false;
> +}
> +#endif /* CONFIG_PATCHABLE_FUNCTION_ENTRY */
> +
>  /* Lookup function's old address if not already resolved. */
>  static int resolve_old_address(struct livepatch_func *f,
>                                 const struct livepatch_elf *elf)
> @@ -546,6 +617,9 @@ static int check_patching_sections(const struct livepatch_elf *elf)
>  {
>      unsigned int i;
>      static const char *const names[] = { ELF_LIVEPATCH_FUNC,
> +#ifdef CONFIG_PATCHABLE_FUNCTION_ENTRY
> +                                         ELF_LIVEPATCH_TRACES,
> +#endif
>                                           ELF_LIVEPATCH_LOAD_HOOKS,
>                                           ELF_LIVEPATCH_UNLOAD_HOOKS,
>                                           ELF_LIVEPATCH_PREAPPLY_HOOK,
> @@ -691,7 +765,14 @@ static int prepare_payload(struct payload *payload,
>      struct virtual_region *region;
>      int rc;
>  
> -    sec = livepatch_elf_sec_by_name(elf, ELF_LIVEPATCH_FUNC);
> +#ifdef CONFIG_PATCHABLE_FUNCTION_ENTRY
> +    sec = livepatch_elf_sec_by_name(elf, ELF_LIVEPATCH_TRACES);
> +    payload->is_trace = !!sec;
> +
> +    if ( !sec )
> +#endif
> +        sec = livepatch_elf_sec_by_name(elf, ELF_LIVEPATCH_FUNC);

If a payload has both .livepatch.traces and .livepatch.funcs, the
.livepatch.funcs entries are silently ignored. check_patching_sections()
accepts both, so the payload uploads and reports APPLIED, but the
function replacements were never installed. With
CONFIG_PATCHABLE_FUNCTION_ENTRY=n it's the reverse: .livepatch.traces
is silently dropped.

Please reject both cases at upload, e.g.:

    if ( sec && livepatch_elf_sec_by_name(elf, ELF_LIVEPATCH_FUNC) )
    {
        printk(XENLOG_ERR LIVEPATCH "%s: %s and %s are mutually exclusive\n",
               elf->name, ELF_LIVEPATCH_FUNC, ELF_LIVEPATCH_TRACES);
        return -EINVAL;
    }
        
and -EOPNOTSUPP for .livepatch.traces when the option is off.



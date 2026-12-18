Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EA8D606A32F
	for <xen-devel@archiver.kernel.org>; Fri, 18 Dec 2026 16:51:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=xenproject.org header.i=@xenproject.org header.a=rsa-sha256 header.s=20200302mail header.b=EFqC3uI+
Received: from list by lists.xenproject.org with outflank-mailman.1540511.1718122 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xebAu-0004WW-Dk; Fri, 18 Dec 2026 16:51:20 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1540511.1718122; Fri, 18 Dec 2026 16:51:20 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xebAu-0004WP-AA; Fri, 18 Dec 2026 16:51:20 +0000
Received: by outflank-mailman (input) for mailman id 1540511;
 Fri, 18 Dec 2026 16:51:18 +0000
Received: from mail.xenproject.org ([104.130.215.37])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <roger@xenproject.org>) id 1xebAs-0004WJ-UI
 for xen-devel@lists.xenproject.org; Fri, 18 Dec 2026 16:51:18 +0000
Received: from xenbits.xenproject.org ([104.239.192.120])
 by mail.xenproject.org with esmtp (Exim 4.98.2)
 (envelope-from <roger@xenproject.org>) id 1xebAs-000000060Ab-0bK0;
 Fri, 18 Dec 2026 16:51:18 +0000
Received: from 224.pool85-54-217.dynamic.orange.es ([85.54.217.224]
 helo=localhost) by xenbits.xenproject.org with esmtpsa (TLS1.3) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.98.2)
 (envelope-from <roger@xenproject.org>) id 1xebAr-00000000OAh-3MSI;
 Fri, 18 Dec 2026 16:51:18 +0000
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=xenproject.org; s=20200302mail; h=In-Reply-To:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:Message-ID:Subject:Cc:To:From:Date;
	bh=Eu6GuMCAkqE0W8mwMQ2f9BD5CwVLVjjLnWiUOZrf8aA=; b=EFqC3uI+R2xowfnXymWHjFwDfD
	BJEmjMIdubMhi5qjhAbiOB2nNbefm0GMioqNPHN2L/xNL47VIqMtguMRmlBZUGfCZIYpELtmN003Y
	rf4mv6BUsXcCXxzYMOemygr+LLEHj536MfvJa+Hyt9bxB2fIKbDaBcQ4UtY8L0FWPHi4=;
Date: Fri, 18 Dec 2026 17:51:11 +0100
From: Roger Pau =?utf-8?B?TW9ubsOp?= <roger@xenproject.org>
To: Jan Beulich <jbeulich@suse.com>
Cc: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>,
	Andrew Cooper <andrew.cooper3@citrix.com>,
	Teddy Astie <teddy.astie@vates.tech>,
	Elena Ufimtseva <elena.ufimtseva@oracle.com>
Subject: Re: [PATCH 01/13] x86/gdbsx: don't blindly assume vCPU 0 exists
Message-ID: <ayVkf1srZ2bHB_MU@Mac.lan>
References: <1ea6d02b-8fba-4b1e-969c-033d6a7be233@suse.com>
 <0031aac4-59f4-499c-9e6e-32e894d0c6d8@suse.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <0031aac4-59f4-499c-9e6e-32e894d0c6d8@suse.com>
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Nov 26, 2026 at 02:35:45PM +0100, Jan Beulich wrote:
> For the PV case, pass domain_vcpu()'s result into the low-level function,
> and refuse the lookup there when pgd3val wasn't provided and the vCPU
> doesn't exist. Additionally also check whether CR3 was ever set.
> 
> For the HVM case, simply use domain_vcpu() in the low-level helper and
> bail if the result is NULL.
> 
> Fixes: 61f2a440299c ("gdbsx: a gdbserver stub for xen")
> Reported-by: Roger Pau Monné <roger.pau@amd.com>
> Signed-off-by: Jan Beulich <jbeulich@suse.com>
> 
> --- a/xen/arch/x86/gdbsx.c
> +++ b/xen/arch/x86/gdbsx.c
> @@ -30,11 +30,15 @@ typedef unsigned char dbgbyte_t;
>  static mfn_t
>  dbg_hvm_va2mfn(dbgva_t vaddr, struct domain *dp, int toaddr, gfn_t *gfn)
>  {
> +    struct vcpu *v = domain_vcpu(dp, 0);
>      mfn_t mfn;
>      uint32_t pfec = PFEC_page_present;
>      p2m_type_t gfntype;
>  
> -    *gfn = _gfn(paging_gva_to_gfn(dp->vcpu[0], vaddr, &pfec));
> +    if ( !v )
> +        return INVALID_MFN;
> +
> +    *gfn = _gfn(paging_gva_to_gfn(v, vaddr, &pfec));
>      if ( gfn_eq(*gfn, INVALID_GFN) )
>          return INVALID_MFN;
>  
> @@ -65,17 +69,21 @@ dbg_hvm_va2mfn(dbgva_t vaddr, struct dom
>   * Returns: mfn for the given (pv guest) vaddr 
>   */
>  static mfn_t
> -dbg_pv_va2mfn(dbgva_t vaddr, struct domain *dp, uint64_t pgd3val)
> +dbg_pv_va2mfn(dbgva_t vaddr, const struct vcpu *v, uint64_t pgd3val)
>  {
>      l4_pgentry_t l4e, *l4t;
>      l3_pgentry_t l3e, *l3t;
>      l2_pgentry_t l2e, *l2t;
>      l1_pgentry_t l1e, *l1t;
> -    unsigned long cr3 = (pgd3val ? pgd3val : dp->vcpu[0]->arch.cr3);
> -    mfn_t mfn = maddr_to_mfn(cr3_pa(cr3));
> +    mfn_t mfn;
>  
>      if ( pgd3val == 0 )
>      {
> +        if ( !v || !v->arch.cr3 )
> +            return INVALID_MFN;
> +
> +        mfn = maddr_to_mfn(cr3_pa(v->arch.cr3));

You read cr3 twice here, and the vCPU is not paused.  Might be worth
storing in a local variable?

Otherwise:

Reviewed-by: Roger Pau Monné <roger.pau@amd.com>

Thanks, Roger.


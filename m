Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3BF8606A31D
	for <xen-devel@archiver.kernel.org>; Thu, 17 Dec 2026 21:58:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DptbfhUT
Received: from list by lists.xenproject.org with outflank-mailman.1538532.1717621 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeJTc-00034Y-Nx; Thu, 17 Dec 2026 21:57:28 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1538532.1717621; Thu, 17 Dec 2026 21:57:28 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeJTc-00034R-LL; Thu, 17 Dec 2026 21:57:28 +0000
Received: by outflank-mailman (input) for mailman id 1538532;
 Thu, 17 Dec 2026 21:57:27 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <sstabellini@kernel.org>) id 1xeJTb-00033z-DD
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 21:57:27 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xeJTa-00Cd1k-MX
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 22:57:26 +0100
Received: from [10.42.69.12] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b245a94-e002-0a2a0a5209dd-0a2a450c8d1c-14
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 22:57:26 +0100
Received: from [172.234.252.31] (helo=sea.source.kernel.org)
 by tlsNG-d25034.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b245ac4-f479-0a2a450c0019-aceafc1faabe-3
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 22:57:26 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 2620D444DC;
 Thu, 17 Dec 2026 21:57:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7FA161F000D9;
 Thu, 17 Dec 2026 21:57:22 +0000 (UTC)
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
	s=k20260515; t=1797544644;
	bh=vM06vnI8auTiLMVUoeEKYmFV+rlrzFVmIdvZyD95KZI=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=DptbfhUTa7he61vRd8z42tUpvpMS+sjD12/DlccNBkg5e/N/o9pTVUEaC0JKGdozO
	 YokOWLKhX1YXkZWmhkp4QNX19Z6IH2Tx58bGpIPnD4XKz61l/preDy2OvG10zlOZD4
	 ll8uYYhzSvoiYwFHTX3pgvprwJOcI0vKHF2hQDOqGJfEwIp6gP76flarRV2MS79Dl6
	 If3+dBQv6EHW6zhc08/gP1MSc2aaFiL9yXMca5WAMfdXySaiE+8NYBs4EE4UuwdsR2
	 mesHmAO36Wr3F0cDrZutNwe34vHPLchFvaQmltYCIAkpqadhNMoit1AqET839c9me3
	 /FEV5k+0cviUg==
Date: Thu, 17 Dec 2026 13:57:21 -0800 (PST)
From: Stefano Stabellini <sstabellini@kernel.org>
To: Ryo Takakura <takakura@valinux.co.jp>
cc: sstabellini@kernel.org, andrew.cooper3@citrix.com, 
    anthony.perard@vates.tech, bernhard.kaindl@citrix.com, jbeulich@suse.com, 
    julien@xen.org, michal.orzel@amd.com, roger@xenproject.org, 
    ross.lagerwall@citrix.com, xen-devel@lists.xenproject.org
Subject: Re: [RFC v2 2/5] xen/tracing: prepare a livepatch payload and its
 controlling interface
In-Reply-To: <20261217080324.39516-1-takakura@valinux.co.jp>
Message-ID: <f1912fa3-b7a3-5383-37f1-771af3a13edc@kernel.org>
References: <fca9eff6-fc5d-a451-6469-5616b50052b9@kernel.org> <20261217080324.39516-1-takakura@valinux.co.jp>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
X-purgate-ID: tlsNG-d25034/1797544646-024DFA5B-DAC0700C/0/0
X-purgate-type: clean
X-purgate-size: 4713
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 17 Dec 2026, Ryo Takakura wrote:
> On Wed, 16 Dec 2026, Stefano Stabellini wrote:
> >On Wed, 16 Dec 2026, Ryo Takakura wrote:
> >> +/* The dispatcher holds the RCU read-side lock */
> >> +void trace_dispatch_callbacks(unsigned long ip, unsigned long parent_ip)
> >> +{
> >> +    livepatch_trace_func_t callback;
> >> +    unsigned long addr;
> >> +
> >> +    if ( !tracing_is_on() )
> >> +        return;
> >> +
> >> +    callback = (livepatch_trace_func_t)(unsigned long)
> >> +                rcu_dereference(global_trace_func.new_addr);
> >> +    if ( !callback )
> >> +        return;
> >> +
> >> +    addr = (unsigned long)global_trace_func.old_addr;
> >> +    if ( !addr || arch_livepatch_trace_entry(addr) != ip )
> >> +        return;
> >> +
> >> +    callback(addr, parent_ip);
> >> +}
> >
> >This can call the function tracer for a function it is not attached to.
> >old_addr is set before the tracer is attached, and is not cleared if
> >attaching fails. Nothing here checks that the attach succeeded.
> >
> >I think we should return early unless global_trace_payload.state is
> >LIVEPATCH_STATE_APPLIED
> 
> I missed that case. Thanks!
> I think your suggestion works.
> I'll make sure to fix it in the next version.
> 
> >> +/*
> >> + * /tracing/trace
> >> + * Print the output from the current tracer.
> >> + */
> >> +static unsigned int cf_check trace_getsize(const struct hypfs_entry *entry)
> >> +{
> >> +    const struct tracer *tracer = global_trace.current_trace;
> >> +    unsigned int size;
> >> +
> >> +    if ( !tracer->get_trace_size || !tracer->print_trace )
> >> +        return sizeof("");
> >> +
> >> +    size = tracer->get_trace_size(&global_trace);
> >> +
> >> +    return size ? size : sizeof("");
> >> +}
> >> +
> >> +static const struct hypfs_entry *cf_check trace_enter(const struct hypfs_entry *entry)
> >> +{
> >> +    const struct tracer *tracer = global_trace.current_trace;
> >> +    int rc;
> >> +
> >> +    if ( tracing_is_busy() )
> >> +        return ERR_PTR(-EBUSY);
> >
> >To list a directory, hypfs calls ->enter on every entry in it, and
> 
> Thank you for the input. I wasn't aware of that.
> 
> >gives up if one fails. So while tracing runs, listing /tracing fails
> >with -EBUSY.
> >
> >If you move the busy check out of ->enter, into read and clear of
> >/tracing/trace, it should work.
> 
> The tracing_is_busy() check is still needed here for the function tracer
> to safely snapshot the records.
>
> I think I'll keep the check to test it later in case if the access was
> for /tracing/trace, something like below:

This approach looks OK



> diff --git a/xen/common/hypfs-trace.c b/xen/common/hypfs-trace.c
> index 7b9b88c4e5..2a995da88f 100644
> --- a/xen/common/hypfs-trace.c
> +++ b/xen/common/hypfs-trace.c
> @@ -718,6 +718,7 @@ static HYPFS_VARSIZE_INIT(tracing_on, XEN_HYPFS_TYPE_STRING,
>   * /tracing/trace
>   * Print the output from the current tracer.
>   */
> +static int trace_enter_rc;

This should be per-CPU? Reads only take hypfs_lock for reading, so
several CPUs can be inside /tracing/trace at once and overwrite each
other's rc.
   
Also, now that ->enter always succeeds, hypfs might call ->exit and
->getsize even when tracer->enter are skipped or failed. We should
probably check the rc in trace_exit() and trace_getsize() too


>  static unsigned int cf_check trace_getsize(const struct hypfs_entry *entry)
>  {
>      const struct tracer *tracer = global_trace.current_trace;
> @@ -734,17 +735,14 @@ static unsigned int cf_check trace_getsize(const struct hypfs_entry *entry)
>  static const struct hypfs_entry *cf_check trace_enter(const struct hypfs_entry *entry)
>  {
>      const struct tracer *tracer = global_trace.current_trace;
> -    int rc;
> +    int rc = 0;
> 
>      if ( tracing_is_busy() )
> -        return ERR_PTR(-EBUSY);
> -
> -    if ( tracer->enter )
> -    {
> +        rc = -EBUSY;
> +    else if ( tracer->enter )
>          rc = tracer->enter(&global_trace);
> -        if ( rc )
> -            return ERR_PTR(rc);
> -    }
> +
> +    trace_enter_rc = rc;
> 
>      return entry;
>  }
> @@ -764,10 +762,10 @@ static int cf_check trace_read(const struct hypfs_entry *entry,
>      unsigned int size;
>      char *buf;
>      ssize_t len;
> -    int rc = 0;
> +    int rc = trace_enter_rc;
> 
> -    if ( tracing_is_busy() )
> -        return -EBUSY;
> +    if ( rc )
> +        return rc;
> 
>      if ( !tracer->get_trace_size || !tracer->print_trace )
>          return copy_to_guest(uaddr, "", sizeof("")) ? -EFAULT : 0;
> 
> Thanks,
> Ryo Takakura
> 


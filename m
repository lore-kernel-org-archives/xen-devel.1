Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07914606A31D
	for <xen-devel@archiver.kernel.org>; Thu, 17 Dec 2026 02:38:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AxFvxjab
Received: from list by lists.xenproject.org with outflank-mailman.1535850.1716474 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xe1NF-0005GK-MC; Thu, 17 Dec 2026 02:37:41 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1535850.1716474; Thu, 17 Dec 2026 02:37:41 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xe1NF-0005GD-JD; Thu, 17 Dec 2026 02:37:41 +0000
Received: by outflank-mailman (input) for mailman id 1535850;
 Thu, 17 Dec 2026 02:37:41 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <sstabellini@kernel.org>) id 1xe1NE-0005G7-W6
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 02:37:41 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xe1NE-006rF0-5g
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 03:37:40 +0100
Received: from [10.42.69.1] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b234ada-2eae-0a2a0a5409dd-0a2a45018154-20
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 03:37:40 +0100
Received: from [172.234.252.31] (helo=sea.source.kernel.org)
 by tlsNG-d62444.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b234af2-5bcc-0a2a45010019-aceafc1f822c-3
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 03:37:39 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id C451240544;
 Thu, 17 Dec 2026 02:37:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A7E5B1F00936;
 Thu, 17 Dec 2026 02:37:35 +0000 (UTC)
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
	s=k20260515; t=1797475057;
	bh=CJX4PItrE2umEc3OsFPtgPi6VkpKYcqDHp/SfKzzu8Y=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=AxFvxjabjrNHen0vDZYLojS/X84xskeoiMaB7M0OLrZLC+elHdagaAtJCjOjqTdqL
	 AbnUpYb7RmFq7PKQEBiKOjNReAGFShDjDuMj+DZEYSfgQZvSE2UlaInM9jw2g9f5u9
	 aiQ+ExIfVFIBAgx/gEuUHD3XdHm9wMFjYCNVmNDIsvQOmPSmafcUSxdo3EapCMjyf4
	 kI6vgefScSmGnnDHZlcuCP0yr74IdkCKXb4oRQuLjbI41y/d2rHE6W7SudZGo4/1Xn
	 XWsUxvoSsdzCMVqEdZjFJEDEQc739DP+YUh0440F/COdIb9/rFLpQjDbghags2Ybid
	 +czHljicDWeQg==
Date: Wed, 16 Dec 2026 18:37:34 -0800 (PST)
From: Stefano Stabellini <sstabellini@kernel.org>
To: Ryo Takakura <takakura@valinux.co.jp>
cc: xen-devel@lists.xenproject.org, andrew.cooper3@citrix.com, 
    anthony.perard@vates.tech, michal.orzel@amd.com, jbeulich@suse.com, 
    julien@xen.org, roger@xenproject.org, sstabellini@kernel.org, 
    bernhard.kaindl@citrix.com
Subject: Re: [RFC v2 5/5] xen/tracing: Add a function tracer
In-Reply-To: <20261216010432.36339-1-takakura@valinux.co.jp>
Message-ID: <54c26967-16fc-d3fa-14cf-a403c5a06169@kernel.org>
References: <20261216005713.33645-1-takakura@valinux.co.jp> <20261216010432.36339-1-takakura@valinux.co.jp>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
X-purgate-ID: tlsNG-d62444/1797475060-4E9475FD-1364BC39/0/0
X-purgate-type: clean
X-purgate-size: 14475
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 16 Dec 2026, Ryo Takakura wrote:
> Add a function tracer which records calls to the selected function
> inspired by Linux ftrace's function tracer.
> 
> Each record includes things like timestamp, CPU ID, context info, ...
> at the time the function was called.
> 
> ~$ sudo xenhypfs cat /tracing/trace
> # tracer: function
> #
> # entries-in-buffer/entries-written: 10/10   #P:1
> #
> #                    _---------=> irqs-off
> #                    |_--------=> need-resched
> #                    ||_-------=> in-irq
> #                    |||  _----=> preempt-depth
> #                    |||  |
> # DOMAIN/VCPU  PCPU  |||  |     TIMESTAMP         FUNCTION
> #          |     |   |||  |              |        |
>          d0/v0 [000] nnn  1           250.503170: xen_extra_version <-do_xen_version
>          d0/v0 [000] nnn  1           250.562170: xen_extra_version <-do_xen_version
>          d0/v0 [000] nnn  1           250.619251: xen_extra_version <-do_xen_version
> 
> Signed-off-by: Ryo Takakura <takakura@valinux.co.jp>
> ---
>  xen/common/Makefile         |   2 +
>  xen/common/function-trace.c | 361 ++++++++++++++++++++++++++++++++++++
>  2 files changed, 363 insertions(+)
>  create mode 100644 xen/common/function-trace.c
> 
> diff --git a/xen/common/Makefile b/xen/common/Makefile
> index f61bac3bea..61fc332fe6 100644
> --- a/xen/common/Makefile
> +++ b/xen/common/Makefile
> @@ -81,8 +81,10 @@ obj-$(CONFIG_NEEDS_LIBELF) += libelf/
>  obj-$(CONFIG_LIBFDT) += libfdt/
>  
>  obj-$(CONFIG_LIVEPATCH_TRACER) += hypfs-trace.o
> +obj-$(CONFIG_LIVEPATCH_TRACER) += function-trace.o
>  # Do not generate patchable entries for the tracer functions.
>  $(obj)/hypfs-trace.o: CFLAGS-y += -fpatchable-function-entry=0,0
> +$(obj)/function-trace.o: CFLAGS-y += -fpatchable-function-entry=0,0
>  
>  CONF_FILE := $(if $(patsubst /%,,$(KCONFIG_CONFIG)),$(objtree)/)$(KCONFIG_CONFIG)
>  $(obj)/config.gz: $(CONF_FILE)
> diff --git a/xen/common/function-trace.c b/xen/common/function-trace.c
> new file mode 100644
> index 0000000000..7dc93883dd
> --- /dev/null
> +++ b/xen/common/function-trace.c
> @@ -0,0 +1,361 @@
> +/* SPDX-License-Identifier: GPL-2.0-only */
> +#include <xen/cpu.h>
> +#include <xen/init.h>
> +#include <xen/lib.h>
> +#include <xen/percpu.h>
> +#include <xen/preempt.h>
> +#include <xen/time.h>
> +#include <xen/hypfs-trace.h>
> +#include <xen/symbols.h>
> +#include <xen/sched.h>
> +#include <xen/irq.h>
> +#include <xen/smp.h>
> +#include <xen/softirq.h>
> +#include <xen/cpumask.h>
> +#include <xen/xmalloc.h>
> +
> +#include <asm/system.h>
> +
> +#define FUNCTION_TRACE_CTX_NORMAL  0
> +#define FUNCTION_TRACE_CTX_IRQ     (1U << 0)
> +#define FUNCTION_TRACE_CTX_IDLE    (1U << 1)
> +#define FUNCTION_TRACE_CTX_IRQS_OFF (1U << 2)
> +#define FUNCTION_TRACE_CTX_RESCHED  (1U << 3)
> +#define FUNCTION_TRACE_RECORD_TEXT_SIZE (2 * KSYM_NAME_LEN + 128)
> +#define FUNCTION_TRACE_BUFSIZE 256
> +
> +static const char function_trace_header[] =
> +    "#\n"
> +    "#                    _---------=> irqs-off\n"
> +    "#                    |_--------=> need-resched\n"
> +    "#                    ||_-------=> in-irq\n"
> +    "#                    |||  _----=> preempt-depth\n"
> +    "#                    |||  |\n"
> +    "# DOMAIN/VCPU  PCPU  |||  |     TIMESTAMP         FUNCTION\n"
> +    "#          |     |   |||  |              |        |\n";
> +
> +struct function_trace_record {
> +    uint64_t timestamp; /* Timestamp of when the event occurred */
> +    unsigned long ip; /* The address of the traced function */
> +    unsigned long parent_ip; /* The address where the traced function was called */
> +    unsigned int pcpu; /* pCPU */
> +    domid_t domid; /* Domain ID */
> +    unsigned int vcpuid; /* vCPU */
> +    unsigned int context_flags; /* Execution context */
> +    unsigned int preempt_depth; /* Preempt count */
> +};
> +
> +struct function_trace_cpu_buffer {
> +    struct function_trace_record records[FUNCTION_TRACE_BUFSIZE];
> +    unsigned int head;
> +    uint64_t written;
> +};
> +
> +struct buffer_iterator {
> +    const struct function_trace_cpu_buffer *buffer;
> +    unsigned int start;
> +    unsigned int count;
> +    unsigned int next;
> +};
> +
> +static DEFINE_PER_CPU(struct function_trace_cpu_buffer, function_trace_buffer);
> +static DEFINE_PER_CPU(bool, function_trace_recursing);
> +
> +struct function_trace_snapshot {
> +    char *buf;
> +    unsigned int size;
> +};
> +
> +static DEFINE_PER_CPU(struct function_trace_snapshot, function_trace_snapshot);
> +
> +static void cf_check function_trace_callback(unsigned long ip, unsigned long parent_ip)
> +{
> +    struct function_trace_cpu_buffer *buf;
> +    struct function_trace_record *rec;
> +    unsigned int ctx = FUNCTION_TRACE_CTX_NORMAL;
> +    unsigned long pending;
> +
> +    if ( this_cpu(function_trace_recursing) )
> +        return;
> +
> +    this_cpu(function_trace_recursing) = true;
> +
> +    buf = &this_cpu(function_trace_buffer);
> +    rec = &buf->records[buf->head];
> +
> +    rec->preempt_depth = preempt_count();
> +
> +    if ( !local_irq_is_enabled() )
> +        ctx |= FUNCTION_TRACE_CTX_IRQS_OFF;
> +
> +    pending = softirq_pending(smp_processor_id());
> +    if ( pending & ((1UL << SCHEDULE_SOFTIRQ) |
> +                    (1UL << SCHED_SLAVE_SOFTIRQ)) )
> +        ctx |= FUNCTION_TRACE_CTX_RESCHED;
> +
> +    rec->timestamp = NOW();
> +    rec->ip = ip;
> +    rec->parent_ip = parent_ip;
> +    rec->pcpu = smp_processor_id();
> +
> +    if ( in_irq() )
> +        ctx |= FUNCTION_TRACE_CTX_IRQ;
> +
> +    if ( is_idle_vcpu(current) )
> +        ctx |= FUNCTION_TRACE_CTX_IDLE;
> +
> +    rec->context_flags = ctx;
> +    rec->domid = current->domain->domain_id;
> +    rec->vcpuid = current->vcpu_id;
> +
> +    buf->head = (buf->head + 1) % FUNCTION_TRACE_BUFSIZE;
> +    buf->written++;
> +
> +    this_cpu(function_trace_recursing) = false;
> +}
> +
> +static int cf_check function_tracer_clear(struct trace_context *tr)
> +{
> +    struct function_trace_cpu_buffer *buf;
> +    unsigned int cpu;
> +
> +    /*
> +     * Clear offline CPUs' buffer too so that the old
> +     * records don't reappear.
> +     */
> +    for_each_present_cpu ( cpu )
> +    {
> +        buf = &per_cpu(function_trace_buffer, cpu);

This could crashe Xen when a CPU is present but has no per-CPU area.

On Arm, a CPU that fails to come up at boot or is taken offline gets its
per-CPU area freed, but stays in cpu_present_map. per_cpu() for it then
points at an unmapped address near 0. On x86 the same happens for a CPU
that was hot-added but never brought online.

The simplest fix is not to keep the buffers in per-CPU data. Allocate an
array of nr_cpu_ids buffers once at init; then nothing is freed and
these loops are safe as they are.


> +        buf->head = 0;
> +        buf->written = 0;
> +    }
> +
> +    return 0;
> +}
> +
> +static int cf_check function_tracer_init(struct trace_context *tr)
> +{
> +    int rc;
> +
> +    rc = function_tracer_clear(tr);
> +    if ( rc )
> +        return rc;
> +
> +    return trace_register_callback(function_trace_callback);
> +}
> +
> +static int cf_check function_tracer_reset(struct trace_context *tr)
> +{
> +    return trace_unregister_callback(function_trace_callback);
> +}
> +
> +static void format_ip(char *buf, size_t size, unsigned long ip)
> +{
> +    const char *name;
> +    unsigned long sym_size, offset;
> +    char namebuf[KSYM_NAME_LEN + 1];
> +
> +    name = symbols_lookup(ip, &sym_size, &offset, namebuf);
> +    if ( name )
> +        snprintf(buf, size, "%s", name);
> +    else
> +        snprintf(buf, size, "0x%lx", ip);
> +}
> +
> +static unsigned int function_trace_buffer_size(void)
> +{
> +    unsigned int size = sizeof(function_trace_header) + 128;
> +    unsigned int cpu, count;
> +    struct function_trace_cpu_buffer *buf;
> +
> +    for_each_present_cpu ( cpu )
> +    {
> +        buf = &per_cpu(function_trace_buffer, cpu);
> +        count = min(buf->written, (uint64_t)FUNCTION_TRACE_BUFSIZE);
> +        size += count * FUNCTION_TRACE_RECORD_TEXT_SIZE;
> +    }
> +
> +    return size;
> +}
> +
> +/*
> + * Recording is stopped and callbacks have drained.
> + * The cpu_maps lock keeps the cpu set stable.
> + */
> +static ssize_t function_trace_format_buffers(char *buf, size_t size)
> +{
> +    struct buffer_iterator *iters;
> +    unsigned int cpu, nr_iters = 0;
> +    uint64_t entries = 0, written = 0;
> +    size_t pos = 0;
> +
> +    iters = xzalloc_array(struct buffer_iterator, nr_cpu_ids);
> +    if ( !iters )
> +        return -ENOMEM;
> +
> +    pos += (size_t)scnprintf(buf + pos, size - pos, "# tracer: function\n#\n");
> +
> +    for_each_present_cpu ( cpu )
> +    {
> +        const struct function_trace_cpu_buffer *cbuf = &per_cpu(function_trace_buffer, cpu);
> +        struct buffer_iterator *iter = &iters[nr_iters++];
> +
> +        iter->buffer = cbuf;
> +        iter->count = min(cbuf->written, (uint64_t)FUNCTION_TRACE_BUFSIZE);
> +        iter->start = cbuf->written >= FUNCTION_TRACE_BUFSIZE ? cbuf->head : 0;
> +
> +        entries += iter->count;
> +        written += cbuf->written;
> +    }
> +
> +    pos += (size_t)scnprintf(buf + pos, size - pos,
> +                     "# entries-in-buffer/entries-written: "
> +                     "%"PRIu64"/%"PRIu64"   #P:%u\n",
> +                     entries, written, num_present_cpus());
> +    pos += (size_t)scnprintf(buf + pos, size - pos, "%s", function_trace_header);
> +
> +    while ( pos < size - 1 )
> +    {
> +        const struct function_trace_record *rec = NULL;
> +        unsigned int i, selected = 0;
> +        char func_str[KSYM_NAME_LEN];
> +        char parent_str[KSYM_NAME_LEN];
> +        char vcpu_str[32];
> +        uint64_t seconds;
> +        unsigned int useconds;
> +
> +        for ( i = 0; i < nr_iters; i++ )
> +        {
> +            const struct buffer_iterator *iter = &iters[i];
> +            const struct function_trace_record *next_rec;
> +            unsigned int idx;
> +
> +            if ( iter->next == iter->count )
> +                continue;
> +
> +            idx = (iter->start + iter->next) % FUNCTION_TRACE_BUFSIZE;
> +            next_rec = &iter->buffer->records[idx];
> +
> +            if ( !rec || next_rec->timestamp < rec->timestamp )
> +            {
> +                rec = next_rec;
> +                selected = i;
> +            }
> +        }
> +
> +        if ( !rec )
> +            break;
> +
> +        iters[selected].next++;
> +
> +        format_ip(func_str, sizeof(func_str), rec->ip);
> +        format_ip(parent_str, sizeof(parent_str), rec->parent_ip);
> +
> +        seconds = rec->timestamp / 1000000000ULL;
> +        useconds = (unsigned int)(rec->timestamp % 1000000000ULL) / 1000;
> +
> +        if ( rec->context_flags & FUNCTION_TRACE_CTX_IDLE )
> +            snprintf(vcpu_str, sizeof(vcpu_str), "idle");
> +        else
> +            snprintf(vcpu_str, sizeof(vcpu_str), "d%u/v%u",
> +                     rec->domid, rec->vcpuid);
> +
> +        pos += (size_t)scnprintf(buf + pos, size - pos,
> +                         "%14s [%03u] %c%c%c%3u %13"PRIu64".%06u: %s <-%s\n",
> +                         vcpu_str, rec->pcpu,
> +                         rec->context_flags & FUNCTION_TRACE_CTX_IRQS_OFF ? 'y' : 'n',
> +                         rec->context_flags & FUNCTION_TRACE_CTX_RESCHED ? 'y' : 'n',
> +                         rec->context_flags & FUNCTION_TRACE_CTX_IRQ ? 'y' : 'n',
> +                         rec->preempt_depth, seconds, useconds, func_str, parent_str);
> +    }
> +
> +    xfree(iters);
> +
> +    return (ssize_t)pos;
> +}
> +
> +/*
> + * Capture the snapshot that can be used for the sizing and rendering
> + * for reading /tracing/trace.
> + */
> +static int cf_check function_tracer_enter(struct trace_context *tr)
> +{
> +    struct function_trace_snapshot *snap = &this_cpu(function_trace_snapshot);
> +    unsigned int size;
> +    char *buf = NULL;
> +    ssize_t len;
> +    int rc;
> +
> +    if ( !get_cpu_maps() )
> +        return -EBUSY;
> +
> +    size = function_trace_buffer_size();
> +
> +    buf = xzalloc_array(char, size);
> +    if ( !buf )
> +    {
> +        rc = -ENOMEM;
> +        goto out;
> +    }
> +
> +    len = function_trace_format_buffers(buf, size);
> +    if ( len < 0 )
> +    {
> +        rc = (int)len;
> +        goto out;
> +    }
> +    buf[len] = '\0';
> +
> +    snap->buf = buf;
> +    snap->size = (unsigned int)len + 1;
> +    buf = NULL;
> +    rc = 0;
> + out:
> +    put_cpu_maps();
> +    xfree(buf);
> +    return rc;
> +}
> +
> +static void cf_check function_tracer_exit(struct trace_context *tr)
> +{
> +    struct function_trace_snapshot *snap = &this_cpu(function_trace_snapshot);
> +
> +    XFREE(snap->buf);
> +    snap->size = 0;
> +}
> +
> +static unsigned int cf_check function_tracer_get_trace_size(struct trace_context *tr)
> +{
> +    const struct function_trace_snapshot *snap = &this_cpu(function_trace_snapshot);
> +
> +    return snap->size;
> +}
> +
> +static ssize_t cf_check function_tracer_print_trace(struct trace_context *tr,
> +                                                  char *buf, size_t size)
> +{
> +    const struct function_trace_snapshot *snap = &this_cpu(function_trace_snapshot);
> +
> +    if ( size < snap->size )
> +        return -ENOBUFS;
> +
> +    memcpy(buf, snap->buf, snap->size);
> +    return snap->size - 1;
> +}
> +
> +static struct tracer function_tracer = {
> +    .name = "function",
> +    .init = function_tracer_init,
> +    .reset = function_tracer_reset,
> +    .clear_trace = function_tracer_clear,
> +    .enter = function_tracer_enter,
> +    .exit = function_tracer_exit,
> +    .get_trace_size = function_tracer_get_trace_size,
> +    .print_trace = function_tracer_print_trace,
> +};
> +
> +static int __init cf_check function_trace_init(void)
> +{
> +    return trace_register_tracer(&function_tracer);
> +}
> +__initcall(function_trace_init);
> -- 
> 2.34.1
> 


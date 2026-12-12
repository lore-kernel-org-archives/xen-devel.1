Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF099606A31A
	for <xen-devel@archiver.kernel.org>; Sat, 12 Dec 2026 00:40:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=arQe+wWM
Received: from list by lists.xenproject.org with outflank-mailman.1525369.1711393 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xcB9I-0006Nh-Hx; Sat, 12 Dec 2026 00:39:40 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1525369.1711393; Sat, 12 Dec 2026 00:39:40 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xcB9I-0006Na-FD; Sat, 12 Dec 2026 00:39:40 +0000
Received: by outflank-mailman (input) for mailman id 1525369;
 Sat, 12 Dec 2026 00:39:39 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <sstabellini@kernel.org>) id 1xcB9H-0006NM-4V
 for xen-devel@lists.xenproject.org; Sat, 12 Dec 2026 00:39:39 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xcB9G-007oRw-Ht
 for xen-devel@lists.xenproject.org; Sat, 12 Dec 2026 01:39:38 +0100
Received: from [10.42.69.12] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b1c97ca-e002-0a2a0a5209dd-0a2a450c8d28-0
 for <xen-devel@lists.xenproject.org>; Sat, 12 Dec 2026 01:39:38 +0100
Received: from [172.234.252.31] (helo=sea.source.kernel.org)
 by tlsNG-d25034.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b1c97c8-f479-0a2a450c0019-aceafc1f8db4-3
 for <xen-devel@lists.xenproject.org>; Sat, 12 Dec 2026 01:39:38 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 27B51443F5;
 Sat, 12 Dec 2026 00:39:36 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6CACF1F00936;
 Sat, 12 Dec 2026 00:39:35 +0000 (UTC)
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
	s=k20260515; t=1797035976;
	bh=EI7UYG6JtuS3N5Bs4/jRxPuq1trVMqJjkTT16olILlY=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=arQe+wWMr6hgjZnKl1ArENRzOVCBAOU1L6P4CJVL5d1FlRH2dGeJjP8AmAaq3A7Sc
	 B7s+Zt0QhP7E13uHwYNQtiDwJ8ys7Ff6NIJomDfeANXLUeFZSk67y3DFfw+BR1W/zV
	 J4PbfsE0nPRSkyE2lMdexPt9YL4cV+VVkOYSny37lEpBW/MUaPyeQh7LFbGP3BUeuz
	 k9mdOlmo78cHQwOa7vPIsKIS3Z7soDUlEXimGZ1NiZ3jbSxtNnyabKD6rAj4tm4ObJ
	 6a+n/wGgXWRTS2eobjWxpgvVi/vfi0wByRT8HbRaD4thADlHx0YuJlEfrulnwaIOwJ
	 uUGefee/DE04A==
Date: Fri, 11 Dec 2026 16:39:34 -0800 (PST)
From: Stefano Stabellini <sstabellini@kernel.org>
To: Roger Pau Monne <roger.pau@amd.com>
cc: xen-devel@lists.xenproject.org, Anthony PERARD <anthony.perard@vates.tech>
Subject: Re: [PATCH 2/6] tools/fuzz: add a harness for rangesets
In-Reply-To: <20261211134732.68134-3-roger.pau@amd.com>
Message-ID: <b6b77572-f307-089d-1d8a-7d57afec46a2@kernel.org>
References: <20261211134732.68134-1-roger.pau@amd.com> <20261211134732.68134-3-roger.pau@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="8323329-352924817-1797035975=:3321280"
X-purgate-ID: tlsNG-d25034/1797035978-5270FA5B-7E1FF2C5/0/0
X-purgate-type: clean
X-purgate-size: 21479
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

  This message is in MIME format.  The first part should be readable text,
  while the remaining parts are likely unreadable without MIME-aware tools.

--8323329-352924817-1797035975=:3321280
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8BIT

On Fri, 11 Dec 2026, Roger Pau Monne wrote:
> Rangesets hold the I/O memory, I/O ports and interrupts that a domain may
> use, so the values and the order of the calls on them derive from
> toolstack and guest requests.  tools/tests/rangeset tests fixed sequences
> of additions and removals.
> 
> Add a fuzzing harness that takes the calls from its input, and compares
> each set with a model after each call that can change it.  The model is a
> 64-bit mask over 64 numbers, which are the lowest or the highest values
> of unsigned long.  The harness checks the members of a set, what
> rangeset_report_ranges() and the query functions give, that a call which
> fails leaves the set as it was, and that a call fails only with -ENOMEM
> and only when it needs a new range.
> 
> The harness is built on harness.h of the unit test.  It is built a second
> time with -DALLOCATION_FAILURE, for a fuzzing driver that makes
> allocations fail: there a call that needs a new range may fail although
> no limit is in the way.
> 
> rangeset_claim_range() and rangeset_swap() are not called for now.
> 
> Signed-off-by: Roger Pau Monné <roger.pau@amd.com>
> ---
>  tools/fuzz/Makefile                   |   1 +
>  tools/fuzz/rangeset/.gitignore        |   4 +
>  tools/fuzz/rangeset/Makefile          |  48 +++
>  tools/fuzz/rangeset/rangeset-fuzzer.c | 521 ++++++++++++++++++++++++++
>  4 files changed, 574 insertions(+)
>  create mode 100644 tools/fuzz/rangeset/.gitignore
>  create mode 100644 tools/fuzz/rangeset/Makefile
>  create mode 100644 tools/fuzz/rangeset/rangeset-fuzzer.c
> 
> diff --git a/tools/fuzz/Makefile b/tools/fuzz/Makefile
> index eb70b24624..ed960fc310 100644
> --- a/tools/fuzz/Makefile
> +++ b/tools/fuzz/Makefile
> @@ -3,6 +3,7 @@ include $(XEN_ROOT)/tools/Rules.mk
>  
>  SUBDIRS-y :=
>  SUBDIRS-y += libelf
> +SUBDIRS-y += rangeset
>  SUBDIRS-y += x86_instruction_emulator
>  
>  SUBDIRS-$(CONFIG_X86_64) += cpu-policy
> diff --git a/tools/fuzz/rangeset/.gitignore b/tools/fuzz/rangeset/.gitignore
> new file mode 100644
> index 0000000000..ab524688ba
> --- /dev/null
> +++ b/tools/fuzz/rangeset/.gitignore
> @@ -0,0 +1,4 @@
> +/libfuzzer-harness
> +/list.h
> +/rangeset.c
> +/rangeset.h
> diff --git a/tools/fuzz/rangeset/Makefile b/tools/fuzz/rangeset/Makefile
> new file mode 100644
> index 0000000000..7982e92e78
> --- /dev/null
> +++ b/tools/fuzz/rangeset/Makefile
> @@ -0,0 +1,48 @@
> +XEN_ROOT = $(CURDIR)/../../..
> +include $(XEN_ROOT)/tools/Rules.mk
> +
> +# The harness is built on the environment of the rangeset unit test.
> +UNIT_TEST := $(XEN_ROOT)/tools/tests/rangeset
> +
> +OBJS := rangeset.o rangeset-fuzzer.o rangeset-fuzzer-allocfail.o
> +
> +.PHONY: all
> +all: $(OBJS)
> +
> +.PHONY: clean
> +clean:
> +	$(RM) -- *.o $(DEPS_RM) libfuzzer-harness list.h rangeset.h rangeset.c
> +
> +.PHONY: distclean
> +distclean: clean
> +	$(RM) -- *~
> +
> +.PHONY: install
> +install: all
> +
> +.PHONY: uninstall
> +
> +list.h: $(XEN_ROOT)/xen/include/xen/list.h
> +rangeset.h: $(XEN_ROOT)/xen/include/xen/rangeset.h
> +list.h rangeset.h:
> +	sed -e '/#include/d' <$< >$@
> +
> +rangeset.c: $(XEN_ROOT)/xen/common/rangeset.c
> +	# Remove includes and add the test harness header
> +	sed -e '/#include/d' -e '1s/^/#include "harness.h"/' <$< >$@
> +
> +CFLAGS += -D__XEN_TOOLS__
> +CFLAGS += $(APPEND_CFLAGS)
> +CFLAGS += $(CFLAGS_xeninclude)
> +CFLAGS += -iquote $(UNIT_TEST) -iquote $(CURDIR)
> +
> +$(OBJS): list.h rangeset.h

harness.h comes from tools/tests/rangeset/ and does #include "list.h"
and "rangeset.h".  A quoted include is looked up first in the directory
of the including file, so once the unit test has been built its copies
of those headers are used, and the ones generated here are not.


> +# The same harness for a fuzzing driver that makes allocations fail.
> +rangeset-fuzzer-allocfail.o: rangeset-fuzzer.c
> +	$(CC) $(CPPFLAGS) $(CFLAGS) -DALLOCATION_FAILURE -c -o $@ $<
> +
> +libfuzzer-harness: rangeset-fuzzer.o rangeset.o
> +	$(CC) $(CFLAGS) $(LIB_FUZZING_ENGINE) -fsanitize=fuzzer $^ -o $@
> +
> +-include $(DEPS_INCLUDE)
> diff --git a/tools/fuzz/rangeset/rangeset-fuzzer.c b/tools/fuzz/rangeset/rangeset-fuzzer.c
> new file mode 100644
> index 0000000000..7dd3af8463
> --- /dev/null
> +++ b/tools/fuzz/rangeset/rangeset-fuzzer.c
> @@ -0,0 +1,521 @@
> +/* SPDX-License-Identifier: GPL-2.0-only */
> +/*
> + * Fuzzing harness for rangesets (xen/common/rangeset.c), against a model.
> + *
> + * A rangeset is a set of numbers, kept as a sorted list of inclusive ranges
> + * which neither overlap nor touch.  Xen uses rangesets for the I/O memory,
> + * I/O ports and interrupts a domain may use, so the numbers and the order of
> + * the calls come from toolstack and guest requests: here they come from the
> + * input.
> + *
> + * The input is a small program.  Its first byte picks the 64 numbers the
> + * program works on: 0 to 63, or the 64 highest values of unsigned long.
> + * Each further group of four bytes is one call: the operation, the set, and
> + * two numbers.  The model of a set is a 64-bit mask, one bit per number.
> + * After each call that can change a set, the set is read back in full and
> + * compared with its mask.
> + *
> + * rangeset_claim_range() and rangeset_swap() are not called here, and
> + * rangeset_domain_printk() only prints.
> + *
> + * Built a second time with -DALLOCATION_FAILURE, for a fuzzing driver that
> + * makes allocations fail: there a call that allocates can fail at any time.
> + *
> + * Copyright (C) 2026 Advanced Micro Devices, Inc.
> + */
> +#include "harness.h"
> +
> +int LLVMFuzzerTestOneInput(const uint8_t *data, size_t size);
> +
> +#define NR_SETS    3
> +#define NR_NUMBERS 64
> +#define MAX_CALLS  256
> +
> +static struct domain dom;
> +static struct rangeset *set[NR_SETS];
> +static uint64_t model[NR_SETS];
> +/* The limit on the number of ranges of a set, or -1 for none. */
> +static int limit[NR_SETS];
> +static unsigned long base;
> +
> +static unsigned long number(unsigned int idx)
> +{
> +    return base + idx;
> +}
> +
> +/* The mask of the numbers lo to hi; out of range bounds are clipped. */
> +static uint64_t span(int lo, int hi)
> +{
> +    uint64_t m = 0;
> +    int i;
> +
> +    for ( i = lo < 0 ? 0 : lo; i <= hi && i < NR_NUMBERS; i++ )
> +        m |= 1ULL << i;
> +
> +    return m;
> +}
> +
> +static bool bit(uint64_t m, int idx)
> +{
> +    return idx >= 0 && idx < NR_NUMBERS && ((m >> idx) & 1);
> +}
> +
> +/* The number of ranges that a set with these members has. */
> +static unsigned int nr_runs(uint64_t m)
> +{
> +    unsigned int i, nr = 0;
> +
> +    for ( i = 0; i < NR_NUMBERS; i++ )
> +        nr += bit(m, i) && !bit(m, (int)i - 1);
> +
> +    return nr;
> +}
> +
> +/* The first range of m which starts at or above from, or false. */
> +static bool next_run(uint64_t m, unsigned int from,
> +                     unsigned int *lo, unsigned int *hi)
> +{
> +    unsigned int i;
> +
> +    for ( i = from; i < NR_NUMBERS && !bit(m, i); i++ )
> +        ;
> +    if ( i == NR_NUMBERS )
> +        return false;
> +    *lo = i;
> +    while ( bit(m, i + 1) )
> +        i++;
> +    *hi = i;
> +
> +    return true;
> +}
> +
> +/* No spare range is left in a set with members m and limit lim. */
> +static bool at_limit(uint64_t m, int lim)
> +{
> +    return lim >= 0 && nr_runs(m) >= (unsigned int)lim;
> +}
> +
> +/*
> + * Adding lo..hi to m needs a new range, unless the range holding or ending
> + * just below lo can be extended, or a range starting inside lo..hi can.
> + * (A range starting just above hi does not help: the new range is made
> + * first and joined with it afterwards.)
> + */
> +static bool add_needs_range(uint64_t m, int lo, int hi)
> +{
> +    return !(m & span(lo - 1, hi));
> +}
> +
> +/* Removing lo..hi from m needs a new range when it splits one in two. */
> +static bool remove_needs_range(uint64_t m, int lo, int hi)
> +{
> +    return lo > 0 && hi < NR_NUMBERS - 1 &&
> +           (m & span(lo - 1, hi + 1)) == span(lo - 1, hi + 1);
> +}
> +
> +struct report {
> +    unsigned int nr;
> +    unsigned long s[NR_NUMBERS + 1], e[NR_NUMBERS + 1];
> +};
> +
> +static int cf_check collect(unsigned long s, unsigned long e, void *ctxt)
> +{
> +    struct report *rep = ctxt;
> +
> +    if ( rep->nr <= NR_NUMBERS )
> +    {
> +        rep->s[rep->nr] = s;
> +        rep->e[rep->nr] = e;
> +    }
> +    rep->nr++;
> +
> +    return 0;
> +}
> +
> +/*
> + * What rangeset_report_ranges() must give for members m and the window
> + * lo..hi: each range of m that reaches into the window, cut to the window,
> + * in ascending order.
> + */
> +static void check_report(unsigned int k, uint64_t m, unsigned int lo,
> +                         unsigned int hi, unsigned long s, unsigned long e)
> +{
> +    struct report rep = {};
> +    unsigned int nr = 0, from = 0, rlo, rhi;
> +
> +    if ( rangeset_report_ranges(set[k], s, e, collect, &rep) )
> +        /* not a property: collect() never returns an error */
> +        abort();
> +
> +    while ( next_run(m & span(lo, hi), from, &rlo, &rhi) )
> +    {
> +        /*
> +         * A report gives exactly the ranges of the set inside the window,
> +         * lowest first, with their true bounds.
> +         */
> +        if ( nr >= rep.nr || rep.s[nr] != number(rlo) ||
> +             rep.e[nr] != number(rhi) )
> +            abort();
> +        nr++;
> +        from = rhi + 1;
> +    }
> +
> +    /*
> +     * A report gives no range that the set does not have.
> +     */
> +    if ( nr != rep.nr )
> +        abort();
> +}
> +
> +/* The members of a set among the 64 numbers, one query for each. */
> +static uint64_t members(unsigned int k)
> +{
> +    uint64_t m = 0;
> +    unsigned int i;
> +
> +    for ( i = 0; i < NR_NUMBERS; i++ )
> +        if ( rangeset_contains_singleton(set[k], number(i)) )
> +            m |= 1ULL << i;
> +
> +    return m;
> +}
> +
> +/* Compare set k with its model, in full. */
> +static void check_set(unsigned int k)
> +{
> +    /*
> +     * The set holds exactly the numbers that the calls so far put in it.
> +     */
> +    if ( members(k) != model[k] )
> +        abort();
> +
> +    /*
> +     * The set holds no number outside the 64, and its ranges are sorted and
> +     * joined: a full report is the ranges of the model.
> +     */
> +    check_report(k, model[k], 0, NR_NUMBERS - 1, 0, ~0UL);
> +
> +    /*
> +     * A set is empty exactly when it has no member.
> +     */
> +    if ( rangeset_is_empty(set[k]) != !model[k] )
> +        abort();
> +}
> +
> +/*
> + * The result of a call that changes one range of set k.  It succeeds and
> + * the set is `after`, or it fails with -ENOMEM and the set stays as it was.
> + * It may fail only when it needs a new range, and then it must fail when
> + * the limit leaves none; with no limit in the way it fails only when an
> + * allocation is refused, which happens in the allocation-failure target
> + * alone.
> + */
> +static void check_change(unsigned int k, int rc, uint64_t after, bool needs)
> +{
> +    bool none_left = needs && at_limit(model[k], limit[k]);
> +
> +    if ( rc == 0 )
> +    {
> +        /*
> +         * A call that needs a range the limit does not leave must fail.
> +         */
> +        if ( none_left )
> +            abort();
> +        model[k] = after;
> +    }
> +    else
> +    {
> +        /*
> +         * The only error is -ENOMEM, and only for a call that needs a new
> +         * range.
> +         */
> +        if ( rc != -ENOMEM || !needs )
> +            abort();
> +#ifndef ALLOCATION_FAILURE
> +        /*
> +         * No allocation is refused here, so the limit is the only cause.
> +         */
> +        if ( !none_left )
> +            abort();
> +#endif
> +    }
> +
> +    /* A failed call leaves the set as it was: checked against the model. */
> +    check_set(k);
> +}
> +
> +/*
> + * rangeset_merge() and rangeset_subtract() work through the ranges of set j
> + * in ascending order and stop at the first one that fails.  Set k must end
> + * as it is after some number of those steps: after all of them when the call
> + * succeeds, and before a step that needs a new range when it fails.
> + */
> +static void check_combine(unsigned int k, unsigned int j, int rc, bool add)
> +{
> +    uint64_t m = model[k], got = members(k);
> +    unsigned int from = 0, lo, hi;
> +    bool found = false, stopped = false;
> +
> +    while ( !stopped && next_run(model[j], from, &lo, &hi) )
> +    {
> +        bool needs = add ? add_needs_range(m, lo, hi)
> +                         : remove_needs_range(m, lo, hi);
> +
> +        /*
> +         * A step that needs a new range fails when the limit leaves none,
> +         * and the call cannot get past it.  It can also fail when an
> +         * allocation is refused, which happens in the allocation-failure
> +         * target alone.
> +         */
> +        if ( needs )
> +        {
> +            stopped = at_limit(m, limit[k]);
> +#ifdef ALLOCATION_FAILURE
> +            if ( rc == -ENOMEM && got == m )
> +                found = true;
> +#endif
> +            if ( stopped )
> +            {
> +                found = found || (rc == -ENOMEM && got == m);
> +                break;
> +            }
> +        }
> +
> +        m = add ? m | span(lo, hi) : m & ~span(lo, hi);
> +        from = hi + 1;
> +    }
> +
> +    if ( !stopped && rc == 0 && got == m )
> +        found = true;
> +
> +    /*
> +     * The call ends at the step that the limit stops, with -ENOMEM and set k
> +     * as it was before that step.  With no limit in the way it succeeds, and
> +     * set k holds each member of both sets (merge), or none of set j
> +     * (subtract).
> +     */
> +    if ( !found )
> +        abort();
> +
> +    model[k] = got;
> +    check_set(k);
> +}
> +
> +struct consume {
> +    unsigned int k;
> +    unsigned int left; /* how many numbers the call still takes */
> +    int last;          /* what the callback returned last */
> +};
> +
> +/* Take numbers from the low end of the lowest range, as the model does. */
> +static int cf_check consume(unsigned long s, unsigned long e, void *ctxt,
> +                            unsigned long *c)
> +{
> +    struct consume *con = ctxt;
> +    unsigned int lo, hi, len, take;
> +
> +    /*
> +     * The callback is not called again once it returned a value other than
> +     * zero, which it does when it has taken all the numbers it wants.
> +     */
> +    if ( con->last )
> +        abort();
> +
> +    /*
> +     * Each call gets the lowest range that is left in the set.
> +     */
> +    if ( !next_run(model[con->k], 0, &lo, &hi) || s != number(lo) ||
> +         e != number(hi) )
> +        abort();
> +
> +    len = hi - lo + 1;
> +    take = con->left < len ? con->left : len;
> +    /*
> +     * Not the number ~0UL itself: the start of a range cannot move past
> +     * it, and no range that Xen consumes reaches it.
> +     */
> +    if ( e == ~0UL && take == len )
> +        take--;

The comment could be improved to say why



> +    model[con->k] &= ~span(lo, lo + take - 1);
> +    con->left -= take;
> +    *c = take;
> +
> +    /* Go on only after a whole range, so that each call makes progress. */
> +    con->last = take < len || !con->left;
> +
> +    return con->last;
> +}
> +
> +static bool new_set(unsigned int k)
> +{
> +    set[k] = rangeset_new(&dom, "fuzz", RANGESETF_no_print);
> +    model[k] = 0;
> +    limit[k] = -1;
> +
> +    return set[k];
> +}
> +
> +int LLVMFuzzerTestOneInput(const uint8_t *data, size_t size)
> +{
> +    unsigned int k, calls;
> +
> +    if ( !size )
> +        return 0;
> +
> +    base = (data[0] & 1) ? ~0UL - (NR_NUMBERS - 1) : 0;
> +    data++;
> +    size--;
> +
> +    rangeset_domain_initialise(&dom);
> +    for ( k = 0; k < NR_SETS; k++ )
> +        if ( !new_set(k) )
> +            /* Expected with -DALLOCATION_FAILURE only. */
> +            goto out;
> +
> +    for ( calls = 0; size >= 4 && calls < MAX_CALLS;
> +          calls++, data += 4, size -= 4 )
> +    {
> +        unsigned int j = data[1] / NR_SETS % NR_SETS;
> +        unsigned int lo = data[2] % NR_NUMBERS, hi = data[3] % NR_NUMBERS;
> +        unsigned long s, e;
> +        bool needs;
> +        int rc;
> +
> +        k = data[1] % NR_SETS;
> +        if ( lo > hi )
> +        {
> +            unsigned int t = lo;
> +
> +            lo = hi;
> +            hi = t;
> +        }
> +        s = number(lo);
> +        e = number(hi);
> +
> +        switch ( data[0] % 13 )
> +        {
> +        case 0:
> +            needs = add_needs_range(model[k], lo, hi);
> +            rc = rangeset_add_range(set[k], s, e);
> +            check_change(k, rc, model[k] | span(lo, hi), needs);
> +            break;
> +
> +        case 1:
> +            needs = remove_needs_range(model[k], lo, hi);
> +            rc = rangeset_remove_range(set[k], s, e);
> +            check_change(k, rc, model[k] & ~span(lo, hi), needs);
> +            break;
> +
> +        case 2:
> +            needs = add_needs_range(model[k], lo, lo);
> +            rc = rangeset_add_singleton(set[k], s);
> +            check_change(k, rc, model[k] | span(lo, lo), needs);
> +            break;
> +
> +        case 3:
> +            needs = remove_needs_range(model[k], lo, lo);
> +            rc = rangeset_remove_singleton(set[k], s);
> +            check_change(k, rc, model[k] & ~span(lo, lo), needs);
> +            break;
> +
> +        case 4:
> +            /*
> +             * A range is contained when each of its numbers is a member.
> +             */
> +            if ( rangeset_contains_range(set[k], s, e) !=
> +                 ((model[k] & span(lo, hi)) == span(lo, hi)) )
> +                abort();
> +            break;
> +
> +        case 5:
> +            /*
> +             * A range overlaps when one or more of its numbers is a member.
> +             */
> +            if ( rangeset_overlaps_range(set[k], s, e) !=
> +                 !!(model[k] & span(lo, hi)) )
> +                abort();
> +            break;
> +
> +        case 6:
> +            check_report(k, model[k], lo, hi, s, e);
> +            break;
> +
> +        case 7:
> +            if ( j == k )
> +                break;
> +            rc = rangeset_merge(set[k], set[j]);
> +            check_combine(k, j, rc, true);
> +            /* Merging changes only the first set. */
> +            check_set(j);
> +            break;
> +
> +        case 8:
> +            if ( j == k )
> +                break;
> +            rc = rangeset_subtract(set[k], set[j]);
> +            check_combine(k, j, rc, false);
> +            /* Subtracting changes only the first set. */
> +            check_set(j);
> +            break;
> +
> +        case 9:
> +            rangeset_purge(set[k]);
> +            model[k] = 0;
> +            /* A purged set is empty. */
> +            check_set(k);
> +            break;
> +
> +        case 10:
> +            /* A limit may only be set on an empty set. */
> +            if ( model[k] )
> +                break;
> +            limit[k] = data[2] % 4;
> +            rangeset_limit(set[k], limit[k]);
> +            break;
> +
> +        case 11:
> +        {
> +            struct consume con = { .k = k, .left = data[2] % NR_NUMBERS };
> +
> +            /* The callback must take at least one number each time. */
> +            if ( !con.left )
> +                break;
> +            rc = rangeset_consume_ranges(set[k], consume, &con);
> +            /*
> +             * The call returns what the callback returned last, or 0 when
> +             * the set was empty.  That it took exactly the numbers that the
> +             * callback said it took is checked against the model after it.
> +             */
> +            if ( rc != con.last )
> +                abort();
> +            check_set(k);
> +            break;
> +        }
> +
> +        case 12:
> +            rangeset_destroy(set[k]);
> +            if ( !new_set(k) )
> +                /* Expected with -DALLOCATION_FAILURE only. */
> +                goto out;
> +            check_set(k);
> +            break;
> +        }
> +    }
> +
> + out:
> +    rangeset_domain_destroy(&dom);
> +    for ( k = 0; k < NR_SETS; k++ )
> +        set[k] = NULL;
> +
> +    return 0;
> +}
> +
> +/*
> + * Local variables:
> + * mode: C
> + * c-file-style: "BSD"
> + * c-basic-offset: 4
> + * indent-tabs-mode: nil
> + * End:
> + */
> -- 
> 2.47.3
> 
> 
--8323329-352924817-1797035975=:3321280--


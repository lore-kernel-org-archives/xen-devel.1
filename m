Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E63FB606A31A
	for <xen-devel@archiver.kernel.org>; Wed, 23 Dec 2026 01:41:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vpesf8zy
Received: from list by lists.xenproject.org with outflank-mailman.1545879.1720991 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgBLw-0008HL-Bb; Wed, 23 Dec 2026 01:41:16 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1545879.1720991; Wed, 23 Dec 2026 01:41:16 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgBLw-0008HE-84; Wed, 23 Dec 2026 01:41:16 +0000
Received: by outflank-mailman (input) for mailman id 1545879;
 Wed, 23 Dec 2026 01:41:15 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <sstabellini@kernel.org>) id 1xgBLu-0008H8-OG
 for xen-devel@lists.xenproject.org; Wed, 23 Dec 2026 01:41:15 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xgBLt-000b4s-UD
 for xen-devel@lists.xenproject.org; Wed, 23 Dec 2026 02:41:13 +0100
Received: from [10.42.69.9] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b2b26b6-8faa-0a2a0a5109dd-0a2a4509913a-4
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 02:41:13 +0100
Received: from [172.105.4.254] (helo=tor.source.kernel.org)
 by tlsNG-bad1c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b2b26b8-be1a-0a2a45090019-ac6904fee40a-3
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 02:41:13 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 997FE601CA;
 Wed, 23 Dec 2026 01:41:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 796691F000D9;
 Wed, 23 Dec 2026 01:41:09 +0000 (UTC)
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
	s=k20260515; t=1797990071;
	bh=WgnVvT+ZTPBVF+oD2ge0cN0f0q0w6k09G8BC34ccLss=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=Vpesf8zyhHGPZ+ui5iHbkA+GfjmZw4+op1Im0A0QUtgjbSPwHEUbd8bHSGtrUNSXR
	 J0+WZ/WuOgBOfjLCX/5TGh87AbRHpvT0Oqs3Y02ZzhPoP71+JC9R1QYne/MNyx/YEK
	 ZhariY9knqOg3nPWSefGoAb69AVciVMZAXszZ0mNB+oZE/k3EwIrxQ8uj7pmUTc4rK
	 sDdPAKdv7k0gGbOqoYfOad6Z3iqnQ/O1PsUGYUONDRUWt3IQwuNSzhgnNO+jVzXuCM
	 74cDCAT1UjfydWNlb2PQBWzZhrkqgSkEmC4lJTcDdCWNfbQKw02wgKdnTCySjKzU/b
	 69afINM8tOUxQ==
Date: Tue, 22 Dec 2026 17:41:08 -0800 (PST)
From: Stefano Stabellini <sstabellini@kernel.org>
To: Bernhard Kaindl <xen-devel@bernhard.kaindl.dev>
cc: xen-devel@lists.xenproject.org, 
    Stefano Stabellini <sstabellini@kernel.org>, 
    Andrew Cooper <andrew.cooper3@citrix.com>, 
    Anthony PERARD <anthony.perard@vates.tech>, 
    Baptiste Le Duc <baptiste.le-duc@vates.tech>, 
    Michal Orzel <michal.orzel@amd.com>, Jan Beulich <jan@xenproject.org>, 
    Julien Grall <julien@xen.org>, 
    =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger.pau@amd.com>, 
    "Daniel P. Smith" <dpsmith@apertussolutions.com>
Subject: Re: [PATCH v2 7/7] docs: Design Document for per-node memory
 claims
In-Reply-To: <20261221-claims-docs-v8-v2-7-e941685ace3d@bernhard.kaindl.dev>
Message-ID: <e3f911dc-ed3a-adc2-c5ab-6acb7bca2271@kernel.org>
References: <20261221-claims-docs-v8-v2-0-e941685ace3d@bernhard.kaindl.dev> <20261221-claims-docs-v8-v2-7-e941685ace3d@bernhard.kaindl.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="8323329-1955096862-1797990071=:287239"
X-purgate-ID: tlsNG-bad1c0/1797990073-FC411394-B4DE35FB/0/0
X-purgate-type: clean
X-purgate-size: 106438
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

  This message is in MIME format.  The first part should be readable text,
  while the remaining parts are likely unreadable without MIME-aware tools.

--8323329-1955096862-1797990071=:287239
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8BIT

On Mon, 21 Dec 2026, Bernhard Kaindl wrote:
> This design extends Xen's memory claim handling to support memory claims
> that can have multiple NUMA nodes and is integrated into the Sphinx site
> below Hypervisor Guide -> Design Documents -> Memory Claims.
> 
> Add the hypercall documentation for the added hypercalls to the Guest guide
> and also add documentation for the related legacy XENMEM_claim_pages op.
> 
> Add the glossary terms hypercall/hypercalls and domains to glossary.
> 
> Signed-off-by: Bernhard Kaindl <xen-devel@bernhard.kaindl.dev>
> ---
> v2:
> - Refactored the documentation of the new hypercalls into separate pages
>   for the set and get calls to improve clarity.
> - No longer create pages on development history, use-cases, and performance.
> - As it is shown in the top navbar of the page header, shorten the title of
>   the Guest Guide to Guest Guide (formerly: Guest Documentation) to take
>   up less horizontal space in the page header.
> ---
>  docs/designs/claims/accounting.rst                 | 320 +++++++++++++++++++++
>  docs/designs/claims/design.rst                     | 240 ++++++++++++++++
>  docs/designs/claims/domain-install-claims.mmd      |  28 ++
>  docs/designs/claims/domain-install-claims.rst      |  10 +
>  docs/designs/claims/domain-set-claims.mmd          |  27 ++
>  docs/designs/claims/domain-set-claims.rst          |  10 +
>  .../claims/domain-validate-claim-request.mmd       |  38 +++
>  .../claims/domain-validate-claim-request.rst       |  13 +
>  docs/designs/claims/implementation.rst             | 313 ++++++++++++++++++++

implementation.rst triggers a docutils ERROR and warnings


>  docs/designs/claims/index.rst                      |  21 ++
>  docs/designs/claims/installation.rst               | 133 +++++++++
>  docs/designs/claims/invariants.mmd                 |  19 ++
>  docs/designs/claims/protection.rst                 | 205 +++++++++++++
>  docs/designs/claims/redeeming.rst                  |  53 ++++
>  docs/designs/claims/terminology.rst                | 181 ++++++++++++
>  docs/designs/index.rst                             |   1 +
>  docs/glossary.rst                                  |   6 +
>  docs/guest-guide/dom/DOMCTL-claims-get-data.mmd    |  24 ++
>  docs/guest-guide/dom/DOMCTL-claims-set-data.mmd    |  40 +++
>  .../guest-guide/dom/DOMCTL_claim_memory-seqdia.mmd |  16 ++
>  .../dom/DOMCTL_claim_memory-workflow.mmd           |  25 ++
>  docs/guest-guide/dom/get_memory_claims.rst         |  47 +++
>  docs/guest-guide/dom/index.rst                     |  15 +
>  docs/guest-guide/dom/set_memory_claims.rst         |  97 +++++++
>  docs/guest-guide/index.rst                         |  27 +-
>  docs/guest-guide/mem/XENMEM_claim_pages.rst        |  92 ++++++
>  docs/guest-guide/mem/index.rst                     |  12 +
>  27 files changed, 2011 insertions(+), 2 deletions(-)
> 
> diff --git a/docs/designs/claims/accounting.rst b/docs/designs/claims/accounting.rst
> new file mode 100644
> index 0000000000..9428e566de
> --- /dev/null
> +++ b/docs/designs/claims/accounting.rst
> @@ -0,0 +1,320 @@
> +.. SPDX-License-Identifier: CC-BY-4.0
> +
> +Accounting
> +##########
> +
> +.. contents:: Table of Contents
> +   :local:
> +
> +.. note::
> +   Claims accounting state is only updated while holding the :c:var:`heap_lock`.
> +   See :ref:`designs/claims/accounting:Locking of the claims state` for details
> +   on the locks used to protect the claims accounting state.
> +
> +This section formalizes the internal state and invariants that Xen must
> +maintain to ensure correctness.
> +
> +
> +For readers following the design in order, the preceding sections are:
> +
> +1. :doc:`/designs/claims/design` introduces the overall model and goals.
> +2. :doc:`/designs/claims/installation` explains how claim sets are installed.
> +3. :doc:`/designs/claims/protection` describes how claimed memory is protected
> +   during allocation.
> +4. :doc:`/designs/claims/redeeming` explains how claims are redeemed when
> +   allocations succeed.
> +
> +Overview
> +^^^^^^^^
> +
> +.. csv-table:: Claims accounting state
> +   :header: "Level", "Claims", "Free pages or constraint"
> +   :widths: 20 40 40
> +
> +   "Host", "``outstanding_claims``", "``total_avail_pages``"
> +   "Per-node", "``node_claimed_pages[node]``", "``node_avail_pages[node]``"
> +   "Domain subtotal", "``d->node_claims``", "Sum of ``d->claims[]`` entries"
> +   "Domain total", "``d->outstanding_pages``", "Host-wide plus node claims"
> +   "Domain limit", "Allocated pages plus claims", "Checked at installation"
> +
> +
> +Total claims and available memory
> +^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
> +
> + These variables tracking the total claims and available memory in the system
> + are aggregates of the actual per-node and per-domain values.
> +
> + They are only maintained for efficient checks in the allocator hot paths, to
> + quickly determine if an allocation can be satisfied from unclaimed memory or
> + if further checks are needed to determine if the claims of the domain can be
> + used to free up memory for the allocation. This also ensures that the sum of
> + claims do not exceed available memory at installation time.
> +
> + The number of unclaimed pages across all nodes in the system is derived as
> + :c:var:`total_avail_pages` minus :c:var:`outstanding_claims`.
> +
> + .. note::
> +   By :term:`memory offlining`, e.g., using :term:`XEN_SYSCTL_page_offline_op`,
> +   or as an effect of background memory scrubbing by Xen or firmware,
> +   free memory counters are reduced and could fall below outstanding claims.
> +   To guard against underflow, subtractions added to get the actual available
> +   memory are carefully checked and guarded against underflow.

domain_set_outstanding_pages() and check_low_mem_virq() compute
total_avail_pages - outstanding_claims unguarded. Only the per-node
subtraction in get_free_buddy() is clamped


> +
> + The number of actually available unclaimed pages is then used to:
> +
> + - Permit allocation requests if they can be satisfied from unclaimed pages.
> + - Validate that claims fit within currently available memory when installed.
> +
> + Documentation of the relevant variables follows:
> +
> + .. c:var:: unsigned long total_avail_pages
> +
> +    Free pages accounted by the common heap allocator across all NUMA nodes,
> +    including capacity reserved by claims. This is not total installed RAM.
> +    It sums ``node_avail_pages[node]`` for valid node indices; ``MAX_NUMNODES``
> +    is the array length, not an index into the array.
> +
> +    These counters aggregate heap zones, not just the zones usable by a given
> +    request. With ``CONFIG_SEPARATE_XENHEAP``, they include the Xen-only heap,
> +    which domain-heap allocations cannot use. Claim admission does not reserve
> +    zone-specific capacity; a later allocation still needs suitable pages in
> +    its permitted zones.
> +
> + .. c:var:: unsigned long outstanding_claims
> +
> +   The total sum of all claims across all domains.
> +   :c:var:`outstanding_claims` =
> +   SUM(:c:var:`domain.outstanding_pages`)
> +
> +Per-node claims and available memory
> +^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
> +
> + .. note::
> +   The per-node available pages and claimed pages are used to validate that
> +   node-specific claims do not exceed the available memory on each NUMA node.
> +   This ensures that memory allocation and claim installation respect the
> +   NUMA node boundaries and available resources.
> +
> +   Like the global available and outstanding claims, the per-node available
> +   and claimed pages are carefully checked and guarded against underflow
> +   caused by :term:`memory offlining`.
> +
> + .. c:var:: unsigned long node_avail_pages[MAX_NUMNODES]
> +
> +   Free heap pages for each NUMA node, including pages reserved by claims.
> +   Claims reserve counts within this free capacity; Xen does not tag
> +   individual free pages as claimed. Claims are not an additional page
> +   category and can exceed the remaining free capacity after offlining.
> +   This is used for validating that node claims do not exceed the available
> +   memory on the respective NUMA node.
> +
> + .. c:var:: unsigned long node_claimed_pages[MAX_NUMNODES]
> +
> +   The total claims across all domains for each NUMA node, indexed by node
> +   ID. This is maintained for efficient checks in the allocator hot paths.
> +
> +This diagram illustrates the claims accounting state and the invariants:
> +
> +Accounting diagram
> +^^^^^^^^^^^^^^^^^^
> +
> + .. mermaid:: invariants.mmd
> +   :caption: Diagram: Claims accounting state and invariants
> +
> +Claims accounting state for each domain
> +^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
> +
> + .. c:struct:: domain
> +
> +   The main structure representing a domain in Xen. It includes the
> +   claims accounting state for the domain, including both host-wide
> +   and node-specific claims, as well as the maximum page limits for the
> +   domain and the lock protecting the domain's page allocation counts.
> +
> +   The domain's page counts, including its claims and maximum page limit, are
> +   currently ``unsigned int``.
> +
> +   .. c:member:: unsigned int outstanding_pages
> +
> +      The domain's total claim, representing the number of pages claimed
> +      for the domain.
> +
> +   .. c:member:: unsigned int node_claims
> +
> +      The total of the domain's per-node claims, maintained for efficient
> +      checks in the allocator hot paths without summing the per-node array.
> +
> +   .. c:member:: unsigned int *claims
> +
> +      Per-node claims indexed by node ID. A nonzero per-node claim requires
> +      an array, but an all-zero array can remain attached after full redemption.
> +      Xen allocates the array when installing per-node claims and detaches and
> +      frees it on explicit release, destruction, or replacement by a subsequent
> +      installation after all outstanding claims have been redeemed.
> +      Access is protected by :c:var:`heap_lock`.
> +
> +      The sum of the entries is cached in :c:member:`domain.node_claims`.
> +      This allows the allocator to derive the domain's host-wide claim as
> +      :c:member:`domain.outstanding_pages` minus
> +      :c:member:`domain.node_claims`.
> +
> +   .. c:member:: unsigned int max_pages
> +
> +      The maximum for ``domain_tot_pages(d)``, which excludes extra pages.
> +      Installation checks that count plus requested claims against this limit.
> +      The toolstack can change the
> +      limit with ``XEN_DOMCTL_max_mem``; it is not fixed at creation time.
> +
> +   .. c:member:: rspinlock_t page_alloc_lock
> +
> +      Lock for checking :c:func:`domain_tot_pages` on top of new claims
> +      against :c:member:`domain.max_pages` when installing these new claims.
> +      This recursive spinlock protects domain page counts and limits. Claim
> +      redemption itself takes only the heap lock and does not acquire it.
> +      It is taken before :c:var:`heap_lock` when installing claims to ensure a
> +      consistent locking order and must not be taken while holding
> +      :c:var:`heap_lock` to avoid deadlocks.
> +
> +   .. c:member:: nodemask_t node_affinity
> +
> +      A :c:type:`nodemask_t` representing the set of NUMA nodes the domain
> +      is affine to. This is used for efficient checks in the allocator hot
> +      paths to quickly get the set of nodes a domain is affine to for
> +      memory allocation decisions.
> +
> +Claims accounting invariants
> +^^^^^^^^^^^^^^^^^^^^^^^^^^^^
> +
> +   Host and node admission maintain the following capacity bounds while
> +   offlining has not removed the memory backing existing claims:
> +
> + - For all claims, including per-node and host-wide claims:
> +    :c:var:`outstanding_claims` :math:`\le` :c:var:`total_avail_pages`
> +
> + - For per-node claims:
> +    :c:expr:`node_claimed_pages[alloc_node]` :math:`\le`
> +    :c:expr:`node_avail_pages[alloc_node]`
> +
> +   The separate domain-limit check at installation is
> +   ``domain_tot_pages(d) + requested_claims <= d->max_pages``. It is not
> +   an unconditional capacity invariant: page offlining does not affect this
> +   limit check, whereas a later reduction of ``max_pages`` can invalidate it.
> +   The allocation count also excludes pages removed from the heap but not yet
> +   assigned. Builder serialization must cover those allocations and their
> +   continuations. See :doc:`redeeming` for the redemption relationship.
> +
> +   Offlining memory can invalidate the host and node free-versus-claimed
> +   relationships. Xen does not recall claims in that case. The per-node
> +   availability subtraction is clamped to zero; this is not a blanket
> +   underflow guarantee for every legacy host-wide accounting expression.
> +
> +Constants
> +^^^^^^^^^
> +
> + .. c:macro:: MAX_NUMNODES
> +
> +   The maximum number of NUMA nodes supported by Xen. Used for validating
> +   node IDs in the :c:type:`xen_domctl_memory_claim_t` entries of claim sets.
> +   When Xen is built without NUMA support, it is 1.
> +
> +   With NUMA enabled, ``xen/arch/Kconfig`` permits values from 2 to 64 and
> +   defaults to 64. A 64-node bitmap fits in one 64-bit word, but the claims
> +   array contains a separate ``unsigned int`` for every configured node.
> +   These build-time limits do not prescribe a platform's firmware NUMA layout.
> +
> + .. c:var:: nodemask_t node_online_map
> +
> +   A bitmap representing which NUMA nodes are currently online in the system.
> +   This is used for validating that claims are only made for online nodes and
> +   for efficient checks in the allocator hot paths to quickly determine which
> +   nodes are online. Claims can only target online nodes when installed.
> +   Page offlining reduces free-page counts without necessarily removing the
> +   node from this map. The current runtime node-offline path rolls back
> +   unsuccessful hot-add before the new memory reaches the heap; arbitrary
> +   node hot-remove is not covered by this design.
> +
> +Types
> +^^^^^
> +
> + .. c:type:: uint8_t nodeid_t
> +
> +   Internal type for :term:`NUMA node` IDs. ``NUMA_NO_NODE`` is 255, leaving
> +   numeric IDs 0 through 254 representable; the supported build-time node
> +   count is separately limited by ``CONFIG_NR_NUMA_NODES``.
> +
> +   Population hypercalls encode the requested node in the unsigned
> +   ``mem_flags`` argument using ``XENMEMF_node()``. Its eight-bit field stores
> +   the node ID plus one, with zero meaning no specified node; it is not a
> +   public ``nodeid_t`` argument. Claim entries instead carry a 32-bit target
> +   field and validate node targets against ``MAX_NUMNODES``.
> +
> + .. c:type:: nodemask_t
> +
> +   A bitmap representing a set of NUMA nodes, used for status information
> +   like :c:var:`node_online_map` and the :c:member:`domain.node_affinity`,
> +   and to track which nodes are online and which nodes are in a domain's
> +   node affinity.
> +
> +Memflags
> +^^^^^^^^
> +
> +The internal ``memflags`` argument is an ``unsigned int`` bitmask, not a C
> +type. Its ``MEMF_*`` flags are distinct from the public ``XENMEMF_*`` flags
> +translated by the memory hypercall handler.
> +
> + .. c:macro:: MEMF_no_owner
> +
> +    Flag for memory allocation requests to indicate that the allocation
> +    shall not be owned by a domain, and as part of that,
> +    :c:macro:`MEMF_no_refcount` is also set.
> +
> + .. c:macro:: MEMF_no_refcount
> +
> +    Prevents credit from, and redemption of, the target domain's claims in
> +    the heap allocator. On the domain-heap allocation path, owned pages can
> +    still be assigned and tracked as extra pages excluded from
> +    ``domain_tot_pages()``. It does not disable page reference counting or
> +    imply ``MEMF_no_owner``. Assignment and transfer callers can also use the
> +    flag to avoid double-charging pages already accounted for elsewhere.
> +
> + .. c:macro:: MEMF_no_scrub
> +
> +    Suppresses allocator-side scrubbing. The caller remains responsible for
> +    making the contents safe before exposing the pages to the guest; the flag
> +    does not authorize disclosure of data belonging to a previous owner.
> +
> + .. c:macro:: MEMF_keep_scrub
> +
> +    Valid only with ``MEMF_no_scrub``. Retains per-page scrub markers and
> +    defers ordinary domain assignment so that the caller can scrub before
> +    assigning the pages. Creation-time population uses this for preemptible
> +    deferred scrubbing.
> +
> +Locking of the claims state
> +^^^^^^^^^^^^^^^^^^^^^^^^^^^
> +
> +When both locks are needed, take :c:member:`domain.page_alloc_lock` before
> +:c:var:`heap_lock`. Installation uses that order to preserve the validated
> +domain page count and limit until claim admission and publication complete.
> +Taking the page allocation lock while holding the heap lock would invert
> +this order.
> +
> + .. c:var:: spinlock_t heap_lock
> +
> +    Protects common-heap free lists, free-page counters, and published claims
> +    state. Admission, redemption, and free-page counter changes use this lock
> +    to keep their accounting consistent. Scrubbing page contents, TLB flushing,
> +    and subsequent domain assignment do not all occur under this lock.
> +
> +Helper functions
> +^^^^^^^^^^^^^^^^
> +
> + .. c:function:: unsigned int domain_tot_pages(const struct domain *d)
> +
> +   :param d: The domain for which to calculate the total pages.
> +   :type d: const struct domain *
> +   :returns: ``d->tot_pages - d->extra_pages``, the pages counted towards
> +             the domain's normal page limit.
> +
> +   This function is used for validating that an allocation and the domain's
> +   claims do not exceed :c:member:`domain.max_pages`.
> diff --git a/docs/designs/claims/design.rst b/docs/designs/claims/design.rst
> new file mode 100644
> index 0000000000..62d149a955
> --- /dev/null
> +++ b/docs/designs/claims/design.rst
> @@ -0,0 +1,240 @@
> +.. SPDX-License-Identifier: CC-BY-4.0
> +
> +#############
> +Claims Design
> +#############
> +
> +.. contents:: Table of Contents
> +    :backlinks: entry
> +    :local:
> +
> +************
> +Introduction
> +************
> +
> +Xen's page allocator supports a :term:`claims` API that allows privileged
> +:term:`domain builders` to reserve a quantity of available memory before
> +:term:`populating` the :term:`guest physical memory` of new :term:`domains`
> +they are creating, configuring, and building.
> +
> +These reservations are called :term:`claims`. They ensure that the claimed
> +memory remains available for the :term:`domains` when allocating it, even if
> +other :term:`domains` are allocating memory at the same time, provided memory
> +offlining has not removed the capacity backing the claims. Claims reserve page
> +counts, not contiguous extents, particular address zones, or a placement policy.
> +
> +:term:`Installing claims` is a privileged operation performed by
> +:term:`domain builders` before they populate the :term:`guest physical memory`.
> +This prevents other :term:`domains` from allocating memory earmarked for
> +:term:`domains` under construction. Xen maintains the per-domain claim state
> +for pages that are claimed but not yet allocated.
> +
> +When claim installation succeeds, Xen updates the claim state to reflect the
> +new targets and protects the claimed memory until it is allocated or the claim
> +is released. For ref-counted domain-heap allocations, Xen redeems the smaller
> +of the allocation size and the domain's outstanding total, even when unclaimed
> +memory would have been sufficient to admit the allocation.
> +
> +************
> +Design Goals
> +************
> +
> +The design's primary goals are:
> +
> +1. Allow :term:`domain builders` to claim memory
> +   on multiple :term:`NUMA nodes` using a :term:`claim request` atomically.
> +
> +2. Preserve the existing :c:macro:`XENMEM_claim_pages` hypercall command
> +   for compatibility with existing :term:`domain builders` and its legacy
> +   semantics, while introducing set/get domctls for new use cases such as
> +   NUMA-aware claim sets.
> +
> +3. Host-wide claims are supported for compatibility with existing
> +   :term:`domain builders` and for use cases where a flexible claim that
> +   can exist at the host level is desirable.
> +
> +   The global outstanding count includes both host-wide and per-node claims.
> +   It bounds total reservations even when no individual node has enough
> +   information to account for the host-wide portion.
> +
> +4. Use fast allocation-time claims protection in the allocator's hot paths
> +   to protect claimed memory from parallel allocations by other domain
> +   builders in case of parallel domain builds, and to protect claimed
> +   memory from all other allocations as well.
> +
> +***************
> +Design Overview
> +***************
> +
> +The legacy :c:macro:`XENMEM_claim_pages` :term:`hypercall` remains available
> +for compatibility. The new :c:macro:`XEN_DOMCTL_set_memory_claims`
> +domctl installs a :term:`claim request`.
> +It is an array of :c:type:`xen_domctl_memory_claim_t` entries,
> +where each entry specifies a page count and a target: either
> +a specific NUMA node ID or the host-wide selector.
> +
> +Claim sets are validated and installed under :c:member:`domain.page_alloc_lock`
> +and :c:var:`heap_lock`: Either the entire set is accepted, or the request fails
> +without changing the claims. A non-empty set can only be installed during
> +domain creation and when the domain has no outstanding claims. An empty set
> +releases outstanding claims, including after domain creation has finished.
> +
> +Each entry specifies additional outstanding pages, not a final allocation
> +target. Existing allocations are permitted before creation finishes, but their
> +total plus the requested claims must fit within the domain's maximum page
> +count. Unlike the legacy interface, Xen does not subtract existing allocations
> +from the requested page counts. The builder must serialize installation with
> +allocations for that domain, including completion of allocation continuations.
> +
> +Legacy domain builders can continue to use :c:macro:`XENMEM_claim_pages`.
> +Updated builders can install a single set of host-wide and per-node claims
> +without attributing existing allocations to individual claim targets. This
> +does not permit page exchanges or other allocation operations to race with
> +claim installation for the same domain.
> +
> +For readers following the design in order, the next sections cover the
> +following topics:
> +
> +1. :doc:`/designs/claims/installation` explains how claim sets are installed.
> +2. :doc:`/designs/claims/protection` describes how claimed memory is
> +   protected during allocation.
> +3. :doc:`/designs/claims/redeeming` explains how claims are redeemed as
> +   allocations succeed.
> +4. :doc:`/designs/claims/accounting` describes the accounting model that
> +   underpins those steps.
> +
> +********************
> +Key design decisions
> +********************
> +
> +.. glossary::
> +
> + :c:expr:`node_claimed_pages[MAX_NUMNODES]`
> +  Tracks the sum of all claims on a node. :c:func:`get_free_buddy()` checks
> +  it before scanning zones on a node, so claimed memory is protected from
> +  other allocations.
> +
> + :c:expr:`domain_redeem_node_claim()`
> +   Redeems up to the requested number of pages from one node's claim and
> +   updates the domain, node, and host claim counters together. It is the first
> +   step of the allocator's three-step redemption sequence, not a standalone
> +   check of :c:member:`domain.max_pages`. See :doc:`redeeming` for the full
> +   sequence and its domain-limit qualifications.
> +
> + :c:expr:`domain.outstanding_pages`
> +   It remains the authoritative source for the total outstanding claims of a
> +   domain, and is updated on claim installation, redemption, and release. It
> +   includes both host-wide claims and per-node claims. The per-node portions
> +   are also tracked by :c:member:`domain.node_claims` and
> +   :c:member:`domain.claims`.
> +   Support for :term:`host-wide claims` is maintained for two reasons: first,
> +   for compatibility with existing domain builders, and second, for use cases
> +   where a flexible claim that can be satisfied from any node is desirable.
> +
> +   When the preferred NUMA node(s) for a domain do not have sufficient free
> +   memory to satisfy the domain's memory requirements, host-wide claims provide
> +   a flexible fallback for the memory shortfall from the preferred node(s) that
> +   can be satisfied from any available node.
> +
> +   In this case, :term:`domain builders` can use a combination of passing
> +   the preferred node to :c:func:`xc_domain_populate_physmap()` and
> +   :term:`NUMA node affinity` to steer allocations towards the preferred
> +   NUMA node(s), while letting host-wide claims ensure that the shortfall
> +   is available.
> +
> +   This allows the domain builder to define a set of desired NUMA nodes to
> +   allocate from and even specify which nodes to prefer for an allocation,
> +   but the claim for the shortfall is flexible, not specific to any node.
> +
> +*********
> +Non-goals
> +*********
> +
> +Using per-node allocator data
> +=============================
> +
> +Some data structures could be moved into the per-node allocator data
> +allocated by `init_node_heap()` to avoid bouncing those data structures
> +between nodes. Those can be moved to the per-node allocator data in the
> +future, but that is not a priority. While that would reduce this bouncing,
> +it would not eliminate the need to take the global :c:var:`heap_lock`,
> +which is still needed to protect the allocator's state during allocation
> +and freeing of pages.
> +
> +The global :c:var:`heap_lock` remains a shared synchronization point for
> +allocation, freeing, and the heap metadata used by background scrubbing.
> +Scrubbing page contents happens outside the lock.
> +
> +Removing :c:var:`heap_lock` would require a separate allocator design that
> +synchronizes buddy lists, free-page counters, and claim admission and redemption.
> +An atomic unclaimed-page counter alone would not make those operations atomic
> +with each other. This series neither changes that synchronization nor chooses
> +a replacement locking scheme.
> +
> +However, we aim to move that data into the per-node allocator data in the
> +future to reduce the need to bounce those data structures between nodes.
> +
> +Legacy behaviours
> +=================
> +
> +Installing claims is a privileged operation performed by domain builders
> +during domain creation. Existing allocations count towards the domain limit,
> +but do not reduce the outstanding page counts requested by the new interface.
> +
> +For the following reasons, claim sets do not retain the legacy behavior
> +of subtracting existing allocations from installed claims:
> +
> +- Xen does not currently maintain a ``d->node_tot_pages[node]`` count,
> +  and the hypercall to exchange extents of memory with new memory makes
> +  such accounting relatively complicated.
> +
> +- Existing allocations need not be attributed to individual claim targets.
> +
> +- Claim sets are a new API and can provide more intuitive semantics
> +  without subtracting existing allocations from installed claims. This
> +  also simplifies the implementation and makes it easier to maintain.
> +
> +Versioned domctl interface
> +==========================
> +
> +``XEN_DOMCTL_set_memory_claims`` and ``XEN_DOMCTL_get_memory_claims`` are
> +commands of the existing domctl hypercall, not new hypercall numbers. They
> +use ``XEN_DOMCTL_INTERFACE_VERSION``. The libxenctrl wrappers supply that
> +version and handle the claim-array bounce buffers for their callers.
> +
> +The versioning rules in the public domctl header apply: incompatible changes
> +can require a version bump, whereas pure additions and compatible extensions
> +do not. Adding these two commands therefore does not itself require a bump.
> +Zero-checked padding and reserved target values leave room for compatible
> +extensions, but do not make the interface unversioned.
> +
> +The legacy ``XENMEM_claim_pages`` memory operation remains available with its
> +existing ABI. Adding the domctl wrappers neither removes that operation nor
> +eliminates the distinction between memory operations and versioned domctls.
> +
> +*****************
> +Future extensions
> +*****************
> +
> +Per-node availability reporting is separate from this series.
> +``XEN_SYSCTL_numainfo`` reports free heap memory, including memory reserved by
> +claims; it does not expose ``node_claimed_pages[]`` or per-node unclaimed
> +capacity. :c:macro:`XEN_DOMCTL_get_memory_claims` reports one domain's claims,
> +not the host's remaining capacity. A builder must handle admission failure
> +even after selecting nodes from a free-memory query: only installation makes
> +the reservation atomic, and a prior capacity query cannot prevent races.
> +
> +The reserved fields and bits in the structures of this :term:`hypercall`
> +allow for many future extensions without breaking existing callers.
> +
> +Current claims are measured in base pages and already admit and redeem
> +high-order allocations where a suitable buddy exists. They do not reserve
> +contiguous extents or guarantee a particular superpage size. A future
> +extent-aware reservation would require more than the current page counters.
> +
> +Another possible extension is support for requests with
> +:c:macro:`MEMF_no_refcount`, such as P2M and HAP allocations. Those requests
> +currently receive no domain-claim credit and do not redeem claims.
> +
> +See :ref:`designs/claims/protection:Callers using MEMF_no_refcount`
> +for more information.
> diff --git a/docs/designs/claims/domain-install-claims.mmd b/docs/designs/claims/domain-install-claims.mmd
> new file mode 100644
> index 0000000000..cc24e24969
> --- /dev/null
> +++ b/docs/designs/claims/domain-install-claims.mmd
> @@ -0,0 +1,28 @@
> +flowchart TD
> +    start(["<tt>domain_install_claims()</tt>
> +<i>Note: the domain's <tt>page_alloc_lock</tt> is held throughout</i>"])
> +    lock_heap["Acquire the page allocator's global <tt>heap_lock</tt>"]
> +    active{"Has the domain has existing outstanding claims?"}
> +    active_error["ret = -EINVAL"]
> +    memory{"Enough unclaimed memory<br/>host-wide and per target node?"}
> +    memory_error["ret = -ENOMEM"]
> +    totals["Set claim totals in the domain's <tt>outstanding_claims</tt>"]
> +    swap["Install new per-node array and return old array (for cleanup)"]
> +    account["Update per-node claims in <tt>node_claimed_pages[node]</tt>"]
> +    unlock_heap["Release the allocator's global <tt>heap_lock</tt>"]
> +    finish(["Return ret to <tt>domain_set_claims()</tt>"])
> +
> +    start --> lock_heap --> active
> +    active -- Yes --> active_error --> unlock_heap
> +    active -- No --> memory
> +    memory -- No --> memory_error --> unlock_heap
> +    memory -- Yes --> totals --> swap --> account
> +    account -- ret = 0 --> unlock_heap
> +    unlock_heap --> finish
> +
> +    classDef lock fill:#e0f2fe,stroke:#0369a1,color:#0c4a6e
> +    classDef commit fill:#dcfce7,stroke:#15803d,color:#14532d
> +    classDef error fill:#fee2e2,stroke:#b91c1c,color:#7f1d1d
> +    class lock_heap,unlock_heap lock
> +    class totals,swap,account commit
> +    class active_error,memory_error error
> \ No newline at end of file
> diff --git a/docs/designs/claims/domain-install-claims.rst b/docs/designs/claims/domain-install-claims.rst
> new file mode 100644
> index 0000000000..99e61fb12c
> --- /dev/null
> +++ b/docs/designs/claims/domain-install-claims.rst
> @@ -0,0 +1,10 @@
> +.. SPDX-License-Identifier: CC-BY-4.0
> +
> +domain_install_claims()
> +#######################
> +
> +The caller retains ``page_alloc_lock`` throughout this function and releases
> +it after the call returns, as shown in :doc:`domain-set-claims`.
> +
> +.. mermaid:: domain-install-claims.mmd
> +   :caption: domain_install_claims: availability checks and installation
> diff --git a/docs/designs/claims/domain-set-claims.mmd b/docs/designs/claims/domain-set-claims.mmd
> new file mode 100644
> index 0000000000..eb034a597b
> --- /dev/null
> +++ b/docs/designs/claims/domain-set-claims.mmd
> @@ -0,0 +1,27 @@
> +flowchart TD
> +    start(["domain_set_claims"])
> +    lock_page["Acquire the domain's page_alloc_lock"]
> +    validate["Call domain_validate_claim_request<br/>(see its flowchart page)"]
> +    valid{"Valid request?"}
> +    need_array{"Per-node claims requested?"}
> +    allocate["Allocate zeroed per-node array"]
> +    allocated{"Allocation succeeded?"}
> +    alloc_error["ret = -ENOMEM"]
> +    install["Call domain_install_claims<br/>(see its flowchart page)"]
> +    unlock_page["Release d->page_alloc_lock"]
> +    cleanup["Free unused new array on failure,<br/>or replaced old array on success (if any)"]
> +    finish(["Return ret"])
> +
> +    start --> lock_page --> validate --> valid
> +    valid -- No: validation error --> unlock_page
> +    valid -- Yes --> need_array
> +    need_array -- Yes --> allocate --> allocated
> +    allocated -- No --> alloc_error --> unlock_page
> +    allocated -- Yes --> install
> +    need_array -- No: host-wide only --> install
> +    install --> unlock_page --> cleanup --> finish
> +
> +    classDef lock fill:#e0f2fe,stroke:#0369a1,color:#0c4a6e
> +    classDef error fill:#fee2e2,stroke:#b91c1c,color:#7f1d1d
> +    class lock_page,unlock_page lock
> +    class alloc_error error
> \ No newline at end of file
> diff --git a/docs/designs/claims/domain-set-claims.rst b/docs/designs/claims/domain-set-claims.rst
> new file mode 100644
> index 0000000000..979d6991ec
> --- /dev/null
> +++ b/docs/designs/claims/domain-set-claims.rst
> @@ -0,0 +1,10 @@
> +.. SPDX-License-Identifier: CC-BY-4.0
> +
> +domain_set_claims()
> +###################
> +
> +.. mermaid:: domain-set-claims.mmd
> +   :caption: domain_set_claims: validation, allocation, and cleanup
> +
> +The validation call is detailed in :doc:`domain-validate-claim-request`.
> +The installation call is detailed in :doc:`domain-install-claims`.
> \ No newline at end of file
> diff --git a/docs/designs/claims/domain-validate-claim-request.mmd b/docs/designs/claims/domain-validate-claim-request.mmd
> new file mode 100644
> index 0000000000..913d268cdb
> --- /dev/null
> +++ b/docs/designs/claims/domain-validate-claim-request.mmd
> @@ -0,0 +1,38 @@
> +flowchart TD
> +    start(["domain_validate_claim_request<br/>(page_alloc_lock held throughout)"])
> +    init["Zero total_pages and node_pages;<br/>clear target tracking"]
> +    next_entry{"More entries?"}
> +    pages{"Pages zero, padding set,<br/>or running total exceeds max_pages?"}
> +    total["Add pages to total_pages"]
> +    host{"Host target?"}
> +    host_seen{"Host target seen before?"}
> +    record_host["Record host target as seen"]
> +    reserved{"Target bit 31 set?"}
> +    unavailable{"Node ID out of range<br/>or node offline?"}
> +    duplicate{"Node seen before?"}
> +    record["Record node as seen;<br/>add pages to node_pages"]
> +    limit{"Allocated pages plus claims<br/>exceed max_pages?"}
> +    invalid(["Return -EINVAL"])
> +    missing(["Return -ENOENT"])
> +    success(["Return 0 to domain_set_claims<br/>(page_alloc_lock still held)"])
> +
> +    start --> init --> next_entry
> +    next_entry -- Yes --> pages
> +    pages -- Yes --> invalid
> +    pages -- No --> total --> host
> +    host -- Yes --> host_seen
> +    host_seen -- Yes --> invalid
> +    host_seen -- No --> record_host --> next_entry
> +    host -- No --> reserved
> +    reserved -- Yes --> invalid
> +    reserved -- No --> unavailable
> +    unavailable -- Yes --> missing
> +    unavailable -- No --> duplicate
> +    duplicate -- Yes --> invalid
> +    duplicate -- No --> record --> next_entry
> +    next_entry -- No --> limit
> +    limit -- Yes --> invalid
> +    limit -- No --> success
> +
> +    classDef error fill:#fee2e2,stroke:#b91c1c,color:#7f1d1d
> +    class invalid,missing error
> \ No newline at end of file
> diff --git a/docs/designs/claims/domain-validate-claim-request.rst b/docs/designs/claims/domain-validate-claim-request.rst
> new file mode 100644
> index 0000000000..816dbd301e
> --- /dev/null
> +++ b/docs/designs/claims/domain-validate-claim-request.rst
> @@ -0,0 +1,13 @@
> +.. SPDX-License-Identifier: CC-BY-4.0
> +
> +domain_validate_claim_request()
> +###############################
> +
> +.. mermaid:: domain-validate-claim-request.mmd
> +   :caption: domain_validate_claim_request: entry checks and claim totals
> +
> +The caller, :doc:`domain-set-claims`, holds ``page_alloc_lock`` throughout
> +validation. This function computes ``request->total_pages`` and
> +``request->node_pages`` without installing claims or taking ``heap_lock``.
> +On success, the caller allocates any per-node array before invoking
> +:doc:`domain-install-claims`.
> \ No newline at end of file
> diff --git a/docs/designs/claims/implementation.rst b/docs/designs/claims/implementation.rst
> new file mode 100644
> index 0000000000..e9747f5078
> --- /dev/null
> +++ b/docs/designs/claims/implementation.rst
> @@ -0,0 +1,313 @@
> +.. SPDX-License-Identifier: CC-BY-4.0
> +
> +Implementation
> +##############
> +
> +.. contents:: Table of Contents
> +    :backlinks: entry
> +    :local:
> +
> +
> +**********************
> +Installation of claims
> +**********************
> +
> +This section describes the functions and data structures involved in
> +:term:`installing claims` for domains, and the internal functions for
> +validating and installing claim sets.
> +
> +.. c:function:: int domain_set_claims(domain, request)
> +
> +    :param domain: The domain for which to set the claims
> +    :param request: The claim entries and derived page totals
> +    :type domain: struct domain *
> +    :type request: struct claim_request *
> +    :returns: 0 on success, or a negative error code on failure.
> +
> +    Installs a non-empty claim set for a domain that has no outstanding
> +    claims. The domctl handler rejects requests after domain creation has
> +    finished. The domain builder must serialize installation with allocations
> +    for the domain, including completion of allocation continuations.
> +
> +    The operation validates entries and computes total and per-node page
> +    counts, allocates a zeroed per-node array if needed, then checks memory
> +    availability and installs the state under :c:var:`heap_lock`. Each entry
> +    must request at least one page, have zero padding, and target a unique
> +    online node or :c:macro:`XEN_DOMCTL_MEMORY_CLAIM_TARGET_HOST`. The request
> +    total plus the domain's existing allocation must fit within
> +    :c:member:`domain.max_pages`. Global unclaimed memory must cover the sum
> +    of all entries, including node claims, and each targeted node's unclaimed
> +    memory must cover that node's entry. A domain with outstanding claims is
> +    rejected with ``-EINVAL``; existing claims are not replaced.
> +
> +.. c:function:: int domain_get_claims(domain, request)
> +
> +    :param domain: The domain whose claims are retrieved
> +    :param request: Entry buffer and its capacity; updated with the required
> +                         number of entries
> +    :type domain: const struct domain *
> +    :type request: struct claim_request *
> +    :returns: 0 on success with nr_entries updated to the number of claims
> +                written to the buffer, or a negative error code on failure.
> +
> +    Retrieves the host-wide claim first, followed by per-node claims in
> +    ascending node order. The input count is the buffer capacity; on
> +    ``-ENOBUFS``, it is updated to the number of entries required.
> +    The helper can fill a private prefix before returning ``-ENOBUFS``;
> +    the domctl handler does not copy that prefix to the guest. Snapshotting
> +    takes :c:var:`heap_lock`, while the domctl's RCU reference protects the
> +    domain's lifetime. No domctl lock is required for get.
> +
> +*************
> +Claim release
> +*************
> +
> +Claims are released by passing an empty set to the set domctl. This reaches
> +:c:func:`domain_set_outstanding_pages()` with a zero page count, which removes
> +both host-wide and per-node claims and detaches the per-node array for freeing
> +after :c:var:`heap_lock` is released. The legacy
> +:c:macro:`XENMEM_claim_pages` path continues to use
> +:c:func:`domain_set_outstanding_pages()` for its existing interface.
> +
> +Domain destruction also releases claims through this helper. The independent
> +creation-cleanup patch calls it when controller unpause first reduces the
> +pause count to zero, before architecture finalization and guest execution,
> +to release leftover build claims.

There is no such patch?


> That
> +one-time cleanup does not prohibit later legacy ``XENMEM_claim_pages`` calls.
> +It is not a prerequisite for the eight-patch NUMA-claims interface.
> +
> +Both new domctls pass through the ordinary privileged domctl authorization
> +check before accessing claim entries. Under FLASK, set and release require
> +``domain2:setclaim``; get requires ``domain:getdomaininfo``. Sharing that
> +FLASK permission does not grant the old getdomaininfo operation's separate
> +dummy-XSM exception to the new get operation.
> +
> +**********************
> +Allocation with claims
> +**********************
> +
> +The functions below play a key role in allocating memory for domains.
> +
> + .. c:function:: int xc_domain_populate_physmap(xch, domid, extents, order, \
> +                                                mem_flags, extent_start)
> +
> +    :param xch: The :term:`libxenctrl` interface
> +    :param domid: The ID of the domain
> +    :param extents: Number of extents
> +    :param order: Order of the extents
> +    :param mem_flags: Allocation flags
> +    :param extent_start: Array of guest frame numbers identifying the bases
> +                         of the extents to populate
> +    :type xch: xc_interface *
> +    :type domid: uint32_t
> +    :type extents: unsigned long
> +    :type order: unsigned int
> +    :type mem_flags: unsigned int
> +    :type extent_start: xen_pfn_t *
> +    :returns: The number of extents populated, possibly fewer than requested,
> +              or -1 with errno set on failure.
> +
> +    For ordinary population of a non-translated domain, completed entries
> +    are replaced with machine frame numbers. With translated paging, Xen
> +    installs the mappings without overwriting the input guest frame numbers.
> +    Populate-on-demand records placeholders rather than returning newly
> +    allocated machine frames. Do not interpret every successful result as
> +    an array of host MFNs.
> +
> +    This function is a wrapper for the ``XENMEM_populate_physmap`` hypercall,
> +    which is handled by the :c:func:`populate_physmap()` function in the
> +    hypervisor. It is used by :term:`libxenguest` for populating the
> +    :term:`guest physical memory` of a domain. :term:`domain builders` can
> +    set the :term:`NUMA node affinity` and pass the preferred node to this
> +    function to steer allocations towards the preferred NUMA node(s) and let
> +    :term:`claims` reserve the page counts against competing allocations
> +    during parallel domain builds.
> +
> +The :term:`meminit` API calls :c:func:`xc_domain_populate_physmap()`
> +for populating the :term:`guest physical memory`. It invokes the restartable
> +``XENMEM_populate_physmap`` hypercall implemented by
> +:c:func:`populate_physmap()`.
> +
> +.. c:function:: void populate_physmap(struct memop_args *a)
> +
> +    :param a: Provides status and hypercall restart info
> +    :type a: struct memop_args *
> +
> +    Allocates memory for building a domain and uses it for populating the
> +    :term:`physmap`. For allocation, it uses
> +    :c:func:`alloc_domheap_pages()`, which forwards the request to
> +    :c:func:`alloc_heap_pages()`.
> +
> +    On the ordinary domain-heap path during creation, it adds
> +    :c:macro:`MEMF_no_scrub` and ``MEMF_keep_scrub`` to the request.
> +    This permits allocation of unscrubbed pages while retaining their
> +    per-page scrub markers and deferring assignment to the domain.
> +
> +    When that happens, it uses deferred scrubbing and scrubs the pages
> +    as needed using hypercall continuation to avoid long hypercall
> +    latency and watchdog timeouts. Only after scrubbing does it assign the
> +    pages to the domain. A preempted scrub can therefore retain allocated,
> +    already-redeemed pages that are not yet counted by ``domain_tot_pages()``.
> +
> +    A builder can improve scrubbing locality by running the population call
> +    on a CPU local to the memory being populated. CPU pinning alone does not
> +    force allocations onto that node; allocation flags, affinity, and fallback
> +    still determine the actual memory node. Deferred scrubbing here is not
> +    the same operation as populate-on-demand.
> +
> +.. c:function:: struct page_info *alloc_heap_pages(unsigned int zone_lo, \
> +                                                   unsigned int zone_hi, \
> +                                                   unsigned int order, \
> +                                                   unsigned int memflags, \
> +                                                   struct domain *d)
> +
> +    :param zone_lo: The lowest zone index to consider for allocation
> +    :param zone_hi: The highest zone index to consider for allocation
> +    :param order: The order of the pages to allocate (2^order pages)
> +    :param memflags: Memory allocation flags that may affect the allocation
> +    :param d: The domain for which to allocate memory or NULL
> +    :type zone_lo: unsigned int
> +    :type zone_hi: unsigned int
> +    :type order: unsigned int
> +    :type memflags: unsigned int
> +    :type d: struct domain *
> +    :returns: The allocated page_info structure, or NULL on failure
> +
> +    This function allocates a contiguous block of pages from the heap.
> +    Under :c:var:`heap_lock`, it checks whether claimed memory leaves enough
> +    memory for the request, then searches for a suitable block. On success it
> +    updates the free-page counters and redeems applicable claims.
> +
> +    Its claims-related sequence is:
> +
> +    1. Take :c:var:`heap_lock` and perform global admission. If unclaimed
> +       pages do not cover the whole request, only a ref-counted request for
> +       a domain whose outstanding claims cover the whole request may proceed.
> +       The check does not combine a partial claim with unclaimed pages.
> +    2. Find a buddy using :c:func:`get_free_buddy()`, retrying with unscrubbed
> +       pages permitted when appropriate. Split the buddy to the requested order.
> +    3. Decrement zone, node, and global free-page counters.
> +    4. For a domain with outstanding claims and without ``MEMF_no_refcount``,
> +       redeem ``min(d->outstanding_pages, request)`` pages in actual-node,
> +       host-wide, then other-node order.
> +    5. Complete page-state updates and drop the heap lock. Required TLB
> +       flushing and scrubbing happen afterwards. Assignment to the domain
> +       happens later in the caller, not inside this critical section.
> +
> +.. c:function:: struct page_info *get_free_buddy(unsigned int zone_lo, \
> +                                                 unsigned int zone_hi, \
> +                                                 unsigned int order, \
> +                                                 unsigned int memflags, \
> +                                                 const struct domain *d)
> +
> +    :param zone_lo: The lowest zone index to consider for allocation
> +    :param zone_hi: The highest zone index to consider for allocation
> +    :param order: The order of the pages to allocate (2^order pages)
> +    :param memflags: Flags for conducting the allocation
> +    :param d: The domain to allocate memory for or NULL
> +    :type zone_lo: unsigned int
> +    :type zone_hi: unsigned int
> +    :type order: unsigned int
> +    :type memflags: unsigned int
> +    :type d: const struct domain *
> +    :returns: The allocated page_info structure, or NULL on failure
> +
> +    This function finds a suitable block of free pages in the buddy
> +    allocator while respecting claims and node-level available memory.
> +
> +    Called by :c:func:`alloc_heap_pages()` after verifying the request is
> +    permissible, it iterates over nodes and zones to find a buddy block
> +    that satisfies the request. It checks node-local claims before
> +    attempting allocation from a node.
> +
> +    For each candidate node, it checks whether unclaimed memory and the
> +    domain's claim on that node can satisfy the request. The per-node
> +    availability calculation is clamped at zero if claims exceed available
> +    memory after offlining.
> +
> +    If the node can satisfy the request, it searches for a suitable block
> +    in the specified zones. If found, it returns the block; otherwise it
> +    tries another node while the normal affinity and exact-node policy permit.
> +
> +    Own-node credit is added only for a domain's ref-counted request with an
> +    attached claims array. Anonymous and ``MEMF_no_refcount`` requests receive
> +    no credit. A host-wide claim does not provide node-specific credit.
> +
> +    Claims do not override zone limits, buddy fragmentation, scrub eligibility,
> +    or exact-node constraints. With a specific requested node and
> +    ``MEMF_exact_node``, failure on that node ends the search. Without a
> +    specific node, exact-node flags restrict fallback to the preferred mask
> +    rather than selecting an arbitrary single node.
> +
> +**************************************
> +Offlining memory in presence of claims
> +**************************************
> +
> +Offlining free heap pages reduces :c:var:`total_avail_pages` and
> +:c:expr:`node_avail_pages[node]` without changing outstanding claims. A page
> +still in use is instead marked for offlining; when freed, it is excluded
> +from the available heap. Claims can therefore exceed available memory after
> +offlining, and the original reservation guarantee no longer holds. The
> +allocator clamps per-node availability to zero when subtracting
> +:c:var:`node_claimed_pages`; it does not recall claims from domains.
> +
> +.. c:function:: int reserve_offlined_page(struct page_info *head)
> +
> +    :param head: The head of a free buddy block containing offlined pages
> +    :type head: struct page_info *
> +    :returns: The number of pages newly removed from availability.
> +
> +    The caller holds :c:var:`heap_lock`. The function removes the containing
> +    buddy block, returns its unaffected portions to the free lists, and
> +    excludes offlined pages from the available-page counters. The head need
> +    not itself be an offlined page. Outstanding claims are not changed; the
> +    per-node availability check clamps its subtraction, but cannot restore
> +    the lost capacity.
> +
> +Series history
> +--------------
> +
> +.. glossary:
> +
> +v1 series
> +  The `v1 series <v1_>`_ used the operation c:macro:`XENMEM_claim_pages`
> +  to pass one NUMA node in :c:expr:`xen_memory_reservation.mem_flags`.
> +  It added the field ``d->claim_node`` to ``struct`` :c:struct:`domain`,
> +  which defined the target node for the domain's claims.
> +
> +v8 series
> +  This series:
> +  - adds dynamic allocation of the :c:member:`domain.claims` array
> +    to not consume space in struct domain,
> +  - refactors the node claims installation via dedicated functions
> +  - splits the hypercall operations into separate get and set operations
> +  - introduces dedicated paths for claim installation and retrieval using
> +    the :c:macro:`XEN_DOMCTL_set_memory_claims` and
> +    :c:macro:`XEN_DOMCTL_get_memory_claims` operations.
> +
> +.. sidebar:: Feedback and suggestions for multi-node claim sets
> +
> +   The initial implementations of single-node claims received
> +   feedback from the community, with multiple suggestions to
> +   extend the API to support multi-node claims.
> +
> +Acknowledgements
> +----------------
> +
> +Chronologically, the following people should be acknowledged for their
> +contributions:
> +
> +- *Dan Magenheimer* and *Konrad Rzeszutek Wilk*: Initial memory claims code.
> +- *Edwin Török*: Initial `NUMA placement code in the XAPI toolstack <xapi_>`_.
> +- *Alejandro Vallejo*: Initial submission of NUMA memory claims and fixes.
> +- *Roger Pau Monné*: Important reviews and `structural improvements <fix1_>`_.
> +- *Jan Beulich*: Reviews and approvals of the already merged changes.
> +- *Marcus Granado*: Leading the overall development effort for NUMA XenServer.
> +- *Andrew Cooper*: Integration of NUMA claims into XenServer 9 product.
> +- *Baptiste Le Duc*: Review of the NUMA claims v7 submission.
> +- *Stefano Stabellini*: Review the preparatory patches for these docs.
> +- *Bernhard Kaindl*: Collaboration and development of v2 to v8, from the work
> +  on the single-node implementation to the development of multi-node claims.
> +.. _xapi: https://xapi-project.github.io/new-docs/toolstack/features/NUMA
> +.. _fix1: https://lists.xenproject.org/archives/html/xen-devel/2026-01/msg00164.html
> +.. _v1: https://patchew.org/Xen/20250314172502.53498-1-alejandro.vallejo@cloud.com/
> diff --git a/docs/designs/claims/index.rst b/docs/designs/claims/index.rst
> new file mode 100644
> index 0000000000..caf08e831b
> --- /dev/null
> +++ b/docs/designs/claims/index.rst
> @@ -0,0 +1,21 @@
> +.. SPDX-License-Identifier: CC-BY-4.0
> +
> +Memory Claims
> +=============
> +
> +Draft Design of NUMA memory claims.
> +
> +.. toctree:: :caption: Contents
> +   :maxdepth: 1
> +
> +   design
> +   installation
> +   protection
> +   redeeming
> +   accounting
> +   implementation
> +   terminology
> +
> +.. contents::
> +    :backlinks: entry
> +    :local:
> diff --git a/docs/designs/claims/installation.rst b/docs/designs/claims/installation.rst
> new file mode 100644
> index 0000000000..07af6af9c6
> --- /dev/null
> +++ b/docs/designs/claims/installation.rst
> @@ -0,0 +1,133 @@
> +.. SPDX-License-Identifier: CC-BY-4.0
> +
> +Installation
> +############
> +
> +*******************
> +Claims installation
> +*******************
> +
> +Claim installation is invoked via :c:macro:`XEN_DOMCTL_set_memory_claims` and
> +handled by :c:func:`set_memory_claims()` which calls
> +:c:func:`domain_set_outstanding_claims()` for the case of releasing claims and

no such function exists?


> +:c:func:`domain_set_claims()` for installing new claims.
> +
> +A non-empty request can only be installed when the domain has no outstanding
> +claims and only before its creation phase has finished. The request is
> +validated and installed atomically; it does not replace existing claims.
> +The domain builder must serialize claim installation with allocations
> +for the domain, including completion of any allocation continuation.
> +Passing an empty request releases outstanding claims.
> +
> +The companion :c:macro:`XEN_DOMCTL_get_memory_claims` domctl reads the current
> +claims. Its input capacity is the maximum number of entries the caller can
> +receive; on ``-ENOBUFS``, the returned count gives the required capacity.
> +
> +Entries request outstanding pages, not a desired final allocation size.
> +Pages already allocated to the domain are not subtracted from the request;
> +instead, ``domain_tot_pages(d)`` plus requested claims must fit within
> +``d->max_pages``. This count excludes ``d->extra_pages``, such as auxiliary
> +pages owned by the domain but not charged to its normal memory limit.
> +Partially populated domains can therefore install claims
> +before creation finishes, provided the builder completes and serializes its
> +allocation operations.
> +
> +Each entry must have a nonzero page count, zero padding, and a unique target.
> +Targets are online node IDs or
> +:c:macro:`XEN_DOMCTL_MEMORY_CLAIM_TARGET_HOST`; other values with bit 31 set
> +are reserved. Non-empty requests are rejected while LLC coloring is enabled,
> +for dying domains, or after creation finishes. Zero-count release bypasses
> +these installation-only restrictions, but still requires authorization and
> +zero request padding.
> +
> +The outer ``xen_domctl_memory_claims`` structure carries the array handle,
> +``nr_claims``, and its own zero-required ``pad`` field. Set accepts at most
> +``MAX_NUMNODES + 1`` entries, including the optional host-wide entry; larger
> +requests return ``-E2BIG``. This is a build-time node limit, not the current
> +number of online nodes. Get clamps larger capacities to the same bound.
> +
> +Get returns the nonzero host-wide claim first, followed by nonzero node claims
> +in ascending node order. On ``-ENOBUFS`` it writes no entries. The returned
> +count and entries form a snapshot, not a reservation against subsequent
> +changes; callers must handle another ``-ENOBUFS`` when retrying a count query.
> +An ``-EFAULT`` during guest copying can leave partial output, so it does not
> +promise a valid returned count. The libxc get wrapper suppresses claims-array
> +copy-back on failure and copies only returned entries on success.
> +
> +A zero-capacity get needs no claims-array buffer. With outstanding claims it
> +returns ``-ENOBUFS`` and the required count; without claims it succeeds with
> +count zero. Neither result requires writing an array entry.
> +
> +See :doc:`accounting` for details on the claims accounting state.
> +
> +The series adds the libxenctrl C wrappers
> +``xc_domain_set_memory_claims()`` and ``xc_domain_get_memory_claims()``.
> +It does not automatically install per-node claims in existing builders:
> +libxenguest's x86 memory initialization still uses the legacy host-wide call.
> +A toolstack must choose its node reservations, call the new interface, and
> +steer subsequent allocations separately.
> +
> +*************************
> +Legacy claim installation
> +*************************
> +
> +Legacy claims are set via the :c:macro:`XENMEM_claim_pages` hypercall command.
> +They retain their existing interface and semantics for compatibility.
> +
> +.. note:: The legacy path remains available for compatibility.
> +   Use :c:macro:`XEN_DOMCTL_set_memory_claims` and
> +   :c:macro:`XEN_DOMCTL_get_memory_claims` for new code.
> +
> +*************
> +Claim request
> +*************
> +
> +A claim request is an array of :c:type:`xen_domctl_memory_claim_t` entries
> +passed to :c:macro:`XEN_DOMCTL_set_memory_claims`.
> +
> +.. c:type:: xen_domctl_memory_claim_t
> +
> +   The ``typedef`` for :c:struct:`xen_domctl_memory_claim`, used to pass
> +   a claim set entry to the hypervisor.
> +
> +.. c:struct:: xen_domctl_memory_claim
> +
> +   Underlying structure for passing claim sets to the hypervisor.
> +
> +   This structure represents an individual claim entry in a claim set.
> +   It specifies the number of pages claimed and the target of the claim,
> +   which can be a specific NUMA node or
> +   :c:macro:`XEN_DOMCTL_MEMORY_CLAIM_TARGET_HOST` for a host-wide claim.
> +
> +   The structure includes a padding field which must be zero. Members are:
> +
> +   .. c:member:: uint64_aligned_t pages
> +
> +      Number of pages for this claim entry.
> +
> +   .. c:member:: uint32_t target
> +
> +      The target of the claim entry: an online Xen host NUMA node ID or the
> +      host-wide target constant. Guest vNUMA node IDs are not translated here.
> +
> +      :c:macro:`XEN_DOMCTL_MEMORY_CLAIM_TARGET_HOST` selects a host-wide
> +      claim; all other values with bit 31 set are reserved.
> +
> +   .. c:member:: uint32_t pad
> +
> +      Reserved padding. It must be zero.
> +
> +.. c:type:: uint64_aligned_t
> +
> +   64-bit unsigned integer type with alignment requirements suitable for
> +   representing page counts in the claim structure.
> +
> +New functions handling claim requests
> +=====================================
> +
> +.. toctree::
> +   :maxdepth: 1
> +
> +   domain-set-claims
> +   domain-validate-claim-request
> +   domain-install-claims
> diff --git a/docs/designs/claims/invariants.mmd b/docs/designs/claims/invariants.mmd
> new file mode 100644
> index 0000000000..69027d36eb
> --- /dev/null
> +++ b/docs/designs/claims/invariants.mmd
> @@ -0,0 +1,19 @@
> +%% SPDX-License-Identifier: CC-BY-4.0
> +%% Accounting identities and conditional capacity bounds
> +flowchart TD
> +
> +subgraph Accounting["Claims identities protected by heap_lock"]
> +    entries["d->claims[n]: outstanding pages on node n"]
> +    subtotal["d->node_claims = sum of d->claims[n]"]
> +    total["d->outstanding_pages = node subtotal + host-wide claim"]
> +    nodes["node_claimed_pages[n] = sum of domains' claims on node n"]
> +    host["outstanding_claims = sum of domains' outstanding_pages"]
> +    entries --> subtotal --> total --> host
> +    entries --> nodes
> +end
> +subgraph Capacity["Capacity bounds"]
> +    node_free["node_avail_pages[n]: free pages including claimed pages"]
> +    host_free["total_avail_pages: free pages across all nodes"]
> +    nodes -->|"at most"| node_free
> +    host -->|"at most"| host_free
> +end
> diff --git a/docs/designs/claims/protection.rst b/docs/designs/claims/protection.rst
> new file mode 100644
> index 0000000000..d43de0e010
> --- /dev/null
> +++ b/docs/designs/claims/protection.rst
> @@ -0,0 +1,205 @@
> +.. SPDX-License-Identifier: CC-BY-4.0
> +
> +Protection
> +##########
> +
> +.. contents:: Table of Contents
> +    :backlinks: entry
> +    :local:
> +
> +Claimed memory must be protected from allocations without applicable claims
> +while remaining available to allocations with applicable claims.
> +
> +Claims exist as long as they are outstanding, which is from the moment they
> +are installed until they are redeemed by allocations or explicitly released.
> +Domain destruction also releases outstanding claims.
> +
> +While memory remains online, claims are a commitment of memory to a domain.
> +The allocator protects claimed pages from allocations that cannot redeem the
> +applicable claims. Offlining can reduce available memory below claims, so it
> +can invalidate the original reservation guarantee.
> +
> +Redeeming claims is the process of applying a portion of the claims of
> +a domain to an allocation to allow the allocation to proceed by exchanging
> +the claim for the allocated memory, so that the allocation can use the
> +claimed memory and the portion of the claim used for the allocation is
> +no longer outstanding.
> +
> +For example, if a domain has an outstanding claim of 100 pages on a node,
> +and it redeems 20 pages of that claim for an allocation, the domain would
> +have 80 pages of that claim still outstanding, and the allocation would be
> +satisfied using the claimed memory, so the domain can use that allocated
> +memory and the claim would be reduced by the redeemed amount.
> +
> +For the protection of claims, the allocator performs checks to ensure that
> +claimed memory is not allocated without redeeming applicable claims, while
> +still allowing the claiming domain to allocate claimed memory by redeeming
> +claims.
> +
> +When the system is not under heavy memory pressure and not fully-claimed,
> +the allocator can satisfy allocation requests using unclaimed memory.
> +
> +However, when the system is under heavy memory pressure or nearly fully-claimed,
> +the checks for protecting claims become critical to ensure that claimed memory
> +is not allocated without redeeming applicable claims.
> +
> +*********************************
> +Reference-counting of allocations
> +*********************************
> +
> +Claims protection distinguishes between two kinds of allocation requests.
> +Here, "reference-counted" refers to charging the allocation to the domain's
> +normal page limit and redeeming its claims, not to whether the returned pages
> +have page references or an owner.
> +
> +Reference-counted requests
> +==========================
> +
> +This means that the request comes for a domain and the :c:expr:`memflags`
> +of the request do not include :c:expr:`MEMF_no_refcount`.
> +
> +In this case, the request is reference-counted to the domain's
> +total memory allocation, and the domain's claims can be used
> +to protect and redeem the allocation using claims.
> +
> +For example, the allocation requests by :term:`domain builders` for the
> +:term:`guest physical memory` normally use ref-counted domain-heap allocations,
> +which can redeem claims. Population modes that do not allocate new domain-heap
> +pages, such as populate-on-demand placeholders or direct-mapped memory, do not
> +necessarily follow that allocation and redemption path.
> +
> +Not reference-counted requests
> +==============================
> +
> +This means that the request is not for a domain, or the ``memflags``
> +of the request includes :c:macro:`MEMF_no_refcount`.
> +
> +Such requests are not charged to the domain's normal page limit and receive
> +no credit from its claims. This does not necessarily make the pages unowned:
> +``alloc_domheap_pages()`` can assign them to the domain as ``PGC_extra`` pages.
> +They then contribute to both ``d->tot_pages`` and ``d->extra_pages``, leaving
> +``domain_tot_pages(d)`` unchanged, and still have ordinary page references.
> +``MEMF_no_owner`` separately suppresses ownership assignment and also implies
> +``MEMF_no_refcount`` on this allocation path.
> +
> +Such requests receive no credit from a domain's claims and do not redeem
> +them. The allocator still checks global and per-node claims to protect
> +other reservations, so these requests can use only unclaimed memory.
> +
> +Callers using MEMF_no_refcount
> +^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
> +
> +Example callers which use :c:macro:`MEMF_no_refcount` when allocating memory
> +or use :c:macro:`MEMF_no_owner` which also sets :c:macro:`MEMF_no_refcount`
> +in the context of domains include:
> +
> +- ``p2m_alloc_page()`` for allocating pages for the page-to-machine mapping.
> +- ``hap_set_allocation()`` for allocating memory for hardware-assisted paging.
> +- ``vmx_alloc_vlapic_mapping()`` for allocating the vLAPIC page for a HVM guest.
> +- ``vmtrace_alloc_buffer()`` for allocating the buffer for VM tracing.
> +- ``ioreq_server_alloc_mfn()`` for allocating memory for I/O requests.
> +
> +Example actions happening at runtime on the request of running domains
> +which use :c:macro:`MEMF_no_refcount` or :c:macro:`MEMF_no_owner` to
> +avoid charging replacement allocations as additional domain memory include:
> +
> +- ``memory_exchange()`` for exchanging memory pages of a domain.
> +- ``gnttab_transfer()`` for transferring pages between domains.
> +
> +***********************
> +Claim protection checks
> +***********************
> +
> +The allocator performs two protective checks to protect claimed memory
> +from being allocated to other domains while still allowing the claiming
> +domain to allocate it.
> +
> +Before starting, the allocator takes the global :c:var:`heap_lock`.
> +This ensures that any previous changes to the state of the system's
> +unclaimed memory and the domain's total outstanding claims are complete
> +and visible, and no concurrent changes to those values can happen.
> +
> +Protection of host-wide claims
> +==============================
> +
> +The first check [1]_ the allocator performs is a check protecting host-wide
> +claims which are part of the total pool of the claims on the entire host.
> +
> +1. Get the total amount of unclaimed memory available in the system.
> +   It is the sum of the free pages on all NUMA nodes
> +   (:c:var:`total_avail_pages`) minus the total amount of claimed
> +   memory across all domains (:c:var:`outstanding_claims`). This
> +   includes all host-wide claims and all node-specific claims.
> +
> +2. Check whether the request can be satisfied by the unclaimed memory itself.
> +
> +   If so, the allocation calls :c:func:`get_free_buddy()` to perform the
> +   node-specific checks and find free pages on the appropriate node(s)
> +   to satisfy the request.
> +
> +   This is the common case, especially for smaller allocations and when the
> +   host is not under heavy memory pressure and not fully-claimed.
> +
> +If the request exceeds unclaimed memory, the fallback check protects claims.
> +This need not imply high physical memory usage: free pages may simply be
> +reserved by other builders, or a large contiguous request may exceed the
> +currently unclaimed count.
> +
> +In these situations, the allocator needs to ensure that the domain has
> +enough claims to redeem the claimed memory to satisfy this request,
> +otherwise the request has to fail:
> +
> +1. If the request is not for a domain or the request is disabling reference
> +   counting, the request fails.
> +
> +2. If the total claims of the domain (:c:member:`domain.outstanding_pages`)
> +   cover the entire allocation request, not merely the shortfall
> +   after unclaimed pages are counted,
> +   the allocation can proceed further. Else, the request fails.
> +
> +Protection of node-specific claims
> +==================================
> +
> +This check protects claimed memory on the specific node from being allocated
> +without sufficient claims.
> +
> +After passing the host-wide claims protection check, the allocator calls
> +:c:expr:`get_free_buddy()` to pick nodes for allocation and check the
> +node's suitability [2]_ for this request:
> +
> +1. Get the number of unclaimed memory available on that node using the
> +   free pages on that NUMA node (``node_avail_pages[node]``) minus the
> +   total amount of claimed memory across all domains for that node
> +   (``node_claimed_pages[node]``). If offlining has reduced available memory
> +   below claims, the result is clamped to zero.
> +
> +2. If the request can be satisfied by the sum of the unclaimed memory
> +   on that node and, for ref-counted domain requests only, the domain's claim
> +   on that node, the allocation
> +   can proceed on that node, else this node cannot satisfy this request.
> +
> +3. If the allocation specifies a particular node with ``MEMF_exact_node``,
> +   or the allocator has no further permitted nodes to consider, it fails.
> +   Without a particular requested node, ``MEMF_exact_node`` prevents fallback
> +   outside the preferred node mask rather than restricting the search to one
> +   arbitrary node.
> +
> +4. Else, if the allocator has to consider further nodes for this request,
> +   the allocator continues to repeat the same process for the next node.
> +
> +.. rubric:: Footnotes
> +
> +.. [1] A ref-counted exact-node request fully covered by the domain's claim
> +   on that node also satisfies the global claim-coverage fallback.
> +   Checking that first could avoid the global free-versus-claimed
> +   comparison, but successful allocations still update global free-page
> +   and claim counters under :c:var:`heap_lock`. Such a shortcut would not
> +   itself remove the lock or enable concurrent frees. This series keeps
> +   the common admission path; it does not implement or benchmark this
> +   alternative. Finer-grained locking requires a separate allocator design.
> +
> +.. [2] A ref-counted request covered by the domain's claim on the candidate
> +   node could pass node-level claim admission without computing the
> +   unclaimed portion. It would still need a suitable buddy block and
> +   updates to node free-page and claim counters. No such fast path or
> +   measured performance benefit is part of this series.
> diff --git a/docs/designs/claims/redeeming.rst b/docs/designs/claims/redeeming.rst
> new file mode 100644
> index 0000000000..0d51114240
> --- /dev/null
> +++ b/docs/designs/claims/redeeming.rst
> @@ -0,0 +1,53 @@
> +.. SPDX-License-Identifier: CC-BY-4.0
> +
> +Redeeming
> +#########
> +
> +.. contents:: Table of Contents
> +    :backlinks: entry
> +    :local:
> +
> +After :c:func:`get_free_buddy()` finds suitable pages,
> +:c:func:`alloc_heap_pages()` updates the free-page counters and redeems claims
> +in the same :c:var:`heap_lock` critical region. For ref-counted domain requests,
> +the redemption amount is the smaller of the allocation size and the target
> +domain's outstanding total. It is redeemed in the following order:
> +
> +1. Redeem claims from :c:expr:`domain.claims[alloc_node]` on the allocation
> +   node, up to the remaining redemption amount and the size of that claim.
> +2. Redeem any remaining amount from the
> +   host-wide claims (:c:member:`domain.outstanding_pages` -
> +   :c:member:`domain.node_claims`), up to the size of the host-wide claim.
> +3. Redeem any remaining amount from other per-node claims rather than retaining a
> +   reservation for pages already allocated to the domain.
> +
> +The allocation node is the node of the returned pages, not necessarily the
> +requested node. Only the target domain's claims are redeemed.
> +
> +Relationship to the domain's max_pages limit
> +^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
> +
> +When setting claims, :c:func:`domain_set_claims()` checks that
> +``domain_tot_pages(d) + request->total_pages`` fits within ``d->max_pages``.
> +The request specifies additional outstanding pages, not the existing claims.
> +This is an installation check, not an immutable lifetime invariant: the
> +toolstack can later lower ``max_pages``. Page assignment separately checks
> +the current limit.
> +
> +At memory allocation time, memory might be allocated on a node on which
> +the domain has not sufficient claims. To ensure that the allocation does
> +not unfairly exceed :c:member:`domain.max_pages` due to an allocation on
> +a node without sufficient claims, if they exist, host-wide claims of the
> +domain or its per-node claims must be redeemed.
> +
> +A limit check at heap admission would need to observe the domain's page
> +counts and limit under :c:member:`domain.page_alloc_lock`, taken before
> +:c:var:`heap_lock`. It would also need to account for allocated pages awaiting
> +assignment, including scrub continuations; the extra lock alone would not
> +cover them. The current implementation instead relies on builder serialization
> +of claim installation with complete allocation operations.
> +
> +Redemption precedes page assignment. If assignment fails, freeing the pages
> +does not restore the redeemed claim. For the existing claims model, it was
> +agreed among Xen maintainers that such a failure aborts the domain build,
> +releasing all allocated pages and the remaining claims as part of it.
> diff --git a/docs/designs/claims/terminology.rst b/docs/designs/claims/terminology.rst
> new file mode 100644
> index 0000000000..abfec7860a
> --- /dev/null
> +++ b/docs/designs/claims/terminology.rst
> @@ -0,0 +1,181 @@
> +.. SPDX-License-Identifier: CC-BY-4.0
> +
> +Terminology
> +###########
> +
> +.. Terms should appear in alphabetical order by their initial synonym.
> +
> +.. glossary::
> +
> + claims
> +  Reservations of memory for :term:`domains` that are installed by
> +  :term:`domain builders` before :term:`populating` the domain's memory.
> +  While that memory remains online, claims protect the reservation against
> +  allocations by other :term:`domains`.
> +
> + claim request
> +  An array of :c:type:`xen_domctl_memory_claim_t` entries, each specifying a
> +  page count and a target (a NUMA node ID or the host-wide target constant).
> +  A non-empty set is installed atomically for a domain with no outstanding
> +  claims during domain creation. An empty set releases outstanding claims.
> +  See :ref:`designs/claims/installation:claim request` for details.
> +
> + claim request installation
> + installing claim requests
> + installing claims
> +  The process of validating and installing a claim request under
> +  :c:member:`domain.page_alloc_lock` and :c:var:`heap_lock`, ensuring that
> +  either the entire set is installed or the request fails without changing
> +  the claims. Claim requests cannot replace existing claims.
> +  See :ref:`designs/claims/installation:claims installation` for details.
> +
> + domain builders
> +  Privileged entities (such as :term:`toolstacks` in management :term:`domains`)
> +  responsible for constructing and configuring :term:`domains`, including
> +  installing :term:`claims`, :term:`populating` memory, and setting up other
> +  resources before the :term:`domains` are started.
> +
> + host-wide claims
> +  :term:`claims` that can be satisfied from any NUMA node, required for
> +  compatibility with existing domain builders and for use cases where
> +  strict node-local placement is not required or not possible, such as on
> +  UMA machines or as a fallback for memory that comes available on any node.
> +
> + libxenctrl
> +  A low-level C API library to interact with the Xen hypervisor, to make
> +  :term:`hypercalls`. If hypercalls are to Xen what system calls are to the
> +  Linux kernel, then :term:`libxenctrl` is the universal, low-level system C
> +  runtime library that provides the interface for making those hypercalls.
> +
> + libxenguest
> +  A higher-level library, layered on top of :term:`libxenctrl`,
> +  specifically designed for :term:`domain builders` to build and
> +  configure :term:`domains`, including installing :term:`claims`
> +  and :term:`populating` :term:`guest physical memory`. It provides
> +  a more convenient and domain-builder-friendly interface for these
> +  operations, abstracting away details of creating the architecture-specific
> +  memory map expected by guest operating systems which were initially
> +  written to run on the bare metal (on full hardware) and not in a
> +  virtualized environment.
> +
> + meminit
> +  The phase of a domain build where the guest's physical memory is populated,
> +  which involves allocating and mapping physical memory for the domain's guest
> +  :term:`physmap`. This should be performed after installing :term:`claims`
> +  to protect the process against parallel allocations of other domain builder
> +  processes in case of parallel domain builds.
> +
> +  It is implemented in :term:`libxenguest` and optionally installs
> +  :term:`claims` to ensure the claimed memory is reserved before populating
> +  the :term:`physmap` using calls to :c:func:`xc_domain_populate_physmap()`.
> +
> + nodemask
> +  A bitmap representing a set of NUMA nodes, used for status information
> +  like :c:var:`node_online_map` and the :c:member:`domain.node_affinity`.
> +
> + node
> + NUMA node
> + NUMA nodes
> +  A grouping of CPUs and memory in a NUMA architecture. NUMA nodes have
> +  varying access latencies to memory, and NUMA-aware claims allow
> +  :term:`domain builders` to reserve memory on specific NUMA nodes
> +  for performance reasons. This design uses Xen's host NUMA topology and
> +  node numbering, normally discovered from platform topology information.
> +
> +  Claim targets are Xen host-node IDs, not guest vNUMA node IDs. Population
> +  requests using ``XENMEMF_vnode`` translate a guest node through the domain's
> +  configured virtual-to-host node mapping. The claims interface performs no
> +  such translation; builders must select host-node targets themselves.
> +
> +  The NUMA node ID is a numeric identifier for a NUMA node, used whenever code
> +  specifies a NUMA node, such as the target of a claim or indexing into arrays
> +  related to NUMA nodes.
> +
> +  NUMA node IDs start at 0 and are less than :c:macro:`MAX_NUMNODES`.
> +
> +    Some NUMA nodes may be offline. The :c:var:`node_online_map` tracks which
> +    nodes are online, and claim installation only accepts online node targets.
> +
> + NUMA node affinity
> +  The preference of a :term:`domain` for a set of NUMA nodes, which can
> +  be set up by :term:`domain builders` to make :c:func:`get_free_buddy`
> +  (which selects the NUMA node to allocate from) prefer specific NUMA nodes for
> +  performance reasons.
> +
> +  It is represented by the :c:member:`domain.node_affinity`, which is a
> +  bitmap of NUMA nodes indicating the preferred NUMA nodes for the domain.
> +  By default, domains have NUMA node auto-affinity, which means their NUMA
> +  node affinity is determined automatically by the hypervisor based on the
> +  CPU affinity of their vCPUs, but it can be disabled and configured manually
> +  by domain builders.
> +
> + guest physical memory
> +  The memory addressed through the domain's guest physical address space.
> +  Guest physical addresses need not equal host machine addresses; the
> +  :term:`physmap` describes the mapping between them.
> +
> + memory offlining
> +  The process of taking memory pages out of service, making them
> +  unavailable for allocation. This can be done automatically due
> +  to hardware errors or explicitly by the administrator.
> +  See :term:`offline page` for more details.
> +
> + offline page
> +  The state of a page that has been taken out of service.
> +
> +  - When an allocated page is taken offline, it is only marked as offlined
> +    and when freed, it is moved to the offline list. As it is allocated
> +    until it is freed, it does not affect the counters of available memory.
> +  - When a free page is taken offline, it is immediately removed from the
> +    free list and marked as offline, which reduces the available memory.
> +
> +  There are two ways a page can be taken offline:
> +
> +  A Machine check exception (MCE) occurs due to hardware errors or memory
> +  hot-unplug event. On x86 systems, a machine check exception (MCE) is a
> +  common mechanism for taking pages offline and Xen implements support for
> +  handling marking them as offline and isolating them from further use.
> +
> +  In case memory scrubbing causes an MCE, also freed pages can trigger an MCE:
> +
> +  - When Xen scrubs freed memory in the background to clear them of old data.
> +  - When Server firmware may scrub memory independently of Xen,
> +    it can also trigger an MCE.
> +
> +  A second way a page can be taken offline is explicitly by the administrator
> +  using :term:`XEN_SYSCTL_page_offline_op`.
> +
> + XEN_SYSCTL_page_offline_op
> +  A Xen control operation used to offline pages, which can reduce available
> +  memory below outstanding claims. It is available in :term:`libxenctrl`
> +  using the wrapper :c:func:`xc_mark_page_offline` which can be used by
> +  the ``xen-hptool`` command-line utility to take pages offline.
> +
> + physmap
> +  The domain's physical-to-machine mapping, relating guest physical frame
> +  numbers to host machine frames. It is the mapping, not a synonym for the
> +  :term:`guest physical memory` itself. :term:`Populating` establishes the
> +  entries in this map
> +
> + populate-on-demand
> +  Populate-on-demand (PoD) can initially record placeholders for actually
> +  populated pages instead of new frames of memory for the :term:`physmap`.
> +
> + populating
> +  The process of allocating and mapping physical memory for a domain's guest
> +  :term:`physmap`, performed by the :term:`domain builders`, preferably after
> +  installing :term:`claims` to protect the process against parallel allocations
> +  of other domain builder processes in case of parallel domain builds.
> +
> + toolstacks
> +  Privileged entities (running in privileged :term:`domains`) responsible for
> +  managing :term:`domains`, including building, configuring, and controlling
> +  their lifecycle using :term:`domain builders`. One toolstack may run
> +  multiple :term:`domain builders` in parallel to build multiple :term:`domains`
> +  at the same time.
> +
> + Xenctrl
> +  An OCaml library provided by Xen for :term:`domain builders` running
> +  in privileged :term:`domains` to interact with the hypervisor. This series
> +  adds C libxenctrl set/get wrappers; it does not add corresponding OCaml
> +  bindings for the new per-node claims operations.
> \ No newline at end of file
> diff --git a/docs/designs/index.rst b/docs/designs/index.rst
> index e71b6c626b..0bdb89e5c1 100644
> --- a/docs/designs/index.rst
> +++ b/docs/designs/index.rst
> @@ -12,6 +12,7 @@ and for those interested in the internal workings of Xen.
>     :maxdepth: 2
>     :numbered: 2
>  
> +   claims/index
>     launch/index
>     nested-svm-cpu-features
>     xenstore-migration
> diff --git a/docs/glossary.rst b/docs/glossary.rst
> index 5c3229a8c4..09a23bf066 100644
> --- a/docs/glossary.rst
> +++ b/docs/glossary.rst
> @@ -12,6 +12,7 @@ Glossary
>       to create and manage other domains on the system.
>  
>     domain
> +   domains
>       A domain is Xen's unit of resource ownership, and generally has at the
>       minimum some RAM and virtual CPUs.
>  
> @@ -68,3 +69,8 @@ Glossary
>  
>       By default it gets all devices, including all disks and network cards, so
>       is responsible for multiplexing guest I/O.
> +
> +   hypercall
> +   hypercalls
> +     A mechanism for a :term:`guest` to request services from the hypervisor.
> +     Hypercalls are analogous to system calls in a traditional operating system.
> diff --git a/docs/guest-guide/dom/DOMCTL-claims-get-data.mmd b/docs/guest-guide/dom/DOMCTL-claims-get-data.mmd
> new file mode 100644
> index 0000000000..efc7e5e49a
> --- /dev/null
> +++ b/docs/guest-guide/dom/DOMCTL-claims-get-data.mmd
> @@ -0,0 +1,24 @@
> +%% SPDX-License-Identifier: CC-BY-4.0
> +classDiagram
> +class xen_domctl_memory_claims["<tt>struct xen_domctl_memory_claims</tt>"] {
> +    +uint32_t nr_claims: IN: capacity or 0, OUT: number of entries retrieved
> +    +xen_domctl_memory_claim_t* OUT: NULL or Claim entries array
> +}
> +class xen_domctl_memory_claim_t["Array of claim entries"] {
> +    +target: NUMA node or host-wide target
> +    +pages: number of claimed pages
> +}
> +class xc_domain_get_memory_claims["xc_domain_get_memory_claims()"] {
> +    +uint32_t* nr_claims: IN: capacity or 0, OUT: number of entries retrieved
> +    +xen_domctl_memory_claim_t* OUT: NULL or Claim entries array
> +}
> +class get_memory_claims["<tt>get_memory_claims(domid)</tt> in xen/common/domctl.c"] {
> +    +calls domain_get_claims() in xen/common/page_alloc.c
> +}
> +class domain["per-node Claim data from <tt>struct domain->claims[NR_NODES]</tt>"] {
> +    +claims[NR_NODES] - Dynamically allocated per-node array or NULL

NR_NODES doesn't exist?

get_memory_claims() takes d,op not a domid



> +}
> +xc_domain_get_memory_claims <..>xen_domctl_memory_claims:<tt>do_domctl(XEN_DOMCTL_get_memory_claims)</tt>
> +xen_domctl_memory_claims<..get_memory_claims: provides claim entries
> +get_memory_claims <.. xen_domctl_memory_claim_t
> +xen_domctl_memory_claim_t <.. domain : Copied under <tt>heap_lock</tt>
> diff --git a/docs/guest-guide/dom/DOMCTL-claims-set-data.mmd b/docs/guest-guide/dom/DOMCTL-claims-set-data.mmd
> new file mode 100644
> index 0000000000..997a546131
> --- /dev/null
> +++ b/docs/guest-guide/dom/DOMCTL-claims-set-data.mmd
> @@ -0,0 +1,40 @@
> +%% SPDX-License-Identifier: CC-BY-4.0
> +classDiagram
> +class do_domctl["Args passed to <tt>do_domctl()</tt>"] {
> +    +uint32_t cmd: XEN_DOMCTL_set_memory_claims
> +    +domid_t domain: Domain ID
> +    +xen_domctl_memory_claims: Claim entries and count
> +}
> +class xen_domctl_memory_claims["Claims argument passed to <tt>do_domctl()</tt>"] {
> +    +xen_domctl_memory_claim_t* claims: Claim entries
> +    +uint32_t nr_claims: Entry count or capacity
> +    +uint32_t pad: Must be zero
> +}
> +class xen_domctl_memory_claim_t["Claim set: Array of claim entries"] {
> +    +pages: Pages to claim
> +    +target: NUMA node or host-wide target
> +    +pad: Must be zero
> +}
> +class xc_domain_set_memory_claims["xc_domain_set_memory_claims()"] {
> +    +const xen_domctl_memory_claim_t* claims
> +    +uint32_t nr_claims
> +}
> +class outstanding_pages["Total claims of domains"] {
> +    global free = max(total_avail_pages - outstanding_claims, 0)
> +    node free = max(node_avail_pages[node] - node_claimed_pages[node], 0)
> +}
> +class claim["Memory claims domctls"] {
> +    +domain_set_claims()
> +}
> +class domain["Claim fields in struct domain"] {
> +    +outstanding_pages - Total outstanding claims of the domain
> +    +node_claims - Sum of claims on all nodes of the domain
> +    +claims - Dynamically allocated per-node array or NULL
> +}
> +xen_domctl_memory_claims o--> xen_domctl_memory_claim_t
> +do_domctl o--> xen_domctl_memory_claims
> +xc_domain_set_memory_claims ..> do_domctl: passes<br> <tt>Claim set</tt>
> +xc_domain_set_memory_claims ..> claim : calls <tt>do_domctl()</tt>
> +claim <.. xen_domctl_memory_claims : reads
> +claim ..> domain : sets
> +domain ..> outstanding_pages : updates outstanding claims
> diff --git a/docs/guest-guide/dom/DOMCTL_claim_memory-seqdia.mmd b/docs/guest-guide/dom/DOMCTL_claim_memory-seqdia.mmd
> new file mode 100644
> index 0000000000..18d11a3635
> --- /dev/null
> +++ b/docs/guest-guide/dom/DOMCTL_claim_memory-seqdia.mmd
> @@ -0,0 +1,16 @@
> +%% SPDX-License-Identifier: CC-BY-4.0
> +sequenceDiagram
> +
> +actor DomainBuilder
> +participant Libxc as xc_domain_set_memory_claims
> +participant Domctl as XEN_DOMCTL_set_memory_claims
> +participant Alloc as domain_set_claims
> +
> +DomainBuilder->>Libxc: claims
> +Libxc->>Domctl: do_domctl
> +
> +Domctl->>Domctl: copy and validate claim entries
> +Domctl->>Alloc: validate and install claims
> +Alloc-->>Domctl: result
> +Domctl-->>Libxc: rc
> +Libxc-->>DomainBuilder: result
> diff --git a/docs/guest-guide/dom/DOMCTL_claim_memory-workflow.mmd b/docs/guest-guide/dom/DOMCTL_claim_memory-workflow.mmd
> new file mode 100644
> index 0000000000..25ab39ab0b
> --- /dev/null
> +++ b/docs/guest-guide/dom/DOMCTL_claim_memory-workflow.mmd
> @@ -0,0 +1,25 @@
> +%% SPDX-License-Identifier: CC-BY-4.0
> +sequenceDiagram
> +
> +participant Toolstack
> +participant Xen
> +participant Memory as NUMA node memory
> +
> +Toolstack->>Xen: XEN_DOMCTL_createdomain
> +Toolstack->>Xen: XEN_DOMCTL_max_mem(max_pages)
> +
> +Toolstack->>Xen: XEN_DOMCTL_set_memory_claims(claims)
> +Xen->>Memory: Validate node and host capacity
> +Xen-->>Toolstack: Claim granted
> +
> +Toolstack->>Xen: XEN_DOMCTL_set_nodeaffinity(node)
> +
> +loop Populate domain memory
> +    Toolstack->>Xen: XENMEM_populate_physmap(mem_flags: physical node)
> +    Xen->>Memory: Allocate using the requested node policy
> +    Note over Xen,Memory: Non-exact requests may fall back to another node
> +end
> +
> +Toolstack->>Xen: XEN_DOMCTL_set_memory_claims(empty)
> +Xen-->>Toolstack: Remaining claims released
> +Note over Toolstack,Xen: Any claims still outstanding are released when domain creation finishes

This also doesn't seem to be true in the last version of the series


> diff --git a/docs/guest-guide/dom/get_memory_claims.rst b/docs/guest-guide/dom/get_memory_claims.rst
> new file mode 100644
> index 0000000000..7284da0cba
> --- /dev/null
> +++ b/docs/guest-guide/dom/get_memory_claims.rst
> @@ -0,0 +1,47 @@
> +.. SPDX-License-Identifier: CC-BY-4.0
> +
> +XEN_DOMCTL_get_memory_claims
> +****************************
> +
> +.. c:macro:: XEN_DOMCTL_get_memory_claims
> +
> +  Retrieve the current host-wide and per-node claims of a domain.
> +
> +  As :c:func:`xc_domain_get_memory_claims` is a thin wrapper around
> +  the hypercall, it follows the hypercall's semantics for querying
> +  and retrieving memory claims.
> +
> +C API by libxenctrl
> +-------------------
> +
> +.. c:function:: int xc_domain_get_memory_claims(xch, domid, claims, nr_claims)
> +
> +   Retrieve the current claims. ``*nr_claims`` is the buffer capacity on input
> +   and the number of entries on output.
> +
> +   If the buffer is too small, the call fails with ``ENOBUFS`` and updates the
> +   required count without modifying the entries.
> +
> +   Passing zero capacity and a ``NULL`` buffer queries the count:
> +   this succeeds only when there are no claims, otherwise it returns
> +   ``ENOBUFS`` with the required count. Capacity above the maximum number of
> +   nodes plus one is clamped by Xen.
> +
> +   The result is one snapshot, not a reservation of the queried entries.
> +   Claims can change between a count query and retrieval, so callers must
> +   handle another ``ENOBUFS``. The libxenctrl wrapper copies entries back only
> +   on success; it does not expose a partial bounce buffer on failure.
> +
> +   Querying claims requires control-domain privilege under dummy XSM.
> +   Under FLASK, querying claims requires ``domain:getdomaininfo``.
> +
> +   See :ref:`designs/claims/installation:Claim request` for the claim entry
> +   structure.
> +
> +Used functions & data structures
> +--------------------------------
> +
> +This diagram illustrates the functions and data structures used:
> +
> +.. mermaid:: DOMCTL-claims-get-data.mmd
> +   :caption: Diagram: Function and data relationships
> diff --git a/docs/guest-guide/dom/index.rst b/docs/guest-guide/dom/index.rst
> new file mode 100644
> index 0000000000..0839ee4682
> --- /dev/null
> +++ b/docs/guest-guide/dom/index.rst
> @@ -0,0 +1,15 @@
> +.. SPDX-License-Identifier: CC-BY-4.0
> +
> +Domain Management
> +=================
> +
> +Through `DOMCTL` `hypercalls`, `toolstacks` in privileged domains can perform
> +operations related to domain management.  This includes operations such as
> +creating, destroying, and modifying domains, as well as querying domain
> +information.
> +
> +.. toctree::
> +   :maxdepth: 1
> +
> +   get_memory_claims
> +   set_memory_claims
> diff --git a/docs/guest-guide/dom/set_memory_claims.rst b/docs/guest-guide/dom/set_memory_claims.rst
> new file mode 100644
> index 0000000000..341be06b6b
> --- /dev/null
> +++ b/docs/guest-guide/dom/set_memory_claims.rst
> @@ -0,0 +1,97 @@
> +.. SPDX-License-Identifier: CC-BY-4.0
> +
> +XEN_DOMCTL_set_memory_claims
> +****************************
> +
> +.. c:macro:: XEN_DOMCTL_set_memory_claims
> +
> + Sets host-wide and per-node memory claims for a domain during its creation
> + phase. Claims protect the reserved memory from allocations that cannot
> + redeem them. Claims reserve capacity, not particular pages, contiguous
> + extents, or memory satisfying every allocation-zone restriction.
> +
> + As :c:func:`xc_domain_set_memory_claims` is a thin wrapper around
> + the hypercall, it follows the hypercall's semantics for querying
> + and retrieving memory claims.
> +
> +C API by :term:`libxenctrl`
> +---------------------------
> +
> +.. c:function:: int xc_domain_set_memory_claims(xch, domid, claims, nr_claims)
> +
> +   Set host-wide and per-node claims before domain creation finishes.
> +   The domain must have no outstanding claims.
> +   A call with ``nr_claims == 0`` releases all claims of the domain.
> +
> +   The caller must serialize claim installation with allocations for the
> +   domain, including completion of any allocation continuation.
> +   The public header documents the :term:`hypercall`'s error codes.
> +
> +   It passes an array of ``struct xen_domctl_memory_claims``, each entry
> +   specifies a claim on a particular NUMA node or host-wide.
> +
> +   Already allocated pages plus the requested claims must fit within
> +   :c:member:`domain.max_pages`. Node targets are physical host NUMA node IDs,
> +   not guest vNUMA IDs.
> +   Installation is rejected when :c:member:`domain.creation_finished` is set.
> +
> +   See :ref:`designs/claims/installation:Claim request` for the claim entry
> +   structure and :doc:`/designs/claims/installation` for the installation
> +   rules and :doc:`/designs/claims/protection` for allocator behavior.
> +
> +   Setting claims requires control-domain privilege under dummy XSM.
> +   Under FLASK, setting claims requires ``domain2:setclaim``.
> +
> +C API usage example
> +~~~~~~~~~~~~~~~~~~~
> +
> +The example installs a host-wide claim and a per-node claim. Claim entries
> +must be unique, request at least one page, and have zero padding. A second
> +non-empty set cannot replace the first; pass an empty array to release claims.
> +
> +.. code-block:: C
> +
> +    #include <xenctrl.h>
> +
> +    int install_example_claims(xc_interface *xch, uint32_t domid)
> +    {
> +        const xen_domctl_memory_claim_t claims[] = {
> +            { .pages = 1024, .target = 0 },
> +            { .pages = 512, .target = XEN_DOMCTL_MEMORY_CLAIM_TARGET_HOST },
> +        };
> +        uint32_t nr_claims = sizeof(claims) / sizeof(claims[0]);
> +
> +        return xc_domain_set_memory_claims(xch, domid, claims, nr_claims);
> +    }
> +
> +The domain builder then populates the domain's physmap and completes the
> +remaining domain-build steps. It can release any outstanding claims with
> +``xc_domain_set_memory_claims(xch, domid, NULL, 0)``, including on a failed
> +build before destroying the domain. This helper does not populate or unpause
> +the domain.
> +
> +Call sequence diagram
> +---------------------
> +
> + The following sequence diagram illustrates the call flow for setting and
> + redeeming claims during a domain build:
> +
> + .. mermaid:: DOMCTL_claim_memory-seqdia.mmd
> +   :caption: Sequence diagram: Call flow for claiming memory for a domain
> +
> +Claim workflow
> +--------------
> +
> + This diagram illustrates a workflow for claiming and populating memory:
> +
> + .. mermaid:: DOMCTL_claim_memory-workflow.mmd
> +   :caption: Workflow diagram: Claiming and populating memory for a domain
> +
> +Used functions & data structures
> +--------------------------------
> +
> + This diagram illustrates the key functions and data structures involved in
> + installing claims via the set/get memory claims domctls:
> +
> + .. mermaid:: DOMCTL-claims-set-data.mmd
> +   :caption: Diagram: Function and data relationships for installing claims
> diff --git a/docs/guest-guide/index.rst b/docs/guest-guide/index.rst
> index 5455c67479..18b785432d 100644
> --- a/docs/guest-guide/index.rst
> +++ b/docs/guest-guide/index.rst
> @@ -1,7 +1,30 @@
>  .. SPDX-License-Identifier: CC-BY-4.0
>  
> -Guest documentation
> -===================
> +Guest Guide
> +===========
> +
> +Xen exposes a set of hypercalls that allow domains and toolstacks in
> +privileged contexts (such as Dom0) to request services from the hypervisor.
> +
> +Through these hypercalls, privileged domains can perform privileged operations
> +such as querying system information, memory and domain management,
> +and enabling inter-domain communication via shared memory and event channels.
> +
> +These hypercalls are documented in the following sections, grouped by their
> +functionality. Each section provides an overview of the hypercalls, their
> +parameters, and examples of how to use them.
> +
> +Hypercall API documentation
> +---------------------------
> +
> +.. toctree::
> +   :maxdepth: 2
> +
> +   dom/index
> +   mem/index
> +
> +Hypercall ABI documentation
> +---------------------------
>  
>  .. toctree::
>     :maxdepth: 2
> diff --git a/docs/guest-guide/mem/XENMEM_claim_pages.rst b/docs/guest-guide/mem/XENMEM_claim_pages.rst
> new file mode 100644
> index 0000000000..5dde3fe221
> --- /dev/null
> +++ b/docs/guest-guide/mem/XENMEM_claim_pages.rst
> @@ -0,0 +1,92 @@
> +.. SPDX-License-Identifier: CC-BY-4.0
> +.. _XENMEM_claim_pages:
> +
> +XENMEM_claim_pages
> +******************
> +
> + .. note:: This legacy API remains available for compatibility.
> +    Use :c:expr:`XEN_DOMCTL_set_memory_claims` and
> +    :c:expr:`XEN_DOMCTL_get_memory_claims` for new code.
> +
> + .. c:macro:: XENMEM_claim_pages
> +
> +   Hypercall command for installing legacy claims.
> +
> +   :ref:`designs/claims/installation:Legacy claim installation` describes
> +   the API for installing legacy claims via this hypercall command.
> +
> +   It passes a final total-page target via
> +   :c:member:`xen_memory_reservation.nr_extents` and the target domain ID via
> +   :c:member:`xen_memory_reservation.domid`. Xen subtracts pages already
> +   allocated to the domain to obtain the new host-wide outstanding claim.
> +   A nonzero target must exceed the domain's current total and must not
> +   exceed ``max_pages``; the domain must have no outstanding claims.
> +
> +   A zero target releases all outstanding claims, including per-node claims.
> +   Unlike the new domctls, this legacy path does not require an unfinished
> +   creation phase. Dummy XSM requires control-domain privilege; FLASK checks
> +   ``domain2:setclaim``. LLC coloring rejects the legacy operation,
> +   including release, with ``EOPNOTSUPP``.
> +
> +Data structure for the hypercall command for installing legacy claims:
> +
> + .. c:struct:: xen_memory_reservation
> +
> +   Structure for passing claim requests to the hypervisor via
> +   :c:macro:`XENMEM_claim_pages` and other memory :term:`hypercalls`.
> +
> +   .. code-block:: C
> +
> +      struct xen_memory_reservation {
> +           XEN_GUEST_HANDLE(xen_pfn_t) extent_start;
> +           xen_ulong_t nr_extents;
> +           unsigned int extent_order;
> +           unsigned int mem_flags;
> +           domid_t domid;
> +      };
> +      typedef struct xen_memory_reservation xen_memory_reservation_t;
> +
> +   .. c:member:: xen_ulong_t nr_extents
> +
> +      For :c:macro:`XENMEM_claim_pages`, the final total-page target, not an
> +      additional outstanding-page count. Zero releases all claims.
> +
> +   .. c:member:: domid_t domid
> +
> +      Domain ID for the claim.
> +
> +   .. c:member:: unsigned int mem_flags
> +
> +      Must be zero for :c:macro:`XENMEM_claim_pages`; nonzero flags are
> +      rejected with ``EINVAL``. Use the new domctls for per-node claims.
> +
> +   .. c:member:: unsigned int extent_order
> +
> +      Must be zero for :c:macro:`XENMEM_claim_pages`.
> +
> +   The ``extent_start`` guest handle must be null for
> +   :c:macro:`XENMEM_claim_pages`. A non-null handle is rejected even though
> +   the operation does not transfer page-frame IDs.
> +
> +See :ref:`designs/claims/installation:Legacy claim installation` for details.
> +
> +API example using libxenctrl
> +----------------------------
> +
> +The helper below installs a host-wide claim for a domain build. Its argument
> +is the final total-page target, not the number of additional pages to claim.
> +
> + .. code-block:: C
> +
> +  #include <xenctrl.h>
> +
> +  int claim_for_domain_build(xc_interface *xch, uint32_t domid,
> +                      unsigned long total_pages)
> +  {
> +     return xc_domain_claim_pages(xch, domid, total_pages);
> +  }
> +
> +The domain builder must populate the physmap and complete the remaining
> +domain-build steps separately. It can clear outstanding claims with
> +``xc_domain_claim_pages(xch, domid, 0)``, including on a failed build before
> +destroying the domain. Unpausing alone is not a complete domain build.
> diff --git a/docs/guest-guide/mem/index.rst b/docs/guest-guide/mem/index.rst
> new file mode 100644
> index 0000000000..210e661a1e
> --- /dev/null
> +++ b/docs/guest-guide/mem/index.rst
> @@ -0,0 +1,12 @@
> +.. SPDX-License-Identifier: CC-BY-4.0
> +
> +Memory Management
> +-----------------
> +
> +The memory-operation hypercall uses ``XENMEM_*`` commands for memory
> +management.
> +
> +.. toctree::
> +   :maxdepth: 1
> +
> +   XENMEM_claim_pages
> 
> -- 
> 2.43.0
> 
> 
> 
--8323329-1955096862-1797990071=:287239--


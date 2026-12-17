Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7323A606A31D
	for <xen-devel@archiver.kernel.org>; Thu, 17 Dec 2026 02:23:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cLU4f71G
Received: from list by lists.xenproject.org with outflank-mailman.1535825.1716448 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xe19U-0001g4-Tk; Thu, 17 Dec 2026 02:23:28 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1535825.1716448; Thu, 17 Dec 2026 02:23:28 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xe19U-0001fx-QQ; Thu, 17 Dec 2026 02:23:28 +0000
Received: by outflank-mailman (input) for mailman id 1535825;
 Thu, 17 Dec 2026 02:23:27 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <sstabellini@kernel.org>) id 1xe19T-0001fp-2Y
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 02:23:27 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xe19S-005RPS-Fm
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 03:23:26 +0100
Received: from [10.42.69.8] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b234756-bab6-0a2a0a5309dd-0a2a4508b632-32
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 03:23:26 +0100
Received: from [172.105.4.254] (helo=tor.source.kernel.org)
 by tlsNG-c1860d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b23479d-f659-0a2a45080019-ac6904fee780-3
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 03:23:26 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 8CF6160CF5;
 Thu, 17 Dec 2026 02:23:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6E2221F00936;
 Thu, 17 Dec 2026 02:23:22 +0000 (UTC)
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
	s=k20260515; t=1797474204;
	bh=xGHgTpEv3yvKLGHqHJ2E1CqhGpgPOLDNURZtS8jfk9w=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=cLU4f71GIUPC4/m+f6YwhvHekAAtqLJdu+jQT32arrbQdQKuGpb6TOC/UDMxFFAf9
	 At+ufois4/lEWZ0bM32mHqWXxjst5uLFmqWiJtOIYIgRjzdVkwTppvo4yOd6SIpcxW
	 7zZjqNd53yaIJodNIcWqqjgiLKG5dZR5UMGBazjivzzTX55P8tQIKugrpyW6xU4Rn7
	 085Mxz6K7qo7L4SoMqalMYI/6DCeL1VKWed1wAbjDLBvUBaZpm0v5CPOJJpBZ831s7
	 It5BgFfjjEW9X71Lt4+3s00+dh0AIebAxwdsFZIJumTYIWqxbywF0suuRDY5tGNQNc
	 qXCX2e3Cpkg3A==
Date: Wed, 16 Dec 2026 18:23:21 -0800 (PST)
From: Stefano Stabellini <sstabellini@kernel.org>
To: Bernhard Kaindl <xen-devel@bernhard.kaindl.dev>
cc: xen-devel@lists.xenproject.org, Andrew Cooper <andrew.cooper3@citrix.com>, 
    Anthony PERARD <anthony.perard@vates.tech>, 
    Baptiste Le Duc <baptiste.le-duc@vates.tech>, 
    Michal Orzel <michal.orzel@amd.com>, Jan Beulich <jbeulich@suse.com>, 
    Julien Grall <julien@xen.org>, 
    =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>, 
    Stefano Stabellini <sstabellini@kernel.org>, 
    "Daniel P. Smith" <dpsmith@apertussolutions.com>, 
    Bernhard Kaindl <bernhard.kaindl@citrix.com>
Subject: Re: [PATCH 8/8] docs: Add code review results for NUMA memory
 claims
In-Reply-To: <20261216-claims-docs-v8-v1-8-1bd2471c83f7@bernhard.kaindl.dev>
Message-ID: <ab87a58a-b872-1391-8be1-78e8be008265@kernel.org>
References: <20261216-claims-docs-v8-v1-0-1bd2471c83f7@bernhard.kaindl.dev> <20261216-claims-docs-v8-v1-8-1bd2471c83f7@bernhard.kaindl.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="8323329-1676404868-1797474204=:2370451"
X-purgate-ID: tlsNG-c1860d/1797474206-CF75B87B-D504CA99/0/0
X-purgate-type: clean
X-purgate-size: 51520
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

  This message is in MIME format.  The first part should be readable text,
  while the remaining parts are likely unreadable without MIME-aware tools.

--8323329-1676404868-1797474204=:2370451
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8BIT

On Wed, 16 Dec 2026, Bernhard Kaindl wrote:
> From: Bernhard Kaindl <bernhard.kaindl@citrix.com>
> 
> Add a review summary by Mistral Vibe-Mistral Medium 3.5-High
> and cumulative review results of all used agents.
 
This is better suited for the cover letter, I  don't think we want to
commit this to the tree.


> Assisted-by: Copilot:claude-opus-5-5 # review results
> Assisted-by: Copilot:gpt-6.2-astra, Copilot:gpt-6.2-sol # review results
> Assisted-by: Vibe:Mistral-Medium-3.5 # review results
> Signed-off-by: Bernhard Kaindl <xen-devel@bernhard.kaindl.dev>
> ---
>  .../claims/code-review/01-protect-node-claims.rst  |  59 ++++++++
>  .../claims/code-review/02-release-node-claims.rst  |  96 +++++++++++++
>  .../claims/code-review/03-redeem-numa-claims.rst   | 159 +++++++++++++++++++++
>  .../claims/code-review/04-set-claim-entries.rst    |  93 ++++++++++++
>  .../code-review/05-domctl-set-memory-claims.rst    |  38 +++++
>  .../code-review/06-libxc-set-memory-claims.rst     |  36 +++++
>  .../code-review/07-domctl-get-memory-claims.rst    |  86 +++++++++++
>  .../code-review/08-libxc-get-memory-claims.rst     |  71 +++++++++
>  .../Mistral-Medium-3.5/01-protect-node-claims.md   |  31 ++++
>  .../Mistral-Medium-3.5/02-release-node-claims.md   |  42 ++++++
>  .../Mistral-Medium-3.5/04-set-claim-entries.md     |  41 ++++++
>  .../Mistral-Medium-3.5/05-add-domctl-set.md        |  47 ++++++
>  .../Mistral-Medium-3.5/06-libxc-set.md             |  55 +++++++
>  .../Mistral-Medium-3.5/07-add-domctl-get.md        |  87 +++++++++++
>  .../Mistral-Medium-3.5/08-libxc-get.md             |  63 ++++++++
>  .../Mistral-Vibe/Mistral-Medium-3.5/index.md       | 144 +++++++++++++++++++
>  docs/designs/claims/code-review/index.rst          |  27 ++++
>  docs/designs/claims/index.rst                      |   1 +
>  18 files changed, 1176 insertions(+)
> 
> diff --git a/docs/designs/claims/code-review/01-protect-node-claims.rst b/docs/designs/claims/code-review/01-protect-node-claims.rst
> new file mode 100644
> index 0000000000..c7a80893a6
> --- /dev/null
> +++ b/docs/designs/claims/code-review/01-protect-node-claims.rst
> @@ -0,0 +1,59 @@
> +Patch 1: Protect per-node claims
> +================================
> +
> +With per-node claims installed, ensure that allocations respect
> +the per-node claims.
> +
> +The changes are:
> +
> +- Use the unclaimed amount of memory as the node's available capacity.
> +- If the node's total available capacity is below the request, skip
> +  the node.
> +
> +While the changes apply also when no per-node claims are installed,
> +in this case, the existing per-zone check of the node would already
> +have skipped the node after needlessly checking all zones, so the
> +per-node check avoids this overhead when the memory of that node
> +is below the allocation request.
> +
> +No functional change when no per-node claims are installed.
> +
> +.. mdinclude:: Mistral-Vibe/Mistral-Medium-3.5/01-protect-node-claims.md
> +
> +Discussion
> +----------
> +
> +As only ref-counted allocations redeem claims, only ref-counted
> +allocations get credit for the domain's claims, which mirrors the
> +existing host-wide claims boundary for ref-counted allocations.
> +
> +.. literalinclude:: /../xen/common/page_alloc.c
> +   :language: C
> +   :start-at: Start with requested node,
> +   :end-at: goto next_node;
> +   :dedent: 4
> +   :emphasize-lines: 13-18
> +
> +The goto statement in the code snippet above is used to skip to the next
> +node if the current node does not have enough available capacity to satisfy
> +the allocation request and to end the search if no suitable node is found.
> +
> +.. literalinclude:: /../xen/common/page_alloc.c
> +   :language: C
> +   :start-at: zone-- > zone_lo
> +   :end-at: nodemask_test
> +   :emphasize-lines: 4-8
> +
> +Review questions
> +----------------
> +
> +Can adding the domain's own claim overflow availability?
> +^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
> +
> +**The suspicion.** Adding ``d->claims[node]`` can look like an unchecked sum.
> +
> +**Disposition.** ``d->claims[node]`` is bounded by the node's aggregate
> +claim, ensuring that adding it back cannot overflow the available capacity
> +unless memory offlining reduces the node's available capacity below the
> +domain's claim. In this case, the per-zone checks still apply and would
> +reject the allocation unless sufficient memory is made available again.
> diff --git a/docs/designs/claims/code-review/02-release-node-claims.rst b/docs/designs/claims/code-review/02-release-node-claims.rst
> new file mode 100644
> index 0000000000..aeb100b193
> --- /dev/null
> +++ b/docs/designs/claims/code-review/02-release-node-claims.rst
> @@ -0,0 +1,96 @@
> +Patch 2: Add reset of per-node claims
> +=====================================
> +
> +.. mdinclude:: Mistral-Vibe/Mistral-Medium-3.5/02-release-node-claims.md
> +
> +Discussion
> +----------
> +
> +Code changes:
> +
> +- Add :c:member:`domain.node_claims` cached sum field
> +- Extend :c:func:`domain_set_outstanding_pages()` to release per-node claims
> +- Free claims array after dropping locks
> +
> +Add cached sum field for per-node claims
> +----------------------------------------
> +
> +Introduce :c:member:`domain.node_claims` as the cached sum of
> +the :c:member:`domain.claims` entries to avoid having to loop
> +over :c:member:`domain.claims` whenever the sum of it is needed.
> +
> +.. literalinclude:: /../xen/include/xen/sched.h
> +   :language: C
> +   :start-at: Cached sum
> +   :end-at: node_claims;
> +   :dedent: 4
> +
> +Add releasing of per-node claims
> +--------------------------------
> +
> +When :c:func:`domain_set_outstanding_pages()` is called to reset the
> +outstanding pages of a domain, it will also release the per-node claims
> +associated with that domain.
> +
> +Extend the existing reset path to remove the domain's per-node claims from
> +the sums of per-node claims before resetting the claims of the domain.
> +
> +.. literalinclude:: /../xen/common/page_alloc.c
> +   :language: C
> +   :start-at: if ( pages == 0 )
> +   :end-at: goto out;
> +   :append: }
> +   :dedent: 4
> +   :emphasize-lines: 5-21
> +
> +Note: :c:member:`domain.claims` is protected by the global
> +:c:var:`heap_lock`, so detach it while holding the lock.
> +As ``xvfree()`` can take the non-recursive :c:var:`heap_lock`,
> +free the :c:member:`domain.claims` array only after dropping
> +:c:var:`heap_lock`.
> +
> +Free claims array after dropping locks
> +--------------------------------------
> +
> +As ``xvfree()`` can take the non-recursive :c:var:`heap_lock`,
> +the claims array is freed after dropping the lock.
> +
> +.. literalinclude:: /../xen/common/page_alloc.c
> +   :language: C
> +   :start-at: yay, claim fits
> +   :end-at: return ret
> +   :append: }
> +   :emphasize-lines: 7,9
> +
> +Review questions
> +----------------
> +
> +Can an offline node retain a claim that the loop misses?
> +^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
> +
> +**The suspicion.** Iterating online nodes could skip a claim, leave the
> +cached sum nonzero, or free an array whose entries remain accounted.
> +
> +**Disposition.** Offlining NUMA nodes is not implemented in Xen,
> +so the loop can only miss nodes that were never online, so no claim
> +can be left behind.
> +
> +When offlining is eventually implemented, the code that offlines
> +a node will need to properly release any claims associated with
> +that node to maintain consistency.
> +
> +Why not free the ``d->claims`` array while holding the accounting locks?
> +^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
> +
> +**The suspicion.** Detaching and freeing in different regions can look
> +like an unnecessary lifetime gap.
> +
> +**Disposition.** The protected detachment removes the shared pointer
> +before the storage is freed. ``xvfree()`` can reach a heap-free path that
> +acquires ``heap_lock`` itself, so freeing under that lock risks recursion.
> +
> +.. literalinclude:: /../xen/common/page_alloc.c
> +   :language: C
> +   :start-at: Detach d->claims;
> +   :end-at: xvfree(old_claims);
> +   :emphasize-lines: 1-3,43,45
> diff --git a/docs/designs/claims/code-review/03-redeem-numa-claims.rst b/docs/designs/claims/code-review/03-redeem-numa-claims.rst
> new file mode 100644
> index 0000000000..fafdde31c4
> --- /dev/null
> +++ b/docs/designs/claims/code-review/03-redeem-numa-claims.rst
> @@ -0,0 +1,159 @@
> +Patch 3: Redeem per-node claims
> +===============================
> +
> +When allocating pages to a domain, the increase of
> +:c:func:`domain_tot_pages` must be compensated by a matching reduction in
> +claims to ensure :c:member:`domain.max_pages` is not exceeded. This is
> +called redeeming claims.
> +
> +With per-node claims added, redeeming claims must consider the node
> +of the allocation, the host-wide claim, and, because per-node claims
> +do not steer allocations to claimed nodes, a domain's other claims.
> +
> +Review report by Mistral Medium 3.5
> +-----------------------------------
> +**Status: ✅ APPROVED**
> +
> +All changes in this commit are technically correct and well-documented.
> +
> +New Functions added:
> +
> +- :c:func:`domain_redeem_node_claim`
> +
> +  -  Redeems up to ``@pages`` from a specific node’s claim
> +  -  Returns pages actually redeemed
> +  -  Validates invariants with ``ASSERT``
> +  -  Correctly updates all counters
> +
> +- :c:func:`domain_redeem_host_claim`
> +
> +  -  Redeems up to ``@pages`` from host-wide claim
> +  -  Returns pages actually redeemed
> +  -  Correctly calculates host claim portion
> +  -  Updates counters appropriately
> +
> +- :c:func:`domain_redeem_other_node_claims`
> +
> +  - Redeems exactly ``@pages`` from nodes other than ``@node``
> +  - Uses assertion to ensure all pages are redeemed
> +  - Iterates through online nodes
> +
> +Discussion
> +----------
> +
> +Redeem the claims in this order:
> +
> +1. Redeem the claim from the domain's claim on the node of the
> +   allocated pages, as far as possible.
> +2. Redeem any remainder from the domain's host-wide claim.
> +3. Redeem any final remainder from the domain's claims on other
> +   nodes, keeping allocated pages plus claims within
> +   :c:member:`domain.max_pages`.
> +
> +.. literalinclude:: /../xen/common/page_alloc.c
> +   :language: C
> +   :start-at: unsigned long outstanding = min
> +   :end-at: domain_redeem_other_node_claims(d, node, outstanding);
> +   :dedent: 8
> +   :emphasize-lines: 6,12-13
> +
> +Existing host-wide redemption behavior is preserved unchanged.
> +
> +Review questions
> +----------------
> +
> +Is there a window between redeeming claims and assigning pages to the domain?
> +~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> +
> +**The suspicion.** This code redeems claims before the allocated pages
> +are assigned to the domain. Isn't there a risk of redeeming claims for
> +pages that might fail to be assigned to the domain?
> +
> +**Disposition.**
> +Yes, this pre-existing comment before redeeming claims acknowledges it
> +and clarifies that Xen maintainers consider redeeming the allocation before
> +the pages are actually assigned to the domain as not a problem:
> +
> +.. literalinclude:: /../xen/common/page_alloc.c
> +   :language: C
> +   :start-at: if ( d && d
> +   :end-at: }
> +   :emphasize-lines: 12-16
> +
> +.. _claiming-and-page-assignment:
> +
> +How does claiming interact with page assignment?
> +~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> +
> +**The suspicion.** As there is a window between redeeming claims and actually
> +assigning pages to the domain, there could be a risk of race conditions.
> +
> +**Disposition.**
> +Yes, this is an inherent design property of Xen's page allocator, stemming
> +from deferring assignment of pages to a domain until after the allocation
> +itself, in the case of deferred scrubbing of the allocated pages, this
> +assignment happens only after deferred scrubbing has completed.
> +
> +The domain builder is responsible for ensuring that it does not cause race
> +conditions to occur. Failure to do so does not compromise the integrity of
> +the domain's page allocation itself.
> +
> +.. literalinclude:: /../xen/common/page_alloc.c
> +   :language: C
> +   :start-at: int assign_pages
> +   :end-at: nrspin_lock
> +   :emphasize-lines: 10
> +
> +Inside the case for ref-counted page assignment:
> +
> +.. literalinclude:: /../xen/common/page_alloc.c
> +   :language: C
> +   :start-at: unsigned int tot_pages = domain_tot_pages(d);
> +   :end-at: rc = -E2BIG;
> +   :emphasize-lines: 3,11
> +
> +
> +1. Race conditions related to the timing of claim redemption and page
> +   assignment. As allocation happens under a different lock, there is
> +   a window where claims have been redeemed but pages have not yet been
> +   assigned to the domain. Due to the individual locks, it is possible
> +   for other threads to observe the domain in an intermediate state where
> +   claims have been redeemed but pages have not yet been assigned.
> +   When assigning pages, :c:member:`domain.max_pages` is used to ensure that
> +   the domain does not exceed its allocated capacity. It is the responsibility
> +   of the domain builder to ensure that the assignment of pages respects
> +   the limit set by :c:member:`domain.max_pages`. Failure to do so only
> +   affects the domain builder's ability to assign pages correctly, but it
> +   does not compromise the integrity of the domain's page allocation itself.
> +2. Likewise, the window between allocation and assignment which does not
> +   carry a lock affects the checks for installing claims for the domain.
> +   Within the window, claims installation sees the reduction of free memory
> +   from the allocation, it does not see the actual assignment of pages to
> +   the claims installation exceed :c:member:`domain.max_pages` by the number
> +   of pages within the window between allocation and assignment. Building
> +   a domain is a privileged operation, and it is the responsibility of the
> +   domain builder install the claims before allocating pages to the domain.
> +
> +
> +The domain builders avoid race conditions using the following steps:
> +
> +1. They set :c:member:`domain.max_pages` to a value that accommodates the
> +   total number of pages the domain needs.
> +2. They ensure that claims cover the pages they intend to allocate for the
> +   domain to populate its :term:`physmap`.
> +
> +   .. literalinclude:: /../tools/libs/guest/xg_dom_x86.c
> +      :language: C
> +      :start-at: Try to claim pages
> +      :end-at: target_pages
> +      :dedent: 4
> +      :emphasize-lines: 1-4
> +
> +3. They start to redeem claims only after completing these steps.
> +
> +   .. literalinclude:: /../tools/libs/guest/xg_dom_x86.c
> +      :language: C
> +      :start-at: Allocate memory for HVM
> +      :end-at: memflags,
> +      :dedent: 4
> +      :emphasize-lines: 14
> \ No newline at end of file
> diff --git a/docs/designs/claims/code-review/04-set-claim-entries.rst b/docs/designs/claims/code-review/04-set-claim-entries.rst
> new file mode 100644
> index 0000000000..8a9eb03af4
> --- /dev/null
> +++ b/docs/designs/claims/code-review/04-set-claim-entries.rst
> @@ -0,0 +1,93 @@
> +Patch 4: Add :c:func:`domain_set_claims` for new claim requests
> +===============================================================
> +
> +.. mdinclude:: Mistral-Vibe/Mistral-Medium-3.5/04-set-claim-entries.md
> +
> +Discussion
> +----------
> +
> +Introduce functions validating and installing new claim requests.
> +
> +1. Validation: validate the request's entries and the domain's limit.
> +2. Admission: check sufficient host and node capacity for the request.
> +3. Installation: install all claim counters atomically.
> +
> +:c:func:`domain_validate_claim_request`
> +---------------------------------------
> +
> +Performs validation:
> +validate the request's entries and the domain's limit.
> +
> +- Validate all entries of the request
> +- Check for duplicates
> +- Bound check against max_pages
> +- Reject invalid targets
> +- Return appropriate error codes
> +
> +Validation rejects requests exceeding :c:member:`domain.max_pages` and
> +other invalid requests while holding :c:member:`domain.page_alloc_lock`.
> +
> +:c:func:`check_memory_for_claim_request`
> +----------------------------------------
> +
> +Performs admission:
> +check sufficient host and node capacity for the request.
> +
> +- Check host-wide capacity
> +- Check per-node capacity
> +- Protected by heap_lock
> +
> +Admission checks capacity under the global :c:var:`heap_lock`:
> +
> +.. literalinclude:: /../xen/common/page_alloc.c
> +	:language: C
> +	:start-at: claims can be satisfied
> +	:end-at: }
> +        :emphasize-lines: 4-8,10-13,23-26
> +
> +:c:func:`domain_install_claims`
> +-------------------------------
> +
> +Performs installation:
> +install all claim counters atomically.
> +
> +- Install all claims atomically
> +- Update all counters
> +- Protected by heap_lock
> +- Return old claims array for caller to free
> +
> +Installation applies the changes to the domain and the host,
> +before both locks are released, like the existing locking does.
> +
> +.. literalinclude:: /../xen/common/page_alloc.c
> +	:language: C
> +	:start-at: static int domain_install_claims
> +	:end-at: claims = new_claims;
> +        :emphasize-lines: 9,16,20-26
> +
> +:c:func:`domain_set_claims`
> +
> +- Main entry point
> +- Coordinates validation and installation
> +- Handle memory allocation
> +- Handle errors properly
> +
> +The added functions are not yet exposed; no other changes.
> +
> +Review questions
> +----------------
> +
> +Does the page-allocation lock cover every allocation in flight?
> +^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
> +
> +**The suspicion.** Is holding :c:member:`domain.page_alloc_lock` through
> +validation and installation alone sufficient to include every allocated
> +page in :c:func:`domain_tot_pages()`?
> +
> +**Disposition.** No, by the design of the allocator, allocation starts
> +without holding :c:member:`domain.page_alloc_lock` and only acquires it
> +when reaching assignment. It is the responsibility of the domain builder
> +to account for this window by claiming pages appropriately before allocation.
> +
> +See :ref:`claiming-and-page-assignment` for details on the interaction
> +between claiming and page assignment.
> diff --git a/docs/designs/claims/code-review/05-domctl-set-memory-claims.rst b/docs/designs/claims/code-review/05-domctl-set-memory-claims.rst
> new file mode 100644
> index 0000000000..5437e44da1
> --- /dev/null
> +++ b/docs/designs/claims/code-review/05-domctl-set-memory-claims.rst
> @@ -0,0 +1,38 @@
> +Patch 5: Expose claim installation
> +==================================
> +
> +Add the ``XEN_DOMCTL_set_memory_claims`` operation.
> +
> +The handler authorizes the operation and copies input into private storage,
> +so validation and installation use the same entries, then invokes the set
> +or release path. Under FLASK, it reuses the existing ``setclaim`` permission.
> +
> +.. mdinclude:: Mistral-Vibe/Mistral-Medium-3.5/05-add-domctl-set.md
> +
> +Discussion
> +----------
> +
> +Adds :c:func:`set_memory_claims`
> +for the ``XEN_DOMCTL_set_memory_claims`` operation. It:
> +
> +- Validates pad field is zero
> +- Handles releasing all claims of a domain if requested by calling
> +  :c:func:`domain_set_outstanding_pages` with ``@pages == 0``
> +- Rejects with ``-EOPNOTSUPP`` if LLC coloring is enabled
> +- Rejects with ``-ESRCH`` if domain is dying [1]_
> +- Rejects with ``-E2BIG`` if nr_claims exceeds ``MAX_NUMNODES + 1``
> +- Rejects with ``-EEXIST`` if domain creation is finished
> +- Allocates bounce buffer for guest array
> +- Copies from guest and validates
> +- Calls :c:func:`domain_set_claims()`
> +- Frees bounce buffer
> +
> +Code of the function:
> +
> +.. literalinclude:: /../xen/common/domctl.c
> +	:language: C
> +	:start-at: set_memory_claims
> +	:end-at: return ret
> +
> +.. [1] The ``domctl`` lock serializes installation with domain
> +   destruction and finishing domain creation.
> \ No newline at end of file
> diff --git a/docs/designs/claims/code-review/06-libxc-set-memory-claims.rst b/docs/designs/claims/code-review/06-libxc-set-memory-claims.rst
> new file mode 100644
> index 0000000000..2b549d5eb3
> --- /dev/null
> +++ b/docs/designs/claims/code-review/06-libxc-set-memory-claims.rst
> @@ -0,0 +1,36 @@
> +Patch 6: Add the libxc set wrapper
> +==================================
> +
> +Expose claim request installation and claims release to C toolstacks.
> +
> +.. mdinclude:: Mistral-Vibe/Mistral-Medium-3.5/06-libxc-set.md
> +
> +Discussion
> +----------
> +
> +The wrapper prepares an input-only bounce buffer, initializes a set domctl,
> +performs the call and releases temporary storage.
> +
> +.. literalinclude:: /../tools/libs/ctrl/xc_domain.c
> +	:language: C
> +	:start-at: xc_domain_set_memory_claims
> +	:end-at: return ret
> +        :append: }
> +
> +Passing a ``NULL`` claims pointer and zero count releases claims without an
> +array buffer. For installation, the caller supplies the claim request.
> +
> +Review questions
> +----------------
> +
> +Should the wrapper add a bespoke multiplication-overflow check?
> +^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
> +
> +**The suspicion.** ``sizeof(*claims) * nr_claims`` can wrap on 32-bit
> +tools when given a fabricated enormous count.
> +
> +**Disposition.** Like other libxc array wrappers, this function expects a
> +valid array containing the stated number of entries. An array large enough
> +to overflow the byte count cannot fit in a 32-bit address space. Xen also
> +rejects requests exceeding its entry limit before copying entries. The
> +wrapper follows the existing libxc caller-buffer convention.
> diff --git a/docs/designs/claims/code-review/07-domctl-get-memory-claims.rst b/docs/designs/claims/code-review/07-domctl-get-memory-claims.rst
> new file mode 100644
> index 0000000000..85019c88b7
> --- /dev/null
> +++ b/docs/designs/claims/code-review/07-domctl-get-memory-claims.rst
> @@ -0,0 +1,86 @@
> +Patch 7: Expose a claims snapshot
> +=================================
> +
> +Report a domain's nonzero host-wide and per-node claims.
> +
> +.. mdinclude:: Mistral-Vibe/Mistral-Medium-3.5/07-add-domctl-get.md
> +
> +Discussion
> +----------
> +
> +The handler takes a private snapshot under :c:var:`heap_lock` and copies it
> +to the guest after unlocking. Bypass the domctl lock while retaining
> +domain lifetime protection. Insufficient capacity returns ``ENOBUFS`` and
> +the required count without copying entries.
> +
> +.. literalinclude:: /../xen/common/domctl.c
> +	:language: C
> +	:start-at: get_memory_claims
> +	:end-at: return ret
> +        :append: }
> +        :emphasize-lines: 14-15,19-22
> +
> +The caller can query the required count with zero capacity and then
> +allocate an array. Claims may change between calls, so the next call can
> +still return ``ENOBUFS`` with a different required count.
> +
> +Under FLASK, reuse the existing ``getdomaininfo`` permission:
> +``XEN_DOMCTL_getdomaininfo`` already exposes the aggregate claim count in
> +``outstanding_pages``; this operation reports the claims by target.
> +
> +Review questions
> +----------------
> +
> +Can get race with releasing claims?
> +^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
> +
> +**The suspicion.** Could the get operation not holding the ``domctl``
> +race with a concurrent claims release or domain destruction?
> +
> +**Disposition.** The reader copies values into separately owned storage
> +under ``heap_lock``. Writers detach under that same lock and free only
> +afterwards; no claims-array pointer escapes into guest copying. RCU keeps
> +the domain alive. The result may become stale, but this path does not use
> +a dangling array pointer.
> +
> +.. literalinclude:: /../xen/common/page_alloc.c
> +	:language: C
> +	:start-at: int domain_get_claims(
> +	:end-at: return count <= capacity
> +        :append: }
> +        :emphasize-lines: 7-8,41
> +
> +Does FLASK permission reuse import xenstore's dummy-XSM exception?
> +^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
> +
> +**The suspicion.** Reusing ``getdomaininfo`` could appear to give the new
> +domctl the same xenstore exception as the existing domain-info operation.
> +
> +**Disposition.** Only FLASK reuses its existing ``getdomaininfo``
> +permission. Dummy XSM follows ``xsm_domctl(XSM_PRIV, ...)``; the separate
> +domain-info ``XSM_XS_PRIV`` dispatch is not reused.
> +
> +The get operation reaches the same privileged authorization check as set,
> +then returns without acquiring the domctl lock:
> +
> +.. literalinclude:: /../xen/common/domctl.c
> +	:language: C
> +	:start-at: XEN_DOMCTL_get_memory_claims
> +	:end-at: goto domctl_out_unlock_rcuonly;
> +	:dedent: 4
> +
> +Does a guest-copy failure guarantee unchanged outputs?
> +^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
> +
> +**The suspicion.** Copying entries only after a successful snapshot could
> +be read as preserving all guest buffers and the original count on error.
> +
> +**Disposition.** Raw guest copies can fault after partial output. The
> +final domctl copy itself can replace success or ``ENOBUFS`` with ``EFAULT``
> +after a partial count copy. The later libxc wrapper's suppression of
> +claims-array copy-back is a separate guarantee.
> +
> +.. literalinclude:: /../xen/common/domctl.c
> +	:language: C
> +	:start-at: domctl_out_unlock_rcuonly:
> +	:end-at: ret = -EFAULT;
> \ No newline at end of file
> diff --git a/docs/designs/claims/code-review/08-libxc-get-memory-claims.rst b/docs/designs/claims/code-review/08-libxc-get-memory-claims.rst
> new file mode 100644
> index 0000000000..35948e2041
> --- /dev/null
> +++ b/docs/designs/claims/code-review/08-libxc-get-memory-claims.rst
> @@ -0,0 +1,71 @@
> +Patch 8: Add the libxc get wrapper
> +==================================
> +
> +Add a libxenctrl wrapper for ``XEN_DOMCTL_get_memory_claims`` so toolstack
> +code and tests can read a domain's host-wide claim and per-node claims.
> +
> +.. mdinclude:: Mistral-Vibe/Mistral-Medium-3.5/08-libxc-get.md
> +
> +Discussion
> +----------
> +
> +If the capacity in ``*nr_claims`` is too small, fail with ``ENOBUFS`` without
> +writing any claims, and set ``*nr_claims`` to the number of claims needed.
> +
> +.. literalinclude:: /../tools/libs/ctrl/xc_domain.c
> +	:language: C
> +	:start-at: xc_domain_get_memory_claims
> +	:end-at: return ret
> +        :append: }
> +
> +A NULL array with zero capacity queries the count without a claims bounce
> +buffer. It succeeds with count zero when no claims remain, or returns
> +``ENOBUFS`` with the required count otherwise.
> +
> +Review questions
> +----------------
> +
> +Does shrinking the bounce size lose the original allocation size?
> +^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
> +
> +**The suspicion.** Setting ``HYPERCALL_BOUNCE_SET_SIZE()`` to the returned
> +length, or zero on failure, could seem to prevent correct buffer freeing.
> +
> +**Disposition.** This size controls the final ``memcpy()`` only.
> +``xencall_free_buffer()`` recovers the original page count from allocation
> +metadata. Without shrinking, a short successful result could overwrite
> +unused caller capacity with the zero-filled tail; a failed call could
> +copy zero or partial bounce contents over the array.
> +
> +The bounce post-processing uses the current size for copying, then frees
> +the buffer separately:
> +
> +.. literalinclude:: /../tools/libs/ctrl/xc_hcall_buf.c
> +	:language: C
> +	:start-at: if ( b->dir == XC_HYPERCALL_BUFFER_BOUNCE_OUT
> +	:end-at: xc__hypercall_buffer_free(xch, b);
> +	:dedent: 4
> +
> +The underlying free operation recovers the allocation size from its header:
> +
> +.. literalinclude:: /../tools/libs/call/buffer.c
> +	:language: C
> +	:start-at: void xencall_free_buffer(
> +	:end-at: xencall_free_buffer_pages(xcall, hdr, hdr->nr_pages);
> +
> +Does every failure preserve the original output count?
> +^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
> +
> +**The suspicion.** Preserving the claims array on failure could imply that
> +all outputs, including capacity, retain their input values.
> +
> +**Disposition.** The array and domctl use separate bounce paths. The final
> +domctl copy can fault after partially updating the count. The wrapper
> +still suppresses entries on failure because its error branch selects zero
> +without using that count as a copy length.
> +
> +.. literalinclude:: /../tools/libs/ctrl/xc_domain.c
> +	:language: C
> +	:start-at: *nr_claims = domctl.u.memory_claims.nr_claims;
> +	:end-at: HYPERCALL_BOUNCE_SET_SIZE(claims,
> +	:dedent: 4
> \ No newline at end of file
> diff --git a/docs/designs/claims/code-review/Mistral-Vibe/Mistral-Medium-3.5/01-protect-node-claims.md b/docs/designs/claims/code-review/Mistral-Vibe/Mistral-Medium-3.5/01-protect-node-claims.md
> new file mode 100644
> index 0000000000..7bf052c7dc
> --- /dev/null
> +++ b/docs/designs/claims/code-review/Mistral-Vibe/Mistral-Medium-3.5/01-protect-node-claims.md
> @@ -0,0 +1,31 @@
> +## Review report by Mistral Medium 3.5
> +### xen/common/page_alloc.c:911-920
> +
> +**Per-node claim checking logic is correct**
> +
> +The code:
> +```c
> +/* Offlining can reduce free pages below outstanding claims. */
> +unsigned long available =
> +    node_avail_pages[node] > node_claimed_pages[node]
> +    ? node_avail_pages[node] - node_claimed_pages[node]
> +    : 0;
> +
> +/* Ref-counted allocations may use the domain's per-node claim. */
> +if ( d && !(memflags & MEMF_no_refcount) && d->claims )
> +    available += d->claims[node];
> +
> +if ( available < request )
> +    goto next_node;
> +```
> +
> +- Comment is clear and accurate
> +- Ternary expression correctly clamps at zero
> +- Ref-counted allocation handling is correct
> +- Skip logic is correct
> +
> +## Summary
> +
> +**Status: ✅ APPROVED**
> +
> +All changes in this commit are technically correct and follow Xen coding style. No issues found.
> diff --git a/docs/designs/claims/code-review/Mistral-Vibe/Mistral-Medium-3.5/02-release-node-claims.md b/docs/designs/claims/code-review/Mistral-Vibe/Mistral-Medium-3.5/02-release-node-claims.md
> new file mode 100644
> index 0000000000..439b7982dc
> --- /dev/null
> +++ b/docs/designs/claims/code-review/Mistral-Vibe/Mistral-Medium-3.5/02-release-node-claims.md
> @@ -0,0 +1,42 @@
> +## Review report by Mistral Medium 3.5
> +### xen/common/page_alloc.c:531-533
> +
> +**Lock comment updated**
> +
> +Extended to include the new fields:
> +```c
> +/*
> + * Two locks are needed here:
> + *  - d->page_alloc_lock: protects accesses to d->{tot,max,extra}_pages.
> + *  - heap_lock: protects accesses to d->outstanding_pages,
> + *    d->node_claims, d->claims[], total_avail_pages, outstanding_claims,
> + *    and node_claimed_pages[].
> + */
> +```
> +
> +This is comprehensive and accurate.
> +
> +### xen/common/page_alloc.c:823-840
> +
> +**Per-node claim release logic**
> +
> +The code releases per-node claims by:
> +1. Iterating through all online nodes
> +2. Subtracting each node's claim from global counters
> +3. Detaching and freeing the claims array
> +
> +### xen/common/page_alloc.c:843
> +
> +**Deferred free after unlock**
> +
> +```c
> +xvfree(old_claims);
> +```
> +
> +Correctly placed after unlocking because xvfree can take heap_lock.
> +
> +## Summary
> +
> +**Status: ✅ APPROVED**
> +
> +All changes in this commit are technically correct.
> diff --git a/docs/designs/claims/code-review/Mistral-Vibe/Mistral-Medium-3.5/04-set-claim-entries.md b/docs/designs/claims/code-review/Mistral-Vibe/Mistral-Medium-3.5/04-set-claim-entries.md
> new file mode 100644
> index 0000000000..4d01b0604d
> --- /dev/null
> +++ b/docs/designs/claims/code-review/Mistral-Vibe/Mistral-Medium-3.5/04-set-claim-entries.md
> @@ -0,0 +1,41 @@
> +## Review report by Mistral Medium 3.5
> +
> +### xen/include/public/domctl.h
> +
> +**Constant definition**
> +
> +`XEN_DOMCTL_MEMORY_CLAIM_TARGET_HOST` defined as `0x80000000U`
> +- Correctly placed outside struct declaration and well-documented
> +- Reserves bit 31 for special targets
> +
> +### xen/common/page_alloc.c
> +
> +**domain_validate_claim_request()**
> +- Validates all entries
> +- Checks for duplicates
> +- Bounds checks against max_pages
> +- Rejects invalid targets
> +- Returns appropriate error codes
> +
> +**check_memory_for_claim_request()**
> +- Checks host-wide capacity
> +- Checks per-node capacity
> +- Protected by heap_lock
> +
> +**domain_install_claims()**
> +- Installs all claims atomically
> +- Updates all counters
> +- Protected by heap_lock
> +- Returns old claims array for caller to free
> +
> +**domain_set_claims()**
> +- Main entry point
> +- Coordinates validation and installation
> +- Handles memory allocation
> +- Proper error handling
> +
> +## Summary
> +
> +**Status: ✅ APPROVED**
> +
> +All changes in this commit are technically correct and well-structured. No issues found.
> diff --git a/docs/designs/claims/code-review/Mistral-Vibe/Mistral-Medium-3.5/05-add-domctl-set.md b/docs/designs/claims/code-review/Mistral-Vibe/Mistral-Medium-3.5/05-add-domctl-set.md
> new file mode 100644
> index 0000000000..37d5085353
> --- /dev/null
> +++ b/docs/designs/claims/code-review/Mistral-Vibe/Mistral-Medium-3.5/05-add-domctl-set.md
> @@ -0,0 +1,47 @@
> +## Review report by Mistral Medium 3.5
> +### xen/xsm/flask/policy/access_vectors
> +
> +**XSM policy updated correctly**
> +
> +The commit updates the comment for the `setclaim` permission to include `XEN_DOMCTL_set_memory_claims`:
> +```ini
> +# XENMEM_claim_pages, XEN_DOMCTL_set_memory_claims
> +     setclaim
> +```
> +
> +This is correct and consistent with Xen's XSM policy convention.
> +
> +### xen/xsm/flask/hooks.c
> +
> +**Hook added correctly**
> +
> +The commit adds the case for `XEN_DOMCTL_set_memory_claims`:
> +```c
> +case XEN_DOMCTL_set_memory_claims:
> +    return flask_claim_pages(d);
> +```
> +
> +This reuses the existing `flask_claim_pages()` function, which is correct.
> +
> +### xen/common/domctl.c
> +
> +**Function implementation is correct**
> +
> +The `set_memory_claims()` function:
> +- Validates `pad` field is zero
> +- Handles release `(nr_claims == 0)` by calling `domain_set_outstanding_pages(d, 0)`
> +- Rejects with `-EOPNOTSUPP` if LLC coloring is enabled
> +- Rejects with `-ESRCH` if domain is dying
> +- Rejects with `-E2BIG` if nr_claims exceeds `MAX_NUMNODES + 1`
> +- Rejects with `-EEXIST` if domain creation is finished
> +- Allocates bounce buffer for guest array
> +- Copies from guest and validates
> +- Calls `domain_set_claims()`
> +- Frees bounce buffer
> +
> +All error handling is correct.
> +---
> +## Summary
> +**Status: ✅ APPROVED**
> +
> +**Code quality:** Good - no functional or style issues found in the code changes.
> diff --git a/docs/designs/claims/code-review/Mistral-Vibe/Mistral-Medium-3.5/06-libxc-set.md b/docs/designs/claims/code-review/Mistral-Vibe/Mistral-Medium-3.5/06-libxc-set.md
> new file mode 100644
> index 0000000000..c228d08eb7
> --- /dev/null
> +++ b/docs/designs/claims/code-review/Mistral-Vibe/Mistral-Medium-3.5/06-libxc-set.md
> @@ -0,0 +1,55 @@
> +## Review report by Mistral Medium 3.5
> +### tools/include/xenctrl.h
> +**Function prototype is correct**
> +
> +The prototype:
> +```c
> +/*
> + * Atomically set a domain's host-wide and per-node memory claims before
> + * its creation finishes. The domain must have no outstanding claims.
> + * Each array entry reserves pages on one NUMA node or host-wide.
> + * nr_claims == 0 releases all claims, regardless of creation state.
> + */
> +int xc_domain_set_memory_claims(xc_interface *xch, uint32_t domid,
> +                                const xen_domctl_memory_claim_t *claims,
> +                                uint32_t nr_claims);
> +```
> +
> +**The function prototype is correct**
> +
> +- Uses `const` for input pointer
> +- Parameter order is logical (xch, domid, claims, nr_claims)
> +- Return type is `int` for error codes
> +
> +**The comment of the prototype is informative and complete**
> +
> +- Purpose: set domain's host-wide and per-node memory claims
> +- Constraint: domain must have no outstanding claims
> +- Semantics: each entry reserves pages on one NUMA node or host-wide
> +- Special case: `nr_claims == 0` releases all claims
> +
> +### tools/libs/ctrl/xc_domain.c
> +**Implementation is correct**
> +
> +The function:
> +- Uses `DECLARE_HYPERCALL_BOUNCE_IN` for input-only array
> +- Checks bounce pre and post
> +- Sets up domctl with correct command, domain, nr_claims
> +- Sets guest handle correctly
> +- Calls `do_domctl()`
> +- Returns the result
> +
> +**Bounce buffer usage is appropriate**
> +
> +For input-only data, `DECLARE_HYPERCALL_BOUNCE_IN` is the correct choice.
> +
> +### CHANGELOG.md
> +
> +**Changelog entry is appropriate**
> +
> +Adds entry for per-node NUMA memory claims support, listing both set operations.
> +
> +## Summary
> +**Status: ✅ APPROVED**
> +
> +**Code quality:** Good - no functional or style issues found.
> diff --git a/docs/designs/claims/code-review/Mistral-Vibe/Mistral-Medium-3.5/07-add-domctl-get.md b/docs/designs/claims/code-review/Mistral-Vibe/Mistral-Medium-3.5/07-add-domctl-get.md
> new file mode 100644
> index 0000000000..03f2332abf
> --- /dev/null
> +++ b/docs/designs/claims/code-review/Mistral-Vibe/Mistral-Medium-3.5/07-add-domctl-get.md
> @@ -0,0 +1,87 @@
> +## Review report by Mistral Medium 3.5
> +### xen/xsm/flask/policy/access_vectors
> +**XSM policy updated correctly**
> +
> +Adds `XEN_DOMCTL_get_memory_claims` to the `getdomaininfo` permission comment:
> +```ini
> +# XEN_DOMCTL_getdomaininfo, XEN_SYSCTL_getdomaininfolist,
> +# XEN_DOMCTL_get_memory_claims
> +     getdomaininfo
> +```
> +
> +This is correct - reusing the existing getdomaininfo permission for the get operation.
> +
> +### xen/xsm/flask/hooks.c
> +**Hook added correctly**
> +
> +```c
> +case XEN_DOMCTL_get_memory_claims:
> +    return flask_getdomaininfo(d);
> +```
> +
> +Reuses `flask_getdomaininfo()` which is appropriate.
> +
> +### xen/include/xen/mm.h
> +**Function prototype added**
> +
> +```c
> +int domain_get_claims(const struct domain *d, struct claim_request *request);
> +```
> +
> +Correct placement in the "Claim handling" section.
> +
> +**Comment for nr_entries**
> +
> +The comment in `struct claim_request`:
> +```c
> +/*
> + * Set: number of entries.
> + * Get: capacity of entries[] on input, number provided/needed on output.
> + */
> +```
> +
> +This is clear.
> +
> +### xen/common/domctl.c
> +**Function implementation is correct**
> +
> +`get_memory_claims()`:
> +- Validates pad is zero
> +- Clamps nr_claims to `MAX_NUMNODES + 1`
> +- Allocates zero-initialized buffer with `xvzalloc_array`
> +- Calls `domain_get_claims()` to populate
> +- Sets `op->nr_claims` to actual count
> +- Copies to guest on success
> +- Returns appropriate error codes
> +
> +**Error handling**
> +
> +- `-EINVAL` for nonzero pad
> +- `-ENOMEM` for allocation failure
> +- `-ENOBUFS` if `capacity < count` (with `count` returned)
> +- `-EFAULT` for copy_to_guest failure
> +
> +**Copyback handling**
> +
> +The do_domctl case correctly sets `copyback = true` for success and `-ENOBUFS`.
> +
> +### xen/common/page_alloc.c
> +**`domain_get_claims()` implementation**
> +
> +The function:
> +- Takes `heap_lock`
> +- Asserts `d->outstanding_pages >= d->node_claims`
> +- Calculates `host_claim`
> +- If `host_claim` is non-zero, adds host-wide entry first
> +- Iterates through online nodes, adding non-zero claims
> +- Returns `0` if all claims fit, `-ENOBUFS` if more claims than capacity
> +
> +**Correct behavior**
> +- Returns claims in order: host-wide first, then per-node in ascending order
> +- Only returns non-zero claims
> +- Returns count in `request->nr_entries`
> +---
> +## Summary
> +**Status: ✅ APPROVED**
> +
> +**Code quality:** Good - implementation is correct and follows Xen conventions.
> diff --git a/docs/designs/claims/code-review/Mistral-Vibe/Mistral-Medium-3.5/08-libxc-get.md b/docs/designs/claims/code-review/Mistral-Vibe/Mistral-Medium-3.5/08-libxc-get.md
> new file mode 100644
> index 0000000000..937384455d
> --- /dev/null
> +++ b/docs/designs/claims/code-review/Mistral-Vibe/Mistral-Medium-3.5/08-libxc-get.md
> @@ -0,0 +1,63 @@
> +## Review report by Mistral Medium 3.5
> +### tools/include/xenctrl.h
> +**Function prototype is correct**
> +
> +```c
> +/*
> + * Get the memory claims of a domain.
> + * *nr_claims is the capacity of claims on input and the number of claims on
> + * output.  If the capacity is too small, fail with errno ENOBUFS without
> + * modifying claims.  Pass *nr_claims == 0 and claims == NULL to query the
> + * number of claims.
> + */
> +int xc_domain_get_memory_claims(xc_interface *xch, uint32_t domid,
> +                                xen_domctl_memory_claim_t *claims,
> +                                uint32_t *nr_claims);
> +```
> +
> +**Comment is comprehensive**
> +
> +The comment explains:
> +- Purpose: get memory claims of a domain
> +- `*nr_claims` semantics: capacity on input, count on output
> +- `-ENOBUFS` behavior: returns required count without modifying claims
> +- Query mode: `*nr_claims == 0` and `claims == NULL` to get count
> +
> +This is excellent documentation.
> +
> +### tools/libs/ctrl/xc_domain.c
> +**Implementation is correct**
> +
> +The function:
> +- Uses `DECLARE_HYPERCALL_BOUNCE` with `XC_HYPERCALL_BUFFER_BOUNCE_OUT` for output-only
> +- Checks bounce pre and post
> +- Sets up `domctl` with `command`, `domain` and `nr_claims`
> +- Sets guest handle
> +- Calls `do_domctl()`
> +- Updates `*nr_claims` with returned count
> +- Uses `HYPERCALL_BOUNCE_SET_SIZE` to set copy-back size based on success/failure
> +
> +**Correct bounce buffer handling**
> +
> +For output-only data, `DECLARE_HYPERCALL_BOUNCE` with `XC_HYPERCALL_BUFFER_BOUNCE_OUT` is correct.
> +
> +**Copy-back size optimization**
> +
> +```c
> +HYPERCALL_BOUNCE_SET_SIZE(claims, ret ? 0 : sizeof(*claims) * *nr_claims);
> +```
> +
> +This ensures only the actual returned entries are copied back on success, and nothing on failure. This is correct and efficient.
> +
> +**`nr_claims` handling**
> +
> +```c
> +*nr_claims = domctl.u.memory_claims.nr_claims;
> +```
> +
> +Updates the count before the bounce post, which is correct because `HYPERCALL_BOUNCE_SET_SIZE` uses the updated `*nr_claims`.
> +
> +## Summary
> +**Status: ✅ APPROVED**
> +
> +**Code quality:** Excellent - implementation is correct, well-documented, and follows best practices.
> diff --git a/docs/designs/claims/code-review/Mistral-Vibe/Mistral-Medium-3.5/index.md b/docs/designs/claims/code-review/Mistral-Vibe/Mistral-Medium-3.5/index.md
> new file mode 100644
> index 0000000000..9b56aabfa0
> --- /dev/null
> +++ b/docs/designs/claims/code-review/Mistral-Vibe/Mistral-Medium-3.5/index.md
> @@ -0,0 +1,144 @@
> +# Review Summary - Final Report
> +
> +Claude Opus and Sonnet up to 5.5, GPT models up to 6.1 Sol and
> +Mistral Vibe using Mistral Medium 3.5 completed a comprehensive
> +review of all 8 commits in the patch series implementing per-node
> +memory claims support for Xen.
> +
> +## Summary
> +Summary by Mistral Vibe using Mistral Medium 3.5
> +
> +### Commit 1: xen/mm: protect per-node claims in get_free_buddy()
> +
> +**Code changes:**
> +- Adds `d->claims` pointer to struct domain
> +- Adds `node_claimed_pages[MAX_NUMNODES]` global array
> +- Adds per-node claim checking in get_free_buddy()
> +
> +**Review:** ✅ All changes correct. Comments clear. No issues.
> +
> +### Commit 2: xen/mm: release per-node claims in domain_set_outstanding_pages()
> +
> +**Code changes:**
> +- Adds `d->node_claims` cached sum field
> +- Extends domain_set_outstanding_pages() to release per-node claims
> +- Frees claims array after dropping locks
> +
> +**Review:** ✅ All changes correct. Locking discipline proper.
> +Note: User's intended changes handle NULL safety for `d->claims`.
> +
> +### Commit 3: xen/mm: redeem per-node claims for allocations
> +
> +**Code changes:**
> +- Adds domain_redeem_node_claim()
> +- Adds domain_redeem_host_claim()
> +- Adds domain_redeem_other_node_claims()
> +- Modifies alloc_heap_pages() to redeem claims
> +
> +**Review:** ✅ All changes correct. Redemption order correct.
> +
> +### Commit 4: xen/mm: add domain_set_claims() for new claim requests
> +
> +**Code changes:**
> +- Adds XEN_DOMCTL_MEMORY_CLAIM_TARGET_HOST constant
> +- Adds xen_domctl_memory_claim struct
> +- Adds claim_request struct
> +- Adds domain_set_claims() and related functions
> +
> +**Review:** ✅ All changes correct. Define placement correct.
> +
> +### Commit 5: xen/domctl: add XEN_DOMCTL_set_memory_claims
> +
> +**Code changes:**
> +- Adds xen_domctl_memory_claims struct
> +- Adds XEN_DOMCTL_set_memory_claims operation
> +- Implements set_memory_claims() handler
> +- Updates XSM policy and hooks
> +
> +**Review:** ✅ All changes correct. Error handling comprehensive.
> +
> +### Commit 6: libxc: add xc_domain_set_memory_claims()
> +
> +**Code changes:**
> +- Adds prototype to xenctrl.h
> +- Implements wrapper in xc_domain.c
> +- Updates CHANGELOG.md
> +
> +**Review:** ✅ All changes correct. Bounce buffer usage appropriate.
> +
> +### Commit 7: xen/domctl: add XEN_DOMCTL_get_memory_claims
> +
> +**Code changes:**
> +- Updates xen_domctl_memory_claims for both set and get
> +- Adds XEN_DOMCTL_get_memory_claims operation
> +- Implements get_memory_claims() handler
> +- Adds domain_get_claims()
> +- Updates XSM policy and hooks
> +
> +**Review:** ✅ All changes correct. Struct reuse appropriate.
> +
> +### Commit 8: libxc: add xc_domain_get_memory_claims()
> +
> +**Code changes:**
> +- Adds prototype to xenctrl.h
> +- Implements wrapper in xc_domain.c
> +- Updates CHANGELOG.md
> +
> +**Review:** ✅ All changes correct. Copy-back optimization good.
> +
> +## Per-Commit Review Results
> +
> +|#|Commit|✅|
> +|-|------|-|
> +|1|[xen/mm: protect per-node claims in get_free_buddy()](01-protect-node-claims)|✅|
> +|2|[xen/mm: release per-node claims in domain_set_outstanding_pages()](2release-node-claims)|✅|
> +|3|[xen/mm: redeem per-node claims for allocations](03-redeem-numa-claims)|✅|
> +|4|[xen/mm: add domain_set_claims() for new claim requests](04-set-claim-entries)|✅|
> +|5|[xen/domctl: add XEN_DOMCTL_set_memory_claims](05-add-domctl-set)|✅|
> +|6|[libxc: add xc_domain_set_memory_claims()](06-libxc-set)|✅|
> +|7|[xen/domctl: add XEN_DOMCTL_get_memory_claims](07-add-domctl-get)|✅|
> +|8|[libxc: add xc_domain_get_memory_claims()](08-libxc-get)|✅|
> +
> +## Review Criteria Applied
> +
> +### Code Correctness
> +- ✅ Logic verified for all new functions
> +- ✅ Locking discipline correct
> +- ✅ Error handling comprehensive
> +- ✅ Edge cases handled
> +- ✅ No NULL pointer dereferences
> +- ✅ No integer overflows/underflows
> +
> +### Xen Coding Style
> +- ✅ Indentation (4 spaces, no tabs)
> +- ✅ Brace placement
> +- ✅ Line length (< 80 columns)
> +- ✅ Comment style (C-style, multi-line with leading *)
> +- ✅ Type usage (basic C types, appropriate qualifiers)
> +- ✅ Naming conventions
> +
> +### Comment Quality
> +- ✅ Comments explain "why" not "what"
> +- ✅ Comments are accurate and precise
> +- ✅ Terminology correct (domain builder, ref-counted, etc.)
> +- ✅ API documentation complete
> +
> +### Patch Hygiene
> +- ✅ Each commit is self-contained
> +- ✅ Each commit compiles independently
> +- ✅ No unrelated changes
> +- ✅ Commit messages describe the change clearly
> +
> +## Cross-Cutting Verification
> +
> +### Coding Style
> +✅ All commits follow Xen CODING_STYLE
> +
> +### Locking Discipline
> +✅ All locking correct and well-documented
> +
> +### Error Handling
> +✅ All error conditions handled appropriately
> +
> +### API Design
> +✅ All new APIs minimal, focused, and well-documented
> diff --git a/docs/designs/claims/code-review/index.rst b/docs/designs/claims/code-review/index.rst
> new file mode 100644
> index 0000000000..7ea0eee56a
> --- /dev/null
> +++ b/docs/designs/claims/code-review/index.rst
> @@ -0,0 +1,27 @@
> +Code review
> +===========
> +
> +Assisted reviews by
> +-------------------
> +
> +=============== ========================= ================
> +Harness         Model                     Efforts
> +=============== ========================= ================
> +Mistral Vibe    Mistral Medium 3.5 High   High
> +VS Code Copilot Sonnet & Opus up to 5.5   High, XHigh, Max
> +VS Code Copilot GPT Sol & Astra up to 6.2 High, XHigh, Max
> +=============== ========================= ================
> +
> +.. toctree::
> +   :caption: Combined Per-Patch Review Results
> +   :maxdepth: 1
> +
> +   01-protect-node-claims
> +   02-release-node-claims
> +   03-redeem-numa-claims
> +   04-set-claim-entries
> +   05-domctl-set-memory-claims
> +   06-libxc-set-memory-claims
> +   07-domctl-get-memory-claims
> +   08-libxc-get-memory-claims
> +   Mistral-Vibe/Mistral-Medium-3.5/index
> diff --git a/docs/designs/claims/index.rst b/docs/designs/claims/index.rst
> index a751dd327e..77927cf7f6 100644
> --- a/docs/designs/claims/index.rst
> +++ b/docs/designs/claims/index.rst
> @@ -41,6 +41,7 @@ It then covers the underlying accounting model and implementation details.
>     accounting
>     implementation
>     terminology
> +   code-review/index
>  
>  .. contents::
>      :backlinks: entry
> 
> -- 
> 2.43.0
> 
> 
> 
--8323329-1676404868-1797474204=:2370451--


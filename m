Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44395606A31D
	for <xen-devel@archiver.kernel.org>; Thu, 17 Dec 2026 01:01:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iX6bEuR+
Received: from list by lists.xenproject.org with outflank-mailman.1535673.1716384 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdzru-0002VD-NB; Thu, 17 Dec 2026 01:01:14 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1535673.1716384; Thu, 17 Dec 2026 01:01:14 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdzru-0002UV-Jf; Thu, 17 Dec 2026 01:01:14 +0000
Received: by outflank-mailman (input) for mailman id 1535673;
 Thu, 17 Dec 2026 01:01:12 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <sstabellini@kernel.org>) id 1xdzrs-0001WK-HV
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 01:01:12 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xdzrr-00Bxwu-Ue
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 02:01:11 +0100
Received: from [10.42.69.9] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b233448-8faa-0a2a0a5109dd-0a2a4509c664-32
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 02:01:11 +0100
Received: from [172.234.252.31] (helo=sea.source.kernel.org)
 by tlsNG-bad1c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b233456-be1a-0a2a45090019-aceafc1fd482-3
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 02:01:11 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 5F4444027F;
 Thu, 17 Dec 2026 01:01:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A82501F00936;
 Thu, 17 Dec 2026 01:01:07 +0000 (UTC)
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
	s=k20260515; t=1797469269;
	bh=Eo9a7GDUxRH+734tkTyKIOvYsx5gigGjf5XunjuG1HY=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=iX6bEuR+uhuRUDCfw33k4wFpr01jRwD0of+I9wSTJWoTMlFjEFl21VWIcxV2FG17e
	 p3o5CQmkQvTyzS1zkJGU//e0qMJ4rwDhXw+5dbz6R/sGsxK+sl2ep8IhkzlMroMrbG
	 4jGCEsFYnrl2eqTIbG4EURIY1lwmLfr99HyUiVJrdfyCeuczVS4khvamaQguiMQBGd
	 neM1VfPZ2MSGljohU7TRfVR1l/E/E2LAPxbQ8G5nIlrgBHWf0xGdP46D0n5ieKe0AV
	 GH9tyZHxmGGWFU8h3z6McXkSALugMg0NvswtBvbO7gGcIu1G6DMJb0D3Y5PDjI8M/z
	 mvuHvFItXAP7g==
Date: Wed, 16 Dec 2026 17:01:06 -0800 (PST)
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
Subject: Re: [PATCH 1/8] docs: Include Markdown design docs in the Sphinx
 doc site
In-Reply-To: <20261216-claims-docs-v8-v1-1-1bd2471c83f7@bernhard.kaindl.dev>
Message-ID: <8ca33dea-f6e5-b5eb-6289-86ea17db1f74@kernel.org>
References: <20261216-claims-docs-v8-v1-0-1bd2471c83f7@bernhard.kaindl.dev> <20261216-claims-docs-v8-v1-1-1bd2471c83f7@bernhard.kaindl.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
X-purgate-ID: tlsNG-bad1c0/1797469271-BFCD7034-149AB43E/0/0
X-purgate-type: clean
X-purgate-size: 9776
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 16 Dec 2026, Bernhard Kaindl wrote:
> From: Bernhard Kaindl <bernhard.kaindl@citrix.com>
> 
> Most design docs were written in Markdown. With m2r2, the Sphinx site
> gets Markdown support including alerts and mermaid diagram blocks with
> the Mermaid extension.

Mermaid only arrives in patch 5, so please drop it from this message.
The message should also mention the rename and the heading changes
below.


> The Hyperlaunch Design Documents needed rearranging.
> Rearrange them inside the Hypervisor Guide and fix the bug where one
> got the title "1 Hypervisor Design Document".
> 
> Assisted-by: Copilot:claude-sonnet, Copilot:claude-haiku # updates for v8, review

Please drop


> Signed-off-by: Bernhard Kaindl <xen-devel@bernhard.kaindl.dev>
> ---
>  .readthedocs.yaml                                     |  9 +++++----
>  docs/conf.py                                          |  8 ++++++++
>  docs/designs/index.rst                                | 19 +++++++++++++++++++
>  docs/designs/launch/hyperlaunch.rst                   |  4 ++--
>  docs/designs/launch/index.rst                         | 10 ++++++++++
>  .../{nested-svm-cpu-features.md => nested-svm.md}     |  8 +++++---
>  docs/designs/non-cooperative-migration.md             |  4 ++--
>  docs/designs/qemu-deprivilege.md                      |  7 ++++---
>  docs/hypervisor-guide/index.rst                       | 12 ++++++++++--
>  docs/index.rst                                        |  2 --
>  docs/requirements.txt                                 |  2 ++
>  11 files changed, 67 insertions(+), 18 deletions(-)
> 
> diff --git a/.readthedocs.yaml b/.readthedocs.yaml
> index d3aff7662e..edf79dc3d4 100644
> --- a/.readthedocs.yaml
> +++ b/.readthedocs.yaml
> @@ -9,10 +9,11 @@ build:
>    tools:
>      python: "latest"
>  
> -  jobs:
> -    post_install:
> -      # Instead of needing a separate requirements.txt
> -      - python -m pip install --upgrade --no-cache-dir sphinx-rtd-theme
> +python:
> +  install:
> +    # Avoids fragmentation of the dependencies across multiple files,
> +    # and makes it easier to maintain the dependencies in one place.
> +    - requirements: docs/requirements.txt
>  
>  sphinx:
>    configuration: docs/conf.py
> diff --git a/docs/conf.py b/docs/conf.py
> index 2fb8bafe65..b8299d2203 100644
> --- a/docs/conf.py
> +++ b/docs/conf.py
> @@ -63,6 +63,14 @@ needs_sphinx = '1.4'
>  # ones.
>  extensions = []
>  
> +# Markdown to reStructuredText conversion using M2R2
> +try:
> +    import m2r2
> +
> +    extensions.append("m2r2")
> +except ImportError:
> +    pass

If m2r2 is not installed, the Markdown docs silently vanish from the
site, and the only hint is "toctree contains reference to nonexisting
document". Could this print a warning, like the theme fallback
further down does?


>  # Add any paths that contain templates here, relative to this directory.
>  templates_path = ['_templates']
>  
> diff --git a/docs/designs/index.rst b/docs/designs/index.rst
> new file mode 100644
> index 0000000000..58dceb359c
> --- /dev/null
> +++ b/docs/designs/index.rst
> @@ -0,0 +1,19 @@
> +.. SPDX-License-Identifier: CC-BY-4.0
> +
> +Design documents
> +================
> +
> +Design documents and implementation details for the Xen hypervisor.
> +
> +These are intended for developers working on the Xen hypervisor,
> +and for those interested in the internal workings of Xen.
> +
> +.. toctree::
> +   :maxdepth: 2
> +   :numbered: 4
> +
> +   nested-svm
> +   launch/index
> +   non-cooperative-migration
> +   qemu-deprivilege
> +   xenstore-migration
> diff --git a/docs/designs/launch/hyperlaunch.rst b/docs/designs/launch/hyperlaunch.rst
> index 3bed36f976..aa7c2798a3 100644
> --- a/docs/designs/launch/hyperlaunch.rst
> +++ b/docs/designs/launch/hyperlaunch.rst
> @@ -2,8 +2,6 @@
>  Hyperlaunch Design Document
>  ###########################
>  
> -.. sectnum:: :depth: 4
> -
>  This post is a Request for Comment on the included v4 of a design document that
>  describes Hyperlaunch: a new method of launching the Xen hypervisor, relating
>  to dom0less and work from the Hyperlaunch project. We invite discussion of this
> @@ -13,6 +11,8 @@ Xen Development mailing list.
>  
>  
>  .. contents:: :depth: 3
> +   :backlinks: entry
> +   :local:
>  
>  
>  Introduction
> diff --git a/docs/designs/launch/index.rst b/docs/designs/launch/index.rst
> new file mode 100644
> index 0000000000..afd845296d
> --- /dev/null
> +++ b/docs/designs/launch/index.rst
> @@ -0,0 +1,10 @@
> +.. SPDX-License-Identifier: CC-BY-4.0
> +
> +Hyperlaunch
> +===========
> +
> +.. toctree::
> +   :maxdepth: 2
> +
> +   hyperlaunch
> +   hyperlaunch-devicetree
> diff --git a/docs/designs/nested-svm-cpu-features.md b/docs/designs/nested-svm.md
> similarity index 98%
> rename from docs/designs/nested-svm-cpu-features.md
> rename to docs/designs/nested-svm.md

Why the rename? I am OK with it but the comment in
xen/arch/x86/hvm/svm/nestedsvm.c still points at
nested-svm-cpu-features.md


> index ce168e68e1..4a1971ec84 100644
> --- a/docs/designs/nested-svm-cpu-features.md
> +++ b/docs/designs/nested-svm.md
> @@ -1,4 +1,4 @@
> -# Nested SVM (AMD) CPUID requirements
> +# Nested SVM
>  
>  The first step in making nested SVM production-ready is to make sure
>  that all features are implemented and well-tested.  To make this
> @@ -7,10 +7,12 @@ nested virt to a specific subset of host and guest features.  This
>  document describes the criteria for deciding on features, and the
>  rationale behind each feature.
>  
> +## CPUID requirements
> +
>  For AMD, all virtualization-related features can be found in CPUID
>  leaf 8000000A:edx
>  
> -# Criteria
> +### Criteria
>  
>  - Processor support: At a minimum we want to support processors from
>    the last 5 years.  All things being equal, we'd prefer to cover
> @@ -36,7 +38,7 @@ leaf 8000000A:edx
>    L0 / L1 CPUID bits that are faster than slower.
>  
>  
> -# Bits
> +### Bits
>  
>  - 0 `NP` *Nested Paging*: Required both for L0 and L1.
>  
> diff --git a/docs/designs/non-cooperative-migration.md b/docs/designs/non-cooperative-migration.md
> index 54496892ed..5d19e2cfe0 100644
> --- a/docs/designs/non-cooperative-migration.md
> +++ b/docs/designs/non-cooperative-migration.md
> @@ -1,4 +1,4 @@
> -# Non-Cooperative Migration of Guests on Xen
> +# Non-Coop Migration

Why? It was more readable before


>  ## Background
>  
> @@ -231,7 +231,7 @@ and then restore it after migration. Thus to avoid the need for such
>  explicit action by the guest, one or more new save records will be required
>  to migrate the contents of the grant table.
>  
> -# Outline Proposal
> +## Outline Proposal
>  
>  * PV backend drivers will be modified to unilaterally re-establish
>  connection to a frontend if the backend state node is restored with value 4
> diff --git a/docs/designs/qemu-deprivilege.md b/docs/designs/qemu-deprivilege.md
> index d593fe8e37..0d44d128a3 100644
> --- a/docs/designs/qemu-deprivilege.md
> +++ b/docs/designs/qemu-deprivilege.md
> @@ -1,4 +1,5 @@
> -# Introduction
> +# Unprivileged Qemu
> +## Introduction
>  
>  The goal of deprilvileging qemu is this: Even if there is a bug (for
>  example in qemu) which permits a domain to gain control of the device
> @@ -13,7 +14,7 @@ vectors which they close); others are "just in case" (that is, there
>  are no known attack vectors, but we perform the restrictions to reduce
>  the possibility of unknown attack vectors).
>  
> -# Restrictions done
> +## Restrictions done
>  
>  The following restrictions are currently implemented.
>  
> @@ -203,7 +204,7 @@ Since this will kill all other `reaper_uid` processes as well, we must
>  either allocate a separate `reaper_uid` per domain, or use locking to
>  ensure that only one killing process is active at a time.
>  
> -# Restrictions / improvements still to do
> +## Restrictions / Improvements still to do
>  
>  This lists potential restrictions still to do.  It is meant to be
>  listed in order of ease of implementation, with low-hanging fruit
> diff --git a/docs/hypervisor-guide/index.rst b/docs/hypervisor-guide/index.rst
> index 520fe01554..9c80333055 100644
> --- a/docs/hypervisor-guide/index.rst
> +++ b/docs/hypervisor-guide/index.rst
> @@ -1,11 +1,19 @@
>  .. SPDX-License-Identifier: CC-BY-4.0
>  
> -Hypervisor documentation
> -========================
> +Hypervisor Guide
> +================
> +
> +The Hypervisor Guide provides an overview of the Xen hypervisor's
> +architecture and design, covering its core components, features,
> +and how it manages resources for :term:`guest` domains.
> +
> +It serves as a comprehensive reference for developers and users interested
> +in understanding the inner workings of the Xen hypervisor.
>  
>  .. toctree::
>     :maxdepth: 2
>  
> +   ../designs/index
>     code-coverage
>  
>     x86/index
> diff --git a/docs/index.rst b/docs/index.rst
> index 57da8c2708..32c4dcdcae 100644
> --- a/docs/index.rst
> +++ b/docs/index.rst
> @@ -62,8 +62,6 @@ Documents in need of some rearranging.
>  .. toctree::
>     :maxdepth: 2
>  
> -   designs/launch/hyperlaunch
> -   designs/launch/hyperlaunch-devicetree
>     misc/xen-makefiles/makefiles
>     misra/index
>     fusa/index
> diff --git a/docs/requirements.txt b/docs/requirements.txt
> new file mode 100644
> index 0000000000..46304f71c8
> --- /dev/null
> +++ b/docs/requirements.txt
> @@ -0,0 +1,2 @@
> +m2r2==2.1.0
> +sphinx-rtd-theme==3.1.0
> 
> -- 
> 2.43.0
> 
> 
> 


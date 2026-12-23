Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5059606A31A
	for <xen-devel@archiver.kernel.org>; Wed, 23 Dec 2026 01:34:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ddolJX07
Received: from list by lists.xenproject.org with outflank-mailman.1545853.1720937 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgBF3-0003vv-J8; Wed, 23 Dec 2026 01:34:09 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1545853.1720937; Wed, 23 Dec 2026 01:34:09 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgBF3-0003vo-Fu; Wed, 23 Dec 2026 01:34:09 +0000
Received: by outflank-mailman (input) for mailman id 1545853;
 Wed, 23 Dec 2026 01:34:08 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <sstabellini@kernel.org>) id 1xgBF1-0003vi-Lv
 for xen-devel@lists.xenproject.org; Wed, 23 Dec 2026 01:34:08 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xgBF0-004itZ-TZ
 for xen-devel@lists.xenproject.org; Wed, 23 Dec 2026 02:34:06 +0100
Received: from [10.42.69.2] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b2b2443-bab6-0a2a0a5309dd-0a2a4502dbc0-30
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 02:34:06 +0100
Received: from [172.234.252.31] (helo=sea.source.kernel.org)
 by tlsNG-720697.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b2b250d-4900-0a2a45020019-aceafc1f936a-3
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 02:34:06 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 79AD943C35;
 Wed, 23 Dec 2026 01:34:04 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 945A91F000D9;
 Wed, 23 Dec 2026 01:34:02 +0000 (UTC)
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
	s=k20260515; t=1797989644;
	bh=0fCO/m5UGRHmFkutVk3ByBZa2jtcYjFq5cmsLRxQ7Kg=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=ddolJX07R+Os5LiIldzarDKYb0/AY+5VRZC/lfDIzNq/izBfVA/oOASoQO4ZJY63z
	 4ZDTqs41al4VF1/TO0nlTOafKrjEniEcqUxGm0SFMD+Lqw4B9+Ukx4zcnlHH0kObEy
	 hWu49Nn20nm0p7mXQuDC3xh5bcMGbtl+GGMivo55eQTVmeMGavdhHmH8G6cNcL29Jz
	 GFSSHZCYmhHF+tgnze02TjbHQiz6BBrRF9mK1gArpqoCVD7ZcWG4jJQygI0jeEa0Wp
	 v2rVGjqacdWxpmhHmiBPDbwuLc5ZQzSiAkBXGc/8bMwhuZ1mv+Nj1QLg4I2bCiteRz
	 yR41zEbkRubBA==
Date: Tue, 22 Dec 2026 17:34:01 -0800 (PST)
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
Subject: Re: [PATCH v2 1/7] docs: Include Markdown design docs in the Sphinx
 doc site
In-Reply-To: <20261221-claims-docs-v8-v2-1-e941685ace3d@bernhard.kaindl.dev>
Message-ID: <a7c16bce-fd62-5fc6-54db-18f5ddd67e30@kernel.org>
References: <20261221-claims-docs-v8-v2-0-e941685ace3d@bernhard.kaindl.dev> <20261221-claims-docs-v8-v2-1-e941685ace3d@bernhard.kaindl.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
X-purgate-ID: tlsNG-720697/1797989646-F91236C6-777512B9/0/0
X-purgate-type: clean
X-purgate-size: 2487
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 21 Dec 2026, Bernhard Kaindl wrote:
> Some design docs are written in Markdown. With m2r2, the Sphinx site
> gets Markdown support including alert blocks.
> 
> The Hyperlaunch Design Documents need rearranging and section levels
> fixes. Rearrange them in the Hypervisor Guide and fix the section
> level bugs that cause the title "1 Hypervisor Design Document".
> 
> As Sphinx issues big WARNING messages for documents not included in
> the documentation, and we don't want to include outdated docs, move
> the non-cooperative migration and qemu-deprivileged design docs to
> designs/orphaned/ and add */orphaned to conf.py's exclude_patterns.
> 
> Signed-off-by: Bernhard Kaindl <xen-devel@bernhard.kaindl.dev>
> ---
> v2:
> - Added a Sphinx warning message when the m2r2 module is not found.
> - Skip the rename of the nested virt document, but still fix its heading
>   levels to fix WARNING messages issued by Sphinx when including it.
> - Move docs on non-cooperative migration and qemu-deprivileged to orphaned
>   and exclude whem while parsing to postpone decisions about them.
> - Updated the Commit message
> - Changed the venv for the sphinx-autobuild target to docs/sphinx/.venv
>   to keep all sphinx build files below docs/sphinx.
> - Note: While sphinx-autobuild declares that it ignores .venv dirs, this
>   support is actually non-functional and venv dirs must be excluded on
>   the Sphinx level in docs/conf.py itself to prevent Sphinx itself from
>   parsing files inside the Python venv directory. The exclusions on the
>   sphinx-autobuild level are to avoid triggering parsing runs that are
>   not needed, while the exclusions on the Sphinx conf.py level are for
>   which files Sphinx itself must never attempt to parse.
> ---
>  .readthedocs.yaml                                       |  9 +++++----
>  docs/conf.py                                            | 14 +++++++++++++-
>  docs/designs/index.rst                                  | 17 +++++++++++++++++
>  docs/designs/launch/hyperlaunch.rst                     |  4 ++--
>  docs/designs/launch/index.rst                           | 10 ++++++++++
>  docs/designs/nested-svm-cpu-features.md                 |  8 +++++---
>  .../designs/{ => orphaned}/non-cooperative-migration.md |  0
  
docs/designs/xenstore-migration.md and
docs/features/qemu-deprivilege.pandoc still point at the old paths;
please update them to designs/orphaned/ in this patch.



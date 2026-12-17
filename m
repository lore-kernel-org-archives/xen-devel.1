Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0819606A33A
	for <xen-devel@archiver.kernel.org>; Thu, 17 Dec 2026 09:39:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=xenproject.org header.i=@xenproject.org header.a=rsa-sha256 header.s=20200302mail header.b=YzVzFOAZ
Received: from list by lists.xenproject.org with outflank-mailman.1536804.1716649 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xe7xH-0002B8-94; Thu, 17 Dec 2026 09:39:19 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1536804.1716649; Thu, 17 Dec 2026 09:39:19 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xe7xH-0002B1-5O; Thu, 17 Dec 2026 09:39:19 +0000
Received: by outflank-mailman (input) for mailman id 1536804;
 Thu, 17 Dec 2026 09:39:17 +0000
Received: from mail.xenproject.org ([104.130.215.37])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <roger@xenproject.org>) id 1xe7xF-0002Av-Gn
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 09:39:17 +0000
Received: from xenbits.xenproject.org ([104.239.192.120])
 by mail.xenproject.org with esmtp (Exim 4.98.2)
 (envelope-from <roger@xenproject.org>) id 1xe7xD-00000003N7a-3732;
 Thu, 17 Dec 2026 09:39:15 +0000
Received: from 224.pool85-54-217.dynamic.orange.es ([85.54.217.224]
 helo=localhost) by xenbits.xenproject.org with esmtpsa (TLS1.3) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.98.2)
 (envelope-from <roger@xenproject.org>) id 1xe7xD-00000000bCZ-14Ky;
 Thu, 17 Dec 2026 09:39:15 +0000
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=xenproject.org; s=20200302mail; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date;
	bh=6Ei/CBT4RIu0HPqioCUjxbm0FoX/T+o+OZ1237s4hpE=; b=YzVzFOAZ8ItiD5wQDhB7ZIgY8A
	6TP+NfTIJIgASqcETRcNkoqg7rTwiY43W46BNAdVNzbLJV7RQtbm96IbrkhgBWFbvJKvetKgNDH3o
	FbZBkcv8irSmVxKKFjoRVbnicaZnL+UB5Q3Vk0c7Yvj5jLlivC+sT3VDJc12N7qgHMG8=;
Date: Thu, 17 Dec 2026 10:39:09 +0100
From: Roger Pau =?utf-8?B?TW9ubsOp?= <roger@xenproject.org>
To: Bernhard Kaindl <xen-devel@bernhard.kaindl.dev>
Cc: xen-devel@lists.xenproject.org,
	Andrew Cooper <andrew.cooper3@citrix.com>,
	Anthony PERARD <anthony.perard@vates.tech>,
	Baptiste Le Duc <baptiste.le-duc@vates.tech>,
	Michal Orzel <michal.orzel@amd.com>,
	Jan Beulich <jbeulich@suse.com>, Julien Grall <julien@xen.org>,
	Stefano Stabellini <sstabellini@kernel.org>,
	"Daniel P. Smith" <dpsmith@apertussolutions.com>,
	Bernhard Kaindl <bernhard.kaindl@citrix.com>
Subject: Re: [PATCH 1/8] docs: Include Markdown design docs in the Sphinx doc
 site
Message-ID: <ayOtvRnwhNcGL0Kl@Mac.lan>
References: <20261216-claims-docs-v8-v1-0-1bd2471c83f7@bernhard.kaindl.dev>
 <20261216-claims-docs-v8-v1-1-1bd2471c83f7@bernhard.kaindl.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261216-claims-docs-v8-v1-1-1bd2471c83f7@bernhard.kaindl.dev>
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 16, 2026 at 04:58:04PM +0100, Bernhard Kaindl wrote:
> From: Bernhard Kaindl <bernhard.kaindl@citrix.com>
> 
> Most design docs were written in Markdown. With m2r2, the Sphinx site
> gets Markdown support including alerts and mermaid diagram blocks with
> the Mermaid extension.
> 
> The Hyperlaunch Design Documents needed rearranging.
> Rearrange them inside the Hypervisor Guide and fix the bug where one
> got the title "1 Hypervisor Design Document".

I'm a bit unsure whether we want to add the design documents as part
of the hypervisor Sphinx documentation.  I don't really know the state
of those, but I bet they are (very) outdated.  For example I don't
know anyone working on non-cooperative migration anymore, hence
listing that in the Sphinx documentation could be misleading.

Thanks, Roger.


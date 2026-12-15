Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 546CA606A31D
	for <xen-devel@archiver.kernel.org>; Tue, 15 Dec 2026 01:53:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Uf6/mtIJ
Received: from list by lists.xenproject.org with outflank-mailman.1531210.1713787 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdHj9-00006N-21; Tue, 15 Dec 2026 01:53:15 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1531210.1713787; Tue, 15 Dec 2026 01:53:15 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdHj8-00006G-VL; Tue, 15 Dec 2026 01:53:14 +0000
Received: by outflank-mailman (input) for mailman id 1531210;
 Tue, 15 Dec 2026 01:53:13 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <sstabellini@kernel.org>) id 1xdHj7-00005s-Ai
 for xen-devel@lists.xenproject.org; Tue, 15 Dec 2026 01:53:13 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xdHj6-004PrG-O3
 for xen-devel@lists.xenproject.org; Tue, 15 Dec 2026 02:53:12 +0100
Received: from [10.42.69.5] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b209d44-8faa-0a2a0a5109dd-0a2a4505a2c0-32
 for <xen-devel@lists.xenproject.org>; Tue, 15 Dec 2026 02:53:12 +0100
Received: from [172.234.252.31] (helo=sea.source.kernel.org)
 by tlsNG-c201ff.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b209d87-4cb1-0a2a45050019-aceafc1fedf8-3
 for <xen-devel@lists.xenproject.org>; Tue, 15 Dec 2026 02:53:12 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id EC58940477;
 Tue, 15 Dec 2026 01:53:10 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9EEAE1F00936;
 Tue, 15 Dec 2026 01:53:09 +0000 (UTC)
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
	s=k20260515; t=1797299590;
	bh=NSjeqjHRfo6a6k0kVrRE86YFOTkDVWKrB3ZktkWFL/k=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=Uf6/mtIJ/fs32BiC5CxVIGMFH9jc1iMErztJjKQaMi+38HPNuLdpNVbO2uR7/xmWP
	 r9glpQqkyaV2PTNbWJjBNRz432GaI389SO7kY0IPzWR9bghl/xMjjF2g5kchaXyTdn
	 On7e89DB1AXsqx2ooRlIkx/fQnpgHtp32HH15l2cm0aGGzzXT0SFsxKolUWSbr0/WM
	 qojzydVC0N9WzDvORsfivPfL5qCVQNZOvXoDW2Q11373EBkwTMvKVwoeG1fq5aMiel
	 XhAgfJmx4MAq+m4mUm3qe+rgfv78zfKWSSXP/VEQPAGlDEIu14lIzbMKrLzVflrqnK
	 Qbk1+Hz9f66Zw==
Date: Mon, 14 Dec 2026 17:53:08 -0800 (PST)
From: Stefano Stabellini <sstabellini@kernel.org>
To: Dmytro Prokopchuk1 <dmytro_prokopchuk1@epam.com>
cc: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>, 
    Andrew Cooper <andrew.cooper3@citrix.com>, 
    Anthony PERARD <anthony.perard@vates.tech>, 
    "michal.orzel | Guest" <michal.orzel@amd.com>, 
    Jan Beulich <jan@xenproject.org>, Julien Grall <julien@xen.org>, 
    =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger.pau@amd.com>, 
    Stefano Stabellini <sstabellini@kernel.org>
Subject: Re: [PATCH 09/21] kernel: address Misra C:2012 rule 13.1
In-Reply-To: <91dd518d3ca7d4be704dc3355dbecfd229145563.1797276215.git.dmytro_prokopchuk1@epam.com>
Message-ID: <0865c827-4f29-08eb-29d5-3a8e483bf6a0@kernel.org>
References: <cover.1797276215.git.dmytro_prokopchuk1@epam.com> <91dd518d3ca7d4be704dc3355dbecfd229145563.1797276215.git.dmytro_prokopchuk1@epam.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
X-purgate-ID: tlsNG-c201ff/1797299592-F78BE2A1-B8FCB794/0/0
X-purgate-type: clean
X-purgate-size: 2202
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 14 Dec 2026, Dmytro Prokopchuk1 wrote:
> The initializer lists of params in do_xen_version()'s
> XENVER_platform_parameters handling call is_pv_vcpu(), which is
> covered by Misra C:2012 rule 13.1 ("Initializer lists shall not
> contain persistent side effects"). Use an intermediate variable in
> both the compat and native branches to overcome this.
> 
> No functional changes.
> 
> Signed-off-by: Dmytro Prokopchuk <dmytro_prokopchuk1@epam.com>

Same question as on the previous patch: is_pv_vcpu() has no persistent
side effects, so why is this a violation?


> ---
>  xen/common/kernel.c | 6 ++++--
>  1 file changed, 4 insertions(+), 2 deletions(-)
> 
> diff --git a/xen/common/kernel.c b/xen/common/kernel.c
> index 499023fae6..777ce3f958 100644
> --- a/xen/common/kernel.c
> +++ b/xen/common/kernel.c
> @@ -617,8 +617,9 @@ long do_xen_version(int cmd, XEN_GUEST_HANDLE_PARAM(void) arg)
>  #ifdef CONFIG_COMPAT
>          if ( curr->hcall_compat )
>          {
> +            bool is_pv = is_pv_vcpu(curr);
>              compat_platform_parameters_t params = {
> -                .virt_start = is_pv_vcpu(curr)
> +                .virt_start = is_pv
>                              ? HYPERVISOR_COMPAT_VIRT_START(curr->domain)
>                              : 0,
>              };
> @@ -629,6 +630,7 @@ long do_xen_version(int cmd, XEN_GUEST_HANDLE_PARAM(void) arg)
>          else
>  #endif
>          {
> +            bool is_pv = is_pv_vcpu(curr);
>              xen_platform_parameters_t params = {
>                  /*
>                   * Out of an abundance of caution, retain the useless return
> @@ -638,7 +640,7 @@ long do_xen_version(int cmd, XEN_GUEST_HANDLE_PARAM(void) arg)
>                   * the developer impacted will be the one best suited to fix
>                   * the caller not to issue this hypercall.
>                   */
> -                .virt_start = !IS_ENABLED(CONFIG_DEBUG) && is_pv_vcpu(curr)
> +                .virt_start = !IS_ENABLED(CONFIG_DEBUG) && is_pv
>                                ? HYPERVISOR_VIRT_START
>                                : 0,
>              };
> -- 
> 2.43.0
> 


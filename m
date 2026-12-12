Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 283C6606A31D
	for <xen-devel@archiver.kernel.org>; Sat, 12 Dec 2026 01:31:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EOMas0ni
Received: from list by lists.xenproject.org with outflank-mailman.1525476.1711483 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xcBwk-0005S3-9a; Sat, 12 Dec 2026 01:30:46 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1525476.1711483; Sat, 12 Dec 2026 01:30:46 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xcBwk-0005Rv-5y; Sat, 12 Dec 2026 01:30:46 +0000
Received: by outflank-mailman (input) for mailman id 1525476;
 Sat, 12 Dec 2026 01:30:45 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <sstabellini@kernel.org>) id 1xcBwj-0005Rk-Rf
 for xen-devel@lists.xenproject.org; Sat, 12 Dec 2026 01:30:45 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xcBwj-008R6v-14
 for xen-devel@lists.xenproject.org; Sat, 12 Dec 2026 02:30:45 +0100
Received: from [10.42.69.11] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b1ca369-e002-0a2a0a5209dd-0a2a450bb888-42
 for <xen-devel@lists.xenproject.org>; Sat, 12 Dec 2026 02:30:44 +0100
Received: from [172.234.252.31] (helo=sea.source.kernel.org)
 by tlsNG-42698a.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b1ca3c3-b7e8-0a2a450b0019-aceafc1fc408-3
 for <xen-devel@lists.xenproject.org>; Sat, 12 Dec 2026 02:30:44 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 968AF43085;
 Sat, 12 Dec 2026 01:30:42 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 43A941F01573;
 Sat, 12 Dec 2026 01:30:41 +0000 (UTC)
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
	s=k20260515; t=1797039042;
	bh=TuGyOOoraHpiXMdm3BbQWkaFZ8MivRsKY1SgmXHFXpM=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=EOMas0niAt0cMH4XRNRNpdenzLtFWY/ecDGgixKsG6fGYIg62YoGEcXfou/iPs2v9
	 V0Tc3U5QdEqyKiH9pVMlji2AW95W7JvPo5aro9vFNd+F0N06o+DLf/kSsG1BV7rJFn
	 IZXHAUCVTHvKL4VSvoPYAmUVTM6yNYMVgwrOIJ+QfTWmgkFTaBBItYYIqyJQ0L3Asy
	 iARQ70Ihtbpnga+nyNc8lmMpH9Ssi7aNbup2wqeryKbGHgj+FP2mEDpSKScNBa5JqT
	 O9g4wsySLGCuFH4SClgc5yWNYnumgv4PPvjO5PzdbHb849FzHJF0NhXpmoPKbs1MH2
	 6/nazxoS3RSLA==
Date: Fri, 11 Dec 2026 17:30:40 -0800 (PST)
From: Stefano Stabellini <sstabellini@kernel.org>
To: Daisuke Nishimura <nishimura@valinux.co.jp>
cc: xen-devel@lists.xenproject.org, 
    Stefano Stabellini <sstabellini@kernel.org>, Julien Grall <julien@xen.org>, 
    Bertrand Marquis <bertrand.marquis@arm.com>, 
    Michal Orzel <michal.orzel@amd.com>, 
    Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>, 
    Leonid Komarianskyi <leonid_komarianskyi@epam.com>
Subject: Re: [PATCH 1/2] xen/arm: Track the minimum number of PMU counters
 across CPUs
In-Reply-To: <20261110143039.00003cd4@valinux.co.jp>
Message-ID: <b2050ed3-0cce-1483-7c09-8b611f370fd6@kernel.org>
References: <20261110140828.00001529@valinux.co.jp> <20261110143039.00003cd4@valinux.co.jp>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
X-purgate-ID: tlsNG-42698a/1797039044-1B0DD9EA-07F8C760/0/0
X-purgate-type: clean
X-purgate-size: 1306
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Daisuke,

Sorry for the late reply! The safety certification of Xen slowed down
reviews, but I fully intend to pick up speed again and be more
responsive going forward.

The patch is has whitespace issues: the diff headers and several long
lines are wrapped, and the tabs in arm64/cpufeature.c became spaces,
so it does not apply with git am. Please send the next version with
git send-email or another email client in plain text mode.


On Tue, 10 Nov 2026 14:30:39 +0900, Daisuke Nishimura wrote:
> To be able to do that in common code, move the PMCR_EL0.N field
> definitions to asm/processor.h and provide the PMCR_EL0 -> PMCR
> alias for arm32 builds.

Nothing is moved in this patch


> +void update_system_pmu_num_cntrs(void)
> +{
> +    unsigned int n = (unsigned int)(READ_SYSREG(PMCR_EL0) >>
> +                     PMCR_N_SHIFT) & PMCR_N_MASK;

This reads PMCR_EL0 unconditionally on every CPU, from processor_id() on
the boot CPU and from update_system_features() on the secondaries.
Unless I am misreading the Arm ARM, the register is UNDEFINED when the
CPU does not implement an architected PMU (ID_AA64DFR0_EL1.PMUVer, or
ID_DFR0.PerfMon on arm32, being 0 or 0xF). Xen might take an exception
at boot because of this. I think the check should be per CPU.



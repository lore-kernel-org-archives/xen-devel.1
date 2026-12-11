Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 598BB606A31A
	for <xen-devel@archiver.kernel.org>; Fri, 11 Dec 2026 22:11:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KETFJxcD
Received: from list by lists.xenproject.org with outflank-mailman.1525110.1711180 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xc8q4-0001FJ-0e; Fri, 11 Dec 2026 22:11:40 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1525110.1711180; Fri, 11 Dec 2026 22:11:39 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xc8q3-0001F8-TH; Fri, 11 Dec 2026 22:11:39 +0000
Received: by outflank-mailman (input) for mailman id 1525110;
 Fri, 11 Dec 2026 22:11:38 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <sstabellini@kernel.org>) id 1xc8q2-0001Eu-Tt
 for xen-devel@lists.xenproject.org; Fri, 11 Dec 2026 22:11:38 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xc8q2-00ANau-75
 for xen-devel@lists.xenproject.org; Fri, 11 Dec 2026 23:11:38 +0100
Received: from [10.42.69.9] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b1c74b4-2eae-0a2a0a5409dd-0a2a4509c9ba-32
 for <xen-devel@lists.xenproject.org>; Fri, 11 Dec 2026 23:11:38 +0100
Received: from [172.105.4.254] (helo=tor.source.kernel.org)
 by tlsNG-bad1c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b1c7519-be1a-0a2a45090019-ac6904fec9d8-3
 for <xen-devel@lists.xenproject.org>; Fri, 11 Dec 2026 23:11:38 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 8443D618F7;
 Fri, 11 Dec 2026 22:11:36 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 095331F01563;
 Fri, 11 Dec 2026 22:11:33 +0000 (UTC)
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
	s=k20260515; t=1797027096;
	bh=dNfgEp05q4G8Ug8UvWfjOdv8ZwR2r+VCz4W5eGy9uOs=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=KETFJxcDTV6jXfalQgBky9v5ycxTLYc1lQV2vuZ0iEepIN2u3wr3Ywl7KhoGKAS/8
	 QRitRc/W1p+ocOTrdzFGVjx4ZHRe8UzwP2k8kq6+WMeVo7fINk5Q6tveexF2GV0Y6k
	 omVoQ4DTN2OZo4jVu8/WLMsDxSvY2cSEIV5w+yjHISs57DY9jg06FMaDkFHIIe/RrH
	 6HFmu9O6zoWOjoGo5D2crgoil7a9HE4qHXVZCRGGx5rN3oMldP6mLg2twTSwazltw8
	 QHT6M+HIx/oM8FPsVj5S0hnJRZp3Qma1xQAjq965mlC4m4/9bThazQicmUlJuC3EJ+
	 fFZJAPjmdOtQg==
Date: Fri, 11 Dec 2026 14:11:33 -0800 (PST)
From: Stefano Stabellini <sstabellini@kernel.org>
To: Baptiste Le Duc <baptiste.le-duc@vates.tech>
cc: xen-devel@lists.xenproject.org, Doug Goldstein <cardoe@cardoe.com>, 
    Stefano Stabellini <sstabellini@kernel.org>, 
    Anthony PERARD <anthony.perard@vates.tech>, 
    Andrew Cooper <andrew.cooper3@citrix.com>, 
    Alistair Francis <alistair.francis@wdc.com>, 
    Connor Davis <connojdavis@gmail.com>, 
    Oleksii Kurochko <oleksii.kurochko@gmail.com>, 
    Alejandro Vallejo <alejandro.garciavallejo@amd.com>, 
    Zhang Zheng <zhangzheng@iscas.ac.cn>, Denis Mukhin <dmukhin@ford.com>, 
    Michal Orzel <michal.orzel@amd.com>, Jan Beulich <jbeulich@suse.com>, 
    Julien Grall <julien@xen.org>, 
    =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>, 
    Hiago De Franco <hfranco@baylibre.com>
Subject: Re: [PATCH v4 6/7] CI: add a riscv64 smoke test job using the QTB
 console-test
In-Reply-To: <1796982379.8631fc262581453bbf619ec5b2062170.1a2647f129d000607d@vates.tech>
Message-ID: <07824b73-2185-7327-dcf6-c55044224dac@kernel.org>
References: <1796982117.8631fc262581453bbf619ec5b2062170.1a2647b1343000607d@vates.tech> <1796982379.8631fc262581453bbf619ec5b2062170.1a2647f129d000607d@vates.tech>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
X-purgate-ID: tlsNG-bad1c0/1797027098-FD06B034-65AD742F/0/0
X-purgate-type: clean
X-purgate-size: 979
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 11 Dec 2026, Baptiste Le Duc wrote:
> Add QTB console-test in CI next to the existing qemu-smoke-riscv64-gcc
> job, which is left unchanged.
> 
> Add .qemu-qtb-riscv64, a template running the pytest module named by
> QTB_TEST in the debian:13-riscv64-qtb container. --binaries-dir points
> at the artifacts of the job, Xen from the build job. The per-test logs
> are collected under qtb-logs, kept on failure and on success, and the
> JUnit report is uploaded so GitLab shows per-test results.
> 
> Add qemu-smoke-qtb-riscv64-gcc job on top of it, running test_console.py:
> its test boots Xen alone on one pCPU and waits for "All set up" on
> Xen's console, the same string as the existing qemu-smoke-riscv64-gcc.
> 
> Both jobs use Debian's QEMU and its bundled OpenSBI.
> 
> Signed-off-by: Baptiste Le Duc <baptiste.le-duc@vates.tech>
> Reviewed-by: Hiago De Franco <hfranco@baylibre.com>

Acked-by: Stefano Stabellini <sstabellini@kernel.org>




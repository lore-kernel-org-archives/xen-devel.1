Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E389B606A31A
	for <xen-devel@archiver.kernel.org>; Fri, 11 Dec 2026 22:01:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VlWQO5R+
Received: from list by lists.xenproject.org with outflank-mailman.1525095.1711161 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xc8fe-0005uH-TO; Fri, 11 Dec 2026 22:00:54 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1525095.1711161; Fri, 11 Dec 2026 22:00:54 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xc8fe-0005u8-Pw; Fri, 11 Dec 2026 22:00:54 +0000
Received: by outflank-mailman (input) for mailman id 1525095;
 Fri, 11 Dec 2026 22:00:54 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <sstabellini@kernel.org>) id 1xc8fe-0005u0-40
 for xen-devel@lists.xenproject.org; Fri, 11 Dec 2026 22:00:54 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xc8fd-004coP-DJ
 for xen-devel@lists.xenproject.org; Fri, 11 Dec 2026 23:00:53 +0100
Received: from [10.42.69.8] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b1c7269-2eae-0a2a0a5409dd-0a2a4508e8ba-36
 for <xen-devel@lists.xenproject.org>; Fri, 11 Dec 2026 23:00:53 +0100
Received: from [172.234.252.31] (helo=sea.source.kernel.org)
 by tlsNG-c1860d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b1c7293-f659-0a2a45080019-aceafc1fe568-3
 for <xen-devel@lists.xenproject.org>; Fri, 11 Dec 2026 23:00:53 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 1F1EF424CC;
 Fri, 11 Dec 2026 22:00:51 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 87B201F01562;
 Fri, 11 Dec 2026 22:00:48 +0000 (UTC)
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
	s=k20260515; t=1797026451;
	bh=AuqEpyQQS4j9Oac5NCQmECFRtCyHFhdD6AiBtcb9CCE=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=VlWQO5R+jOmALnxcRtFOVW162/hVoYp27+hbYKkVBgz061C6MLiUPD7FCHL/KV8lw
	 PRVsQaGD+qptwImZfbOqNrpaLnrMnZj5nlnzURz0VtRJeh1wYmJRL1HeNPrCHCa+PP
	 w/loMFqeOV9diiaRyp9ra6v6peXcRMPdMSm8uMy+f5QyqeVux7zwmc5uQuwjc5b1hU
	 ITLCfoVo98ZknEh2P1FCEihRFg7rmymVOvkB3Ce/sM8yAAtFuuNdG3+Ha/XPwplZta
	 NfNPGj7gl/EyPQNKvShH5cJVqtcW9A7fGns3m5uz0Frn/pepgYEMY4U+4BvPM/FARI
	 iw8UrWniGg4TA==
Date: Fri, 11 Dec 2026 14:00:47 -0800 (PST)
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
Subject: Re: [PATCH v4 4/7] automation/qtb: add the console-test type with
 a Xen boot test
In-Reply-To: <1796982378.8631fc262581453bbf619ec5b2062170.1a2647f0ef5000607d@vates.tech>
Message-ID: <dd63d4ea-6d93-488c-17af-1fcc0fc644b6@kernel.org>
References: <1796982117.8631fc262581453bbf619ec5b2062170.1a2647b1343000607d@vates.tech> <1796982378.8631fc262581453bbf619ec5b2062170.1a2647f0ef5000607d@vates.tech>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
X-purgate-ID: tlsNG-c1860d/1797026453-D6B4187B-C0E03449/0/0
X-purgate-type: clean
X-purgate-size: 1384
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 11 Dec 2026, Baptiste Le Duc wrote:
> Add a first console test, which boots Xen under QEMU and waits for "All set
> up" on its console. It is the equivalent of qemu-smoke-riscv64.sh, with the
> finer control QTB gives, and new configurations are added as test
> parameters instead of new scripts.
> 
> The tests get their machine through the `machine` pytest fixture. A test
> parametrizes the fixture indirectly with the pCPU count, and the fixture
> builds the matching RiscvTestMachine from it, so a new configuration only
> takes a pytest.param() above the test function. The fixture launches QEMU
> before the test body and shuts it down after, so setup problems (missing
> binary, QEMU not starting) are reported as pytest errors and only console
> checks are reported as test failures.
> 
> --binaries-dir gives the directory holding the binaries to boot, and is
> mandatory. --log-dir gives where to keep the QEMU and console logs, one
> <module>/<test> subdirectory per test. The timeout of each expected string
> is 1500 seconds, as in console.exp, overridden by TEST_TIMEOUT_OVERRIDE or
> TEST_TIMEOUT.
> 
> Suggested-by: Stefano Stabellini <sstabellini@kernel.org>
> Signed-off-by: Baptiste Le Duc <baptiste.le-duc@vates.tech>
> Reviewed-by: Hiago De Franco <hfranco@baylibre.com>

Reviewed-by: Stefano Stabellini <sstabellini@kernel.org>


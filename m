Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2FE3606A31D
	for <xen-devel@archiver.kernel.org>; Fri, 11 Dec 2026 22:12:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZKI6s2uc
Received: from list by lists.xenproject.org with outflank-mailman.1525117.1711188 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xc8qw-0001y4-CE; Fri, 11 Dec 2026 22:12:34 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1525117.1711188; Fri, 11 Dec 2026 22:12:34 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xc8qw-0001xx-8q; Fri, 11 Dec 2026 22:12:34 +0000
Received: by outflank-mailman (input) for mailman id 1525117;
 Fri, 11 Dec 2026 22:12:34 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <sstabellini@kernel.org>) id 1xc8qv-0001we-V0
 for xen-devel@lists.xenproject.org; Fri, 11 Dec 2026 22:12:33 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xc8qv-00ANeX-C4
 for xen-devel@lists.xenproject.org; Fri, 11 Dec 2026 23:12:33 +0100
Received: from [10.42.69.10] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b1c7506-e002-0a2a0a5209dd-0a2a450ae9f6-38
 for <xen-devel@lists.xenproject.org>; Fri, 11 Dec 2026 23:12:33 +0100
Received: from [172.105.4.254] (helo=tor.source.kernel.org)
 by tlsNG-4011c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b1c7550-f2d2-0a2a450a0019-ac6904feaeb6-3
 for <xen-devel@lists.xenproject.org>; Fri, 11 Dec 2026 23:12:33 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 17284618F7;
 Fri, 11 Dec 2026 22:12:32 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9050C1F01562;
 Fri, 11 Dec 2026 22:12:29 +0000 (UTC)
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
	s=k20260515; t=1797027151;
	bh=Q0UfS7yApEK3fWlblIMVaO1Ppt3yRWjrjXGz/c+NtRk=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=ZKI6s2uc1jBa8mf+UXnqewod0CrAIv8dBlAGQjFKta9z+E3rnjLnWAYOT9/l1pJ9J
	 GSNVYqR3v1yU6NadbWFlx79X1MdoKF0zhc14u7gMOhncgivSbNFkDMtrXsT/K1h8NL
	 9w3aNBHam07/gGqhAWMxftrSLJdz356RJ3Pynx2BZhmr2Lzcrs9n6n6V0GJeUCVZNi
	 QC2BosJQ7RBKRXFs8FHI8r0GumE+OL5f3mvQYtFA64xpuVBD1sLHX25+3IA0U2lrEz
	 dfVDhVQwmQ92EYrTrRNIw7iL2TU1bJ/JFAiUeiF1wu2Sr+m3A4yvdHHtl0KfDsfzk3
	 aMjBygljMYz2w==
Date: Fri, 11 Dec 2026 14:12:28 -0800 (PST)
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
Subject: Re: [PATCH v4 7/7] CI: drop the riscv64 expect-based smoke test
In-Reply-To: <1796982379.8631fc262581453bbf619ec5b2062170.1a2647f1421000607d@vates.tech>
Message-ID: <f975bbb5-597e-8003-8502-4ff823d46c4b@kernel.org>
References: <1796982117.8631fc262581453bbf619ec5b2062170.1a2647b1343000607d@vates.tech> <1796982379.8631fc262581453bbf619ec5b2062170.1a2647f1421000607d@vates.tech>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
X-purgate-ID: tlsNG-4011c0/1797027153-52EDACFC-215CF8DD/0/0
X-purgate-type: clean
X-purgate-size: 625
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 11 Dec 2026, Baptiste Le Duc wrote:
> qemu-smoke-qtb-riscv64-gcc boots Xen alone and waits for the same
> "All set up" string on Xen's console as qemu-smoke-riscv64-gcc, so the
> latter is redundant.
> 
> Drop qemu-smoke-riscv64-gcc, its .qemu-riscv64 template and
> automation/scripts/qemu-smoke-riscv64.sh, which has no caller left.
> 
> Kept as a separate patch so it can be deferred until the QTB job has
> proven itself.
> 
> Signed-off-by: Baptiste Le Duc <baptiste.le-duc@vates.tech>
> Reviewed-by: Hiago De Franco <hfranco@baylibre.com>


Acked-by: Stefano Stabellini <sstabellini@kernel.org>


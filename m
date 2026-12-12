Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58285606A31A
	for <xen-devel@archiver.kernel.org>; Sat, 12 Dec 2026 19:10:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=jarrbqbxynfoholygwmicffnvu.protonmail2 header.b=uUBj0SGI
Received: from list by lists.xenproject.org with outflank-mailman.1527090.1711935 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xcSTn-0001gN-Dw; Sat, 12 Dec 2026 19:09:59 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1527090.1711935; Sat, 12 Dec 2026 19:09:59 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xcSTn-0001gG-B0; Sat, 12 Dec 2026 19:09:59 +0000
Received: by outflank-mailman (input) for mailman id 1527090;
 Sat, 12 Dec 2026 19:09:58 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <uugzozefng@proton.me>) id 1xcSTl-0001g9-0v
 for xen-devel@lists.xenproject.org; Sat, 12 Dec 2026 19:09:58 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xcSTk-00CNt2-E8
 for xen-devel@lists.xenproject.org; Sat, 12 Dec 2026 20:09:56 +0100
Received: from [10.42.69.7] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <uugzozefng@proton.me>)
 id 6b1d9be7-e002-0a2a0a5209dd-0a2a45079990-20
 for <xen-devel@lists.xenproject.org>; Sat, 12 Dec 2026 20:09:56 +0100
Received: from [109.224.244.27] (helo=mail-24427.protonmail.ch)
 by tlsNG-ef75cf.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <uugzozefng@proton.me>)
 id 6b1d9c03-b4ea-0a2a45070019-6de0f41b85b9-3
 for <xen-devel@lists.xenproject.org>; Sat, 12 Dec 2026 20:09:56 +0100
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=jarrbqbxynfoholygwmicffnvu.protonmail2 header.d=proton.me header.i="@proton.me" header.h="Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:Feedback-ID"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=jarrbqbxynfoholygwmicffnvu.protonmail2; t=1797102595;
	x=1797361795; bh=zEGKKk3CHWw2yGJlPpPLPeJ71RUWTV2cr8B9Z3EL6O8=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=uUBj0SGIcP3DKxbq1BKiTJTc8p4hNbGs06ncJ1+HMnV/hVc+gKMzgNNmKEjP+7O4H
	 K/ah3S9r6uL3OdoPU83hgcQcnmZ+XzrEIH/6gZPYHwHNhedN4mjETmM9NGwaapD6e9
	 9xUSxGmcprxwnsJb5fmo90BkHSfaOgweckaSeNHB8cQSwtRjqHJeTz+yDqfOwZVcnd
	 GLmtFJn4zA8WnMfiRx3n47g18/+3cCGU/e6z3GMcffB9CtvR0f0n2aUoNa+AoJbKMV
	 dMfTDpYiVBCb7vowRSwZpDBJHR9tM90hwyE9tSX/RsgimvyTjK1U9vZuSAVKJxv7D5
	 NB5iFJ5VK1ZyA==
Date: Sat, 12 Dec 2026 10:59:31 +0000
To: xen-devel@lists.xenproject.org
From: faycalbaklouti <uugzozefng@proton.me>
Cc: Juergen Gross <jgross@suse.com>, Julien Grall <julien@xen.org>, Anthony PERARD <anthony.perard@vates.tech>, security@xenproject.org
Subject: Re: [RFC PATCH 0/2] tools/xenstored: fix use-after-free after XS_RELEASE with a stubdomain
Message-ID: <179707316281.3086952.18110411252814334992@proton.me>
In-Reply-To: <179706346248.2832069.3370258683460011985@proton.me>
References: <179706346248.2832069.3370258683460011985@proton.me>
Feedback-ID: 238960084:user:proton
X-Pm-Message-ID: ad8f29d8d62b75d1fc2e85009ddd93955bca45f3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-purgate-ID: tlsNG-ef75cf/1797102596-A58C1AE4-E6089749/0/0
X-purgate-type: clean
X-purgate-size: 3849
X-Spam-Status: No, score=-9.5 required=3.0 tests=BAYES_00,DATE_IN_PAST_06_12,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The cover letter said the soft reset path had only been checked by
reading libxl. It has now been run end to end on a real Xen host, and
the result matches what the series claims.

Setup: Xen and tools built from staging fd1959f8f6f5 (debug=3Dy), booted
as a nested VM under KVM with an Ubuntu 24.04 PV dom0 (Linux 6.8).
xenstored was the normal daemon started by xenstored.service, built
with -fsanitize=3Daddress, once per variant. The guest is a small HVM
XTF kernel. It writes 8 of the 16 header bytes of a request to its
ring, calls SCHEDOP_shutdown(SHUTDOWN_soft_reset), and after the
hypercall returns sends a normal XS_READ. xl.cfg has
device_model_stubdomain_override=3D1. The stubdomain is the Linux
stubdom kernel and rootfs from Qubes' xen-hvm-stubdom-linux 4.3.4
package. So XS_SET_TARGET, XS_RELEASE and XS_INTRODUCE all come from
upstream libxl. xenstored -T trace on stock staging:

  SET_TARGET (24 23 )
  RELEASE (23 )
  INTRODUCE (23 1044476 1 )
  INTRODUCE (25 2108973 1 )
  SET_TARGET (25 23 )

then, when the guest writes to its ring after the reset:

  ERROR: AddressSanitizer: heap-use-after-free
  WRITE of size 4 at 0x50e001167c2c thread T0
    #0 handle_input tools/xenstored/core.c:2178
  freed by thread T0 here:
    #1 talloc_free tools/xenstored/talloc.c:599
    #2 domain_conn_reset tools/xenstored/domain.c:1073
    #3 do_introduce tools/xenstored/domain.c:1186
  previously allocated by thread T0 here:
    #4 new_buffer tools/xenstored/core.c:1012

xenstored is dead after that. With both patches, the same run passes.
The guest reads "name" after the reset and xenstored logs no ASan
report. Normal create, xenstore-write/read and destroy of a domain
also passed with the patched daemon.

Mode 3 from the cover letter was also reproduced (the guest is
destroyed after the reset while a domain targeting it keeps making
requests):

  READ of size 4 at 0x512000022ba8 thread T0
    #0 perm_allows_conn tools/xenstored/core.c:889
  freed by thread T0 here:
    #3 do_check_domain tools/xenstored/domain.c:724

For this run and the single-patch runs, the stub was a stand-in PV
domain. Its XS_SET_TARGET was sent from dom0 through xs_set_target(),
and the soft reset itself was still done by xl/libxl:

                         staging  +1    +2     +1+2
  guest writes (UAF W)   yes      no    no     no
  stub request (UAF R)   yes      no    yes    no

One effect the cover letter didn't mention: on staging, and with
patch 2 alone, xl never notices the guest's poweroff after the soft
reset. The struct domain survives XS_RELEASE with shutdown still
true, and XS_INTRODUCE doesn't reset it. So the next shutdown fires
no @releaseDomain, and the guest stays in shutdown state until
someone runs xl destroy. I saw this for 4 minutes with the real
stubdom. Patch 1 fixes it, because the domain is then freed and
recreated.

Caveats: running upstream libxl with that stubdom needed three local
changes that don't touch xenstored or the release/introduce sequence:

  - qemu-xen 9.1 crashes on stubdom console 2 when it has no output
    node.
  - console 0 had to be moved to xenconsoled.
  - the stubdom's QEMU 9.0 refuses to open /dev/fdset/1 for
    xen-save-devices-state (EINVAL, O_TRUNC), so libxl passes
    /dev/hvc1 instead.

Without the third change, the soft reset stops at "failed to rename
dm save file" before XS_INTRODUCE. Nothing was run without ASan or on
Qubes OS. The single-patch variants only ran with the stand-in stub.

Commands, the diffs for those three changes, xenstored traces, ASan
logs and guest consoles for every run:

  https://github.com/faycalbaklouti/qubes-os-security-lab/tree/da5601b22b6b=
2452c11187d98533f08aeb301e6a/proofs/xen__xenstored__release-stubdom-uaf

Written with AI assistance.



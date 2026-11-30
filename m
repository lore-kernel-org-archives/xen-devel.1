Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 228B9606A682
	for <xen-devel@archiver.kernel.org>; Mon, 30 Nov 2026 14:36:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=dkwEeZxh
Received: from list by lists.xenproject.org with outflank-mailman.1507753.1700872 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xY2Ud-0002DD-A0; Mon, 30 Nov 2026 14:36:35 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1507753.1700872; Mon, 30 Nov 2026 14:36:35 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xY2Uc-00025u-35; Mon, 30 Nov 2026 14:36:34 +0000
Received: by outflank-mailman (input) for mailman id 1507753;
 Mon, 30 Nov 2026 14:36:27 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92) (envelope-from
 <BATV+edd8258456c3bd37dafc+8499+infradead.org+dwmw2@desiato.srs.infradead.org>)
 id 1xY2UU-0008Ux-En
 for xen-devel@lists.xenproject.org; Mon, 30 Nov 2026 14:36:26 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xY2UT-001HWq-QN; Mon, 30 Nov 2026 15:36:25 +0100
Received: from [10.42.69.4] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1) (envelope-from
 <BATV+edd8258456c3bd37dafc+8499+infradead.org+dwmw2@desiato.srs.infradead.org>)
 id 6b0d89e9-2eae-0a2a0a5409dd-0a2a4504e18a-4
 for <multiple-recipients>; Mon, 30 Nov 2026 15:36:25 +0100
Received: from [90.155.92.199] (helo=desiato.infradead.org)
 by tlsNG-ebf023.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from
 <BATV+edd8258456c3bd37dafc+8499+infradead.org+dwmw2@desiato.srs.infradead.org>)
 id 6b0d89e8-b57f-0a2a45040019-5a9b5cc7819a-3
 for <multiple-recipients>; Mon, 30 Nov 2026 15:36:25 +0100
Received: from [2001:8b0:10b:1::425] (helo=i7.infradead.org)
 by desiato.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
 id 1xY2UQ-0000000A0xG-3QAx; Mon, 30 Nov 2026 14:36:23 +0000
Received: from dwoodhou by i7.infradead.org with local (Exim 4.99.5 #2 (Red
 Hat Linux)) id 1xY2UN-00000000v5B-3SUX;
 Mon, 30 Nov 2026 14:36:19 +0000
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=desiato.20200630 header.d=infradead.org header.i="@infradead.org" header.h="Sender:Content-Transfer-Encoding:Content-Type:MIME-Version:Message-ID:Date:Subject:Cc:To:From"
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Sender:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:
	Content-ID:Content-Description:In-Reply-To:References;
	bh=evWYCvWdSUVcB2KS8IGxNnq4TzThjdT8xX9b2tq8lAA=; b=dkwEeZxhbHUYzfNzTFYhW6QPUZ
	3FaMG5BLoPUsr4coQd9JD6j3C8JZKbQIfl/zA9POR8A4SQpxjOkgakQMf8uKXXT93kkUjYG0ZpQUa
	bI9MPgpvo4DrK3oAUbU3lxenuFkJT34KYE+EylwtfA/WnjLX3430YRJ27UzoVgRebifwRvnPl1qV6
	Pz4kY00hkEprgCs4ko+VX0vKsR3D0zU401tcB+Qswr3b9azFtQIrXGzlSRkpUCst2qtALnBgX2aVO
	Gwk2dQCpv7BRo6FTLJwR+Ln8FO4l5jTGNgEWQJ8Teg0+rv2Uc0wzu1DIFmJy4dwa+MkEVlxymsUEd
	iA0j9rcg==;
From: David Woodhouse <dwmw2@infradead.org>
To: qemu-devel@nongnu.org
Cc: xen-devel@lists.xenproject.org,
	kvm@vger.kernel.org,
	Paolo Bonzini <pbonzini@redhat.com>,
	Peter Maydell <peter.maydell@linaro.org>,
	Paul Durrant <paul@xen.org>,
	Stefano Stabellini <sstabellini@kernel.org>,
	Anthony PERARD <anthony@xenproject.org>,
	"Edgar E . Iglesias" <edgar.iglesias@gmail.com>,
	"Michael S . Tsirkin" <mst@redhat.com>,
	Richard Henderson <richard.henderson@linaro.org>,
	Marcelo Tosatti <mtosatti@redhat.com>,
	=?UTF-8?q?Marc-Andr=C3=A9=20Lureau?= <marcandre.lureau@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	=?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
	=?UTF-8?q?Alex=20Benn=C3=A9e?= <alex.bennee@linaro.org>,
	Hui Peng <benquike@gmail.com>,
	Mark Syms <mark.syms@citrix.com>,
	Feifan Qian <bea1e@proton.me>,
	David Woodhouse <dwmw@amazon.co.uk>
Subject: [PULL 00/21] xen queue
Date: Mon, 30 Nov 2026 14:35:58 +0000
Message-ID: <20261130143619.219423-1-dwmw2@infradead.org>
X-Mailer: git-send-email 2.55.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Sender: David Woodhouse <dwmw2@infradead.org>
X-SRS-Rewrite: SMTP reverse-path rewritten from <dwmw2@infradead.org> by desiato.infradead.org. See http://www.infradead.org/rpr.html
X-purgate-ID: tlsNG-ebf023/1796049385-C2ECEB50-728E75E3/0/0
X-purgate-type: clean
X-purgate-size: 4523
X-Spam-Status: No, score=-23.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	INCLUDES_PULL_REQUEST,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: David Woodhouse <dwmw@amazon.co.uk>

The following changes since commit 9cda597a1a3903d090e8e55e23f5b8a859da88ab:

  Merge tag 'pbouvier/pr/fixes_11.2-20261127' of https://gitlab.com/p-b-o/qemu into staging (2026-11-29 13:42:36 -0800)

are available in the Git repository at:

  git://git.infradead.org/users/dwmw2/qemu.git tags/pull-xen-20261130-1

for you to fetch changes up to 48dd923e01abb4afd56dda31596455df5c5888a6:

  hw/i386/kvm/xen_evtchn: Allow unmapping an emulated MSI PIRQ (2026-11-30 13:50:20 +0000)

----------------------------------------------------------------
KVM/Xen fixes for 11.2

Round up a bunch of open tickets in time for the 11.2 release. As noted in
https://lore.kernel.org/all/20261124232247.23169-1-dwmw2@infradead.org/ I
used AI for almost all of this. I was hoping the policy change would go in
first, but I'm offering these for inclusion in time for 11.2 anyway.

Most notably, this fixes:

 • CVE-2026-61403: xen_xenstore get_req() copies a full header length
   regardless of how much was already consumed, so a guest feeding the
   header in two parts overshoots req_offset and the next length
   calculation underflows: a guest-controlled linear heap overwrite.
 • CVE-2026-123069: the per-vCPU Xen timers survive ACPI ejection of
   their vCPU, with the freed CPUState as the callback opaque.
 • CVE-2026-123070: PHYSDEVOP_eoi and irq_status_query index the PIRQ
   tables with no bounds check (OOB read).
 • CVE-2026-123071: the xen-console output trim underflows when the
   frontend sets a small enough 'limit' — up to ~2 KiB of
   guest-controlled bytes written *before* the buffer.
 • CVE-2026-123072: xen-9p-backend re-reads the guest's ring indices
   after validating the request, so the iovecs can reach up to 1 MiB
   past the end of the ring mapping (OOB read, disclosable via Twrite).
 • CVE-2026-123074: grant copy segments weren't validated against the
   page size. I don't believe this one is guest-reachable in-tree
   (xen-block already bounds its segments), so this is hardening to
   match Xen's GNTST_bad_copy_arg.

----------------------------------------------------------------
David Woodhouse (21):
      hw/xen: Fix partial request header handling in emulated XenStore
      i386/xen: Don't resample GSI when per-vCPU upcall vector is in use
      i386/xen: Free Xen vCPU timers when a vCPU is destroyed
      hw/xen: Publish backend features before setting state to InitWait
      hw/i386/kvm/xen_gnttab: Fix error handling in xen_be_gnttab_map_refs()
      hw/xen: Validate grant copy segments against the page size
      hw/i386/kvm/xen_evtchn: Validate PIRQ numbers in physdev operations
      hw/i386/kvm/xen_evtchn: Fix off-by-one in do_remove_pci_vector()
      i386/xen: Don't inject event on invalid port in qmp_xen_event_inject()
      hw/i386/kvm/xen_evtchn: Reuse existing backend port in find_be_port()
      hw/i386/kvm/xen: Don't leak gnttab handle on reset
      hw/i386/kvm/xen_xenstore: Apply offset before truncation in xs_append_strings()
      hw/char/xen_console: Fix buffer trim when size exceeds twice the limit
      hw/9pfs/xen-9p-backend: Use validated snapshot for request iovecs
      hw/9pfs/xen-9p-backend: Validate the request header size field
      hw/9pfs/xen-9p-backend: Validate frontend-supplied connect parameters
      hw/9pfs/xen-9p-backend: Close event channel handle on disconnect
      hw/net/xen_nic: Bound the TX and RX rings' producer index
      hw/xen: Bound the rep count of PIO and MMIO ioreqs
      hw/i386/kvm/xen_evtchn: Hold port_lock for whole of bind_pirq_op
      hw/i386/kvm/xen_evtchn: Allow unmapping an emulated MSI PIRQ

 hw/9pfs/xen-9p-backend.c          | 65 +++++++++++++++++++++------------------
 hw/char/xen_console.c             | 20 ++++++++----
 hw/i386/kvm/xen_evtchn.c          | 58 ++++++++++++++++++++++------------
 hw/i386/kvm/xen_gnttab.c          | 22 +++++++++++--
 hw/i386/kvm/xen_primary_console.c |  3 ++
 hw/i386/kvm/xen_xenstore.c        | 31 +++++++++++--------
 hw/net/xen_nic.c                  |  9 +++++-
 hw/xen/xen-bus.c                  | 16 +++++++++-
 hw/xen/xen-hvm-common.c           | 19 ++++++++++--
 hw/xen/xen-operations.c           | 11 +++++++
 target/i386/kvm/kvm.c             |  6 ++++
 target/i386/kvm/xen-emu.c         | 43 ++++++++++++++++++++++++--
 target/i386/kvm/xen-emu.h         |  1 +
 13 files changed, 228 insertions(+), 76 deletions(-)


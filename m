Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CE01606A31A
	for <xen-devel@archiver.kernel.org>; Fri, 11 Dec 2026 08:00:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=kVkoU6ai
Received: from list by lists.xenproject.org with outflank-mailman.1523430.1710201 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbvYY-00071H-Pn; Fri, 11 Dec 2026 08:00:42 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1523430.1710201; Fri, 11 Dec 2026 08:00:42 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbvYY-00071A-M1; Fri, 11 Dec 2026 08:00:42 +0000
Received: by outflank-mailman (input) for mailman id 1523430;
 Fri, 11 Dec 2026 08:00:41 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <uugzozefng@proton.me>) id 1xbvYW-000714-RR
 for xen-devel@lists.xenproject.org; Fri, 11 Dec 2026 08:00:41 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xbvYW-003l7g-6f
 for xen-devel@lists.xenproject.org; Fri, 11 Dec 2026 09:00:40 +0100
Received: from [10.42.69.8] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <uugzozefng@proton.me>)
 id 6b1bada5-bab6-0a2a0a5309dd-0a2a4508ad4c-20
 for <xen-devel@lists.xenproject.org>; Fri, 11 Dec 2026 09:00:40 +0100
Received: from [109.224.244.26] (helo=mail-24426.protonmail.ch)
 by tlsNG-c1860d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <uugzozefng@proton.me>)
 id 6b1bada7-f659-0a2a45080019-6de0f41ad47d-3
 for <xen-devel@lists.xenproject.org>; Fri, 11 Dec 2026 09:00:40 +0100
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=protonmail2 header.d=proton.me header.i="@proton.me" header.h="Date:To:From:Cc:Subject:Message-ID:Feedback-ID"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1796976029; x=1797235229;
	bh=mnkLg561M3UR2TovshM0ueYgrGXbHPMUSlJqWShgRdU=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=kVkoU6aiFD2W9WW8joOiD2YrdszcngTPQYkYWKgmwIx5VGkOXbd6hFTkXWqR65vRN
	 QcygimoEGuwlrnqafAOiik1O9YYNb/d6PQ2nV0LjzMiGzZY8fq7QhTEQZVKaFzsxst
	 yVUpshDBvYhe8hAOTfGIADY7UchHxjuKsnhCK132co6jCbaO61GiGkMm9lt5tPW3ms
	 KeM88LqUo0KblrUJFYGgCnT5lS6bdAJJyzMvh3kjxqdXgcztL6nW4Fh6kYpU6uYETW
	 wDCf+u/4xxWu4AFhEFfgsuuHQtHw2bKCVIRfkHbqGQo+ivkcbWnFWyfHO6lf2Ast2o
	 6qtRE2CAoROFw==
Date: Fri, 11 Dec 2026 08:00:18 +0000
To: xen-devel@lists.xenproject.org
From: faycalbaklouti <uugzozefng@proton.me>
Cc: Anthony PERARD <anthony.perard@vates.tech>, Juergen Gross <jgross@suse.com>
Subject: [RFC PATCH] tools/libs/vchan: initialize the structure before error paths
Message-ID: <179697601127.1478221.11641778781224378619@proton.me>
Feedback-ID: 238960084:user:proton
X-Pm-Message-ID: 84f5deac147727b5b35b3dcf165ece33221dd8fd
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-purgate-ID: tlsNG-c1860d/1796976040-CF55C87B-77B74B96/0/0
X-purgate-type: clean
X-purgate-size: 4403
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

libxenvchan_server_init() allocates its structure with malloc() and
sets only some fields before init_evt_srv() and init_gnt_srv(). When
one of them fails, libxenvchan_close() runs on the partly initialized
structure:

- close_xs_srv(), called since commit 3ab6ea992b0e ("tools: remove
  xenstore entries on vchan server closure"), passes xs_path to
  xs_rm() and frees it, but xs_path is set only later, by
  init_xs_srv();
- if the event channel or the shared control page cannot be set up,
  the ring orders are already set but the ring buffers are not, and
  libxenvchan_close() unmaps them when a ring is a page or larger.

The caller can then crash instead of getting NULL back. This happens
when the domain cannot share more pages, for example when it reached
the gntalloc limit (the kernel default is 1024 pages).

This was reproduced in a qube of a nested Qubes OS 4.3 system with
Fedora's xen-libs 4.21.2, not in dom0 and not with a library built
from this tree. With that limit and one qrexec call with 1 MiB rings
(513 pages) open, a second such call exits with SIGSEGV when the new
structure holds old heap data (MALLOC_PERTURB_=3D165) instead of failing
cleanly. A direct libxenvchan_server_init() call, with the gntalloc
limit below the pages already shared so that no page can be shared,
gets SIGSEGV even without MALLOC_PERTURB_. With this change applied
there, both fail cleanly: the call returns NULL.

Allocate the structure with calloc(), in libxenvchan_client_init() too,
where "blocking" and "server_persist" were never set either, and unmap
only ring buffers that were mapped.

The fix was prepared with an AI coding assistant.

Fixes: 1a16a3351ff2 ("libvchan: interdomain communications library")
Fixes: 3ab6ea992b0e ("tools: remove xenstore entries on vchan server closur=
e")
---
Not signed off: I contribute anonymously, and a Xen Signed-off-by needs
the author's real name. If the change looks right to you, please take it
over under your own name.

The early failure needs the calling process or its domain to hit one of
its own limits: event channel ports, grant pages, memory or file
descriptors. With SILO or FLASK, a peer domain that no longer exists is
enough too. I haven't shown a security impact.

Tested: tools/libs/vchan builds without warnings on staging
(f0afc445e945), natively for x86_64 and cross-compiled for arm64. The
crash and the fix were reproduced as described above, in a Qubes OS 4.3
qube with Fedora's xen-libs 4.21.2.

The same change is proposed downstream for Qubes OS:
https://github.com/QubesOS/qubes-vmm-xen/pull/224

An AI coding assistant wrote this mail.

 tools/libs/vchan/init.c | 4 ++--
 tools/libs/vchan/io.c   | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/tools/libs/vchan/init.c b/tools/libs/vchan/init.c
index a081dd4c9a..463507a942 100644
--- a/tools/libs/vchan/init.c
+++ b/tools/libs/vchan/init.c
@@ -335,7 +335,7 @@ struct libxenvchan *libxenvchan_server_init(struct xent=
oollog_logger *logger,
 =09if (left_min > MAX_RING_SIZE || right_min > MAX_RING_SIZE)
 =09=09return 0;
=20
-=09ctrl =3D malloc(sizeof(*ctrl));
+=09ctrl =3D calloc(1, sizeof(*ctrl));
 =09if (!ctrl)
 =09=09return 0;
=20
@@ -413,7 +413,7 @@ fail:
 struct libxenvchan *libxenvchan_client_init(struct xentoollog_logger *logg=
er,
                                             int domain, const char* xs_pat=
h)
 {
-=09struct libxenvchan *ctrl =3D malloc(sizeof(struct libxenvchan));
+=09struct libxenvchan *ctrl =3D calloc(1, sizeof(struct libxenvchan));
 =09struct xs_handle *xs =3D NULL;
 =09char buf[64];
 =09char *ref;
diff --git a/tools/libs/vchan/io.c b/tools/libs/vchan/io.c
index 1f201ad554..a3b1b12f80 100644
--- a/tools/libs/vchan/io.c
+++ b/tools/libs/vchan/io.c
@@ -361,9 +361,9 @@ void libxenvchan_close(struct libxenvchan *ctrl)
 {
 =09if (!ctrl)
 =09=09return;
-=09if (ctrl->read.order >=3D PAGE_SHIFT)
+=09if (ctrl->read.buffer && ctrl->read.order >=3D PAGE_SHIFT)
 =09=09munmap(ctrl->read.buffer, 1 << ctrl->read.order);
-=09if (ctrl->write.order >=3D PAGE_SHIFT)
+=09if (ctrl->write.buffer && ctrl->write.order >=3D PAGE_SHIFT)
 =09=09munmap(ctrl->write.buffer, 1 << ctrl->write.order);
 =09if (ctrl->ring) {
 =09=09if (ctrl->is_server) {

base-commit: f0afc445e94540f0ebc60905225b11b28da822c6
--=20
2.43.0




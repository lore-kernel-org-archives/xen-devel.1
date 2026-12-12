Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A868606A31D
	for <xen-devel@archiver.kernel.org>; Sat, 12 Dec 2026 16:28:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=cxMiptRW
Received: from list by lists.xenproject.org with outflank-mailman.1526834.1711833 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xcPxM-0007k4-7G; Sat, 12 Dec 2026 16:28:20 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1526834.1711833; Sat, 12 Dec 2026 16:28:20 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xcPxM-0007jx-4S; Sat, 12 Dec 2026 16:28:20 +0000
Received: by outflank-mailman (input) for mailman id 1526834;
 Sat, 12 Dec 2026 16:28:18 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <uugzozefng@proton.me>) id 1xcPxJ-0007jr-FC
 for xen-devel@lists.xenproject.org; Sat, 12 Dec 2026 16:28:18 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xcPxI-009x2A-5h
 for xen-devel@lists.xenproject.org; Sat, 12 Dec 2026 17:28:16 +0100
Received: from [10.42.69.4] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <uugzozefng@proton.me>)
 id 6b1d758c-8faa-0a2a0a5109dd-0a2a4504d80a-48
 for <xen-devel@lists.xenproject.org>; Sat, 12 Dec 2026 17:28:15 +0100
Received: from [79.135.106.99] (helo=mail-10699.protonmail.ch)
 by tlsNG-ebf023.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <uugzozefng@proton.me>)
 id 6b1d761f-b57f-0a2a45040019-4f876a634911-3
 for <xen-devel@lists.xenproject.org>; Sat, 12 Dec 2026 17:28:15 +0100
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
	s=protonmail2; t=1797092894; x=1797352094;
	bh=1UoWvkxcIGZwVBpchaJOm6TfQ490JLw6z+OqJLEJpYc=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=cxMiptRWTcviYPsCT0ZFnoABxkQ0BC16UfJz6xSqKTybVTVZLOudc9rFU8hUygNHn
	 jgEaYzWqFPYHtkXpb9pVgQWW/iRnZFSW+Cew+s2TH9JIJKJjyBO/zUQEESjLn6uoib
	 +czJlQ7EdTUoXhXDEGA90un6iG1rOoUF83UfIEuHbSInadVJPNnP2QOzG+nx77FpDC
	 NyUBvfQtKxyjijLQeKyxR+PCnh4VVjJBeyucrNyEdh/77AQp9vp5I6nHH3ZXIrBE0C
	 a/NkOHN0FGtqzBv+exnfzqmPl+yoaG6oK6+QQN62SkYTIAC4l6uQrfm1RG3XE3gjgv
	 9j3PPNKrfWBeg==
Date: Sat, 12 Dec 2026 08:17:51 +0000
To: xen-devel@lists.xenproject.org
From: faycalbaklouti <uugzozefng@proton.me>
Cc: Juergen Gross <jgross@suse.com>, Julien Grall <julien@xen.org>, Anthony PERARD <anthony.perard@vates.tech>, security@xenproject.org
Subject: [RFC PATCH 0/2] tools/xenstored: fix use-after-free after XS_RELEASE with a stubdomain
Message-ID: <179706346248.2832069.3370258683460011985@proton.me>
Feedback-ID: 238960084:user:proton
X-Pm-Message-ID: be9a53f42f21c27d756912ba60275b9709df04d6
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-purgate-ID: tlsNG-ebf023/1797092895-C0EDEB50-9BA3979B/0/0
X-purgate-type: clean
X-purgate-size: 4451
X-Spam-Status: No, score=-19.5 required=3.0 tests=BAYES_00,DATE_IN_PAST_06_12,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

C xenstored can use freed memory after a guest that has a device model
stubdomain is soft-reset. XS_RELEASE does not really release the guest's
connection when a stubdomain holds a reference to it, and the following
XS_INTRODUCE frees a partially read request without clearing conn->in.
The guest's next write to its xenstore ring then lands in freed heap
memory inside xenstored in dom0.

Patch 1 makes XS_RELEASE drop the stubdomain's reference first, as the
domain cleanup path has done since XSA-233. Patch 2 clears conn->in in
domain_conn_reset(). Either patch alone breaks the chain below; patch 2
also covers a toolstack re-introducing a live domain. The patches are
independent and apply in either order.

Why security@ is on Cc: going by Xen's own triage rules, an HVM guest
can trigger this, so it may count as a security issue. It is already
public. The analysis (added 2 December 2026) and an earlier version of
the fix (added 11 December 2026) are in our public audit repository:

  https://github.com/faycalbaklouti/qubes-os-security-lab/blob/main/advisor=
ies/02-outside-threat-model-worth-fixing/26-HIGH-UPSTREAM-xen-c-xenstored-h=
eap-uaf.md
  https://github.com/faycalbaklouti/qubes-os-security-lab/blob/main/patches=
/verified/ecosystem-xenstored-20261211/03-xen-staging-xenstored-0001-connec=
tion-reset-target-release.patch

So there is nothing left to embargo. The security team is copied so it
can decide whether an advisory is needed.

Path, by source reading of staging fd1959f8f6f5:

 1. HVM guest with a stubdomain (device_model_stubdomain_override=3D1).
    libxl sets XS_SET_TARGET(stubdom, guest), and the stubdomain's
    connection takes a talloc reference to the guest's connection.
 2. The guest writes part of a request header to its ring, then calls
    SCHEDOP_shutdown(SHUTDOWN_soft_reset). xl's default on_soft_reset
    is soft-reset.
 3. do_domain_soft_reset() -> soft_reset_dm_suspended() sends
    XS_RELEASE(guest). do_release() calls talloc_free(), which only
    drops the stubdomain's reference, so the guest stays introduced
    with conn->in still set.
 4. The stubdomain is destroyed, the guest is rebuilt with the same
    domid, and libxl__build_post() sends XS_INTRODUCE(guest).
    introduce_domain() finds the domain still introduced, and
    domain_conn_reset() frees conn->in without clearing it.
 5. The new guest kernel writes to its ring. handle_input() sees a
    non-NULL conn->in and writes into the freed buffer
    (in->pend.ref.domid, then guest bytes at in->buffer + in->used).

What was run: a harness that links the real tools/xenstored/*.c from
staging fd1959f8f6f5 with ASan/UBSan and mocks only the Xen libraries
(ring, grant map, event channels, domain state). It replays the xenstored
requests libxl sends in steps 1 to 5:

  mode                                       staging  +1     +2     +1+2
  1 soft reset with stubdom (steps 1-5)      UAF W    pass   pass   pass
  2 dom0 re-introduces a live domain         UAF W    UAF W  pass   pass
  3 release, guest dies, stubdom request     UAF R    pass   UAF R  pass
  4 XS_RELEASE really drops the connection   fail     pass   fail   pass

Not run: an end-to-end soft reset on a real Xen host with a stubdomain.
Steps 2 to 4 on the libxl side come from reading the code; we did not
check them on a running system. In Qubes OS, Qubes' own libxl patches
make the soft reset fail before XS_INTRODUCE, so the write in step 5
does not happen there.

Builds: tools/xenstored with the normal tools flags, debug=3Dy and
debug=3Dn, x86_64, gcc 13.3, -Werror, before and after the series.

The talloc_free() in do_release() goes back to XS_SET_TARGET in 2008.
The dangling conn->in dates from commit cc0612464896 (Xen 4.9). Both
are in every supported release.

This is an RFC without a Signed-off-by: line. It comes from a
pseudonymous contributor who can't certify the DCO, so it can't be
applied as is. If the fix looks right, could a maintainer please take it
over under their own name? An AI coding assistant prepared the patch and
the harness.


faycalbaklouti (2):
  tools/xenstored: drop device model references in do_release()
  tools/xenstored: clear conn->in in domain_conn_reset()

 tools/xenstored/domain.c | 14 ++++++++++++++
 1 file changed, 14 insertions(+)


base-commit: fd1959f8f6f5c9a7cb056eaae65884d9fa4824e4
--=20
2.43.0




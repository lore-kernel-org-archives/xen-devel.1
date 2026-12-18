Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F200606A338
	for <xen-devel@archiver.kernel.org>; Fri, 18 Dec 2026 19:15:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fUW4Je8Y
Received: from list by lists.xenproject.org with outflank-mailman.1540720.1718167 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xedQQ-000855-3Z; Fri, 18 Dec 2026 19:15:30 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1540720.1718167; Fri, 18 Dec 2026 19:15:30 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xedQQ-00084x-0O; Fri, 18 Dec 2026 19:15:30 +0000
Received: by outflank-mailman (input) for mailman id 1540720;
 Fri, 18 Dec 2026 19:15:28 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <gabi.qs.mail@gmail.com>) id 1xedQO-00084l-Gd
 for xen-devel@lists.xenproject.org; Fri, 18 Dec 2026 19:15:28 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xedQN-00DsqX-Th
 for xen-devel@lists.xenproject.org; Fri, 18 Dec 2026 20:15:27 +0100
Received: from [10.42.69.3] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <gabi.qs.mail@gmail.com>)
 id 6b258600-2eae-0a2a0a5409dd-0a2a45038290-42
 for <xen-devel@lists.xenproject.org>; Fri, 18 Dec 2026 20:15:27 +0100
Received: from [209.85.221.51] (helo=mail-wr1-f51.google.com)
 by tlsNG-33051d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <gabi.qs.mail@gmail.com>)
 id 6b25864f-fae8-0a2a45030019-d155dd33e522-3
 for <xen-devel@lists.xenproject.org>; Fri, 18 Dec 2026 20:15:27 +0100
Received: by mail-wr1-f51.google.com with SMTP id
 ffacd0b85a97d-4ed488691d9so755685f8f.1
 for <xen-devel@lists.xenproject.org>; Fri, 18 Dec 2026 11:15:27 -0800 (PST)
Received: from ws-fedora.tail006fee.ts.net ([139.47.60.222])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5be5c673sm20233319f8f.26.2026.12.18.11.15.25
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 11:15:26 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=20260707 header.d=gmail.com header.i="@gmail.com" header.h="Content-Transfer-Encoding:Content-Type:MIME-Version:Message-ID:Date:Subject:Cc:To:From"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797621327; x=1798226127; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=k6QLMbV/xFN9sdv50m4RkhYw4hP9BVRs/yM5RcJbm00=;
        b=fUW4Je8YB+I5rMGWRtoLokWV6lNbekIiWbZivTz0SQ37HysUItoGFLWMJPHcPnrLbl
         XdRqH9V7o0v8S6AGNnqSzpFPMvPEA+ljNhUaRtkNG8BlPlHP796fi6yG+6h52Y/MFUTO
         9SoSJ96XwnljqcrOxFSdhUstS9PoLoAA3IlWzLQACikpboIZ3CMmKG56tevufKWSD2+g
         jxDrKK1O7agYG0bJTijBP3Gm9P9WxwTRr5Vhq4onGlzcKgh4pbe5DPdVll79l7o2HKBR
         EIdl4lsoyEN1Rqff6KBDEp/PH9UgcSt4IMKMNdmt00MRlUQ9woTqyZ+JXjia9keVS2mV
         vOWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797621327; x=1798226127;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=k6QLMbV/xFN9sdv50m4RkhYw4hP9BVRs/yM5RcJbm00=;
        b=dIiIA/lGJRFBdl87ifPKtXVsEFcgVFDnOrOfIJixiW8nIG35da+ZUeMCtFUJ1nFMlm
         G3C/ToN2Q0m914bHeV7f/6xlUPtdxaPk8Fo7WFDxjSMdKSEMHMBU2oD2jVaMsAzFqOND
         N2WJgxgWauEmIzRiBkhmSz+vsyXOyDk+8+IMfvrsLfvgHMW+F84ZUUEuogX3XQLHwNhH
         jOYaGk1Xxc29na2570JcnvIMXAQosMrp2x6xhjcw0Kldt9l/ZrBowK0Z4pPFqKwlIOK+
         +zI+JqPVyAz2q6mm7JHtcX/rM+eephRaU63L8rY5ceY5OlvVDvqktzk9HIIBkREu88V8
         4TfQ==
X-Gm-Message-State: AB4q+uFeUlUzKbxuXwRlYG/nB0Eh4tzU+FP5FxjyH5Ffxps7RGi3WAUh
	aAq3mc6EOHIgxZE8cEhW54XkjBpgdNbX81fsqfTnZDi+VVnDDm/CQJUuCB/rbA==
X-Gm-Gg: AZFdTZfH/lUL72c1868VAqPncaIBEbUEXO7CuIvauqY3HSV3ySLWS4LJ9Z+HyYQygWf
	TU6M8vp2x4wZ5/XK5zy14DrVwIX3pDYcaiagw4rnlWRKOj/ZzShRGWB7kLUVqu+oOEKImpeCf/+
	x8F2/OBJF0d7FMoyEHV7vg25QIo4HZrwzAar0+rzE0qJXvkWNNuqUWSGZpMuHm+Psz0YZ+Kna5I
	gnyWrPvOFafECzWXwCijdbd70nGjBf7gGtVI600nmdMhHsa98NcHDZhRv8GFJBrdrtPtr5op7Dy
	jPrs/VTUYCbXZv37cQ7EwR2b3SBUNb1V65RA3Yr358uxzoKDjOM34+7lR0jbSGWNvXSOFvKpoI1
	wmuQtdOx6WtOD/dQCMh1QqU3lSQZbTHxsnA7lVPDsoEpN/e8FbFXje3Nx5yv+GF3qifSjS723u4
	gnGj9t7g4v4UlOgMQao6dfZXpB7VMBS23UVjvKrl/LtCWUNaFMeHGJwjr5wYQhKbKFqz1Q+qTHc
	u2zd5ldE2vQuXJsyBx+4zCkmbwNjY2wH7pqlyYc7zr5ILjqT3Y9u5nbI8iXNeYeD09fJ2r2l5JT
	Aiwxe8It2oyEmhRNyDV0SK/c0X2mmjbMVK0p8TjiBsHt9YB8w7td0lGhNiXtOrPT/RsWx7ZnuA=
	=
X-Received: by 2002:a5d:64cc:0:b0:4ee:f86:ee4a with SMTP id ffacd0b85a97d-4ee0f86ef0fmr3571065f8f.9.1797621327009;
        Fri, 18 Dec 2026 11:15:27 -0800 (PST)
From: =?UTF-8?q?Gabriel=20Quint=C3=A1ns=20Souto?= <gabi.qs.mail@gmail.com>
To: xen-devel@lists.xenproject.org
Cc: Luca Fancellu <luca.fancellu@arm.com>,
	Stefano Stabellini <sstabellini@kernel.org>,
	Julien Grall <julien@xen.org>,
	Bertrand Marquis <bertrand.marquis@arm.com>,
	Michal Orzel <michal.orzel@amd.com>,
	Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>,
	=?UTF-8?q?Gabriel=20Quint=C3=A1ns=20Souto?= <gabi.qs.mail@gmail.com>
Subject: [PATCH v2 0/2] xen/arm: p2m: free 1GB static shared memory on domain destroy
Date: Fri, 18 Dec 2026 20:15:17 +0100
Message-ID: <20261218191519.40322-1-gabi.qs.mail@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-33051d/1797621327-6CEDA4E9-787BEA7B/0/0
X-purgate-type: clean
X-purgate-size: 2565
X-Spam-Status: No, score=-10.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Static shared memory can map a 1GB region into the borrower with a
single level 1 foreign entry, but level 1 puts were not implemented in
p2m_put_page(). When the borrower is destroyed, the extra reference it
holds on every page of the region is left behind, so the pages are never
freed and destroying the owner afterwards never completes.

Patch 2 is the main fix: relinquish_p2m_mapping() now splits the 1GB
mapping into 2MB blocks, so the puts go through the level 2 path and
can be preempted. A page from the P2M pool is reserved when the 1GB
mapping is created, so the split can't fail. Patch 1 fixes a separate
issue in the split error path, where references were put on the copied
entries while the superpage was still mapped, and patch 2 depends on
it.

To reproduce it, I used a dom0less setup on QEMU virt (cortex-a72,
GICv3, -m 4G) with CONFIG_STATIC_SHM, where domU1 owns a 1GB region
allocated from the heap and domU2 borrows it, both at a 1GB aligned IPA:

    domU1 {
        ...
        shm-1g {
            compatible = "xen,domain-shared-memory-v1";
            role = "owner";
            xen,shm-id = "shm-1g";
            xen,shared-mem = <0x00 0x80000000 0x00 0x40000000>;
        };
    };

    domU2 {
        ...
        shm-1g {
            compatible = "xen,domain-shared-memory-v1";
            role = "borrower";
            xen,shm-id = "shm-1g";
            xen,shared-mem = <0x00 0x80000000 0x00 0x40000000>;
        };
    };

The 'q' debug key reports "1G mappings: 1" for both domains. Then, from
dom0, I destroyed domU2 followed by domU1:

  - Without the series, free_memory only went from 1982 to 2497 MB, and
    xl destroy of domU1 never returned. 'q' showed it stuck with
    dying=1 and nr_pages=262144.
  - With the series, both destroys completed and free_memory went from
    1982 to 3525 MB.

Changes in v2:
- Drop the fallback in patch 2 that removed the whole 1GB at once if
  the split failed, and patch 3, which added the level 1 put for it
- Reserve a P2M page when the 1GB foreign mapping is created, so the
  split can't fail

v1: https://lore.kernel.org/xen-devel/20261130164324.47726-1-gabi.qs.mail@gmail.com/

Gabriel Quintáns Souto (2):
  xen/arm: p2m: add __p2m_free_entry() with a put argument
  xen/arm: p2m: split level 1 foreign superpages for preemption

 xen/arch/arm/include/asm/domain.h |  2 +
 xen/arch/arm/mmu/p2m.c            | 83 +++++++++++++++++++++++++------
 2 files changed, 71 insertions(+), 14 deletions(-)

-- 
2.56.1



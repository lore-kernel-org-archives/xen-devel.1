Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D042606A31F
	for <xen-devel@archiver.kernel.org>; Wed, 30 Dec 2026 20:49:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=edera.dev header.i=@edera.dev header.a=rsa-sha256 header.s=google header.b=bldwqT0a
Received: from list by lists.xenproject.org with outflank-mailman.1552893.1724397 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xj0bi-0000DO-Qz; Wed, 30 Dec 2026 20:49:14 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1552893.1724397; Wed, 30 Dec 2026 20:49:14 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xj0bi-0000DH-OC; Wed, 30 Dec 2026 20:49:14 +0000
Received: by outflank-mailman (input) for mailman id 1552893;
 Wed, 30 Dec 2026 20:49:13 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <kavi@edera.dev>) id 1xj0bg-0000D4-RU
 for xen-devel@lists.xenproject.org; Wed, 30 Dec 2026 20:49:12 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xj0bf-00DL8b-E6
 for xen-devel@lists.xenproject.org; Wed, 30 Dec 2026 21:49:11 +0100
Received: from [10.42.69.11] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <kavi@edera.dev>)
 id 6b356dc5-8faa-0a2a0a5109dd-0a2a450bb05c-42
 for <xen-devel@lists.xenproject.org>; Wed, 30 Dec 2026 21:49:11 +0100
Received: from [209.85.219.44] (helo=mail-qv1-f44.google.com)
 by tlsNG-42698a.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <kavi@edera.dev>)
 id 6b356e46-c87a-0a2a450b0019-d155db2cf1d4-3
 for <xen-devel@lists.xenproject.org>; Wed, 30 Dec 2026 21:49:11 +0100
Received: by mail-qv1-f44.google.com with SMTP id
 6a1803df08f44-9265d3719feso61324806d6.3
 for <xen-devel@lists.xenproject.org>; Wed, 30 Dec 2026 12:49:10 -0800 (PST)
Received: from Mac.mynetworksettings.com
 ([2600:4040:2e8e:1200:1186:5e5a:69b5:2d93])
 by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-9248314a9basm270394986d6.21.2026.12.30.12.49.08
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Wed, 30 Dec 2026 12:49:09 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=google header.d=edera.dev header.i="@edera.dev" header.h="Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:Cc:To:From"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=edera.dev; s=google; t=1798663750; x=1799268550; darn=lists.xenproject.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=fIc7WodUzBYtNxhHspJn3xYcv0dfIOLVIPI4zoBGNh0=;
        b=bldwqT0aVAyK65G7oxGJ2BIEr/ABPQ87wGFndwxE1UdYdDNIvRql0a+R7+PFp4Q1A7
         Zhssg1xmuBjPVIos4C8Nc+HsJt1KBkGd1leIxdILW34x1d5Wi72v13WvwCbfsgGBPIN/
         GajpBCrysOwoHf6lw51rrh75PGwObQoN7anM861UT25tiboB0vAPR2Mq/oNS0AkB+De6
         QW1y9PTob7CcGwB7bU651AjA6tnGbjHDUWmWOxfhHLTa/fivxI/oEAvOHIUOKGTjGkBb
         BX/Hj7SW5R4izOuWX/Jlm8SnofbYyE6v9CtYqZ91AZLiafVrVgyglcypx8OU8SLgopZR
         VfAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798663750; x=1799268550;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fIc7WodUzBYtNxhHspJn3xYcv0dfIOLVIPI4zoBGNh0=;
        b=RkUjMMOgKmItxYDUI8Vh9wsqj14WLRJnzxJ16Vy+/OF4kvm6ELxzt5GVDUs2wEt4uA
         brlcws83Jc/GGzAkCBYktJn4YVNHzMhWnNKECZ1Mr1vwkUEK/0wOocyomNMosQ6Q+wq1
         H4FsbCq1gZPb35DtNmPWU7SsrzhDOdUZC1+bVTssjhNRjJKW/25doEvxHFAoQ5Z7tGXU
         ZmOKsT7biX/sCNH7NFCdqQmQcwlGd4RFFwJljUI3J1Nj2jfPiK7SvXSoodKxOunIZcm9
         4AesX7e/H9C+bCdyuDjf4T3Nv40TRucuRnqXC3QxQev6Kn/Y/UilJMsJyQbrOLGv6qAO
         DjIQ==
X-Forwarded-Encrypted: i=1; AL+hErGgwzi0LfC2hpiTyREi+LIOrXyLX+H1BtdLV8of/WhKwKuWJc6W/uRuFf1WttKIEIPvZ5aId2mqKi4=@lists.xenproject.org
X-Gm-Message-State: AB4q+uEfwxxfMl0f9Lp8qx705CWZsoqlL5zopZHtzr5TtpXewJWSaahu
	JL6OWcbmdUMXOxGeP5A/kzQ7V1XCzCiet7XtRajRjguDLskpcrDvym0g+fpbtqwPvRM=
X-Gm-Gg: AZFdTZfpWrJobbLlwmka5B/r8qKS83h5bY+16w2MAiKLaLz5dSwNW6tn62Q9c4cnlQw
	O8mN66vZ4wjIxA7Lzf18QzZKWwE+cXQ6WjxlzZfGNjuHkfKGKdIHn3Zqn+KEz7upWGBhfeD2CAB
	kmOL/kQ6a1oX0pOp732+BF2yM00Wn79qx6yX8LBE9LR39OYZEaTJe8CPAHmypKmcgQa3fT+VYAT
	FF7B9EZcdOvjFx5Wfaijqx1uV1E4PL95fAdcwiExoNGQ2k2FSfpD0Wpczi+kglYO8OUeVa/68pN
	qVGueE8uy7Qx0+tIMXmEs/0y3qvOmf6fQmW3ryrPkUYLH+Y9f8dZlMaQnSIbEdYbpLKywdmIID4
	Z3rph21tCuD1CmV2YTBBlCxz19vLvGWbEURmbro1MCqblFT/pAl9rRaUm27zH4OndVkDRIGbFZy
	jcKVs0CfEnjlPpN7JNpYDigq9FQoF2YJXIRwg3h6SFrkHkUCQmswmH+rOb/zE9iEUsuWSMwRWKi
	9c2axeDQAJx2ZiFXREyWEO7ncQKA4uV2APwXh9y93KxVd+tGZoTYOLRAnkDft1H6TqwHuEypvZc
	aXAxtLgOb0lBcDCseTzctFb9KoZ2Sle4hpD2Qcw8PtprQs2qgPZZCLQzFgEsLS54jtCo1KrEKnc
	kKzQCymIP2uWP
X-Received: by 2002:a0c:f40f:0:b0:926:550e:7ce8 with SMTP id 6a1803df08f44-926550e7de1mr425191266d6.38.1798663749469;
        Wed, 30 Dec 2026 12:49:09 -0800 (PST)
From: Kavitha Daula <kavi@edera.dev>
To: Juergen Gross <jgross@suse.com>,
	Boris Ostrovsky <boris.ostrovsky@oracle.com>
Cc: Thomas Gleixner <tglx@kernel.org>,
	Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	"H . Peter Anvin" <hpa@zytor.com>,
	x86@kernel.org,
	xen-devel@lists.xenproject.org,
	linux-kernel@vger.kernel.org,
	Kavitha Daula <kavi@edera.dev>,
	stable@vger.kernel.org
Subject: [PATCH] x86/xen: clear the user pgd pointer when freeing it
Date: Wed, 30 Dec 2026 15:49:03 -0500
Message-ID: <20261230204903.50697-1-kavi@edera.dev>
X-Mailer: git-send-email 2.50.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-42698a/1798663751-6750864D-01431A0E/0/0
X-purgate-type: clean
X-purgate-size: 2230
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

For a 64-bit PV guest, xen_pgd_alloc() stores the address of the user pgd
in page->private of the kernel pgd's page. xen_pgd_free() frees the user
pgd, but leaves the pointer in place.

page->private shares its slot with ptdesc->ptl. Since the commit below,
pagetable_dtor() is also called for the pgd, and it frees ptdesc->ptl if
the page table locks are allocated separately. This is the case when
spinlock_t is larger than a long, e.g. with DEBUG_SPINLOCK or PREEMPT_RT.
The user pgd, which was already freed, is then passed to
kmem_cache_free(). With PROVE_LOCKING enabled, a PV dom0 crashes during
boot:

  BUG: kernel NULL pointer dereference, address: 0000000000000000
  RIP: e030:kmem_cache_free+0x9f/0x430
  Call Trace:
   <TASK>
   pgd_free+0x111/0x170
   __mmdrop+0x57/0x160
   dma_resv_lockdep+0x2b9/0x390
   do_one_initcall+0x41/0x220
   kernel_init_freeable+0x22d/0x440

Clear page->private after freeing the user pgd.

Fixes: d95936a2267c ("mm: introduce ctor/dtor at PGD level")
Cc: stable@vger.kernel.org
Signed-off-by: Kavitha Daula <kavi@edera.dev>
---

Notes:
    Tested on f69035c81d74 with PROVE_LOCKING, as a PV dom0 under Edera's Xen
    4.22 tree (in QEMU). Without this patch, dom0 crashes during boot. When
    booted with slab_debug=F, it warns that the object is not in a slab page
    instead. With this patch, dom0 boots and runs 2000 short-lived processes
    without warnings, with and without slab_debug=F. PREEMPT_RT was not
    tested.

 arch/x86/xen/mmu_pv.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/arch/x86/xen/mmu_pv.c b/arch/x86/xen/mmu_pv.c
index 377c3c0d9..6263af162 100644
--- a/arch/x86/xen/mmu_pv.c
+++ b/arch/x86/xen/mmu_pv.c
@@ -1493,8 +1493,14 @@ static void xen_pgd_free(struct mm_struct *mm, pgd_t *pgd)
 {
 	pgd_t *user_pgd = xen_get_user_pgd(pgd);
 
-	if (user_pgd)
+	if (user_pgd) {
 		free_page((unsigned long)user_pgd);
+		/*
+		 * page->private shares its slot with ptdesc->ptl, which
+		 * pagetable_dtor() frees if it is set.
+		 */
+		set_page_private(virt_to_page(pgd), 0);
+	}
 }
 
 /*

base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
-- 
2.50.1 (Apple Git-155)



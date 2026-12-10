Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3139B606A31A
	for <xen-devel@archiver.kernel.org>; Thu, 10 Dec 2026 20:55:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yGLBBlPI
Received: from list by lists.xenproject.org with outflank-mailman.1522800.1709810 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xblAf-0006j2-UB; Thu, 10 Dec 2026 20:55:21 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1522800.1709810; Thu, 10 Dec 2026 20:55:21 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xblAf-0006iv-RH; Thu, 10 Dec 2026 20:55:21 +0000
Received: by outflank-mailman (input) for mailman id 1522800;
 Thu, 10 Dec 2026 20:55:20 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <balaandeguefrancoislionnel@gmail.com>)
 id 1xblAe-0006ip-H6
 for xen-devel@lists.xenproject.org; Thu, 10 Dec 2026 20:55:20 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xblAd-004Lo6-NH
 for xen-devel@lists.xenproject.org; Thu, 10 Dec 2026 21:55:19 +0100
Received: from [10.42.69.6] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <balaandeguefrancoislionnel@gmail.com>)
 id 6b1b119c-e002-0a2a0a5209dd-0a2a45069e36-18
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 21:55:19 +0100
Received: from [209.85.128.51] (helo=mail-wm1-f51.google.com)
 by tlsNG-16d1c6.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <balaandeguefrancoislionnel@gmail.com>)
 id 6b1b11b7-195a-0a2a45060019-d1558033a45a-3
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 21:55:19 +0100
Received: by mail-wm1-f51.google.com with SMTP id
 5b1f17b1804b1-4bc08ef4666so205085e9.0
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 12:55:19 -0800 (PST)
Received: from bala-Latitude-5580.. ([102.245.4.79])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc28897d95sm6526445e9.9.2026.12.10.12.55.17
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 12:55:18 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=20260707 header.d=gmail.com header.i="@gmail.com" header.h="Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:Cc:To:From"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796936119; x=1797540919; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ir5ig8Ss9YHmcIjmgOuvMLvdy2BDV5ei5gvmv7Ri7Jg=;
        b=yGLBBlPII+HVN8Ch0pJMitSS2ilt66Bq/qVPRpTiz30+JQJX8wKYpOr1q8TV1WNk6r
         4SM2eo4+pmUB1GJvx8+Ad8hXNMq4qno+v1DfcJ6QCXW1SpxV1LtbNmxsaoGmed9eOqF4
         NUISo+AOyGaDcdcFBq4y46/UyI1NFyE3xiHfvZITkCwmLzNACG/D3INJ72FkX1Vqekva
         wiI+lf3NzPftiFb2YSeA2mILZzNGmRCOIDENBB/jfRapIGCHAdvxvdVEO663k5o9sanI
         f4Bo0vp9j6B7XPhjbvhw9NZO/n+71XbtPgOQUFJla9bLQsrvoK2jqPabQL02TM5MlJIf
         HAuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796936119; x=1797540919;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Ir5ig8Ss9YHmcIjmgOuvMLvdy2BDV5ei5gvmv7Ri7Jg=;
        b=cpqc5YElqDxC0gbR4ahko6M3cXw5Klwj7421asqkpEQiBSV2ZSy7Hd2JGAcElXWx0Q
         XQrVLqrHcnkDq6E2lrO3MZOQFghH2uv7DFTNxb1dLxUqp9Bn+muyo6vYO3SZ1lgij/w2
         jMgHHKc+a1vTruOD3ogDmZIWGe5VJB9XX2zzflAnwAP4XUEHlgv6FS1OvvG3xuoqSyIs
         6P29ZIv30ipvBy8jGHrxqCBlKnN3rXfCeqSbIc04yPjrgJeewUckZlhVlAdSTjX9AXh2
         4iu7INR80/VkEukTR6ilQXAeWhmyE0jcsx1B11WGhlYAUFzIRpGiVQvA10sOmATQlJqT
         XO2w==
X-Gm-Message-State: APuU4Z/NUJRJSqh6cZPALh9eOawb2uHqJwTf8i5GGYrgM6lHaoksdnAU
	oxHSROLAwZtjlvRNc2rLCK8fbSir4s7Vrn2G68zhq95b0FyJsiyea+jHmzeHJA==
X-Gm-Gg: AZFdTZd6cQrxn0xfy4BGu7oa4GtUp+q82lzJiNc+cvkuyXhiSYl9kSXVLSfuL4chOhi
	Ly7mNhsOD8kjlKUWpy8WPiE55PwxlvRFo4bxsvCIIY+lUGhrGc819iyHqP3Ig01yQnoNimvy0kr
	P5dVXbjbBekqSL052eBtZYVGnvX37A0XCUWxQCLoLxhPypronRFGxRb4o6/KYozxlQAPDJvvhor
	hfG9RUT9kVzdwBwl3PXoch0UgFePtllNt6EgkUYSkc55eqil8a61fDlFVqf6heIcbSGpecxseUi
	YNLDFM7Nv3sdQ7qQlpSW6WsUdu7DTTOaWC/VE9tj1K/0m1VMtjMiHX/rXpQcbCUWcujHaAgQj/0
	wrrRjIL+fBEY6TYK3cv2eocuzXr97hQqwqd9hu67eCqbDCX08eyqDK+NKjM6d3fgGlGrWXyxN+R
	ZQQCJJBooUlHPvc13uRgR0A5mw/04ZIQ93BM92lG9uh8kE0xe0CwTlaqT7ExgSjQWDjKcjcbJ1V
	KVi4Nn47Rvg6wwN2zxUaQLaf+5UDZOTn85tCB6M+T5cK46pbNCfdTxt6KYXn+R11fzM1G6MvuZK
	G0D/IHoG4/YAX9LzmqKeyqOErUUEcH+CTQUzYiU8V8Sp8c/yrQj6If1dmDQ=
X-Received: by 2002:a05:600c:630f:b0:4bb:5fd1:92aa with SMTP id 5b1f17b1804b1-4bc286e088fmr4930595e9.15.1796936118902;
        Thu, 10 Dec 2026 12:55:18 -0800 (PST)
From: =?UTF-8?q?Bala=20Andegue=20Fran=C3=A7ois=20Lionnel?= <balaandeguefrancoislionnel@gmail.com>
To: xen-devel@lists.xenproject.org
Cc: Juergen Gross <jgross@suse.com>,
	Anthony PERARD <anthony.perard@vates.tech>
Subject: [PATCH] tools/9pfsd: fix crash on stat of the share root
Date: Thu, 10 Dec 2026 21:54:04 +0100
Message-Id: <20261210205404.1656164-1-balaandeguefrancoislionnel@gmail.com>
X-Mailer: git-send-email 2.39.2
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-16d1c6/1796936119-F4C0777B-6BDEA7CB/0/0
X-purgate-type: clean
X-purgate-size: 2401
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The path of the root fid is ".", which contains no '/'. strrchr()
therefore returns NULL, and NULL + 1 (i.e. the address 0x1) is
passed to fill_p9_stat() as the file name. Reading a string at that
address makes xen-9pfsd crash, so any guest that requests stat on
the root of its share kills the daemon running in dom0.

Use "/" as the name when the path contains no '/', as required by
stat(5): the name "must be / if the file is the root directory of
the server". No other fid is affected: p9_walk() and p9_create()
build every other path by appending '/' and a name, and name_ok()
rejects empty names, "." and "..".

Fixes: 01c569f3fca5 ("tools/xen-9pfsd: add 9pfs stat request support")
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Bala Andegue François Lionnel <balaandeguefrancoislionnel@gmail.com>
---

Notes:
    Tested as a Xen PV guest on x86_64 (Xen 4.23-unstable built from
    staging, nested under QEMU/KVM), with a Unikraft guest mounting a
    9pfs share from dom0 (backend xen-9pfsd, version=9P2000.u).
    
    Without the patch, the first stat of the share root segfaults
    xen-9pfsd; the crash was located with an AddressSanitizer build in
    p9_stat(). With the patch, stat on the root returns normally, the
    daemon keeps running, and reading and writing files over 9pfs still
    work.
    
    xen-9pfsd is "Experimental" in SUPPORT.md, so it is not security
    supported, and I am sending this fix publicly.

 tools/9pfsd/io.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/tools/9pfsd/io.c b/tools/9pfsd/io.c
index 14cfcaf568f7..cd5c5c983916 100644
--- a/tools/9pfsd/io.c
+++ b/tools/9pfsd/io.c
@@ -1240,6 +1240,7 @@ static void p9_stat(struct ring *ring, struct p9_header *hdr)
     struct p9_fid *fidp;
     struct p9_stat p9s;
     struct stat st;
+    const char *name;
     int ret;
 
     ret = fill_data(ring, "U", &fid);
@@ -1261,7 +1262,8 @@ static void p9_stat(struct ring *ring, struct p9_header *hdr)
         p9_error(ring, hdr->tag, errno);
         goto out;
     }
-    fill_p9_stat(device, &p9s, &st, strrchr(fidp->path, '/') + 1);
+    name = strrchr(fidp->path, '/');
+    fill_p9_stat(device, &p9s, &st, name ? name + 1 : "/");
 
     fill_buffer(ring, hdr->cmd + 1, hdr->tag, "s", &p9s);
 

base-commit: 2bf7118ea80ad18452a3d56dec2a12204eedb98c
-- 
2.39.2



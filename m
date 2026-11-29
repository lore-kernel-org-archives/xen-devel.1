Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9783606A31C
	for <xen-devel@archiver.kernel.org>; Sun, 29 Nov 2026 00:42:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pSfHMoPl
Received: from list by lists.xenproject.org with outflank-mailman.1506847.1700242 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xXSzK-0000Ma-Vo; Sun, 29 Nov 2026 00:41:54 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1506847.1700242; Sun, 29 Nov 2026 00:41:54 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xXSzK-0000MS-RB; Sun, 29 Nov 2026 00:41:54 +0000
Received: by outflank-mailman (input) for mailman id 1506847;
 Sun, 29 Nov 2026 00:41:53 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <oss.patchbox@gmail.com>) id 1xXSzI-0000ML-UU
 for xen-devel@lists.xenproject.org; Sun, 29 Nov 2026 00:41:53 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xXSzI-001Q0x-7k
 for xen-devel@lists.xenproject.org; Sun, 29 Nov 2026 01:41:52 +0100
Received: from [10.42.69.10] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <oss.patchbox@gmail.com>)
 id 6b0b73ae-bab6-0a2a0a5309dd-0a2a450ae832-44
 for <xen-devel@lists.xenproject.org>; Sun, 29 Nov 2026 01:41:52 +0100
Received: from [209.85.210.41] (helo=mail-ot1-f41.google.com)
 by tlsNG-4011c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <oss.patchbox@gmail.com>)
 id 6b0b74cf-f2d2-0a2a450a0019-d155d229b1f0-3
 for <xen-devel@lists.xenproject.org>; Sun, 29 Nov 2026 01:41:52 +0100
Received: by mail-ot1-f41.google.com with SMTP id
 46e09a7af769-8629c7cc36eso5242252a34.3
 for <xen-devel@lists.xenproject.org>; Sat, 28 Nov 2026 16:41:51 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818
 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
 by smtp.gmail.com with ESMTPSA id
 46e09a7af769-8639825528bsm3939682a34.1.2026.11.28.16.41.48
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 28 Nov 2026 16:41:49 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=20260707 header.d=gmail.com header.i="@gmail.com" header.h="Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:Cc:To:From"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795912910; x=1796517710; darn=lists.xenproject.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=W8/UvNd7/RE73KNRF6whgCpi/OMMAJXxV4zsNztHnLE=;
        b=pSfHMoPldgwJAv3iOLp9zLc4KuiArE7phfik5RBhZU5QsiNeTaBmMsxS/SYSXbQ/2k
         OW3PA37VT5woWc5saJYbyiDdh2+O8+NJ+hNo4MD0y0FSJRQj/QugAVZBYEh8unbLhrTR
         5UCg+PD/GCgOaD1BWt+R8tYstCV9lwOH5bOyJHSJkmZnZu/d1IzT+4eIJ95YLcSs3K7+
         aYA3PxLWgKkwW0YILLZxUQWNPYx+7PBYtlhFY01Sm9n2C305oDHOgvr/NjJL3NF8nXDq
         /Qn2JEAzAWPHsW0ziU8GF7S11Iw9QMDIdSjaitw5NZPNj6ZANB+WFDpeNXmI6dlDeeC0
         lSWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795912910; x=1796517710;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=W8/UvNd7/RE73KNRF6whgCpi/OMMAJXxV4zsNztHnLE=;
        b=FDtqFp3iiHV3n2GkBVeQ3rGxzPs9CNo5+Lplv9be/XH7hwNz+uNTqkA1pDzTOnTF9P
         FQsp0wMqifSu+tzogWp1oS+DP+X4ChKzy0ZPO62a273dzMLtSsiXytZMDKjTBBoawuHW
         CwhNuXHkdr9Z7EuXmtNaJxhkuvOzc72atlfhZonLac2EbozMtI1Gu1clukhoy3kSv8DW
         /CudQxIYatizaIHAAXgHUG0es5mpZdEjtLEptdSdB6Tz3hMn3op8fzVr9I5KhdDDG2s5
         y/3NLIJIDJIy/RlM4hROSnB4VWYeVfYp+xs67xT9CANi0VNeJlX6z0rYBfv5vdgEhTaX
         /4Mw==
X-Forwarded-Encrypted: i=1; AL+hErHT85ENbkCVdh77ePvcgm3MKXFVzWoEVQX40Nbkunn0CWD0aPzvcr385lbJeCoaTqybCVV1EhxUDf0=@lists.xenproject.org
X-Gm-Message-State: APuU4Z9Fewt+LYAp2kcbgyi7DgxlI6SzGs+EHbjKfwYuk8LjjR5dA6oa
	jOlfebqtFrsCQGpll5RrHSuN5c73N7ua3eaU3gGm+FUOVv+rJESpNqQm
X-Gm-Gg: AZFdTZfT3t97yoi4085RaB6GuKFFDidTdOvp4mSkpR34p0j1olANN8xHIuHoauqP0fT
	EQcm0mmMeMn2MOGBVCFZndzaP1AD/F4KBW8w1rdCC0G2TX39G0JGKBvadeaQoQL96NYToqhdPgs
	913hQhVRcd8j5y9nIrwC95/SrzIwUODhzIUlhMfFeP3jQ+GSo7uYQ8imPw8R7W5+SU0c8+hBnfU
	LtLBjJiX2mBgDACi+VdVaY6vB9m+UTVIxNFqiGQzFCkVX55Z4ot0hkKMvraGowtmeImJ++C1Wd3
	MgAyyNSs89Nq5lz0S++yYARE03MctffZ5y4DZyhJjuWgnINWdINI7ZunrZz+im1nj/5h6i6dLMy
	HbYCrlWHGPBCR/2HVXHQ5Vt9CT/Pab+gEtua0l45oAe5fmqQ2Be133YBPI7mE4ZijQLlhYcR3dl
	weXwY1YTDcvKn2HM532vgIYZXNUVaymbT4kbDLA/D567sDQxAoo0JvvR0ME9LHC1j8l6jkHiMLs
	9gvDgJ1PW/+fBJPraZX/guu+NElYu5q0aeHgTF/dJ4/s0wUxnnD8KV2LxdQEmy+vou//x3F1uP+
	Gj+4cIjzJbBApXcAqiJUJGcYZJtu9M+90j5g5fEFNNP6n/JJMFHA9vABCJhRDRRI3SGZtmu3RrM
	7TpDk7UZyxbZxP8dTNzvCwBMymLdCCkUWis9hvHVVNpsMlLu1eIbvbA0UI5zxYgR5nUA=
X-Received: by 2002:a05:6830:84d4:20b0:863:a0e2:399b with SMTP id 46e09a7af769-863a0e23cd7mr3204467a34.8.1795912910488;
        Sat, 28 Nov 2026 16:41:50 -0800 (PST)
From: Yuho Choi <oss.patchbox@gmail.com>
To: Juergen Gross <jgross@suse.com>,
	Stefano Stabellini <sstabellini@kernel.org>
Cc: Oleksandr Tyshchenko <oleksandr_tyshchenko@epam.com>,
	xen-devel@lists.xenproject.org,
	linux-kernel@vger.kernel.org,
	Yuho Choi <oss.patchbox@gmail.com>
Subject: [PATCH] xen/privcmd: unregister xenstore notifier on init failure
Date: Sun, 29 Nov 2026 00:41:43 +0000
Message-ID: <20261129004146.923611-2-oss.patchbox@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-4011c0/1795912912-536D6CFC-C84FBE9E/0/0
X-purgate-type: clean
X-purgate-size: 2467
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In an unprivileged domU, privcmd_init() calls restrict_driver(), which
registers xenstore_notifier when Xenstore is not ready yet. If one of
the device registrations after it fails, privcmd_init() returns without
unregistering the notifier. With XEN_PRIVCMD=m, the module is then
freed while its notifier block is still on the xenstore chain: the next
register_xenstore_notifier() walks into freed module memory, and
init_restrict() would be called from it once Xenstore becomes ready.

Unregister the notifier on the error path, as privcmd_exit() does since
commit cd7e1fef5a1c ("xen/privcmd: unregister xenstore notifier on
module exit").

Fixes: 453b8fb68f36 ("xen/privcmd: restrict usage in unprivileged domU")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
Tested on 8dac6df92a2e in a KASAN guest running as an HVM domU under
QEMU's KVM-based Xen emulation, with XEN_PRIVCMD=m. To keep Xenstore not
ready when the module loads (as when the guest waits for xenstored or a
Xenstore stub domain to start), the guest booted with
"xen_no_vector_callback initcall_blacklist=platform_driver_init", and a
test-only module parameter made the second misc_register() fail. Loading
the module with that failure and then loading it again gives, without
this patch:

  notifier callback init_restrict [xen_privcmd] already registered
  WARNING: kernel/notifier.c:24 at notifier_chain_register+0xd9/0x300, CPU#1: insmod/73

The module came back at the same address, so the chain walk found the
stale entry instead of reading freed memory. With this patch applied,
there is no warning.

 drivers/xen/privcmd.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/xen/privcmd.c b/drivers/xen/privcmd.c
index 221b31611343..5983cf65b471 100644
--- a/drivers/xen/privcmd.c
+++ b/drivers/xen/privcmd.c
@@ -1750,7 +1750,7 @@ static int __init privcmd_init(void)
 	err = misc_register(&privcmd_dev);
 	if (err != 0) {
 		pr_err("Could not register Xen privcmd device\n");
-		return err;
+		goto err_privcmd;
 	}
 
 	err = misc_register(&xen_privcmdbuf_dev);
@@ -1771,6 +1771,9 @@ static int __init privcmd_init(void)
 	misc_deregister(&xen_privcmdbuf_dev);
 err_privcmdbuf:
 	misc_deregister(&privcmd_dev);
+err_privcmd:
+	if (!xen_initial_domain())
+		unregister_xenstore_notifier(&xenstore_notifier);
 	return err;
 }
 

base-commit: 8dac6df92a2e66e2098bbc69061964cfe7e8375b
-- 
2.56.1



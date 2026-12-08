Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DE6C606A31D
	for <xen-devel@archiver.kernel.org>; Tue,  8 Dec 2026 03:32:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=invisiblethingslab.com header.i=@invisiblethingslab.com header.a=rsa-sha256 header.s=fm3 header.b=P0lFWi60;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=XfB7BsL3
Received: from list by lists.xenproject.org with outflank-mailman.1517891.1706673 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xalve-0002Gx-53; Tue, 08 Dec 2026 03:31:46 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1517891.1706673; Tue, 08 Dec 2026 03:31:46 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xalve-0002Gq-28; Tue, 08 Dec 2026 03:31:46 +0000
Received: by outflank-mailman (input) for mailman id 1517891;
 Tue, 08 Dec 2026 03:31:45 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <marmarek@invisiblethingslab.com>) id 1xalvd-0002Gk-5t
 for xen-devel@lists.xenproject.org; Tue, 08 Dec 2026 03:31:45 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xalvc-009i9w-3e
 for xen-devel@lists.xenproject.org; Tue, 08 Dec 2026 04:31:44 +0100
Received: from [10.42.69.12] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <marmarek@invisiblethingslab.com>)
 id 6b177a03-bab6-0a2a0a5309dd-0a2a450ccc3a-8
 for <xen-devel@lists.xenproject.org>; Tue, 08 Dec 2026 04:31:44 +0100
Received: from [103.168.172.149] (helo=fout-a6-smtp.messagingengine.com)
 by tlsNG-d25034.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <marmarek@invisiblethingslab.com>)
 id 6b177a1e-f479-0a2a450c0019-67a8ac95d92d-3
 for <xen-devel@lists.xenproject.org>; Tue, 08 Dec 2026 04:31:43 +0100
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
 by mailfout.phl.internal (Postfix) with ESMTP id 2C247EC00C9
 for <xen-devel@lists.xenproject.org>; Mon,  7 Dec 2026 22:31:42 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
 by phl-compute-04.internal (MEProxy); Mon, 07 Dec 2026 22:31:42 -0500
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 7 Dec 2026 22:31:41 -0500 (EST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=fm3 header.d=invisiblethingslab.com header.i="@invisiblethingslab.com" header.h="Cc:Content-Transfer-Encoding:Content-Type:Date:From:Message-ID:MIME-Version:Subject:To"; dkim=pass header.s=fm1 header.d=messagingengine.com header.i="@messagingengine.com" header.h="Cc:Content-Transfer-Encoding:Content-Type:Date:Feedback-ID:From:Message-ID:MIME-Version:Subject:To:X-ME-Proxy:X-ME-Sender"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	invisiblethingslab.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:from:from:in-reply-to
	:message-id:mime-version:reply-to:subject:subject:to:to; s=fm3;
	 t=1796700702; x=1796787102; bh=2MTdDS2NqxTGhe43X/UcmyDxd3LT3bgM
	lVukAYU5/Bo=; b=P0lFWi601nAzPAjBr8J/pW1t2S1JUawZJgB7S5bI0jYCpU94
	7io0Bg7bA4yZvEUJZ35V28yAtQo39Plgmo5syw/5QM+7AHGSIFtcYQH7XiV/bKoR
	vi019R5V/xQ7JhFs3eHJ/L8jiU/cyKO4b7ew26UnS0HH93w/u9dBDEqhTx6fPDBg
	AbzGtiv490B9zlkkO1I+fasWSXqeNXeezk53OAIB4YxMV0ldNFBe5wJzRbddTwdx
	9uF7DFS4xgbApt4w9ZS0SyDQBnMzHadNWyJI6OOZtqMRyZl1rSTwIcWQuUxNS6jP
	GONUgo7Iqx2u1zubbwUF/EL0VVdUmMCKA7G6cw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:message-id:mime-version:reply-to:subject
	:subject:to:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=
	fm1; t=1796700702; x=1796787102; bh=2MTdDS2NqxTGhe43X/UcmyDxd3LT
	3bgMlVukAYU5/Bo=; b=XfB7BsL3YD3fM1XxK75YvKaPabrZ32MVl6BhIMFFTmIN
	b/CZKcija45Anu+ZbN+cYQPtHRhcXuOWSb0KY4wf/W5IWKQk7QceZJZmmZlnBqik
	Ca5kQG/mu0wNgiWwZJkcXdsldcYtIZw0Y78ZZvYM7q1MFwcI5hA5+yIxA0TUZ4fJ
	X88vWTesfb/0J40Kd6R5z4kYV6RCKgCwQMImxECQaG6M/nrL+6sBrv9k1GS9XcwP
	nZbMs0AfoxTgmKcOnLNYSJG/UWLIpx7mKs2F3w/T0IcMWNke5U9AAZTXhjNKnPqC
	WoD1xA4TCLznvmz35FzsN8MfvDGXkBMmDqi0yW4k+Q==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=invisiblethingslab.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796700702; d=invisiblethingslab.com;
	mf=PG1hcm1hcmVrQGludmlzaWJsZXRoaW5nc2xhYi5jb20+;
	rt=PHhlbi1kZXZlbEBsaXN0cy54ZW5wcm9qZWN0Lm9yZz4=;
	s=fm3:rsa-sha256:fNvaqUFEUWE5pQq+fG565+HfSjFIYK8Vb9T95OvutDFBjEQ
	Ne5+b/KB11OUOOou6pxf9KfeKdPZiznBfhFV/cVGA8x7pK1ZYdxRMCCHsGAcpOXw
	RlLL/aWIQoOjx4vlcfMj70ZazHXFDuwzFYus+kBqPLDFH96STIah/n59+073xWWf
	Cn9eRVMDjQmJQF/t0HQdPxC6Rc5CUS/teSTA8aOb6sToSlwa41M2QynBwKv+8yvz
	uWV3UHgeMwNQbDo0vHuVjaf1Q9vf/JLfuLpc6UX0Ko1NA3hy3hB25fPxisDDrW5O
	EsI3o3eMG+4zz2YagO9Ukb9CkcmhNgBSMBt2esQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=10;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,message-id,mime-version,subject,to;
Message-Instance: m=1; h=sha256:gliZNh9yAyhD9b5HzqfLDkuHJZFEotu1heLc8ADVia0=:8miOSpiBMEwr8Hje9wHC9I0xGhG5ZiIok9SqHd1zvXA=;
X-ME-Sender: <xms:HXoXa1scouesCsAI7Zdju32Iz36ZgCvFRowu8hvfJwmUvPFqFeVwaQ>
    <xme:HXoXa1eVkrYlkDhameOd9pSa1pzD480lQMD-YdMCFHMGHbkxtNyofYpVTSIqCRDFy
    vcc_gkm0NYFFE5-BP032mwb7XWxrWICBL2Xw5hP07hxw95LKNI>
X-ME-Received: <xmr:HXoXa9zNs_rOKUFZLfdtNGTjy6LhljD5UPvH-Fv8iriBIQjEa_YY4HSucojCQcPIe8RM7LRCQmThPGzez6cGLmGWSNJayUEJfY_oWKvbF8qL1LWCZ7w>
X-ME-Proxy-Cause: dmFkZTEJ21Jn0FXREGywnzcpqvA94CRDeuNfYQzO3jj0ndcNlGQmx8cUxFmj2tfJMZ5WWu
    Np/z7JcBSdT8V3yoP/5c6x3irlLySJkXRBiwu7wMd7W7aY0mUaS+7+ZwCs+pIMZOjXLwC2
    WIAFsroHn9osiBKrsdOnvVRiEGc+0Tv1trb8gsXa2Rw1PHSklPbIFXHU5K6w1lu6S/cTpm
    7CF3F1fBY73ymJ0FzCb9UHjPFUus+4VmsbPpPwGK8WAb69DFciH42pUXDuGG7+4JT1YA+8
    KLn67gJFCCL9sHA3qUeS4i1bgkqyxL5ARTNGX1wxSZdzE1Aqk6fL8EhLqr63dfDnOMyfk7
    snj734FPZsXsR5ck5TWhflES1U4nDaPr7zzg27pb2XJLOF/oycZmioLI7EZqY4+JjhVigr
    2zmEIl8PnXJH6Lv/UWOFvIcyLpHgIF4RDvH/7EMR48KaGHA3pTEmJKEYqcE8Akxm5uVWyS
    t2rqkiu4GazABkJq9XKWOX/PZJmx+xeRTwNgZGEqf9eQcpLNtyT+WmYKQrm56ewz2jG0g9
    gk+ohUmnf744x3S6VP9oQ2s4Qc7M3Aa0B6CoDRX234BqftOUrR5hw2QBX2/tUdsTkofvKF
    iVsAS7rg+th8izKnNqH70WFACUa01AFToJUpG+xBiy9Nb/YsNp9x5p0cXBFA
X-ME-Proxy: <xmx:HXoXa7FccrGECpG_SKU36geeh_ZKKBMxsR3pby-XEVfZZ_bEYDiPNA>
    <xmx:HXoXaxyzZetwgcmm5Jzb9tFxB6WpQ9NN1zcEzW0337cGxlR-dv_iSg>
    <xmx:HXoXa8u4nk2Ip6AnIXwNWRbM0vxrJZlrAjIRlcn-fSqH8QIdvwJ6pA>
    <xmx:HXoXa-0jqpMM1PEPxOD_65-NeDYrFuvLwxIDLfSjVtV8l5wFyv0GKQ>
    <xmx:HnoXa7uWgHmpIPJDHMz0iD7LwHYOZQ4ukpuBHntwlkJ83JG8FtcdKcki>
Feedback-ID: i1568416f:Fastmail
From: =?UTF-8?q?Marek=20Marczykowski-G=C3=B3recki?= <marmarek@invisiblethingslab.com>
To: xen-devel@lists.xenproject.org
Cc: =?UTF-8?q?Marek=20Marczykowski-G=C3=B3recki?= <marmarek@invisiblethingslab.com>,
	Doug Goldstein <cardoe@cardoe.com>,
	Stefano Stabellini <sstabellini@kernel.org>
Subject: [PATCH] CI: Replace 'iasl' with 'acpica' in Archlinux container
Date: Tue,  8 Dec 2026 04:31:31 +0100
Message-ID: <20261208033132.1070052-1-marmarek@invisiblethingslab.com>
X-Mailer: git-send-email 2.56.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-d25034/1796700704-026DEA5B-38F7C146/0/0
X-purgate-type: clean
X-purgate-size: 972
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

'iasl' used to be a virtual name provided by the 'acpica' package, but
that virtual name was just removed:
https://gitlab.archlinux.org/archlinux/packaging/packages/acpica/-/commit/136c537a3c49584e86c3cf8934bc5ea4501b4d49

Pull in 'acpica' package directly.

Signed-off-by: Marek Marczykowski-Górecki <marmarek@invisiblethingslab.com>
---
 automation/build/archlinux/current-x86_64.dockerfile | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/automation/build/archlinux/current-x86_64.dockerfile b/automation/build/archlinux/current-x86_64.dockerfile
index 4449cf952c4e..944498bed157 100644
--- a/automation/build/archlinux/current-x86_64.dockerfile
+++ b/automation/build/archlinux/current-x86_64.dockerfile
@@ -18,7 +18,7 @@ RUN <<EOF
         # libxenguest dombuilder
         lzo
         # libacpi
-        iasl
+        acpica
         # Python bindings
         python-setuptools
         # Golang bindings
-- 
2.56.0



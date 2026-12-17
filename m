Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 181DB606A31D
	for <xen-devel@archiver.kernel.org>; Thu, 17 Dec 2026 11:29:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R2NkFz18
Received: from list by lists.xenproject.org with outflank-mailman.1536990.1716733 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xe9fo-0007Xk-26; Thu, 17 Dec 2026 11:29:24 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1536990.1716733; Thu, 17 Dec 2026 11:29:24 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xe9fn-0007Xd-Vk; Thu, 17 Dec 2026 11:29:23 +0000
Received: by outflank-mailman (input) for mailman id 1536990;
 Thu, 17 Dec 2026 11:29:23 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <suruurism@gmail.com>) id 1xe9fn-0007XX-6n
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 11:29:23 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xe9fm-008RoC-8l
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 12:29:22 +0100
Received: from [10.42.69.1] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <suruurism@gmail.com>)
 id 6b23c788-2eae-0a2a0a5409dd-0a2a4501ac30-6
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 12:29:22 +0100
Received: from [209.85.221.46] (helo=mail-wr1-f46.google.com)
 by tlsNG-d62444.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <suruurism@gmail.com>)
 id 6b23c792-5bcc-0a2a45010019-d155dd2ee0de-3
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 12:29:22 +0100
Received: by mail-wr1-f46.google.com with SMTP id
 ffacd0b85a97d-4ec69f21c42so285976f8f.2
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 03:29:22 -0800 (PST)
Received: from SurHub.localdomain ([196.188.114.14])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5b89e60bsm11619681f8f.11.2026.12.17.03.29.19
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 03:29:20 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=20260707 header.d=gmail.com header.i="@gmail.com" header.h="MIME-Version:Content-Transfer-Encoding:Content-Type:Subject:Cc:To:From:Date:Message-ID"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797506962; x=1798111762; darn=lists.xenproject.org;
        h=mime-version:content-transfer-encoding:content-type:subject:cc:to
         :from:date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZTQVfm7D+1wWreuj4XEbAzvnW0qUuX3JEpbl4KkHV0k=;
        b=R2NkFz180IZ54+9WUIzrsByeY8yDz4F0Z8gt3UUMApSYSzmaW91s6GC7bwCS6NOvHM
         T680JcWxyfTxD2mrXGMUjvtjt2zODkntkZ+nJzn0lrFzyZEpoZ268Uh0AkirBFgAyB2Z
         faJN/wwnnJmBP79oOTu4ky/AZWx7AhUGKlYGJ9HAWX7zK8vwwCb6z+FcwVdbawhSUSfK
         ygleYLk4LXlCuWI3zigo9b4Fy9cuGeKTLM+DPlr68fDcKzvynsEE4b+4h2yU3CNU7ggm
         +AwdhSwFbo0fu0v8401HQnyUvJV3s8BSlSQAfopxGHPmaVfW7YZLJVx0loUIILRXa8hW
         IZug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797506962; x=1798111762;
        h=mime-version:content-transfer-encoding:content-type:subject:cc:to
         :from:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZTQVfm7D+1wWreuj4XEbAzvnW0qUuX3JEpbl4KkHV0k=;
        b=yRvb02zhcf3tIFQXKtlFOUVUuPOyVz/oKWmTOMxO+rqblK0rFoulC4m54aC4QTe31c
         MmIUdHXAeAKgtyFBaTn3ojvmykuMOso+MAlN1LM97XiRgWrm5wE2vj/Le2Pd9UKJ1VCJ
         V6B7ah1ds9Lhn4t8gmeUvdxbjmMIZrLoULPRIooNT7WguaasE8yrobkRMYl+4sKfKuQb
         n+CFtCA5vISRPgfFzI0WmmYWFidJj2wQkDYtbyD7gfo6nMndkd5uV8yp1f8dY6H7Y3vv
         74CWTpH7uf2+t46syqMUCsvgF1tSoN/zkvUS/dzVj/Bq/k4j0ETEjy2Ooe3Wq49Qw/WZ
         BClw==
X-Gm-Message-State: AB4q+uHtWlNvwSHV+p1Pnkgn22z8AgkyhjqGZhoRlw7cEa8EADVTjwHt
	aHnnf9enSeptwLKxk4x91cF/xNfXuA4OlO/Sxe9Lyys7dDZ+XyQGX0XcoiVN5O7y2cY=
X-Gm-Gg: AZFdTZf/iwvzDOVyeU1OVYodeP7PkadIDJxTZkawlAesNSaZE62kpMKmTNJlm2uPBXd
	p0jt3OsPtWBfcXWoOVBtX+q3qBMfSDd3F4jpzqv2RH45vMOS9UNGP59OfQSMu5yzoLzOUoF4u3w
	fwpVA4SqihwtK5/h/D+KmTPCJdFhqTcM+OZEPbt3jylhX2cbibGSmdDrw/bPifWLWGsatGDSxpk
	ScNK9cFNHvenaYz2evBOUhzUqjIkouRadLTRPBolDct7E3xvsL3jnZ0YkrVgx2KsLIkXEeGuNrZ
	KjoNmRCLe3/OsUWro8a3NlA8VSuX6pm/bbvYTGE1OOzvOCVWNsTCLEEWCTwJZk8AuJTvWLzhI97
	w8mmT0banPU+zdzUl8A8ky4puozKiAIvlT7Pw385UoElJGO9X3lAkmgubFtRFxPeE9FFG3B98Hn
	YtqSM6m1Geg0uULswRPSCq9gVx41qX2y563qKDd6GqQY5Fsgn4LfIh1Jk4Vef4MH6Ypqb/fSpVB
	9XJaRi+2TMMrzvmraiDgbjOZNpa73vBI6vGbzTXqprcpuFpcJ78cDQ4G0+XTK7KDwKCPgTtPWsX
	Dbux+2PwPLMmn4vBl+L93t85VlFiqrakQ26JDSdYb9y6VAuKwtegyg==
X-Received: by 2002:a05:6000:40ce:b0:4cc:2387:f571 with SMTP id ffacd0b85a97d-4ec1f1aa5c9mr3109667f8f.36.1797506960741;
        Thu, 17 Dec 2026 03:29:20 -0800 (PST)
Message-ID: <6b23c790.6be96c63.2c29a2.8ef8@mx.google.com>
Date: Thu, 17 Dec 2026 03:29:20 -0800 (PST)
From: Abdifatah Suruur <suruurism@gmail.com>
To: xen-devel@lists.xenproject.org, linux-kernel@vger.kernel.org
Cc: stable@vger.kernel.org
Subject: [PATCH] xen/gntdev: prevent private mappings from becoming writable
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-purgate-ID: tlsNG-d62444/1797506962-4ED415FD-D09E0D0A/0/0
X-purgate-type: clean
X-purgate-size: 1435
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

gntdev_mmap() rejects writable private (non-shared) mappings of foreign
grant pages, because a private writable mapping takes the COW path on
pages that have no proper struct-page backing.  However, VM_MAYWRITE is
left set, so userspace can map the grant read-only and then upgrade the
mapping to writable with mprotect(), hitting the same COW path the
check was written to prevent.

Clear VM_MAYWRITE for private mappings, as i915 does for its read-only
objects and as fixed in drm/vc4 (CVE-2026-68445) and drm/panthor
(CVE-2024-53071) and ptp: vmclock (commit
a5edadbae57e2298a56cf7a4e774a027905a331f).

Fixes: ab31523c2fcac ("xen/gntdev: allow usermode to map granted pages")
Cc: stable@vger.kernel.org
Signed-off-by: Abdifatah Suruur <suruurism@gmail.com>

---
diff --git a/drivers/xen/gntdev.c b/drivers/xen/gntdev.c
index 1dcc4675580ed..b71f5bae25b63 100644
--- a/drivers/xen/gntdev.c
+++ b/drivers/xen/gntdev.c
@@ -1066,6 +1066,13 @@ static int gntdev_mmap(struct file *flip, struct vm_ar=
ea_struct *vma)
 	if ((vma->vm_flags & VM_WRITE) && !(vma->vm_flags & VM_SHARED))
  		return -EINVAL;
 =20
	/*
	 * Private mappings of foreign grant pages must never become
	 * writable: they would take the COW path on granted pages.
	 */
	if (!(vma->vm_flags & VM_SHARED))
		vm_flags_clear(vma, VM_MAYWRITE);

	pr_debug("map %d+%d at %lx (pgoff %lx)
",
		 index, count, vma->vm_start, vma->vm_pgoff);


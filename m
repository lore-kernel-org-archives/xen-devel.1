Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E734606A31A
	for <xen-devel@archiver.kernel.org>; Wed,  9 Dec 2026 18:24:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NaQcx2x5
Received: from list by lists.xenproject.org with outflank-mailman.1519749.1707955 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbMKs-0005K0-JP; Wed, 09 Dec 2026 18:24:14 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1519749.1707955; Wed, 09 Dec 2026 18:24:14 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbMKs-0005Jt-Fd; Wed, 09 Dec 2026 18:24:14 +0000
Received: by outflank-mailman (input) for mailman id 1519749;
 Wed, 09 Dec 2026 17:09:03 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <andrew2311@gmail.com>) id 1xbLA7-0004h5-9z
 for xen-devel@lists.xenproject.org; Wed, 09 Dec 2026 17:09:03 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xbLA6-000G9Y-N9
 for xen-devel@lists.xenproject.org; Wed, 09 Dec 2026 18:09:02 +0100
Received: from [10.42.69.2] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <andrew2311@gmail.com>)
 id 6b198b2e-e002-0a2a0a5209dd-0a2a4502a64c-0
 for <xen-devel@lists.xenproject.org>; Wed, 09 Dec 2026 18:09:02 +0100
Received: from [209.85.128.42] (helo=mail-wm1-f42.google.com)
 by tlsNG-720697.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <andrew2311@gmail.com>)
 id 6b198b2e-4900-0a2a45020019-d155802ad03c-3
 for <xen-devel@lists.xenproject.org>; Wed, 09 Dec 2026 18:09:02 +0100
Received: by mail-wm1-f42.google.com with SMTP id
 5b1f17b1804b1-4ba013938d7so9278725e9.2
 for <xen-devel@lists.xenproject.org>; Wed, 09 Dec 2026 09:09:02 -0800 (PST)
Received: from epplwarwab91.epam.com ([195.56.119.209])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e16a450786sm1876214f8f.32.2026.12.09.09.08.58
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 09:09:01 -0800 (PST)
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
        d=gmail.com; s=20260707; t=1796836142; x=1797440942; darn=lists.xenproject.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=lsjLLiBMY/mNIAVFOLdiy7TfA1u7K3fGGcilBnQMTv8=;
        b=NaQcx2x5QOCJ4SGqxx48HAgXn+RJ3LuPEHtYFOkGJgUSHg7kIAx5FtClawdKlKQL6x
         QlQhhdzUuuumoLkF7urWP1c1s6NeKML3X7CHh9NPrzpdsRFOrS9knHJv5NuZWILeQdFY
         LL82qU2yNzOpc+ShPdK9gVqXjOUdaUUc5eDOLne3HO4TRanLLOZ8j1MgVvZzOof8C0xt
         OW0N4C0M1evW8MtXafu2QTeyyA5HV92Pa8paPn7mSJVA42khE2VjY2qhdAJWh1lUTfOg
         v22Q2/dIFmTuiTZdTATG878j4QcO+03t9EynePDcF20LzZMk9ZUkJG+MmTUveJMx/eWj
         pbTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796836142; x=1797440942;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lsjLLiBMY/mNIAVFOLdiy7TfA1u7K3fGGcilBnQMTv8=;
        b=fEgf5i4jPsxsfQunJ/6SaDP95EG6YqoXuLajbEnwU/EdLp1hyQPcA7UuzFVCa4+9lR
         6lpm+M+RItN8JLIXlHHbV+8ZiomMwwfFSzW6ZcwLci8JsCe1BDYVtMvURL3JnlLFIMbx
         ayfBzXo5wcu/i19qQayYgbpi/QbM19dckBF+gj1SEMvtlAG12VTmP3khPu5ZRU+gneTT
         TDKivvzwOLej2vwM+hujMJeY14pT6LqeV1xOaSNHbdEUi3P0jmO9Xr5l3uO3lwTNGxFi
         a5JoIdpEYJdep4EZPtv66rE406RvOqd/VBDYDwTDZ7S1elOmcp+z/jyeinKhXk2VLIMN
         CaEg==
X-Gm-Message-State: APuU4Z9q/l00X1cJjjzukb+D8qFyFiJcAmGiD4rjgLPoDg0JhTN5rDEh
	UScdUJPBHen93o4dV9tAqHPvTiHaFRnV/lNgzhEhUZAABSByQazi9mjyaODNwLmFtwyLSg==
X-Gm-Gg: AZFdTZcm7BmGwDgS/1kShP4LWkt+qDxLSMt5Z3zPA1BDXX6AIm3qtwhG4ReciFSpBzD
	ZhOSVHk/R7QQDES0xVSLHwoWlgVPJ8/7g7iKR1Fh4hhz0T19a/zRfStbx2aTNSsCHFfQqO1zZGp
	XpLlqBjtkhEUuN6tKa8MYrqFALYdcLh/gwGjerbSEMc+SohstTF7mktdaJsK9UknZ6GAnb7uXdt
	IYxUwBuERcOuyDTTkWkSrUUa6E/072keuZ2vGqVFdbZB1DgjH0i+t0c6E0iEWSV6hO6+zggFwIx
	QgCNp92cqGHn3UNmB5Ni36EjgOA8qseIoqyFzh9qRYjE2rNKDMao4mob/6iDU5+uftkEoH0obyF
	4VohsZWcGhjPq88hdYv0UwYBBUxeS70OMNAh7Qk+l5Y++AMxsx/hOkEd441BL9Eo12AiDjbYTQy
	T/GzWqfku8hx92SzYr2dtEt302gceD5rix9g/7KfzCnmMUYsSErLVfB3awW3ad5cKfdf2eRbnod
	sWgdBRBZpM1uAt2DHMaB01a6YP12XkSzXqD+frrwU3CyLtOwGJReYihL9mcnf5D9MTvB7+o232E
	Jv+sewBpceuTks9kiKbfmEEgbF53Rzj0Vx177vhTJw==
X-Received: by 2002:a05:600c:530d:b0:4a2:8c5:5e5 with SMTP id 5b1f17b1804b1-4bc0ed0d209mr67816105e9.7.1796836142106;
        Wed, 09 Dec 2026 09:09:02 -0800 (PST)
From: Andrii Shtompel <andrew2311@gmail.com>
To: xen-devel@lists.xenproject.org
Cc: Volodymyr Babchuk <volodymyr_babchuk@epam.com>,
	Bertrand Marquis <bertrand.marquis@arm.com>,
	Jens Wiklander <jenswi@kernel.org>,
	Stefano Stabellini <sstabellini@kernel.org>,
	Julien Grall <julien@xen.org>,
	Michal Orzel <michal.orzel@amd.com>,
	Andrii Shtompel <andrii_shtompel@epam.com>
Subject: [PATCH] xen/arm: optee: pass the RPMB probe capability to guests
Date: Thu, 10 Dec 2026 00:07:51 +0700
Message-ID: <20261209170814.89205-1-andrew2311@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-720697/1796836142-F218A6C6-37E2F94B/0/0
X-purgate-type: clean
X-purgate-size: 1977
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Andrii Shtompel <andrii_shtompel@epam.com>

Pass OPTEE_SMC_SEC_CAP_RPMB_PROBE on to guests instead of filtering it
out. The value is bit 7, as in OP-TEE's current optee_smc.h.

Linux routes OP-TEE's RPMB requests to its RPMB subsystem only when it
sees this capability. Without it they go to tee-supplicant, which knows
only eMMC, so OP-TEE cannot use a guest's virtio-rpmb device.

Signed-off-by: Andrii Shtompel <andrii_shtompel@epam.com>
---
 xen/arch/arm/include/asm/tee/optee_smc.h | 3 +++
 xen/arch/arm/tee/optee.c                 | 3 ++-
 2 files changed, 5 insertions(+), 1 deletion(-)

diff --git a/xen/arch/arm/include/asm/tee/optee_smc.h b/xen/arch/arm/include/asm/tee/optee_smc.h
index 39c04eb5ad..21072ce417 100644
--- a/xen/arch/arm/include/asm/tee/optee_smc.h
+++ b/xen/arch/arm/include/asm/tee/optee_smc.h
@@ -247,6 +247,9 @@
 /* Secure world supports Shared Memory with a NULL reference */
 #define OPTEE_SMC_SEC_CAP_MEMREF_NULL		(1 << 4)
 
+/* Secure world supports probing for RPMB device if needed */
+#define OPTEE_SMC_SEC_CAP_RPMB_PROBE		(1 << 7)
+
 #define OPTEE_SMC_FUNCID_EXCHANGE_CAPABILITIES	9
 #define OPTEE_SMC_EXCHANGE_CAPABILITIES \
 	OPTEE_SMC_FAST_CALL_VAL(OPTEE_SMC_FUNCID_EXCHANGE_CAPABILITIES)
diff --git a/xen/arch/arm/tee/optee.c b/xen/arch/arm/tee/optee.c
index 5e94daee06..6e29074e8b 100644
--- a/xen/arch/arm/tee/optee.c
+++ b/xen/arch/arm/tee/optee.c
@@ -97,7 +97,8 @@
 #define OPTEE_KNOWN_SEC_CAPS (OPTEE_SMC_SEC_CAP_HAVE_RESERVED_SHM | \
                               OPTEE_SMC_SEC_CAP_UNREGISTERED_SHM | \
                               OPTEE_SMC_SEC_CAP_DYNAMIC_SHM | \
-                              OPTEE_SMC_SEC_CAP_MEMREF_NULL)
+                              OPTEE_SMC_SEC_CAP_MEMREF_NULL | \
+                              OPTEE_SMC_SEC_CAP_RPMB_PROBE)
 
 enum optee_call_state {
     OPTEE_CALL_NORMAL,

base-commit: b37d82af7690bc3e18b7f8d05315865317a9b322
-- 
2.53.0



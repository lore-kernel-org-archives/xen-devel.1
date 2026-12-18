Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C587B606A32E
	for <xen-devel@archiver.kernel.org>; Fri, 18 Dec 2026 17:53:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=citrix.com header.i=@citrix.com header.a=rsa-sha256 header.s=google header.b=E7R8MPj4
Received: from list by lists.xenproject.org with outflank-mailman.1540605.1718158 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xec8a-0000S3-CZ; Fri, 18 Dec 2026 17:53:00 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1540605.1718158; Fri, 18 Dec 2026 17:53:00 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xec8a-0000Rv-99; Fri, 18 Dec 2026 17:53:00 +0000
Received: by outflank-mailman (input) for mailman id 1540605;
 Fri, 18 Dec 2026 17:52:58 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <andrew.cooper3@citrix.com>) id 1xec8Y-0000Qk-Pe
 for xen-devel@lists.xenproject.org; Fri, 18 Dec 2026 17:52:58 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xec8Y-00AqNF-6Q
 for xen-devel@lists.xenproject.org; Fri, 18 Dec 2026 18:52:58 +0100
Received: from [10.42.69.6] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <andrew.cooper3@citrix.com>)
 id 6b2572d6-8faa-0a2a0a5109dd-0a2a45068e10-28
 for <xen-devel@lists.xenproject.org>; Fri, 18 Dec 2026 18:52:58 +0100
Received: from [209.85.221.48] (helo=mail-wr1-f48.google.com)
 by tlsNG-16d1c6.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <andrew.cooper3@citrix.com>)
 id 6b2572f9-195a-0a2a45060019-d155dd30b1da-3
 for <xen-devel@lists.xenproject.org>; Fri, 18 Dec 2026 18:52:58 +0100
Received: by mail-wr1-f48.google.com with SMTP id
 ffacd0b85a97d-4ed62c3bb67so702609f8f.3
 for <xen-devel@lists.xenproject.org>; Fri, 18 Dec 2026 09:52:58 -0800 (PST)
Received: from localhost.localdomain ([84.64.189.253])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5c3283e2sm21419806f8f.40.2026.12.18.09.52.56
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 09:52:57 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=google header.d=citrix.com header.i="@citrix.com" header.h="Content-Transfer-Encoding:Content-Type:MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=citrix.com; s=google; t=1797616377; x=1798221177; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=aW+uw8LvnBk6iVDbbFEZVdDF388rpcXMYBrZ18CVOuE=;
        b=E7R8MPj4daLX8df72l/koEXRXS7XpVTzK4QukMuOsibsiBCCFS8CdFeONI1Y6XBeOy
         4uC+tobwHODVP6DBo+0dBzRoZ9YZE9KGMZtbHHMcrR/eViQd/Uz9QeSg9qLIx5YKqqru
         Y+zGweY3/fOHolLneYESkX3QoAOzvloqj0HFk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797616377; x=1798221177;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aW+uw8LvnBk6iVDbbFEZVdDF388rpcXMYBrZ18CVOuE=;
        b=1bDbdouYwDgwsl/XAmh/5XWRmAe5R6hX1rD15hZVYZ5cT4TE9zUVtDkuvzBXeveeqs
         H6hZm+J1RytuYojk/lA4m/ci1qCH3cX2gldRUrQdgpeOsgENuFBQVLSO9zqd7J/p8X+G
         VsqboItLjjoaH8XgShaV/p+7PDldABjFTttE3YVr770jQloV6bvvL1v4AugMGM0ZJuIJ
         uc0VSWm8+qIW7naejOLmvtW6wx/NehiK7/6lmSc6FF5NgwlB6Rn2nmVSLnaPBrnH5Oiv
         boDccLLapebz44tioefNQ8RE/okYI05ZYvM8Qp297+XU+Adid9big4Yt6w080INLHfE5
         m8KA==
X-Gm-Message-State: AB4q+uGkWlyMpl/gEh2TZZMVV/bGP3dcxTte6dBcnMHaroNCdPBD2Cck
	oQeTksdnbk/pb925JnkdnPywZcvq+88ofralaAe1OH7WzyefmGJLvcVwcjZ5+IejfArI1B7Gow1
	dDjTd5Fw=
X-Gm-Gg: AZFdTZc1b/eNOeQUcyOZv6lSXxrGVUkxSUio4SjbtL2w46yYaYflPui1HgnIoN6bfSG
	RU7JJWd2M0F+DURKrxqbPo4OlZfeolDKCvDl6buhzZgaMiP96fa3BTAuGk2RkrT1ukEhJIHtG1Z
	CRkVVEqy3fcX9aR1mJ345B1tBlXJ+wGW+vcJwKwLdbW+g1CJaZz+XfJLJnj+t0/8zevZETNRz2g
	3akEQEAvUgMher9XOnYglAnUNg94DrbIXDPpOgY4S6PxpBEhQ6u5izt72fGvTrItwI5CHi8utLG
	cAoINy/1LwTzy8BeGcNJ6tuA5UMARcUA7tEeYrkNl+17XjNAwVrUgAq5bi04GipwsNscurQLdWr
	dP1BL2JBGzYywtC/7KA2QUGrMt64+v6kPTRkodKAx8fQ0m8QDW37lpb/GiEt1dDeWerdvZAfwvG
	XR70vQ+Vm32MSFWv/PU2hYVjCVtF2Hn8GOVPQPHXVHVjTBjSnpzFqFbqjeuS1JkxwJqoQpgdjSs
	1XH73QcMUIEQ59VX7yq1kCaTLkxWXxIfg6P+jBjQn6bmrwt/aJ0ZqqwBFB0htFJEHJXI/IKNF7B
	lafaW5PQ9GlmCU6vyLcfv1JxFL+SUm5qkdGgbxVDCEakYgSrbrIGPh2/Pc81U54u9ZCE
X-Received: by 2002:a05:6000:2c0b:b0:4ed:9af6:657b with SMTP id ffacd0b85a97d-4ed9af667c3mr5289531f8f.9.1797616377331;
        Fri, 18 Dec 2026 09:52:57 -0800 (PST)
From: Andrew Cooper <andrew.cooper3@citrix.com>
To: Xen-devel <xen-devel@lists.xenproject.org>
Cc: Andrew Cooper <andrew.cooper3@citrix.com>,
	=?UTF-8?q?Bala=20Andegue=20Fran=C3=A7ois=20Lionnel?= <balaandeguefrancoislionnel@gmail.com>
Subject: [PATCH 1.5/12] x86: Don't report 0 in dynamic XSTATE leaves
Date: Fri, 18 Dec 2026 17:52:55 +0000
Message-Id: <20261218175255.10816-1-andrew.cooper3@citrix.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <6909908c-4a0c-49b0-b6e4-523e6f558951@citrix.com>
References: <6909908c-4a0c-49b0-b6e4-523e6f558951@citrix.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-16d1c6/1797616378-FE87577B-2BF78554/0/0
X-purgate-type: clean
X-purgate-size: 2028
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

... when XSAVE is available to the VM.

Before a guest writes to XCR0 for the first time, Xen's record of the register
is 0.  This is buggy.  Separately, xstate_{un,}compressed_size() both tolerate
an input of 0 because of how they're used in the migration logic.

The combination of these two means that, prior to the first XCR0 write, an
XSAVE-enabled VM reports 0 rather than 576 (i.e. XSTATE_AREA_MIN_SIZE) in the
dynamic leaves.  Unikraft trips over an ASSERT() because of this.

Do the minimally invasive change to fix this, so it can be backported.
Reworking Xen to handle XCR0 in an architecturally correct way is in progress,
but will not be a viable backport candidate.

Reported-by: Bala Andegue François Lionnel <balaandeguefrancoislionnel@gmail.com>
Fixes: 71cacfb035f4 ("x86/cpuid: Fix handling of XSAVE dynamic leaves")
Signed-off-by: Andrew Cooper <andrew.cooper3@citrix.com>
Tested-by: Bala Andegue François Lionnel <balaandeguefrancoislionnel@gmail.com>
---
 xen/arch/x86/cpuid.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/xen/arch/x86/cpuid.c b/xen/arch/x86/cpuid.c
index a9aeb2d268ad..0d60a0ebd209 100644
--- a/xen/arch/x86/cpuid.c
+++ b/xen/arch/x86/cpuid.c
@@ -470,13 +470,14 @@ void guest_cpuid(const struct vcpu *v, uint32_t leaf,
         {
         case 0:
             if ( p->basic.xsave )
-                res->b = xstate_uncompressed_size(v->arch.xcr0);
+                res->b = xstate_uncompressed_size(
+                    v->arch.xcr0 ?: XSTATE_FP_SSE);
             break;
 
         case 1:
             if ( p->xstate.xsavec )
-                res->b = xstate_compressed_size(v->arch.xcr0 |
-                                                v->arch.msrs->xss.raw);
+                res->b = xstate_compressed_size(
+                    (v->arch.xcr0 ?: XSTATE_FP_SSE) | v->arch.msrs->xss.raw);
             break;
         }
         break;

base-commit: abfac67ceddcd55ea2c6080e40fbdc77941f4fae
-- 
2.39.5



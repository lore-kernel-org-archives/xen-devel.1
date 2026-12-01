Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 313EE606A320
	for <xen-devel@archiver.kernel.org>; Tue,  1 Dec 2026 15:41:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=citrix.com header.i=@citrix.com header.a=rsa-sha256 header.s=google header.b=dN0dCiWg
Received: from list by lists.xenproject.org with outflank-mailman.1508718.1701597 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYPzF-0002uq-Ci; Tue, 01 Dec 2026 15:41:45 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1508718.1701597; Tue, 01 Dec 2026 15:41:45 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYPzF-0002ui-8p; Tue, 01 Dec 2026 15:41:45 +0000
Received: by outflank-mailman (input) for mailman id 1508718;
 Tue, 01 Dec 2026 15:41:43 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <andrew.cooper3@citrix.com>) id 1xYPzD-0002u5-Qi
 for xen-devel@lists.xenproject.org; Tue, 01 Dec 2026 15:41:43 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xYPzD-008Rr6-6k
 for xen-devel@lists.xenproject.org; Tue, 01 Dec 2026 16:41:43 +0100
Received: from [10.42.69.12] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <andrew.cooper3@citrix.com>)
 id 6b0eeaa1-8faa-0a2a0a5109dd-0a2a450cb51c-32
 for <xen-devel@lists.xenproject.org>; Tue, 01 Dec 2026 16:41:43 +0100
Received: from [209.85.221.51] (helo=mail-wr1-f51.google.com)
 by tlsNG-d25034.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <andrew.cooper3@citrix.com>)
 id 6b0eeab6-f479-0a2a450c0019-d155dd33d468-3
 for <xen-devel@lists.xenproject.org>; Tue, 01 Dec 2026 16:41:43 +0100
Received: by mail-wr1-f51.google.com with SMTP id
 ffacd0b85a97d-4c4b8e58c9aso1822293f8f.0
 for <xen-devel@lists.xenproject.org>; Tue, 01 Dec 2026 07:41:43 -0800 (PST)
Received: from localhost.localdomain (host-78-146-248-75.as13285.net.
 [78.146.248.75]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4b34e9c3ffesm58200333f8f.19.2026.12.01.07.41.41
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 07:41:41 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=google header.d=citrix.com header.i="@citrix.com" header.h="Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:Cc:To:From"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=citrix.com; s=google; t=1796139702; x=1796744502; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Epn0lIthmiCLMsdyIuFltmQo5kramWhN8FRZ2TpYlik=;
        b=dN0dCiWgXt3uiv3wRnDzd/vxefQ/BqjVyYUJ/qf0HbVRh5g/UFM+rXiHjDhv9yaU5E
         Ghz5TiDCWlOKOTx67m3zvNU+bM01s9kQ9uhhlQ2wIUsNXQC6XUoS68AzM2iUrYN6QT6d
         23Gy2HaDU6UkUhrEYirj+4PX1Bwa8d4VT0MY4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796139702; x=1796744502;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Epn0lIthmiCLMsdyIuFltmQo5kramWhN8FRZ2TpYlik=;
        b=SiUChpXshX2FpBp1d05yGO89lNTEg7pf1/StRvyF6aykIuUFvZZrn2HFxpKckzpoeA
         dKwHVjRDlxyrN0j205+23tb2bqEozwt1PnYntQjJPOsycM9wYPG4n7gf77KOOgWgTfIa
         t6xibrJPFUPMOkIsusPufI4//ZDG6+oqvS6U3A6Ol4zwY60EZhUxTp0kPLa7dmcgWcLv
         aHgEN9aBYFubgoixv4PcYJqrfO7xBp+ZA4MDUqLGBsARrnLrYytppMdWt/N0ONT0PldW
         ISn1QyWzunsIbqVcGpIhOou/MQ64yhb8qq5LwYfQOQAks3y9b6mbQDXFQaoCmYZ4YJ4s
         NI5g==
X-Gm-Message-State: APuU4Z8yXXtE8w49ZLtd3h/9BItW3a9cjTiObd6Qh8x/mDujPfg4LWpI
	JCTiw/qMPs1AjWRRjPcPXQlWG+OXEZjlIR5P45DxcJjiG4b5pjuZJoLDrp5ZLS5R6F5CWZ69Hht
	5smA3
X-Gm-Gg: AZFdTZe2DS30tBbq8+FI5ZRNdL3r52D6qciJRbAX8D52pe2z34NwpDBPjpW304fd4Ru
	ENWVMT7p+GW3pb4lkIHOS8upZNYUz35y/c/N0cD99L76Kz+I9piMNFu/yzir37hVzBEGnu67ONt
	22rVU3qE/qJFWyHdZIeJVoJpy9ir4sZn5Q27gR+h7D71+HGud0UU0jCkJRFstENs3D6dUZKYNm3
	tSbLTRRtErM/m3r4xja8rCAWX/EtCT1S3JYYkGHQZwyCFnRO1RfTGOvvqEOpWdp4odHJrKQBow2
	SS2UVbFa1DHR0R/+AAprhIJjfUKJJYcoZzfiyqfrSIH8zPuP9wJWHAXANGP7d+NYsSdnyGJ7QSf
	bUspTV/z+30fIh93MhEgASLyimeGo7AJxfPcKDUXc+0pJuWFDLrAXIVfQWJnm9y1DJX9DYMgtmg
	N6eNwLV5IGBP9jQIo8vaYbQJxSNHGtP4thdz0hI9ucBn9RpcDuMy6hu8vuWQqW2AS4EgjvDtCUJ
	GPKrVcLcupqezanskONCo7y6+qh/D0b+O+3yJZnfed+tTa6D7pX7VJvmwkwtN75fmm3EuNQ+ARh
	V3OFJDmXERPcHzF4fiR5sjUIjL+h0JM/8mS83ER/ug7zuqk5F4pb0YdxVHBaHJ1uAtbkpCllJyw
	SMVU=
X-Received: by 2002:a05:6000:4812:b0:4a6:bc53:247f with SMTP id ffacd0b85a97d-4abb7d45e6cmr65492554f8f.48.1796139701982;
        Tue, 01 Dec 2026 07:41:41 -0800 (PST)
From: Andrew Cooper <andrew.cooper3@citrix.com>
To: Xen-devel <xen-devel@lists.xenproject.org>
Cc: Andrew Cooper <andrew.cooper3@citrix.com>,
	Chunjie Zhu <chunjie.zhu@citrix.com>,
	Jan Beulich <jbeulich@suse.com>,
	=?UTF-8?q?Roger=20Pau=20Monn=C3=A9?= <roger@xenproject.org>,
	Teddy Astie <teddy.astie@vates.tech>
Subject: [PATCH] x86/cpu-policy: Hide XSAVES from guests by default
Date: Tue,  1 Dec 2026 15:41:39 +0000
Message-Id: <20261201154139.953722-1-andrew.cooper3@citrix.com>
X-Mailer: git-send-email 2.39.5
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-d25034/1796139703-774D7A5B-A4D43B38/0/0
X-purgate-type: clean
X-purgate-size: 1947
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

There is a lot of work still required for Xen to support supervisor xstates,
and Xen does not permit any bits to be set in MSR_XSS.  This makes XSAVES
equivalent to XSAVEC.

In principle this is safe (and is how AMD Zen1/2 CPUs manifest in practice),
but Hyper-V objects to seeing XSAVES without the "enable XSAVES/XRSTORS"
secondary execution control on Intel systems.  The objection is legitimate,
and arises because nested virtualisation has seen no real work in more than a
decade.

We cannot viably fix the nested virt aspect before having regular support in
place, so hide XSAVES in the short term until support is in a better state.

Reported-by: Chunjie Zhu <chunjie.zhu@citrix.com>
Signed-off-by: Andrew Cooper <andrew.cooper3@citrix.com>
---
CC: Jan Beulich <jbeulich@suse.com>
CC: Roger Pau Monné <roger@xenproject.org>
CC: Teddy Astie <teddy.astie@vates.tech>
---
 xen/include/public/arch-x86/cpufeatureset.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/xen/include/public/arch-x86/cpufeatureset.h b/xen/include/public/arch-x86/cpufeatureset.h
index fb65548381ab..16423d18f533 100644
--- a/xen/include/public/arch-x86/cpufeatureset.h
+++ b/xen/include/public/arch-x86/cpufeatureset.h
@@ -181,7 +181,7 @@ XEN_CPUFEATURE(ADDR_MSK_EXT,  3*32+30) /*A  Address Mask Extentions */
 XEN_CPUFEATURE(XSAVEOPT,      4*32+ 0) /*A  XSAVEOPT instruction */
 XEN_CPUFEATURE(XSAVEC,        4*32+ 1) /*A  XSAVEC/XRSTORC instructions */
 XEN_CPUFEATURE(XGETBV1,       4*32+ 2) /*A  XGETBV with %ecx=1 */
-XEN_CPUFEATURE(XSAVES,        4*32+ 3) /*S  XSAVES/XRSTORS instructions */
+XEN_CPUFEATURE(XSAVES,        4*32+ 3) /*s  XSAVES/XRSTORS instructions */
 XEN_CPUFEATURE(XFD,           4*32+ 4) /*   MSR_XFD{,_ERR} (eXtended Feature Disable) */
 
 /* Intel-defined CPU features, CPUID level 0x00000007:0.ebx, word 5 */

base-commit: 091d3c200281ea44846ccdf1e5d39985321c643e
-- 
2.39.5



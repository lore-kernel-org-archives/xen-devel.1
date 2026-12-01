Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E08E0606A33B
	for <xen-devel@archiver.kernel.org>; Tue,  1 Dec 2026 07:33:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=GcIYq9y/
Received: from list by lists.xenproject.org with outflank-mailman.1508233.1701165 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYIMK-00035b-BI; Tue, 01 Dec 2026 07:33:04 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1508233.1701165; Tue, 01 Dec 2026 07:33:04 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYIMK-00035U-7p; Tue, 01 Dec 2026 07:33:04 +0000
Received: by outflank-mailman (input) for mailman id 1508233;
 Tue, 01 Dec 2026 07:33:02 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@suse.com>) id 1xYIMI-00035O-Jq
 for xen-devel@lists.xenproject.org; Tue, 01 Dec 2026 07:33:02 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xYIMH-006heP-Gn
 for xen-devel@lists.xenproject.org; Tue, 01 Dec 2026 08:33:01 +0100
Received: from [10.42.69.12] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b0e7824-8faa-0a2a0a5109dd-0a2a450cb562-40
 for <xen-devel@lists.xenproject.org>; Tue, 01 Dec 2026 08:33:01 +0100
Received: from [209.85.221.43] (helo=mail-wr1-f43.google.com)
 by tlsNG-d25034.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b0e782d-f479-0a2a450c0019-d155dd2be4ec-3
 for <xen-devel@lists.xenproject.org>; Tue, 01 Dec 2026 08:33:01 +0100
Received: by mail-wr1-f43.google.com with SMTP id
 ffacd0b85a97d-4a34ffd3e39so6178420f8f.0
 for <xen-devel@lists.xenproject.org>; Mon, 30 Nov 2026 23:33:01 -0800 (PST)
Received: from [10.156.60.236] (ip-037-024-206-209.um08.pools.vodafone-ip.de.
 [37.24.206.209]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb906817ccsm631985175e9.5.2026.11.30.23.32.59
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 30 Nov 2026 23:33:00 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=google header.d=suse.com header.i="@suse.com" header.h="Content-Transfer-Encoding:Content-Type:Autocrypt:Content-Language:Cc:To:Subject:From:User-Agent:MIME-Version:Date:Message-ID"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796110381; x=1796715181; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:autocrypt:content-language
         :cc:to:subject:from:user-agent:mime-version:date:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=S43ZkQGToTRfXlF2DsJ6a1wzrT/kiVQiLyKlMSVNlnA=;
        b=GcIYq9y/uuqg++zzkffmAanZMw5gwNae5TQHPINKkGiR+eoVSeBGpthuoSsAGha8FE
         kOaY5wjMA+lIWwtwPl4RvtN4yOo1NBLopbk99PEPHYA2K18DSh2gQLqSBPwXipQdmwur
         uLgpTuvLRunJ7AegjgWWjN6oEIBh0qm8FFDB4rPnxNCuSS8okw2ianCnQxraZ2pTBcVv
         2J3KOPo19vsPUi2FcIqBwc8OQP4AtodoIHgyAXeZQnS4IoZEGzirr2/xgClApm8zJ5JM
         MmZRkrXk800Z3s06xupEculFZqeYZbTqavz2D1/xzQrag2MB4ppL9qqs2s2pkcMVyjfA
         YDtw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796110381; x=1796715181;
        h=content-transfer-encoding:content-type:autocrypt:content-language
         :cc:to:subject:from:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=S43ZkQGToTRfXlF2DsJ6a1wzrT/kiVQiLyKlMSVNlnA=;
        b=BpLH84xubuIz+CIlhI4lUrAJJGCf/8cTh4WQMEJJqnlp+thIW1MrB+kljCQoIPjEuN
         wxAQoL07I30SknBFHdzuS73sDLScuyhiFYohVSoPY3QJfoJMn4Zbf+WlHQc9p6hqlM0/
         bQHYCo0tQBPzmrD6c4U5d53+VLG/kQGoTO0z8NHhnf+NH42jAoCi5W8NyceAxc/wYMAS
         ESCTd/8R74d5DH69U3lCBNQtXatSzA+DMeAq8X3SIlZeBIrVCXPJ98jbxbJADaoScCE+
         3cK0JqrgFTFHhbfl6gPRg7zCOLKgpwJN3gBnyaff5o4RIeMbiMoYaYA3SA6cjhq6n2U2
         KCwQ==
X-Gm-Message-State: APuU4Z+OLVrDqn2iID55aJzBKqcQ3NV5QFWBOxqvhe0oESxPGcdXpkgm
	F0Lq8Pwij8GponGDv+XpBaimRXeTeTqvuO6b89jdES3tIaMjwULGGNLIgeVR7EgYajNrVHY3foc
	NAmpCFA==
X-Gm-Gg: AZFdTZcA60w0dNolLi8umRUDp7pRp08HgJ3UIXPcsX9oBzXYCRihcyqBQh6LCIbC5wv
	TnIVJi2U6UziWDVVkJqnu1jTVZGTwSCUKCZhIkp0BG+SFKlv6BxpTYgLd3JQ8xWfPpvD6cUHD3+
	0Pz585nvRY4oo2LQaPUs39TWs5aVy9nDkhtRjyGuSxgXc6Y4f+jbhFaH66jvXFe6X5pmDwkB4Xc
	f1p+Es0JHPlOHUqrbvOEAcbA1P0879dwUcTE5Rdv8452IEubjwH/fw3fSCQqddlSRVa2TqoWeS8
	o3rFZjXbXjf6fm+IS97sjN/qn/cYmY+HGcwjcgFrIdIFRoiV/+f9x91nqZhfLSKUwczSOTjWwfM
	nUIz1E7/w6nVU5qZI9XLY+z3PBAox9IsjXWhc6J21hvWhsegFZVxllAP/RX+xcC5pl+udQeXe+l
	WDAeq4BLbu2KtM2icGZbd8G6fU9ceYEuLMAsWBNLUk3dlnZB+251ujc5nmTatXXGxaSJjYAK+CD
	QMF0y5yUBmdOB67OVUAMNNOwAKotxQ+14yn974Dj/GlAFMqH/2050D1GnmaYQt2BKOqUDrFF4CG
	qo36buPaiYqhi5xEVd3J7isFHUgFMYtZ2e7jFzFkVLYwCiGFk3LJ/xFJWZThRHD7U3nLT3M2zS8
	Zv99nPiompvWBgzIXf5Fe1q7HN3QhfoVZUoaD
X-Received: by 2002:a05:600c:4f4c:b0:4bb:8503:69f4 with SMTP id 5b1f17b1804b1-4bb888097a2mr873683175e9.5.1796110380659;
        Mon, 30 Nov 2026 23:33:00 -0800 (PST)
Message-ID: <b159ce46-34a0-4d92-a629-1f35572cfb19@suse.com>
Date: Tue, 1 Dec 2026 08:32:59 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Jan Beulich <jbeulich@suse.com>
Subject: [PATCH v3] memory: check incoming GFNs
To: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
Cc: Andrew Cooper <andrew.cooper3@citrix.com>, Julien Grall <julien@xen.org>,
 Stefano Stabellini <sstabellini@kernel.org>,
 Anthony PERARD <anthony.perard@vates.tech>,
 Michal Orzel <michal.orzel@amd.com>, =?UTF-8?Q?Roger_Pau_Monn=C3=A9?=
 <roger@xenproject.org>, Oleksii Kurochko <oleksii.kurochko@gmail.com>,
 Community Manager <community.manager@xenproject.org>,
 George Dunlap <gwd@xenproject.org>
Content-Language: en-US
Autocrypt: addr=jbeulich@suse.com; keydata=
 xsDiBFk3nEQRBADAEaSw6zC/EJkiwGPXbWtPxl2xCdSoeepS07jW8UgcHNurfHvUzogEq5xk
 hu507c3BarVjyWCJOylMNR98Yd8VqD9UfmX0Hb8/BrA+Hl6/DB/eqGptrf4BSRwcZQM32aZK
 7Pj2XbGWIUrZrd70x1eAP9QE3P79Y2oLrsCgbZJfEwCgvz9JjGmQqQkRiTVzlZVCJYcyGGsD
 /0tbFCzD2h20ahe8rC1gbb3K3qk+LpBtvjBu1RY9drYk0NymiGbJWZgab6t1jM7sk2vuf0Py
 O9Hf9XBmK0uE9IgMaiCpc32XV9oASz6UJebwkX+zF2jG5I1BfnO9g7KlotcA/v5ClMjgo6Gl
 MDY4HxoSRu3i1cqqSDtVlt+AOVBJBACrZcnHAUSuCXBPy0jOlBhxPqRWv6ND4c9PH1xjQ3NP
 nxJuMBS8rnNg22uyfAgmBKNLpLgAGVRMZGaGoJObGf72s6TeIqKJo/LtggAS9qAUiuKVnygo
 3wjfkS9A3DRO+SpU7JqWdsveeIQyeyEJ/8PTowmSQLakF+3fote9ybzd880fSmFuIEJldWxp
 Y2ggPGpiZXVsaWNoQHN1c2UuY29tPsJgBBMRAgAgBQJZN5xEAhsDBgsJCAcDAgQVAggDBBYC
 AwECHgECF4AACgkQoDSui/t3IH4J+wCfQ5jHdEjCRHj23O/5ttg9r9OIruwAn3103WUITZee
 e7Sbg12UgcQ5lv7SzsFNBFk3nEQQCACCuTjCjFOUdi5Nm244F+78kLghRcin/awv+IrTcIWF
 hUpSs1Y91iQQ7KItirz5uwCPlwejSJDQJLIS+QtJHaXDXeV6NI0Uef1hP20+y8qydDiVkv6l
 IreXjTb7DvksRgJNvCkWtYnlS3mYvQ9NzS9PhyALWbXnH6sIJd2O9lKS1Mrfq+y0IXCP10eS
 FFGg+Av3IQeFatkJAyju0PPthyTqxSI4lZYuJVPknzgaeuJv/2NccrPvmeDg6Coe7ZIeQ8Yj
 t0ARxu2xytAkkLCel1Lz1WLmwLstV30g80nkgZf/wr+/BXJW/oIvRlonUkxv+IbBM3dX2OV8
 AmRv1ySWPTP7AAMFB/9PQK/VtlNUJvg8GXj9ootzrteGfVZVVT4XBJkfwBcpC/XcPzldjv+3
 HYudvpdNK3lLujXeA5fLOH+Z/G9WBc5pFVSMocI71I8bT8lIAzreg0WvkWg5V2WZsUMlnDL9
 mpwIGFhlbM3gfDMs7MPMu8YQRFVdUvtSpaAs8OFfGQ0ia3LGZcjA6Ik2+xcqscEJzNH+qh8V
 m5jjp28yZgaqTaRbg3M/+MTbMpicpZuqF4rnB0AQD12/3BNWDR6bmh+EkYSMcEIpQmBM51qM
 EKYTQGybRCjpnKHGOxG0rfFY1085mBDZCH5Kx0cl0HVJuQKC+dV2ZY5AqjcKwAxpE75MLFkr
 wkkEGBECAAkFAlk3nEQCGwwACgkQoDSui/t3IH7nnwCfcJWUDUFKdCsBH/E5d+0ZnMQi+G0A
 nAuWpQkjM1ASeQwSHEeAWPgskBQL
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-purgate-ID: tlsNG-d25034/1796110381-036D6A5B-30BA7682/0/0
X-purgate-type: clean
X-purgate-size: 7114
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

P2M handling (for translated domains) is at best undefined when passing in
GFNs which aren't aligned according to the requested order: Commentary in
the public header says extents ought to be aligned to their size (which is
expressed as a page order), yet this alignment requirement was never
checked. The lack of such checking has, for example, led to XSA-388.

While for non-translated domains the same is stated for the interface, the
effects aren't quite as bad, as PFN space there is purely a software
construct. Domains are possibly able to utilize present behavior; in fact
XENMEM_exchange is (was? [1] addressed at least one such case) known to be
used in such ways (e.g. by Linux, at least up to a certain point).

Thus check that for
- XENMEM_populate_physmap incoming GPFN ranges are suitably aligned,
- XENMEM_exchange against translated domains incoming GPFN ranges are
  suitably aligned,
- XENMEM_decrease_reservation and XENMEM_exchange incoming GMFN ranges are
  suitably aligned,
- XENMEM_populate_physmap and XENMEM_exchange against non-translated
  domains incoming GPFN ranges pass VALID_M2P_RANGE().

In memory_exchange() go farther than merely adding checks: Restrict the
scopes of the two variables such that it becomes more clear across which
range of code the validity checks actually apply. Also don't limit
checking there to non-translated domains (as of now steal_page() would
prevent things from working on translated ones), to avoid giving bad
examples or leaving latent traps.

Furthermore, covering translated domains in memory_exchange() is forward-
looking: Right now steal_page() prevents (successful) use of that sub-op
by such domains, but there are intentions to relax that.

The one in-tree caller affected (by the populate_physmap() change) is the
PV domain builder with vNUMA. It asks for 2M extents from each node's
start, so a node that doesn't start on a 2M boundary is now populated with
4k extents. Such guests will nevertheless build successfully.

[1] 9074c79b62b6 ("swiotlb-xen: ensure to issue well-formed XENMEM_exchange requests")

Fixes: e4dfe0cdba5e ("Replace dom_mem_op hypercall with memory_op hypercall with")
Fixes: 6f8668f57256 ("New memory hypercall 'populate_physmap'")
Fixes: 516250dac6a8 ("New memory_op XENMEM_exchange")
Signed-off-by: Jan Beulich <jbeulich@suse.com>
---
I'm not sure at all whether for the direct-mapped case the checking in
populate_physmap() is appropriate.
---
v3: Refine description and ChangeLog entry. Introduce VALID_M2P_RANGE().
v2: Drop the paging_mode_translate() part from the two GMFN checks.
    Tighten the GPFN check in populate_physmap(). Add ChangeLog entry.

--- unstable.orig/CHANGELOG.md	2026-12-01 08:26:28.804131096 +0100
+++ unstable/CHANGELOG.md	2026-11-17 13:45:56.000000000 +0100
@@ -10,6 +10,9 @@ The format is based on [Keep a Changelog
  - XEN_DOMCTL_DEV_DT's, FLASK_[GS]ETBOOL's, FLASK_CONTEXT_TO_SID's, and
    FLASK_DEVICETREE_LABEL's input string sizes need to include the nul
    terminator.
+ - XENMEM_populate_physmap, XENMEM_decrease_reservation, and XENMEM_exchange
+   now check input frame numbers more strictly (the former two in particular
+   for alignment according to the indicated order).
  - On x86:
    - XEN_DOMCTL_ioport_mapping no longer implicitly grants or revokes
      permissions for the port range in question.
--- unstable.orig/xen/common/memory.c	2026-12-01 08:26:28.804131096 +0100
+++ unstable/xen/common/memory.c	2026-11-23 10:57:30.000000000 +0100
@@ -41,6 +41,18 @@
 #include <asm/guest.h>
 #endif
 
+/*
+ * Note: Only evaluated for non-translated domains, i.e. the fallback only
+ * needs to compile okay - except for x86 all ports only support translated
+ * domains.
+ */
+#ifdef VALID_M2P
+# define VALID_M2P_RANGE(gpfn, order) \
+         (VALID_M2P(gpfn) && VALID_M2P((gpfn) + (1UL << order) - 1))
+#else
+# define VALID_M2P_RANGE(gpfn, order) ((gpfn) != INVALID_M2P_ENTRY)
+#endif
+
 struct memop_args {
     /* INPUT */
     struct domain *domain;     /* Domain to be affected. */
@@ -267,6 +279,11 @@ static void populate_physmap(struct memo
         if ( unlikely(__copy_from_guest_offset(&gpfn, a->extent_list, i, 1)) )
             goto out;
 
+        if ( !IS_ALIGNED(gpfn, 1UL << a->extent_order) ||
+             (!paging_mode_translate(d) &&
+              !VALID_M2P_RANGE(gpfn, a->extent_order)) )
+            goto out;
+
         if ( a->memflags & MEMF_populate_on_demand )
         {
             /* Disallow populating PoD pages on oneself. */
@@ -572,6 +589,9 @@ static void decrease_reservation(struct
         if ( unlikely(__copy_from_guest_offset(&gmfn, a->extent_list, i, 1)) )
             goto out;
 
+        if ( !IS_ALIGNED(gmfn, 1UL << a->extent_order) )
+            goto out;
+
         if ( tb_init_done )
         {
             struct {
@@ -651,7 +671,6 @@ static long memory_exchange(XEN_GUEST_HA
     PAGE_LIST_HEAD(in_chunk_list);
     PAGE_LIST_HEAD(out_chunk_list);
     unsigned long in_chunk_order, out_chunk_order;
-    xen_pfn_t     gpfn, gmfn;
     mfn_t         mfn;
     unsigned long i, j, k;
     unsigned int  memflags = 0;
@@ -764,6 +783,8 @@ static long memory_exchange(XEN_GUEST_HA
         /* Steal a chunk's worth of input pages from the domain. */
         for ( j = 0; j < (1UL << in_chunk_order); j++ )
         {
+            xen_pfn_t gmfn;
+
             if ( unlikely(__copy_from_guest_offset(
                 &gmfn, exch.in.extent_start, (i<<in_chunk_order)+j, 1)) )
             {
@@ -771,6 +792,12 @@ static long memory_exchange(XEN_GUEST_HA
                 goto fail;
             }
 
+            if ( !IS_ALIGNED(gmfn, 1UL << exch.in.extent_order) )
+            {
+                rc = -EDOM;
+                goto fail;
+            }
+
             for ( k = 0; k < (1UL << exch.in.extent_order); k++ )
             {
 #ifdef CONFIG_X86
@@ -853,6 +880,8 @@ static long memory_exchange(XEN_GUEST_HA
         /* Assign each output page to the domain. */
         for ( j = 0; (page = page_list_remove_head(&out_chunk_list)); ++j )
         {
+            xen_pfn_t gpfn;
+
             if ( assign_page(page, exch.out.extent_order, d,
                              MEMF_no_refcount) )
             {
@@ -889,6 +918,18 @@ static long memory_exchange(XEN_GUEST_HA
                 continue;
             }
 
+            /*
+             * PV domains are known to pass arbitrary PFNs into this hypercall.
+             * Therefore we cannot apply the alignment check there.
+             */
+            if ( paging_mode_translate(d)
+                 ? !IS_ALIGNED(gpfn, 1UL << exch.out.extent_order)
+                 : !VALID_M2P_RANGE(gpfn, exch.out.extent_order) )
+            {
+                rc = -EDOM;
+                continue;
+            }
+
             mfn = page_to_mfn(page);
             rc = guest_physmap_add_page(d, _gfn(gpfn), mfn,
                                         exch.out.extent_order) ?: rc;


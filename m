Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44780606A31A
	for <xen-devel@archiver.kernel.org>; Fri, 11 Dec 2026 04:38:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=wvmdnkOm
Received: from list by lists.xenproject.org with outflank-mailman.1523282.1710139 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbsOf-0002Hr-Ao; Fri, 11 Dec 2026 04:38:17 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1523282.1710139; Fri, 11 Dec 2026 04:38:17 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbsOf-0002Hd-6S; Fri, 11 Dec 2026 04:38:17 +0000
Received: by outflank-mailman (input) for mailman id 1523282;
 Fri, 11 Dec 2026 04:38:15 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <chris@chrisdown.name>) id 1xbsOd-0002HW-R1
 for xen-devel@lists.xenproject.org; Fri, 11 Dec 2026 04:38:15 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xbsOc-00Eum6-Nl
 for xen-devel@lists.xenproject.org; Fri, 11 Dec 2026 05:38:14 +0100
Received: from [10.42.69.2] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <chris@chrisdown.name>)
 id 6b1b7e23-bab6-0a2a0a5309dd-0a2a4502cebc-6
 for <xen-devel@lists.xenproject.org>; Fri, 11 Dec 2026 05:38:14 +0100
Received: from [209.85.128.169] (helo=mail-yw1-f169.google.com)
 by tlsNG-720697.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <chris@chrisdown.name>)
 id 6b1b7e35-4900-0a2a45020019-d15580a9b8e5-3
 for <xen-devel@lists.xenproject.org>; Fri, 11 Dec 2026 05:38:14 +0100
Received: by mail-yw1-f169.google.com with SMTP id
 00721157ae682-8b5c0d8a835so2370577b3.2
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 20:38:14 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
 by smtp.gmail.com with ESMTPSA id
 00721157ae682-8b75ebd31fbsm5720777b3.30.2026.12.10.20.38.12
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 20:38:12 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=google header.d=chrisdown.name header.i="@chrisdown.name" header.h="User-Agent:Content-Disposition:Content-Type:MIME-Version:Cc:To:Subject:From:Message-ID:Date"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796963893; x=1797568693; darn=lists.xenproject.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=vos+WnXsukE9aC+4j+CvivqbCdhGR/773tE/nClVDwc=;
        b=wvmdnkOmRc7d3kIbDtsmRlLFCddMLBK40sudUVh/Z9gVhOv2iTYJcD9TYe0P11tOgg
         WN/yrSLR8lhL5DfvRt+wPdFNBtfTDTpGjqVGov/D6Gs+1zpVq8nXvjT79dgzwA3YRx++
         eEG1L6sBkUeU2YB9jbx8D3jGDMZJmj71fILoA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796963893; x=1797568693;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=vos+WnXsukE9aC+4j+CvivqbCdhGR/773tE/nClVDwc=;
        b=OVYGyxX2rDy8m6+hvWu9A2PBzdWPLdX+pHCWFJO3faAWH1VPVkzTbHqIMnXmUZZTH5
         1LZ++4LM0vmBLRLZeyj/ue3dy1VRqF67GmiONF5NxB+3wEdv3/JL54JPwVxZbgdzfOUQ
         z68GHqNwAUTJPinyaEFjndQdRH83KOzoHaoJcG2pZVqRcWM7UeTKa9+HSeMlRW2Dqgvv
         /EsnXJiufwuviEj59HDcsiZkP5t9I13lhZJokEiKY3D5ya9ozkY5mGL4VDfSwi8h2vW1
         1czTAt0hPI3I/43T2zyYXIkvWcI8UGvMcaC3JYVC4TPRcjFHtrAy7RI/l1jZR9NepJiF
         RTqg==
X-Forwarded-Encrypted: i=1; AL+hErEHEQPNd3NDjDsLx5+/pzTAZGLVfDbs+QBJn/5C0xrDNLyCn3msOe+I6t3O6VJciTad+FqkFMtWkvM=@lists.xenproject.org
X-Gm-Message-State: APuU4Z8GR4B2htngExItH1x7Ch0YJS6n7c8DPjKhpQ2XMQUgLJmsPAPe
	xc7Upz3kjyNPwsZURhSdcz7VnlmsGEhyqDy/Pj9jOm6Mj9B8UgBD578gxtKCtPCP6uQ=
X-Gm-Gg: AZFdTZerV8tLOxbTnX5hsVtxOdVYgCNUP8ooJ7jgnPTAP+k4iacjmtWI/Qx8GaBDq5h
	SVNzIlIY1NMrrZTP+2D5L63BiOXdpw52LficNUrNC8awPy8vJ3PEaP/Q6OBdOfK+eHJHjIGzCsK
	5jE2O407avDZrVefGr9WYjGH2v/ytov6WNV6IiagC1EY0jHpNsLOmCnw+TNZM40SRqzrsLbtu+8
	MEV2NuORsfPz1Pay3BCt6vR1FCYh+/05yElf6XeXRfGQumBW/KZf2VGx4dRyOzjmmPes9wkeF18
	OVGINcf7/L2ET8BVfrkZPj5gDMuE5FHdLiQUHWRcZ9vnjvCHRO8Qu2jT+awQpn4WXri6k6DJDH1
	q1IaruZq+ALg84E69PQD3AlGaj8HnXiKLgk+PP5/TjzYBWQUF2BDCUGrif+5+qUxdvD+nNNJJbQ
	8OJ6Iubgqxy8MNBZ99CIQ+qyyVk5kgwI/SVTuuqx9cstBv9c0ozKptneR4Le3TYyQAGuO33b2kz
	WTe0VilQYVFnfvRsp7JdVoq35utpTKWaavLVoW3Vtn0/nT7srt0f9BUSd+0bNYZUEEl3T9x7uV+
	X86rY2yiAQFsixJ5bEEE4bFzu2zI2znrfg32z1JKiG5VUOdcKq0djeLpQk1fULn5+wgHX4+HZin
	XJ8H3WRT0DxuSreH3f/4AbP0wS0gZLx3ZwmpI0eqsPnQ6p7Gd+MqP8twhKf8XESBSooV6iYnATs
	A+QgU8B5lsyrhldyYYllSUitQ7un5JiTmpCuhM+aWambaY+NidwFW7Tda3HHzyllUD9HG7TreBT
	LSDjWAONTZpqyClZS4=
X-Received: by 2002:a05:690c:102:b0:8b5:6339:20d9 with SMTP id 00721157ae682-8b75eaefd94mr7356297b3.40.1796963893017;
        Thu, 10 Dec 2026 20:38:13 -0800 (PST)
Date: Thu, 10 Dec 2026 23:38:10 -0500
Message-ID: <c15ffec55f0d3bdcfd88230407bf82a605b31834.1796963858.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH] mm/memory: don't let apply_to_page_range() get any more users
To: Andrew Morton <akpm@linux-foundation.org>,
    "David Hildenbrand (Arm)" <david@kernel.org>
Cc: "Liam R. Howlett (Google)" <liam@infradead.org>,
    "Vlastimil Babka (SUSE)" <vbabka@kernel.org>,
    Mike Rapoport <rppt@kernel.org>,
    Michal Hocko <mhocko@suse.com>,
    linux-mm@kvack.org,
    linux-kernel@vger.kernel.org,
    "Lorenzo Stoakes (ARM)" <ljs@kernel.org>,
    Jani Nikula <jani.nikula@linux.intel.com>,
    Joonas Lahtinen <joonas.lahtinen@linux.intel.com>,
    Rodrigo Vivi <rodrigo.vivi@intel.com>,
    Tvrtko Ursulin <tursulin@ursulin.net>,
    intel-gfx@lists.freedesktop.org,
    Juergen Gross <jgross@suse.com>,
    Stefano Stabellini <sstabellini@kernel.org>,
    xen-devel@lists.xenproject.org,
    Peter Zijlstra <peterz@infradead.org>,
    Christoph Hellwig <hch@lst.de>,
    kernel-team@meta.com
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)
X-purgate-ID: tlsNG-720697/1796963894-F05846C6-851CB1C4/0/0
X-purgate-type: clean
X-purgate-size: 1034
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

apply_to_page_range() lets a driver write user PTEs directly without any
of the checks which vmf_insert_pfn() and friends do. Drivers should
absolutely not be (ab)using it.

Unexporting it needs longer term discussion about what to do with i915,
gntdev, and privcmd, but for now let's make sure the tumour cannot grow
any further in the interim.

Signed-off-by: Chris Down <chris@chrisdown.name>
---
 mm/memory.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/mm/memory.c b/mm/memory.c
index 7a0ed3a9ed2d..9abcc4e3a06a 100644
--- a/mm/memory.c
+++ b/mm/memory.c
@@ -3740,7 +3740,7 @@ int apply_to_page_range(struct mm_struct *mm, unsigned long addr,
 {
 	return __apply_to_page_range(mm, addr, size, fn, data, true);
 }
-EXPORT_SYMBOL_GPL(apply_to_page_range);
+EXPORT_SYMBOL_FOR_MODULES(apply_to_page_range, "i915,xen-gntdev,xen-privcmd");
 
 /*
  * Scan a region of virtual memory, calling a provided function on

base-commit: 5c05274b2f45e48d714ffe012533f104d3d67d5f
-- 
2.56.1



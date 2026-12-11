Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A792D606A31D
	for <xen-devel@archiver.kernel.org>; Fri, 11 Dec 2026 07:56:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cQYeSAEQ
Received: from list by lists.xenproject.org with outflank-mailman.1523411.1710192 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbvUW-0004mM-Rg; Fri, 11 Dec 2026 07:56:32 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1523411.1710192; Fri, 11 Dec 2026 07:56:32 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbvUW-0004mF-Ob; Fri, 11 Dec 2026 07:56:32 +0000
Received: by outflank-mailman (input) for mailman id 1523411;
 Fri, 11 Dec 2026 07:56:31 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <azpijr@gmail.com>) id 1xbvUV-0004m9-R2
 for xen-devel@lists.xenproject.org; Fri, 11 Dec 2026 07:56:31 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xbvUV-005Ven-1H
 for xen-devel@lists.xenproject.org; Fri, 11 Dec 2026 08:56:31 +0100
Received: from [10.42.69.8] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <azpijr@gmail.com>)
 id 6b1baca4-8faa-0a2a0a5109dd-0a2a45089ca6-34
 for <xen-devel@lists.xenproject.org>; Fri, 11 Dec 2026 08:56:31 +0100
Received: from [209.85.128.51] (helo=mail-wm1-f51.google.com)
 by tlsNG-c1860d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <azpijr@gmail.com>)
 id 6b1bacae-f659-0a2a45080019-d1558033e836-3
 for <xen-devel@lists.xenproject.org>; Fri, 11 Dec 2026 08:56:30 +0100
Received: by mail-wm1-f51.google.com with SMTP id
 5b1f17b1804b1-49d05d51553so3920965e9.2
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 23:56:30 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc2a460e3bsm29261055e9.0.2026.12.10.23.56.28
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 10 Dec 2026 23:56:29 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=20260707 header.d=gmail.com header.i="@gmail.com" header.h="Content-Transfer-Encoding:Content-Type:In-Reply-To:From:Content-Language:References:Cc:To:Subject:User-Agent:MIME-Version:Date:Message-ID"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796975790; x=1797580590; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nq9dnc16w35K9v+WYqXKVlcy7Q5uxdOpigc+b45d9UI=;
        b=cQYeSAEQaY/LEDKbIuN0ZBQWnvQACXKzHet0CEagkHP7ncphS3UZ+ZTyi2+PJFZlZe
         IRlwTo98yQh73ydChc7w8h4bojIHYSEvOa5xaGm0La7y4jscll4ew0fHu37I1d/QWsJd
         5ShiYMElhpUe0lJlRkisdE0+lSMphjZU/WQ0SFNYKJRw47aiGrG1w3pPLXL2w9Cr0Vx2
         lY1ittHvnJP6Rixu72EnTu7JP6v+fJlxO59QshRCCE/HQjad3SWoH59HWDXQw+yg4XST
         h84Vhupx523I18sV9f1gxBIsnjhUMXHSOWvHLKjcMRXf7NmVd/KF0tulS5t8YC0lZ3EM
         hGQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796975790; x=1797580590;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nq9dnc16w35K9v+WYqXKVlcy7Q5uxdOpigc+b45d9UI=;
        b=lWaIVCz1sOOfkljT4UsZmhEkPyj+YN/ZFgcen6heCWh1wwLtGRruwfbohh2hHXvNQ9
         4631Llikb0AMfdNfj5y+NEX2fzyw0bGoLZ0//hXo30/Vqq49qqzezICs3JN/JCz/UTyV
         aamDQFa2t0nFy+h+wEwdcd+pCbzXNweMPlryafDWsZivoLS/L/VhOnnkwJJYmVSwmyPq
         ttnbFLNtaC4LV/XGH+hvPCNnEFAvE/ee91mr6qvpeIhZKXQSE2bUzvmpJsdhiTJ0ohPC
         yOuQaULUEgVr3LTIUc0AfUAP7rdHqPkAKDYgPNw+JvR6Uzr2NHVHArsHJZdRXeZz5bEF
         aYbw==
X-Forwarded-Encrypted: i=1; AL+hErHRdRavoaz+pHwDBG3y1aqgqd4yoCo1+3j0Tj09tq8LXxUGRTkxhmjx1//KXSu35tljY+ROqRiOwUQ=@lists.xenproject.org
X-Gm-Message-State: APuU4Z8jA7DV8RKx2b10+oh0KWL9GN6CS7wT/xfQwOzGD1e7ISJEwMwH
	EDyIXO43EXqqn76g4aX8uKcWfAxpV0sOUmSvmVSeEds9AAhxyE0JmbwQ
X-Gm-Gg: AZFdTZe1ctiOai5FS3hZSbwP0taDzn1DIYXHWd+KvaqZbzRpth2mpu1sMwn75iY9hRu
	wSaN085/4NTwXcN/g/EwszRqxPMgu/WIJTBEKfGjV7RIzcRt3CtvfJrQOO97rzFmaHTp6WKLRZJ
	rsEuCL/eSz8xq4jxoNwpTAebuDdsSKq34G2cMfQQKFfJx0SUObItRjF02l4usTNeJxaGrMfLzfj
	l2kSEEpA3b1UCe/VrOC+rjafuIoyOVtu4dRHrip4dK8VLvVgDzWJQH1Pp26yUH5IjrlNTsCkGsX
	4uNeeh05n+1NRXy8WP1TkEpZGtYa5OoR+obqjOGowlywSRtxoHZTXy/QETQfSmOgoTHJ01nDV33
	cPcNLm1CCEikvL4vxp7JWt5oHMGbQ11eQw419CVbaz3hp9NQyQCo5pOhnFwBe142md3nSYZogY4
	QmfafOPyaIZTJvRzFvbwGIhCCi6R9v7ObeWSRIUzy9QOHWU1yMl+b5SCcKlmImGEZMEkTz3XabR
	LSlMCeazBYc14pcaW6TEvOw2W2SqOFXb0j0VKC6zHbcDEHgtszGY5ZCN4GqY+uhb+CSA/GsFN/Z
	ia4eQSoNqyzs6aEpN9xx12QxPiyMcVOF8jig8G0hbIfO4cBTxcbur1WK
X-Received: by 2002:a05:600c:19d4:b0:4bc:25d4:b8d7 with SMTP id 5b1f17b1804b1-4bc27be0f8emr29720895e9.29.1796975790334;
        Thu, 10 Dec 2026 23:56:30 -0800 (PST)
Message-ID: <14c11036-e2c8-4fc4-8e80-eae8ef710511@gmail.com>
Date: Fri, 11 Dec 2026 08:56:28 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] mm/memory: don't let apply_to_page_range() get any more
 users
To: Chris Down <chris@chrisdown.name>,
 Andrew Morton <akpm@linux-foundation.org>,
 "David Hildenbrand (Arm)" <david@kernel.org>
Cc: "Liam R. Howlett (Google)" <liam@infradead.org>,
 "Vlastimil Babka (SUSE)" <vbabka@kernel.org>, Mike Rapoport
 <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org, "Lorenzo Stoakes (ARM)" <ljs@kernel.org>,
 Jani Nikula <jani.nikula@linux.intel.com>,
 Joonas Lahtinen <joonas.lahtinen@linux.intel.com>,
 Rodrigo Vivi <rodrigo.vivi@intel.com>, Tvrtko Ursulin
 <tursulin@ursulin.net>, intel-gfx@lists.freedesktop.org,
 Juergen Gross <jgross@suse.com>, Stefano Stabellini
 <sstabellini@kernel.org>, xen-devel@lists.xenproject.org,
 Peter Zijlstra <peterz@infradead.org>, Christoph Hellwig <hch@lst.de>,
 kernel-team@meta.com
References: <c15ffec55f0d3bdcfd88230407bf82a605b31834.1796963858.git.chris@chrisdown.name>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <c15ffec55f0d3bdcfd88230407bf82a605b31834.1796963858.git.chris@chrisdown.name>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-purgate-ID: tlsNG-c1860d/1796975790-D634587B-05091DE3/0/0
X-purgate-type: clean
X-purgate-size: 563
X-Spam-Status: No, score=-9.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/11/26 5:38 AM, Chris Down wrote:
> apply_to_page_range() lets a driver write user PTEs directly without any
> of the checks which vmf_insert_pfn() and friends do. Drivers should
> absolutely not be (ab)using it.
> 
> Unexporting it needs longer term discussion about what to do with i915,
> gntdev, and privcmd, but for now let's make sure the tumour cannot grow
> any further in the interim.
> 
> Signed-off-by: Chris Down <chris@chrisdown.name>

LGTM:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

-- 
cheers,
jose a. p-a


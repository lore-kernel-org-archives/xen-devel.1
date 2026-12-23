Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6C68606A31A
	for <xen-devel@archiver.kernel.org>; Wed, 23 Dec 2026 08:25:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=X5gh7fne
Received: from list by lists.xenproject.org with outflank-mailman.1546268.1721228 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgHea-0005jR-7K; Wed, 23 Dec 2026 08:24:56 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1546268.1721228; Wed, 23 Dec 2026 08:24:56 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgHea-0005jK-4Y; Wed, 23 Dec 2026 08:24:56 +0000
Received: by outflank-mailman (input) for mailman id 1546268;
 Wed, 23 Dec 2026 08:24:54 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <xiaoyao.li@intel.com>) id 1xgHeY-0005jE-Fc
 for xen-devel@lists.xenproject.org; Wed, 23 Dec 2026 08:24:54 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xgHeX-006Nhi-Sq
 for xen-devel@lists.xenproject.org; Wed, 23 Dec 2026 09:24:53 +0100
Received: from [10.42.69.12] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <xiaoyao.li@intel.com>)
 id 6b2b8554-e002-0a2a0a5209dd-0a2a450ced7a-0
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 09:24:52 +0100
Received: from [192.198.163.14] (helo=mgamail.intel.com)
 by tlsNG-d25034.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <xiaoyao.li@intel.com>)
 id 6b2b8553-f479-0a2a450c0019-c0c6a30e6695-3
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 09:24:52 +0100
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
 by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 23 Dec 2026 00:24:50 -0800
Received: from xiaoyaol-hp-g830.ccr.corp.intel.com (HELO [10.124.240.8])
 ([10.124.240.8])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 23 Dec 2026 00:24:39 -0800
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=Intel header.d=intel.com header.i="@intel.com" header.h="Message-ID:Date:MIME-Version:Subject:To:Cc:References:From:In-Reply-To:Content-Transfer-Encoding"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798014292; x=1829550292;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=HCPny6S86Zp88/YvFWzHyKzUgkHdOq1/lKC/OHEZyAo=;
  b=X5gh7fne4FZFAYbApMwLhxTiCDIxqgCv548ZCazvMvZ1zsg5pmEKTnJj
   PB+qQlw3kBB7GFaOL8/+qVMtN9DXh6dEOIKxul7nq43b4izH8k571F+p7
   GNSSbtWFw0tyx/Iv0Cu4TK0oym8BvoGupQZI3QfYjMOIJKh2cA19IRcFV
   3IpWuzsTv9rJwuIrI6cAr6j2qaXwwBJqnLCMlqzlMjJrQxNzn8vcZPgDh
   DEw7rlhbYqCjLqy/f5KH2I00Cx0AmHCKMMGvI+rbm7voJI0HMtPCFi7Fh
   rN+Flo5z5cFeFxQRgQM6ZFpFc0/z7XUk3DRcqFIGXYbA6IFe/61jYKfCM
   Q==;
X-CSE-ConnectionGUID: DfxcajzSSuamDchhXleN6w==
X-CSE-MsgGUID: DpNA5e57QAattT64XqomsQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="7100502"
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; 
   d="scan'208";a="7100502"
X-CSE-ConnectionGUID: wehZ2ASrSz2acUUh/P37yg==
X-CSE-MsgGUID: 6dlpHB5HRxSpZBPQ8BD1ug==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; 
   d="scan'208";a="19331847"
Message-ID: <f57379ca-4d7b-4725-a74a-6d0e46fa86f2@intel.com>
Date: Wed, 23 Dec 2026 16:24:37 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v6 02/51] x86/apic: Add CONFIG_X86_LOCAL_APIC=n stubs for
 APIC timer frequency APIs
To: Sean Christopherson <seanjc@google.com>, Kiryl Shutsemau
 <kas@kernel.org>, Rick Edgecombe <rick.p.edgecombe@intel.com>,
 Paolo Bonzini <pbonzini@redhat.com>, "K. Y. Srinivasan" <kys@microsoft.com>,
 Haiyang Zhang <haiyangz@microsoft.com>, Wei Liu <wei.liu@kernel.org>,
 Dexuan Cui <decui@microsoft.com>, Long Li <longli@microsoft.com>,
 Ajay Kaher <ajay.kaher@broadcom.com>,
 Alexey Makhalov <alexey.makhalov@broadcom.com>,
 Jan Kiszka <jan.kiszka@siemens.com>,
 Dave Hansen <dave.hansen@linux.intel.com>, Andy Lutomirski
 <luto@kernel.org>, Peter Zijlstra <peterz@infradead.org>,
 Juergen Gross <jgross@suse.com>, Daniel Lezcano <daniel.lezcano@kernel.org>,
 Thomas Gleixner <tglx@kernel.org>, John Stultz <jstultz@google.com>
Cc: Vitaly Kuznetsov <vkuznets@redhat.com>,
 Broadcom internal kernel review list
 <bcm-kernel-feedback-list@broadcom.com>,
 Boris Ostrovsky <boris.ostrovsky@oracle.com>, Stephen Boyd
 <sboyd@kernel.org>, Miroslav Lichvar <mlichvar@redhat.com>, x86@kernel.org,
 linux-coco@lists.linux.dev, kvm@vger.kernel.org,
 linux-hyperv@vger.kernel.org, virtualization@lists.linux.dev,
 linux-kernel@vger.kernel.org, xen-devel@lists.xenproject.org,
 Michael Kelley <mhklinux@outlook.com>, Tom Lendacky
 <thomas.lendacky@amd.com>, Nikunj A Dadhania <nikunj@amd.com>,
 David Woodhouse <dwmw@amazon.co.uk>, David Woodhouse <dwmw2@infradead.org>,
 Thomas Gleixner <tglx@linutronix.de>
References: <20260806233609.212337-1-seanjc@google.com>
 <20260806233609.212337-3-seanjc@google.com>
Content-Language: en-US
From: Xiaoyao Li <xiaoyao.li@intel.com>
In-Reply-To: <20260806233609.212337-3-seanjc@google.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-purgate-ID: tlsNG-d25034/1798014292-52132A5B-B4D0253E/0/0
X-purgate-type: clean
X-purgate-size: 418
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	HK_RANDOM_FROM,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 8/7/2026 7:35 AM, Sean Christopherson wrote:
> Add stubs for the apic_set_timer_frequency_{,k}hz() APIs when the kernel is
> built without support for a local APIC, and drop #ifdefs in callers that
> don't need to check CONFIG_X86_LOCAL_APIC for other reasons.
> 
> No functional change intended.
> 
> Signed-off-by: Sean Christopherson <seanjc@google.com>

Reviewed-by: Xiaoyao Li <xiaoyao.li@intel.com>


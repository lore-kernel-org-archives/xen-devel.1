Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 927FE606A31A
	for <xen-devel@archiver.kernel.org>; Wed, 23 Dec 2026 10:49:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=dI8yflp2
Received: from list by lists.xenproject.org with outflank-mailman.1546432.1721400 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgJuD-0001Ji-7S; Wed, 23 Dec 2026 10:49:13 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1546432.1721400; Wed, 23 Dec 2026 10:49:13 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgJuD-0001Jb-3a; Wed, 23 Dec 2026 10:49:13 +0000
Received: by outflank-mailman (input) for mailman id 1546432;
 Wed, 23 Dec 2026 10:49:12 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <xiaoyao.li@intel.com>) id 1xgJuC-0001JU-7E
 for xen-devel@lists.xenproject.org; Wed, 23 Dec 2026 10:49:12 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xgJuB-00AaMq-Cc
 for xen-devel@lists.xenproject.org; Wed, 23 Dec 2026 11:49:11 +0100
Received: from [10.42.69.7] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <xiaoyao.li@intel.com>)
 id 6b2ba725-e002-0a2a0a5209dd-0a2a4507c774-4
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 11:49:10 +0100
Received: from [198.175.65.13] (helo=mgamail.intel.com)
 by tlsNG-ef75cf.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <xiaoyao.li@intel.com>)
 id 6b2ba723-b4ea-0a2a45070019-c6af410dc2bf-3
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 11:49:09 +0100
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
 by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 23 Dec 2026 02:49:08 -0800
Received: from xiaoyaol-hp-g830.ccr.corp.intel.com (HELO [10.124.240.8])
 ([10.124.240.8])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 23 Dec 2026 02:48:58 -0800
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
  t=1798022950; x=1829558950;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=lhjIiMYtdWLn3uprJ8w4+oImYq2VNXu1KbzwS0OONtg=;
  b=dI8yflp2YPLQ2fgkNTFGW8Mye3CaezFZIe/iU5jiOLvZe7/CwoYOOdyC
   JUrfLBUsnr7rTkIkGQnBMU/7YftR0bWDTRAHMPiQvvNBisQr18R5+GTXX
   XaSZzhtiPALNPW9D2hVPw1MJgwBxt4OM2aL6GJc9Yuw949V2QOPzrnhpe
   mRkcyDUbf27sv6u7X+EohSjpFDLJD7zLSZu+0HGqTdwtc8UTFTZSrQ9zh
   MXJ+MFi/G2+aXJILOh66s3Z5HADk2NNPH74aX8nk+/UWATVItDQR2LjUE
   C53rS6Csh+0pEnrdCIdHWVmurmSTbEfdnbwKtFgYs7VsHeGFl/uyj1Hl5
   Q==;
X-CSE-ConnectionGUID: c0BwQOemRVeV3pT7CtW1yg==
X-CSE-MsgGUID: Dpu2ZHUkSHKtPZpnJ/omtg==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="7067503"
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; 
   d="scan'208";a="7067503"
X-CSE-ConnectionGUID: bMa+vLP7TmKUZaIbacCRwA==
X-CSE-MsgGUID: /AQHANkfSCGLnFOFYBp43A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; 
   d="scan'208";a="19967769"
Message-ID: <9b413359-7c52-4810-83f8-11631cc87cf7@intel.com>
Date: Wed, 23 Dec 2026 18:48:55 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v6 04/51] x86/tsc: Restrict recalibrate_cpu_khz() export
 to p4-clockmod and powernow-k7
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
 <20260806233609.212337-5-seanjc@google.com>
Content-Language: en-US
From: Xiaoyao Li <xiaoyao.li@intel.com>
In-Reply-To: <20260806233609.212337-5-seanjc@google.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-purgate-ID: tlsNG-ef75cf/1798022949-348C9AE4-D3DEA236/0/0
X-purgate-type: clean
X-purgate-size: 948
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	HK_RANDOM_FROM,INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 8/7/2026 7:35 AM, Sean Christopherson wrote:
> Export recalibrate_cpu_khz() only for its two users, p4-clockmod.ko and
> powernow-k7.ko, to help document that recalibration is relevant only to
> ancient CPUs.
> 
> For all intents and purposes, no functional change intended.
> 
> Signed-off-by: Sean Christopherson <seanjc@google.com>

Reviewed-by: Xiaoyao Li <xiaoyao.li@intel.com>

> ---
>  arch/x86/kernel/tsc.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/arch/x86/kernel/tsc.c b/arch/x86/kernel/tsc.c
> index bc4348585194..09bf10f322ba 100644
> --- a/arch/x86/kernel/tsc.c
> +++ b/arch/x86/kernel/tsc.c
> @@ -943,7 +943,7 @@ void recalibrate_cpu_khz(void)
>  						    cpu_khz_old, cpu_khz);
>  #endif
>  }
> -EXPORT_SYMBOL_GPL(recalibrate_cpu_khz);
> +EXPORT_SYMBOL_FOR_MODULES(recalibrate_cpu_khz, "p4-clockmod,powernow-k7");
>  
>  
>  static unsigned long long cyc2ns_suspend;



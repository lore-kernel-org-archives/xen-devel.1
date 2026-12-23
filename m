Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A2B7606A31F
	for <xen-devel@archiver.kernel.org>; Wed, 23 Dec 2026 16:37:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KfxG5wKf
Received: from list by lists.xenproject.org with outflank-mailman.1546810.1721902 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgPKo-0008Gx-Su; Wed, 23 Dec 2026 16:37:02 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1546810.1721902; Wed, 23 Dec 2026 16:37:02 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgPKo-0008Gq-PH; Wed, 23 Dec 2026 16:37:02 +0000
Received: by outflank-mailman (input) for mailman id 1546810;
 Wed, 23 Dec 2026 16:37:01 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <xiaoyao.li@intel.com>) id 1xgPKn-0008Gk-82
 for xen-devel@lists.xenproject.org; Wed, 23 Dec 2026 16:37:01 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xgPKm-006udr-Kd
 for xen-devel@lists.xenproject.org; Wed, 23 Dec 2026 17:37:00 +0100
Received: from [10.42.69.12] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <xiaoyao.li@intel.com>)
 id 6b2bf87d-bab6-0a2a0a5309dd-0a2a450ce666-46
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 17:36:59 +0100
Received: from [198.175.65.21] (helo=mgamail.intel.com)
 by tlsNG-d25034.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <xiaoyao.li@intel.com>)
 id 6b2bf8a9-f479-0a2a450c0019-c6af41157fe2-3
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 17:36:58 +0100
Received: from orviesa005.jf.intel.com ([10.64.159.145])
 by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 23 Dec 2026 08:36:57 -0800
Received: from xiaoyaol-hp-g830.ccr.corp.intel.com (HELO [10.124.240.8])
 ([10.124.240.8])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 23 Dec 2026 08:36:48 -0800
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
  t=1798043819; x=1829579819;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=eHNYJ39rrMt+9Fi/E4aNylXMWmB1l8z9g31GXBUI/Lo=;
  b=KfxG5wKfxSuXMNGhTHApTBIjX14letar91RrgT2WasieTHiOS6OEFwfd
   upC5Ve8YG7/iiy5qJsaxnNFXH8ec19ks83rhh6b4+Ovkj5QJoCIEbO8Xs
   oSp+ijyd4r1/kyGjFZWfw9mAyWC2DUgTFCE97ZdfhfLDniJ+9tjkCzYEu
   atFB5ymu6vxzDaCxVrmY1LWltEbX+9Oz85M53+RSIQj0/AjQ6hctBBsbG
   A6tTdpsgUBtdjbNxu17od71fObhO4fKl/QaL+vHq28y8b6AmhnO7lm0+U
   hUUwfh/VR1VW6LwbMES+1/tDOdQSh9JB9GmivrYGqIYYqfF2GViUlURG6
   g==;
X-CSE-ConnectionGUID: 1hYjDFYlRH+LRvZCPkwnmg==
X-CSE-MsgGUID: 99xbOSJ8R5usP9AglnTW9A==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="7301078"
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; 
   d="scan'208";a="7301078"
X-CSE-ConnectionGUID: xgOcX43XQHGL6oK5vfW9Mg==
X-CSE-MsgGUID: ZAduDR9zTUexOz8e3n0l2Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; 
   d="scan'208";a="19062248"
Message-ID: <4d8b5eb9-bb56-4e5d-925b-5b21b1a997c3@intel.com>
Date: Thu, 24 Dec 2026 00:36:45 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v6 10/51] x86/tdx: Force TSC frequency with CPUID-based
 info provided by the TDX-Module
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
 <20260806233609.212337-11-seanjc@google.com>
Content-Language: en-US
From: Xiaoyao Li <xiaoyao.li@intel.com>
In-Reply-To: <20260806233609.212337-11-seanjc@google.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-purgate-ID: tlsNG-d25034/1798043819-00CCBA5B-23DA1119/0/0
X-purgate-type: clean
X-purgate-size: 974
X-Spam-Status: No, score=-7.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	HK_RANDOM_FROM,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 8/7/2026 7:35 AM, Sean Christopherson wrote:
> When running as a TDX guest, explicitly set the TSC frequency to a known
> value, using CPUID-based information, instead of potentially relying on a
> hypervisor-controlled PV routine. 

I wasn't getting it until I realize that x86_platform.calibrate_tsc can be
overridden by various hypervisor's calibrate callbacks. Call this out clearly
can be helpful.

Another thinking is how about making the CPUID-based TSC information a general
higher priority. It's architecturally defined for Intel CPUs at least, which
covers TDX as well. But the WARN_ON_ONCE() is still needed for TDX.

Out of curiosity, before or after this series, KVM's get_tsc_khz() callback
takes precedence over native_calibrate_tsc() when kvmclock is configured. It
makes virtualizing CPUID.0x15 uesless in this case. Is this the reason why CPUID
0x15 is not supported by QEMU? (I don't know if any other hypervisor supports
CPUID 0x15)


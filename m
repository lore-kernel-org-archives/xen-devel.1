Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA539606A322
	for <xen-devel@archiver.kernel.org>; Thu,  3 Dec 2026 13:05:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vates.tech header.i=@vates.tech header.a=rsa-sha256 header.s=selector1 header.b=EMT4V5C9
Received: from list by lists.xenproject.org with outflank-mailman.1512395.1704547 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZ6Ud-0007xA-UK; Thu, 03 Dec 2026 13:04:59 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1512395.1704547; Thu, 03 Dec 2026 13:04:59 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZ6Ud-0007x3-Rd; Thu, 03 Dec 2026 13:04:59 +0000
Received: by outflank-mailman (input) for mailman id 1512395;
 Thu, 03 Dec 2026 13:04:58 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a23c01c7470005c1a@swg.vates.tech>)
 id 1xZ6Uc-0007ww-2v
 for xen-devel@lists.xenproject.org; Thu, 03 Dec 2026 13:04:58 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xZ6Ub-00CB2e-0I
 for xen-devel@lists.xenproject.org; Thu, 03 Dec 2026 14:04:57 +0100
Received: from [10.42.69.1] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a23c01c7470005c1a@swg.vates.tech>)
 id 6b1168f5-bab6-0a2a0a5309dd-0a2a4501e18c-12
 for <xen-devel@lists.xenproject.org>; Thu, 03 Dec 2026 14:04:56 +0100
Received: from [185.255.28.18] (helo=prod-mta-13.swg-srv.net)
 by tlsNG-d62444.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a23c01c7470005c1a@swg.vates.tech>)
 id 6b1168f8-5bcc-0a2a45010019-b9ff1c12b6d9-3
 for <xen-devel@lists.xenproject.org>; Thu, 03 Dec 2026 14:04:56 +0100
Received: from mail2.vates.fr ([37.26.189.201] mail2.vates.fr)
 by prod-mta-13.swg-srv.net (ZoneMTA - prod-mta-13) with ESMTPSA id
 1a23c01c7470005c1a.002 for <xen-devel@lists.xenproject.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Thu, 03 Dec 2026 13:04:39 +0000
Received: from [192.168.0.230] (88-164-48-32.subs.proxad.net [88.164.48.32])
 (Authenticated sender: thomas.odin@vates.tech)
 by mail2.vates.fr (Postfix) with ESMTPSA id 732B181FBF;
 Thu,  3 Dec 2026 14:04:31 +0100 (CET)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=selector1 header.d=vates.tech header.i="@vates.tech" header.h="From:Subject:Date:Message-ID:To:Cc:MIME-Version:Content-Type:In-Reply-To:References:Feedback-ID"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vates.tech;
 q=dns/txt; s=selector1; bh=62XjdEnRe6qrxiM/BjJ3G8YXiNl9HQVAFOmIx7WxRO0=;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:in-reply-to:references:feedback-id;
 b=EMT4V5C9Q9xLndqU9agsRjEcVxcWwqMPTt3fMKfdEcOc62bYBZUZllc1trssJPWDC+stsihi6
 YXiurUQGlxu6N3qDaLo26WWpTT8d+zm/w17fPZhZrheh4MSLe4gkyMggmhT5Iwe+fwfpSZ5y3fY
 rgYXCJivLRw1oKi4CwOW697QxHok93pr8Zxfpsle/MxqwUcJJbYLNu7sArGZVB4AoKUH8UqRtw/
 dhIM4PNgBgGcdMJg52g8B/DAMBw1MIpUsKKUxrPdbsf7K0Sn5JohPxQi4dPTIBBC6iIYVuvBRsU
 Zb3cjbGSID2TT4OLc9a70L0fDMMZOWYaaUtG47gT2T/w==
X-Zone-Loop: 2b69d593fc6198730499e0dca7d62a36059e37b3f69f
x-campaign-type: default
x-transaction-id: dbf635cf-afaf-4801-8913-92376b972465
x-swg-uid: 01-543d7206-57b4-4d3b-925d-81f02a56cae1
X-Mailer: Sweego
Message-ID:
 <1796303079.8631fc262581453bbf619ec5b2062170.1a23c01c7470005c1a@vates.tech>
x-swg-bid: 1796303079.8631fc262581453bbf619ec5b2062170.1a23c01c7470005c1a
Feedback-ID: default:8631fc262581453bbf619ec5b2062170:Sweego
x-campaign-id: default
x-client-id: 8631fc262581453bbf619ec5b2062170
Date: Thu, 3 Dec 2026 14:04:31 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] x86/cpu-policy: Remove cpu_policy.x86_vendor
To: Jan Beulich <jbeulich@suse.com>
Cc: Andrew Cooper <andrew.cooper3@citrix.com>,
 =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>,
 Teddy Astie <teddy.astie@vates.tech>,
 Anthony PERARD <anthony.perard@vates.tech>, Juergen Gross <jgross@suse.com>,
 xen-devel@lists.xenproject.org
References: <1796204563.8631fc262581453bbf619ec5b2062170.1a236228a77000637a@vates.tech>
 <5c31d401-d2f2-487c-bdbf-d7784a1e903c@suse.com>
 <1796294356.8631fc262581453bbf619ec5b2062170.1a23b7cac120005c1a@vates.tech>
 <e0402b7a-53bc-4524-90a7-7a811c13ba2a@suse.com>
Content-Language: en-US
From: ODIN Thomas <thomas.odin@vates.tech>
In-Reply-To: <e0402b7a-53bc-4524-90a7-7a811c13ba2a@suse.com>
X-BM-Disclaimer: Yes
Content-Type: multipart/alternative; boundary="-=Part.391.21b276ebb836e915.1a23c01a99a.16eb805dbb6581dc=-"
X-Bm-Milter-Handled: 4ffbd6c1-ee69-4e1b-aabd-f977039bd3e2
X-Bm-Transport-Timestamp: 1796303071643
X-purgate-ID: tlsNG-d62444/1796303096-4ED415FD-D33750CF/0/0
X-purgate-type: clean
X-purgate-size: 3991
X-Spam-Status: No, score=-4.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_MUA_MOZILLA,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

---=Part.391.21b276ebb836e915.1a23c01a99a.16eb805dbb6581dc=-
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable



On 12/3/26 12:07, Jan Beulich wrote:
> On 03=2E12=2E2026 11:39, ODIN Thomas wrote:
>> On 12/2/26 16:07, Jan Beulich wrote:
>>> On 02=2E12=2E2026 10:42, ODIN Thomas wrote:
>>>> c520286a53 ("x86: Reject CPU policies with vendors other than the
>>>> host's") made x86_cpu_policies_are_compatible() reject any guest CPU
>>>> policy whose vendor doesn't match the host's, and that check runs
>>>> before a policy is ever installed=2E  Every cpu_policy visible to a
>>>> running domain, or to any other in-hypervisor consumer (the
>>>> raw/host/pv_max/hvm_max policies, all derived from the host's own
>>>> CPUID), therefore now necessarily has the same vendor as
>>>> boot_cpu_data=2Ex86_vendor=2E
>>>>
>>>> The cached x86_vendor field is thus redundant, so we drop it, and
>>>> x86_cpu_policy_recalc_synth() along with it, since that function's
>>>> only job was to compute it=2E
>>>>
>>>> The lib/x86 code shared with the toolstack and the emulator's
>>>> standalone test suite has no boot_cpu_data to fall back on (and isn't
>>>> covered by the same guarantee), so those few spots compute the vendor
>>>> from basic=2Evendor_ebx/ecx/edx via x86_cpuid_lookup_vendor() instead=
 of
>>>> caching it=2E
>>>
>>> I wonder whether this somewhat ugly aspect was taken into account when=
 =2E=2E=2E
>>>
>>>> No functional change=2E
>>>>
>>>> Suggested-by: Andrew Cooper <andrew=2Ecooper3@citrix=2Ecom>
>>>
>>> =2E=2E=2E Andrew suggested this=2E
>>
>> To be fair, in our discussion Andrew only suggested removing
>> cpu_policy=2Ex86_vendor as a small, isolated cleanup task (since c52028=
6a53
>> made it redundant with the host vendor in Xen) to get familiar with the
>> patch workflow before tackling the larger x86_cpu_policies_are_compatib=
le() work=2E
>>
>> The x86_cpuid_lookup_vendor() fallback in the shared lib/x86 paths was
>> something I ran into when implementing the removal, since those consume=
rs
>> don't have boot_cpu_data=2E There are five call sites that each spell o=
ut
>> x86_cpuid_lookup_vendor(p->basic=2Evendor_ebx, p->basic=2Evendor_ecx,
>> p->basic=2Evendor_edx) instead of going through one accessor=2E Would a
>> small helper wrapping that call be better here, or would you rather I k=
eep
>> the cached field around instead of working around its absence in lib/x8=
6?
>=20
> Well, first and foremost you will need Andrew's input=2E
>=20
> Then: Yes, a helper would remove the fragility at call sites=2E It would=
n't
> remove the extra overhead=2E Take _amd_like() for example=2E That's a si=
mple
> logical-and expression right now, and you switch it to a function call=
=2E
> That's okay-ish for the test/fuzzing harnesses, but less so for code Xen=
=2E
> (Yes, emulation is slow anyway, but we shouldn't make it yet slower when
> we can avoid doing so=2E) I'm therefore inclined to suggest that this ga=
in
> __XEN__-dependent logic, e=2Eg=2E:
>=20
> static inline bool
> _amd_like(const struct cpu_policy *cp)
> {
> #ifdef __XEN__
>      return boot_cpu_data=2Evendor & (X86_VENDOR_AMD | X86_VENDOR_HYGON)=
;
> #else
>      unsigned int vendor =3D x86_cpu_policy_lookup_vendor(cp);
>=20
>      return vendor & (X86_VENDOR_AMD | X86_VENDOR_HYGON);
> #endif
> }
>=20
> Of course the vendor retrieval itself may want further breaking out into
> a function, thus limiting the #ifdef-ary to just there=2E
>=20
> Jan

I looked into how __XEN__ is used across the x86_emulate code - I
hadn't really understood that pattern well before writing this patch=2E

I'll wait for Andrew's input on this before I put together a v2=2E

--
ODIN Thomas


-- 
Thomas Odin | Vates XCP-ng Developer

XCP-ng & Xen Orchestra - Vates s=
olutions

web: https://vates=2Etech
---=Part.391.21b276ebb836e915.1a23c01a99a.16eb805dbb6581dc=---


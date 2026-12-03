Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C786606A332
	for <xen-devel@archiver.kernel.org>; Thu,  3 Dec 2026 10:39:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vates.tech header.i=@vates.tech header.a=rsa-sha256 header.s=selector1 header.b=EL1lm8Pi
Received: from list by lists.xenproject.org with outflank-mailman.1512038.1704349 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZ4Dg-0004Qn-Ly; Thu, 03 Dec 2026 10:39:20 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1512038.1704349; Thu, 03 Dec 2026 10:39:20 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZ4Dg-0004Qg-IZ; Thu, 03 Dec 2026 10:39:20 +0000
Received: by outflank-mailman (input) for mailman id 1512038;
 Thu, 03 Dec 2026 10:39:19 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a23b7cac120005c1a@swg.vates.tech>)
 id 1xZ4Df-0004Qa-Et
 for xen-devel@lists.xenproject.org; Thu, 03 Dec 2026 10:39:19 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xZ4De-001TIi-5U
 for xen-devel@lists.xenproject.org; Thu, 03 Dec 2026 11:39:18 +0100
Received: from [10.42.69.2] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a23b7cac120005c1a@swg.vates.tech>)
 id 6b1146ca-2eae-0a2a0a5409dd-0a2a4502ddd0-38
 for <xen-devel@lists.xenproject.org>; Thu, 03 Dec 2026 11:39:18 +0100
Received: from [185.255.28.35] (helo=prod-mta-13-02.swg-srv.net)
 by tlsNG-720697.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a23b7cac120005c1a@swg.vates.tech>)
 id 6b1146d5-4900-0a2a45020019-b9ff1c23a8fd-3
 for <xen-devel@lists.xenproject.org>; Thu, 03 Dec 2026 11:39:18 +0100
Received: from mail2.vates.fr ([37.26.189.201] mail2.vates.fr)
 by prod-mta-13-02.swg-srv.net (ZoneMTA - prod-mta-13) with ESMTPSA id
 1a23b7cac120005c1a.002 for <xen-devel@lists.xenproject.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Thu, 03 Dec 2026 10:39:15 +0000
Received: from [192.168.0.230] (88-164-48-32.subs.proxad.net [88.164.48.32])
 (Authenticated sender: thomas.odin@vates.tech)
 by mail2.vates.fr (Postfix) with ESMTPSA id EF99D82094;
 Thu,  3 Dec 2026 11:39:14 +0100 (CET)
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
 q=dns/txt; s=selector1; bh=v8NtmnRx3dOPCdCs18ibDICrDrfQQf7QUrLYFhYNzCs=;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:in-reply-to:references:feedback-id;
 b=EL1lm8Piw17EdLGOv7uESKV9g3od7fcFVpztvVRm2w/VaRQ1h9dyAnw3VwGD0m3Lll0GUGWNE
 jx6wUm1v9knc4kk37tWavSPpr80iEzqZKwIqBfj48J2zckJZx7alkRRtgpOhJvZBk+LYFRzgXwv
 o+hXTeiP8IDbMt/ip+uGKkS5baGU8rAtp9UJmUaFIDNE6yazCJzjzDE1F9C7+gH0QROFORx11Ns
 fBJGn7ngfTvRoeFqcvsIjYkO/C9cbNrGpnT0hCUtua573EhgCM1gvVBbe5pN80YA9vto7h43/4/
 /c+CNgiFrlOet6JtAbwlTKfXsgtA5H2jz9Xf7EGmzX1w==
X-Zone-Loop: d856d07f7f44cba42d36eea5fa0dbd174effade99f35
x-campaign-type: default
x-transaction-id: 2f670f31-9c59-4ea6-a197-d97e01e72229
x-swg-uid: 01-f960989d-eb37-4652-915b-9907d640facb
X-Mailer: Sweego
Message-ID:
 <1796294356.8631fc262581453bbf619ec5b2062170.1a23b7cac120005c1a@vates.tech>
x-swg-bid: 1796294356.8631fc262581453bbf619ec5b2062170.1a23b7cac120005c1a
Feedback-ID: default:8631fc262581453bbf619ec5b2062170:Sweego
x-campaign-id: default
x-client-id: 8631fc262581453bbf619ec5b2062170
Date: Thu, 3 Dec 2026 11:39:14 +0100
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
Content-Language: en-US
From: ODIN Thomas <thomas.odin@vates.tech>
In-Reply-To: <5c31d401-d2f2-487c-bdbf-d7784a1e903c@suse.com>
X-BM-Disclaimer: Yes
Content-Type: multipart/alternative; boundary="-=Part.37e.ffb6c2dc4702e9a9.1a23b7ca8b0.c0bc68e9b56b3315=-"
X-Bm-Milter-Handled: 4ffbd6c1-ee69-4e1b-aabd-f977039bd3e2
X-Bm-Transport-Timestamp: 1796294355121
X-purgate-ID: tlsNG-720697/1796294358-F1D886C6-51CFE350/0/0
X-purgate-type: clean
X-purgate-size: 2548
X-Spam-Status: No, score=-4.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_MUA_MOZILLA,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

---=Part.37e.ffb6c2dc4702e9a9.1a23b7ca8b0.c0bc68e9b56b3315=-
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable



On 12/2/26 16:07, Jan Beulich wrote:
> On 02=2E12=2E2026 10:42, ODIN Thomas wrote:
>> c520286a53 ("x86: Reject CPU policies with vendors other than the
>> host's") made x86_cpu_policies_are_compatible() reject any guest CPU
>> policy whose vendor doesn't match the host's, and that check runs
>> before a policy is ever installed=2E  Every cpu_policy visible to a
>> running domain, or to any other in-hypervisor consumer (the
>> raw/host/pv_max/hvm_max policies, all derived from the host's own
>> CPUID), therefore now necessarily has the same vendor as
>> boot_cpu_data=2Ex86_vendor=2E
>>
>> The cached x86_vendor field is thus redundant, so we drop it, and
>> x86_cpu_policy_recalc_synth() along with it, since that function's
>> only job was to compute it=2E
>>
>> The lib/x86 code shared with the toolstack and the emulator's
>> standalone test suite has no boot_cpu_data to fall back on (and isn't
>> covered by the same guarantee), so those few spots compute the vendor
>> from basic=2Evendor_ebx/ecx/edx via x86_cpuid_lookup_vendor() instead o=
f
>> caching it=2E
>=20
> I wonder whether this somewhat ugly aspect was taken into account when =
=2E=2E=2E
>=20
>> No functional change=2E
>>
>> Suggested-by: Andrew Cooper <andrew=2Ecooper3@citrix=2Ecom>
>=20
> =2E=2E=2E Andrew suggested this=2E
>=20
> Jan

To be fair, in our discussion Andrew only suggested removing=20
cpu_policy=2Ex86_vendor as a small, isolated cleanup task (since c520286a5=
3
made it redundant with the host vendor in Xen) to get familiar with the
patch workflow before tackling the larger x86_cpu_policies_are_compatible(=
) work=2E

The x86_cpuid_lookup_vendor() fallback in the shared lib/x86 paths was=20
something I ran into when implementing the removal, since those consumers=
=20
don't have boot_cpu_data=2E There are five call sites that each spell out=
=20
x86_cpuid_lookup_vendor(p->basic=2Evendor_ebx, p->basic=2Evendor_ecx,
p->basic=2Evendor_edx) instead of going through one accessor=2E Would a
small helper wrapping that call be better here, or would you rather I keep
the cached field around instead of working around its absence in lib/x86?

--
ODIN Thomas


-- 
Thomas Odin | Vates XCP-ng Developer

XCP-ng & Xen Orchestra - Vates s=
olutions

web: https://vates=2Etech
---=Part.37e.ffb6c2dc4702e9a9.1a23b7ca8b0.c0bc68e9b56b3315=---


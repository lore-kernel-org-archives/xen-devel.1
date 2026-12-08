Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4141606B4D6
	for <xen-devel@archiver.kernel.org>; Tue,  8 Dec 2026 19:06:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vates.tech header.i=@vates.tech header.a=rsa-sha256 header.s=selector1 header.b=g6Nw6ED9
Received: from list by lists.xenproject.org with outflank-mailman.1518684.1707391 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xb0Vx-0001Uj-IA; Tue, 08 Dec 2026 19:06:13 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1518684.1707391; Tue, 08 Dec 2026 19:06:13 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xb0Vx-0001Uc-FQ; Tue, 08 Dec 2026 19:06:13 +0000
Received: by outflank-mailman (input) for mailman id 1518684;
 Tue, 08 Dec 2026 19:06:12 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2570c85e6000b28c@swg.vates.tech>)
 id 1xb0Vw-0001UW-2y
 for xen-devel@lists.xen.org; Tue, 08 Dec 2026 19:06:12 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xb0Vu-002Z8I-QZ
 for xen-devel@lists.xen.org; Tue, 08 Dec 2026 20:06:10 +0100
Received: from [10.42.69.9] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2570c85e6000b28c@swg.vates.tech>)
 id 6b1854ff-8faa-0a2a0a5109dd-0a2a4509d110-44
 for <xen-devel@lists.xen.org>; Tue, 08 Dec 2026 20:06:10 +0100
Received: from [185.255.28.35] (helo=prod-mta-13-02.swg-srv.net)
 by tlsNG-bad1c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2570c85e6000b28c@swg.vates.tech>)
 id 6b185522-be1a-0a2a45090019-b9ff1c23aa8f-3
 for <xen-devel@lists.xen.org>; Tue, 08 Dec 2026 20:06:10 +0100
Received: from mail2.vates.fr ([37.26.189.201] mail2.vates.fr)
 by prod-mta-13-02.swg-srv.net (ZoneMTA - prod-mta-13) with ESMTPSA id
 1a2570c85e6000b28c.004 for <xen-devel@lists.xen.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Tue, 08 Dec 2026 19:06:08 +0000
Received: from [192.168.1.61] (142.220.66.37.rev.sfr.net [37.66.220.142])
 (Authenticated sender: ngoc-tu.dinh@vates.tech)
 by mail2.vates.fr (Postfix) with ESMTPSA id 60B5782329;
 Tue,  8 Dec 2026 20:06:07 +0100 (CET)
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
 q=dns/txt; s=selector1; bh=VcNmwA3N2e9I3Qw4Ifk5PLzS8VE258Xj2LtkLG6Fh3c=;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:in-reply-to:references:feedback-id;
 b=g6Nw6ED9bZP7ob8Nj0Nrw+jBh8Je8H0XPrvdjezVayZ3sBD8NObJt2FY4kKIrCCAhvW1nrkMd
 sk/Zj+8Iu5bcj3VyiG50odaIuAiIEaq0/f+boeC2m7Ot/XdKPySFlQ73mBasUQNWzoy40cr0gyj
 LSKyDtEK5BC3P5Fn2Zz6liaD4AtsqXK/jNoFlJz9fFYlSK6Ri2CXSgW+yRahFeiyG7POww2kLDD
 Mo41ccMiwnHzGRvIJLEnh/VF4e1YE+7omp0GVb+u+6xs1RoVwdLhLPcdGHRVCDmybTmFoOug3jU
 t7ySQXc0YBOsJHs8a8nA7DiszqyD4I5kJ8mTGc3/A+Dw==
X-Zone-Loop: a85b58a82e0b4076e94c86576f084106890882bc061b
x-campaign-type: default
x-transaction-id: 70ab5e69-88ba-4e89-8b34-e03dfa05dd1f
x-swg-uid: 01-9ba4b3f7-4410-4518-ab8a-c40640992480
X-Mailer: Sweego
Message-ID:
 <1796756768.8631fc262581453bbf619ec5b2062170.1a2570c85e6000b28c@vates.tech>
x-swg-bid: 1796756768.8631fc262581453bbf619ec5b2062170.1a2570c85e6000b28c
Feedback-ID: default:8631fc262581453bbf619ec5b2062170:Sweego
x-campaign-id: default
x-client-id: 8631fc262581453bbf619ec5b2062170
Date: Tue, 8 Dec 2026 20:06:07 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: guest clock drift with viridian and hap=1
Content-Language: en-US
To: James Dingwall <james-xen@dingwall.me.uk>, xen-devel@lists.xen.org
Cc: Jan Beulich <jbeulich@suse.com>, Andrew Cooper
 <andrew.cooper3@citrix.com>, =?UTF-8?Q?Roger_Pau_Monn=C3=A9?=
 <roger.pau@citrix.com>
References: <axfa5Pag_BRrTiMq@dingwall.me.uk>
From: Tu Dinh <ngoc-tu.dinh@vates.tech>
In-Reply-To: <axfa5Pag_BRrTiMq@dingwall.me.uk>
X-BM-Disclaimer: Yes
Content-Type: multipart/alternative; boundary="-=Part.4c0.606eb0176dcf57c9.1a2570c8301.225c66deccbcc186=-"
X-Bm-Milter-Handled: 4ffbd6c1-ee69-4e1b-aabd-f977039bd3e2
X-Bm-Transport-Timestamp: 1796756767490
X-purgate-ID: tlsNG-bad1c0/1796756770-BDAC0034-C5F4C7FB/0/0
X-purgate-type: clean
X-purgate-size: 5174
X-Spam-Status: No, score=-10.2 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_MUA_MOZILLA,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

---=Part.4c0.606eb0176dcf57c9.1a2570c8301.225c66deccbcc186=-
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

On 08/12/2026 11:27, James Dingwall wrote:
> Hi,
>=20
> This is a follow up on an issue originally raised here:
>=20
> https://lists=2Exen=2Eorg/archives/html/xen-devel/2025-05/msg01201=2Ehtm=
l
>=20
>=20
> Since then we've be updating guest VMs to Windows 11 which suffers
> significantly more when the viridian timer enlightenments are not enable=
d=2E
> We have found that changing the guest `hap` option influences the clock
> drift when viridian is set as:
>=20
> viridian =3D ['base', 'freq', 'time_ref_count', 'apic_assist', 'crash_ct=
l', 'no_vp_limit', 'cpu_hotplug', 'reference_tsc', 'synic', 'stimer']
>=20
> Two independent AI models have landed on the same conclusion that the ti=
mer
> freeze/thaw in hap_track_dirty_vram() could be the cause:
>=20
>    1=2E When spice =3D 1 is active, QEMU's SPICE display listener
>       (ui/spice-display=2Ec) polls graphic_hw_update() ->
>       xc_hvm_track_dirty_vram() continuously=2E
>=20
>    2=2E When hap =3D 1 is active, xc_hvm_track_dirty_vram() enters Xen's=
 HAP
>       log-dirty path (hap_track_dirty_vram() in xen/arch/x86/mm/hap/hap=
=2Ec),
>       which repeatedly calls domain_pause() / vcpu_pause() and EPT TLB
>       shootdowns to read and reset EPT dirty bits=2E
>=20
>    3=2E Every vcpu_pause() / vcpu_unpause() cycle triggers pt_freeze_tim=
e()
>       / pt_thaw_time() in Xen's Virtual Platform Timer code
>       (xen/arch/x86/hvm/vpt=2Ec), which accelerates periodic timer deliv=
ery
>       (HPET by +1=2E2%, PIT by +2=2E4%) when called hundreds of times pe=
r second=2E
>=20
>    4=2E With hap =3D 0, Xen uses shadow paging dirty tracking instead of
>       hap_track_dirty_vram() domain_pause() cycles=E2=80=94so vpt=2Ec pe=
riodic timers
>       are never repeatedly frozen/thawed, and the Windows clock stays
>       completely steady (-0=2E185s flat across every sample)=2E
>=20
> Using spice=3D1 accelerates the drift because the frequency this code pa=
th
> is called is significantly higher=2E
>=20
> One of the models has generated a patch which prevents the timer freeze/=
thaw
> through hap_track_dirty_vram=2E  Feeding this in to the other suggested =
there
> are some edge cases and generated a modified version (added arch_pause_c=
ount
> reference counting) which is below=2E  With this applied the guest clock=
 is
> steady=2E
>=20
> While the explanation seems reasonable to me and the patch fixes the obs=
erved
> issue in limited testing, whether it is the correct diagnosis and if the
> proposed resolution is appropriate isn't something I can answer=2E
>=20
> Thanks,
> James
>=20

It seems that the problem is that domain_pause() is pausing guest time=20
while emulating, whereas guest time (Viridian etc) should not be paused=20
in such cases=2E

Note the TLFS specification: "The reference counter continues to count=20
up as long as at least one virtual processor is not **explicitly**=20
suspended" (as opposed to "intercept suspend" caused by emulation)=2E The=
=20
implication is that emulation should keep the Viridian timer running=2E

On 08/12/2026 16:32, Jan Beulich wrote:
 > On 08=2E12=2E2026 12:14, Teddy Astie wrote:
 >> Le 08/12/2026 =C3=A0 11:27, James Dingwall a =C3=A9crit :
 >>> @@ -1063,6 +1064,14 @@ void domain_pause(struct domain *d);
 >>>    void domain_pause_nosync(struct domain *d);
 >>>    void domain_unpause(struct domain *d);
 >>>
 >>> +/*
 >>> + * Synchronously stop vCPUs without architecture pause/unpause=20
notifications=2E
 >>> + * For temporary internal quiescing only, not suspend or save/restor=
e=2E
 >>> + * Each domain_pause_noarch() must be paired with=20
domain_unpause_noarch()=2E
 >>> + */
 >>> +void domain_pause_noarch(struct domain *d);
 >>> +void domain_unpause_noarch(struct domain *d);
 >>> +
 >>>    int domain_pause_by_systemcontroller(struct domain *d);
 >>>    int domain_pause_by_systemcontroller_nosync(struct domain *d);
 >>>    int domain_unpause_by_systemcontroller(struct domain *d);
 >>
 >> I think that only works as we only have viridian logic in
 >> arch_domain_pause(), but I'm not sure this is a acceptable solution in
 >> case we add something else to that list=2E
 >
 > Indeed, we may need a domain_{,un}pause_ext() taking a flags=20
argument, where
 > the suppression of freeze/thaw would be one of the flags=2E
 >
 > Jan
 >

What about adding a pair of=20
arch_domain_freeze_time/arch_domain_thaw_time functions and moving the=20
Viridian logic there? domain_pause_ext/domain_unpause_ext can be added=20
to use these functions depending on the flags, and then=20
hap_track_dirty_vram (plus any other places where time freeze is not=20
desired) can use these pause calls instead, one by one=2E I have a series=
=20
that I can post later=2E


-- 
Ngoc Tu Dinh | Vates XCP-ng Developer

XCP-ng & Xen Orchestra - Vates =
solutions

web: https://vates=2Etech
---=Part.4c0.606eb0176dcf57c9.1a2570c8301.225c66deccbcc186=---


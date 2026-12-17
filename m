Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9A78606A31D
	for <xen-devel@archiver.kernel.org>; Thu, 17 Dec 2026 12:53:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vates.tech header.i=@vates.tech header.a=rsa-sha256 header.s=selector1 header.b=O3nqxif3
Received: from list by lists.xenproject.org with outflank-mailman.1537138.1716814 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeAz2-0000k5-Q6; Thu, 17 Dec 2026 12:53:20 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1537138.1716814; Thu, 17 Dec 2026 12:53:20 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeAz2-0000jx-N1; Thu, 17 Dec 2026 12:53:20 +0000
Received: by outflank-mailman (input) for mailman id 1537138;
 Thu, 17 Dec 2026 12:53:19 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a284106429000b29b@swg.vates.tech>)
 id 1xeAz1-0000iX-Mq
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 12:53:19 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xeAz1-006Iro-3c
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 13:53:19 +0100
Received: from [10.42.69.12] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a284106429000b29b@swg.vates.tech>)
 id 6b23db31-bab6-0a2a0a5309dd-0a2a450cca34-46
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 13:53:19 +0100
Received: from [185.255.28.34] (helo=prod-mta-13-01.swg-srv.net)
 by tlsNG-d25034.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a284106429000b29b@swg.vates.tech>)
 id 6b23db3e-f479-0a2a450c0019-b9ff1c228d09-3
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 13:53:18 +0100
Received: from mail2.vates.fr ([37.26.189.201] mail2.vates.fr)
 by prod-mta-13-01.swg-srv.net (ZoneMTA - prod-mta-13) with ESMTPSA id
 1a284106429000b29b.006 for <xen-devel@lists.xenproject.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Thu, 17 Dec 2026 12:53:16 +0000
Received: from bazzite.gpn.vates.fr (88-188-240-210.subs.proxad.net
 [88.188.240.210]) (Authenticated sender: teddy.astie@vates.tech)
 by mail2.vates.fr (Postfix) with ESMTPSA id A2C269201DA;
 Thu, 17 Dec 2026 12:53:15 +0000 (UTC)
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
 q=dns/txt; s=selector1; bh=bnTPZ/ADX+wc9Nak9g9Hbn1Qy4dTlnKVoMeKqvMfKV4=;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:in-reply-to:references:feedback-id;
 b=O3nqxif3x4D0UTLttgwgd8hyn59RvprpEjdmined2+y0vT4Pt0jI+a2UGhmY7zMwj1p0EqrKL
 h9GNnQT8EUJq3V3S0m+zgAxSoTibiZ94C1FexRyHHZ5NoqspbqaIz3InvNjgSIzj5QQ9LNJm8cN
 NifM1HyTv6u+hr/BgwLMR280Q2ChXzHXb4/HIuKfd/OKdB6ETAVE/G9xarTOUegHBhXQtIBTPMC
 WpwuQNs0Y1OKVugy0wPlnb5Dg4O6UVrnpWgT2x6jjl1QPcDuW3rajX+3dyVkCMGIpo+AFx9K4C2
 93GYzFKbeTwlntq01lpAuUnyWDWOieM8UfdO3KYIhp7Q==
X-Zone-Loop: 837bb732666dc45d837e5a640c78e7839a61ff05112f
x-campaign-type: default
x-transaction-id: c377adef-df89-439a-a914-b71232f7bf03
x-swg-uid: 01-db923386-1369-4f35-9bc1-40c3371a9e1f
X-Mailer: Sweego
Message-ID:
 <1797511996.8631fc262581453bbf619ec5b2062170.1a284106429000b29b@vates.tech>
x-swg-bid: 1797511996.8631fc262581453bbf619ec5b2062170.1a284106429000b29b
Feedback-ID: default:8631fc262581453bbf619ec5b2062170:Sweego
x-campaign-id: default
x-client-id: 8631fc262581453bbf619ec5b2062170
From: Teddy Astie <teddy.astie@vates.tech>
To: xen-devel@lists.xenproject.org
Cc: Teddy Astie <teddy.astie@vates.tech>,
	Oleksii Kurochko <oleksii.kurochko@gmail.com>,
	Community Manager <community.manager@xenproject.org>,
	Andrew Cooper <andrew.cooper3@citrix.com>,
	Anthony PERARD <anthony.perard@vates.tech>,
	Michal Orzel <michal.orzel@amd.com>,
	Jan Beulich <jan@xenproject.org>,
	Julien Grall <julien@xen.org>,
	=?UTF-8?q?Roger=20Pau=20Monn=C3=A9?= <roger.pau@amd.com>,
	Stefano Stabellini <sstabellini@kernel.org>
Subject: [PATCH v2 05/12] x86/domctl: Refuse to change the CPU policy once vCPUs exist
Date: Thu, 17 Dec 2026 13:53:10 +0100
In-Reply-To: <1797511883.8631fc262581453bbf619ec5b2062170.1a2840eab4a000b29b@vates.tech>
References: <1797511883.8631fc262581453bbf619ec5b2062170.1a2840eab4a000b29b@vates.tech>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-BM-Disclaimer: Yes
Content-Type: multipart/alternative; boundary="-=Part.ef.d839500cecb846f0.1a2841061ff.ab6e9d8999f661a7=-"
X-Bm-Milter-Handled: 4ffbd6c1-ee69-4e1b-aabd-f977039bd3e2
X-Bm-Transport-Timestamp: 1797511995903
X-purgate-ID: tlsNG-d25034/1797511998-76ADCA5B-E9590521/0/0
X-purgate-type: clean
X-purgate-size: 3489
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

---=Part.ef.d839500cecb846f0.1a2841061ff.ab6e9d8999f661a7=-
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

XEN_DOMCTL_set_cpu_policy is accepted until the domain first runs=2E  When
it is used after XEN_DOMCTL_max_vcpus, the vCPUs have already been
constructed against the previous policy, and domain_cpu_policy_changed()
has to update each of them=2E Only the state that this function knows
about is updated: anything decided once, when a vCPU is constructed,
can't depend on the policy=2E

The toolstack now sets the policy before creating the vCPUs, for new
domains and for domains being restored=2E Make this the rule, and refuse
to change the policy once vCPU 0 exists=2E vCPU 0 is always the first
one created: XEN_DOMCTL_max_vcpus creates them in order, and a VM fork
creates its vCPUs after copying its parent's policy=2E

The domain's policy can still be adjusted by Xen itself afterwards:
XEN_DOMCTL_set_address_size switches a PV domain to 32-bit after its
vCPUs exist, and recalculates its policy=2E That path doesn't call
domain_cpu_policy_changed() and is left alone=2E

XEN_DOMCTL_INTERFACE_VERSION was already raised during this release
cycle, so it isn't raised again=2E Note the change in CHANGELOG=2Emd, as
other toolstacks will have to reorder their calls=2E

Signed-off-by: Teddy Astie <teddy=2Eastie@vates=2Etech>
---
 CHANGELOG=2Emd                | 2 ++
 xen/arch/x86/domctl=2Ec       | 2 ++
 xen/include/public/domctl=2Eh | 3 +++
 3 files changed, 7 insertions(+)

diff --git a/CHANGELOG=2Emd b/CHANGELOG=2Emd
index f4798d13c5=2E=2E00cd98a9ff 100644
--- a/CHANGELOG=2Emd
+++ b/CHANGELOG=2Emd
@@ -23,6 +23,8 @@ The format is based on [Keep a Changelog](https://keepac=
hangelog=2Ecom/en/1=2E0=2E0/)
      permissions for the port range in question=2E
      XEN_DOMCTL_ioport_permission now needs invoking up front /
      afterwards=2E
+   - XEN_DOMCTL_set_cpu_policy is refused once the domain has vCPUs: it
+     needs invoking before XEN_DOMCTL_max_vcpus=2E
=20
 ### Added
  - On Arm:
diff --git a/xen/arch/x86/domctl=2Ec b/xen/arch/x86/domctl=2Ec
index 3383d32db6=2E=2E01f6a4648e 100644
--- a/xen/arch/x86/domctl=2Ec
+++ b/xen/arch/x86/domctl=2Ec
@@ -1414,6 +1414,8 @@ long arch_do_domctl(
=20
         if ( d->creation_finished )
             ret =3D -EEXIST; /* No changing once the domain is running=2E=
 */
+        else if ( domain_vcpu(d, 0) )
+            ret =3D -EBUSY; /* vCPUs are configured from the policy=2E */
         else
         {
             ret =3D update_domain_cpu_policy(d, &domctl->u=2Ecpu_policy);
diff --git a/xen/include/public/domctl=2Eh b/xen/include/public/domctl=2Eh
index 4ca8a2d7ca=2E=2E9e81242805 100644
--- a/xen/include/public/domctl=2Eh
+++ b/xen/include/public/domctl=2Eh
@@ -724,6 +724,9 @@ struct xen_domctl_set_target {
  * XEN_DOMCTL_{get,set}_cpu_policy (x86 specific)
  *
  * Query or set the CPUID and MSR policies for a specific domain=2E
+ *
+ * The policy can only be set before the domain's vCPUs are created
+ * (XEN_DOMCTL_max_vcpus), as they are configured from it=2E
  */
 struct xen_domctl_cpu_policy {
     uint32_t nr_leaves; /* IN/OUT: Number of leaves in/written to 'leaves=
' */
--=20
2=2E56=2E1



-- 
Teddy Astie | Vates XCP-ng Developer

XCP-ng & Xen Orchestra - Vates s=
olutions

web: https://vates=2Etech
---=Part.ef.d839500cecb846f0.1a2841061ff.ab6e9d8999f661a7=---


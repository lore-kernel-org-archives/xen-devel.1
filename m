Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D74E8606A329
	for <xen-devel@archiver.kernel.org>; Fri, 11 Dec 2026 15:04:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vates.tech header.i=@vates.tech header.a=rsa-sha256 header.s=selector1 header.b=LptI9RMX
Received: from list by lists.xenproject.org with outflank-mailman.1524166.1710720 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xc2AN-0006od-G0; Fri, 11 Dec 2026 15:04:11 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1524166.1710720; Fri, 11 Dec 2026 15:04:11 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xc2AN-0006oW-D8; Fri, 11 Dec 2026 15:04:11 +0000
Received: by outflank-mailman (input) for mailman id 1524166;
 Fri, 11 Dec 2026 15:04:09 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a265a2017b0002dc8@swg.vates.tech>)
 id 1xc2AL-0006nj-H9
 for xen-devel@lists.xenproject.org; Fri, 11 Dec 2026 15:04:09 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xc2AK-0052Yx-UA
 for xen-devel@lists.xenproject.org; Fri, 11 Dec 2026 16:04:08 +0100
Received: from [10.42.69.6] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a265a2017b0002dc8@swg.vates.tech>)
 id 6b1c10d1-2eae-0a2a0a5409dd-0a2a4506b024-44
 for <xen-devel@lists.xenproject.org>; Fri, 11 Dec 2026 16:04:08 +0100
Received: from [185.255.28.34] (helo=prod-mta-13-01.swg-srv.net)
 by tlsNG-16d1c6.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a265a2017b0002dc8@swg.vates.tech>)
 id 6b1c10e8-195a-0a2a45060019-b9ff1c22a6e9-3
 for <xen-devel@lists.xenproject.org>; Fri, 11 Dec 2026 16:04:08 +0100
Received: from mail2.vates.fr ([37.26.189.201] mail2.vates.fr)
 by prod-mta-13-01.swg-srv.net (ZoneMTA - prod-mta-13) with ESMTPSA id
 1a265a2017b0002dc8.005 for <xen-devel@lists.xenproject.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Fri, 11 Dec 2026 15:04:05 +0000
Received: from bazzite.gpn.vates.fr (88-188-240-210.subs.proxad.net
 [88.188.240.210]) (Authenticated sender: teddy.astie@vates.tech)
 by mail2.vates.fr (Postfix) with ESMTPSA id 206C3836AB;
 Fri, 11 Dec 2026 16:04:05 +0100 (CET)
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
 q=dns/txt; s=selector1; bh=ekuBjCFUpHYxyW5EQnfPBcS46scQ6bhCQqKYSX/Uf7g=;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:in-reply-to:references:feedback-id;
 b=LptI9RMXyRsm/KC2AI6V9qNHkTD3WCddBoLjVAmGNYUcJFdyEJ4p8GLJICRmcqRcEpS1nnf9a
 N4GPwI0nMAyt2oEwpsYq4VDYXJL/FDREDIxEEc99lFM6imvpmKocOBLiOMc0VeUAYx1p5pd2gVs
 yXjQEqOeFHOeUoJFzM1voOEljVqiEoeTOyM8/GK9vZTsjixDEuTjjg/D0ebIZ1AmL6WnK6JD9Sa
 cN7BpbeZnzXQVdqi56g4kduvonVbsrjntIKQ1GmcsJqo+HBFfFjdcif5mcD5BbApHadYIxMXh0l
 RXP1OFmemFjyDB2qpNBKRr/0zCoTZ5GLBwWA2nIBegkg==
X-Zone-Loop: e432b9da79f3651ef0662a8053712dbf55142fdca9c7
x-campaign-type: default
x-transaction-id: 4deef454-3996-44e9-898a-66f72ae50dd7
x-swg-uid: 01-d986b4bf-914c-42c2-bff4-a1ee0d10b3b1
X-Mailer: Sweego
Message-ID:
 <1797001445.8631fc262581453bbf619ec5b2062170.1a265a2017b0002dc8@vates.tech>
x-swg-bid: 1797001445.8631fc262581453bbf619ec5b2062170.1a265a2017b0002dc8
Feedback-ID: default:8631fc262581453bbf619ec5b2062170:Sweego
x-campaign-id: default
x-client-id: 8631fc262581453bbf619ec5b2062170
From: Teddy Astie <teddy.astie@vates.tech>
To: xen-devel@lists.xenproject.org
Cc: Teddy Astie <teddy.astie@vates.tech>,
	Jan Beulich <jbeulich@suse.com>,
	Andrew Cooper <andrew.cooper3@citrix.com>,
	=?UTF-8?q?Roger=20Pau=20Monn=C3=A9?= <roger.pau@amd.com>,
	Anthony PERARD <anthony.perard@vates.tech>,
	Michal Orzel <michal.orzel@amd.com>,
	Julien Grall <julien@xen.org>,
	Stefano Stabellini <sstabellini@kernel.org>
Subject: [RFC PATCH 2/4] cpufreq: Turn cpufreq_controller enum into opt_cpufreq bool
Date: Fri, 11 Dec 2026 16:03:59 +0100
In-Reply-To: <1797001287.8631fc262581453bbf619ec5b2062170.1a2659f983d0002dc8@vates.tech>
References: <1797001287.8631fc262581453bbf619ec5b2062170.1a2659f983d0002dc8@vates.tech>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-BM-Disclaimer: Yes
Content-Type: multipart/alternative; boundary="-=Part.5b8.d3253fc23949622b.1a265a1ffcc.72edb10b2c4e7e56=-"
X-Bm-Milter-Handled: 4ffbd6c1-ee69-4e1b-aabd-f977039bd3e2
X-Bm-Transport-Timestamp: 1797001445324
X-purgate-ID: tlsNG-16d1c6/1797001448-1FACA77B-73ED8D07/0/0
X-purgate-type: clean
X-purgate-size: 3124
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

---=Part.5b8.d3253fc23949622b.1a265a1ffcc.72edb10b2c4e7e56=-
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Only Xen and None remains, turn it into a boolean and rename it
into opt_cpufreq (as it's about turning on and off cpufreq component)=2E

While at it, also make it __ro_after_init=2E

Signed-off-by: Teddy Astie <teddy=2Eastie@vates=2Etech>
---
 xen/arch/x86/acpi/cpufreq/cpufreq=2Ec | 2 +-
 xen/drivers/cpufreq/cpufreq=2Ec       | 6 ++----
 xen/include/xen/sched=2Eh             | 4 +---
 3 files changed, 4 insertions(+), 8 deletions(-)

diff --git a/xen/arch/x86/acpi/cpufreq/cpufreq=2Ec b/xen/arch/x86/acpi/cpu=
freq/cpufreq=2Ec
index 9ef62b3538=2E=2Eaaa8ce857a 100644
--- a/xen/arch/x86/acpi/cpufreq/cpufreq=2Ec
+++ b/xen/arch/x86/acpi/cpufreq/cpufreq=2Ec
@@ -127,7 +127,7 @@ static int __init cf_check cpufreq_driver_init(void)
 {
     int ret =3D 0;
=20
-    if ( cpufreq_controller =3D=3D FREQCTL_xen )
+    if ( opt_cpufreq )
     {
         unsigned int i;
=20
diff --git a/xen/drivers/cpufreq/cpufreq=2Ec b/xen/drivers/cpufreq/cpufreq=
=2Ec
index b95fd27fe0=2E=2E841c508a36 100644
--- a/xen/drivers/cpufreq/cpufreq=2Ec
+++ b/xen/drivers/cpufreq/cpufreq=2Ec
@@ -62,8 +62,7 @@ bool __initdata cpufreq_governor_internal;
 struct cpufreq_governor *__read_mostly cpufreq_opt_governor;
 LIST_HEAD_READ_MOSTLY(cpufreq_governor_list);
=20
-/* set xen as default cpufreq */
-enum cpufreq_controller cpufreq_controller =3D FREQCTL_xen;
+bool __ro_after_init opt_cpufreq =3D true;
=20
 enum cpufreq_xen_opt __initdata cpufreq_xen_opts[3] =3D { [0] =3D CPUFREQ=
_xen };
 unsigned int __initdata cpufreq_xen_cnt =3D 1;
@@ -90,7 +89,6 @@ static int __init handle_cpufreq_cmdline(enum cpufreq_xe=
n_opt option)
     if ( cpufreq_opts_contain(option) )
         return 0;
=20
-    cpufreq_controller =3D FREQCTL_xen;
     cpufreq_xen_opts[cpufreq_xen_cnt++] =3D option;
     switch ( option )
     {
@@ -127,7 +125,7 @@ static int __init cf_check setup_cpufreq_option(const =
char *str)
     if ( choice =3D=3D 0 || !cmdline_strcmp(str, "none") )
     {
         xen_processor_pmbits &=3D ~XEN_PROCESSOR_PM_PX;
-        cpufreq_controller =3D FREQCTL_none;
+        opt_cpufreq =3D false;
         return 0;
     }
=20
diff --git a/xen/include/xen/sched=2Eh b/xen/include/xen/sched=2Eh
index 7b2df9b52c=2E=2E93b106c929 100644
--- a/xen/include/xen/sched=2Eh
+++ b/xen/include/xen/sched=2Eh
@@ -1285,9 +1285,7 @@ static inline bool is_vpmu_domain(const struct domai=
n *d)
 extern bool sched_smt_power_savings;
 extern bool sched_disable_smt_switching;
=20
-extern enum cpufreq_controller {
-    FREQCTL_none, FREQCTL_xen
-} cpufreq_controller;
+extern bool opt_cpufreq;
=20
 int cpupool_move_domain(struct domain *d, struct cpupool *c);
 int cpupool_do_sysctl(struct xen_sysctl_cpupool_op *op);
--=20
2=2E56=2E1



-- 
Teddy Astie | Vates XCP-ng Developer

XCP-ng & Xen Orchestra - Vates s=
olutions

web: https://vates=2Etech
---=Part.5b8.d3253fc23949622b.1a265a1ffcc.72edb10b2c4e7e56=---


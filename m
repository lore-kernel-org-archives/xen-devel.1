Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D398E606A31A
	for <xen-devel@archiver.kernel.org>; Thu, 10 Dec 2026 13:49:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vates.tech header.i=@vates.tech header.a=rsa-sha256 header.s=selector1 header.b=sVb1YFeU
Received: from list by lists.xenproject.org with outflank-mailman.1521619.1709180 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbeW8-0001h8-9G; Thu, 10 Dec 2026 13:49:04 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1521619.1709180; Thu, 10 Dec 2026 13:49:04 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbeW8-0001h1-68; Thu, 10 Dec 2026 13:49:04 +0000
Received: by outflank-mailman (input) for mailman id 1521619;
 Thu, 10 Dec 2026 13:49:03 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a26036ddc40002bdb@swg.vates.tech>)
 id 1xbeW7-0001gp-8A
 for xen-devel@lists.xenproject.org; Thu, 10 Dec 2026 13:49:03 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xbeW6-008rhU-Kr
 for xen-devel@lists.xenproject.org; Thu, 10 Dec 2026 14:49:02 +0100
Received: from [10.42.69.1] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a26036ddc40002bdb@swg.vates.tech>)
 id 6b1aadc1-bab6-0a2a0a5309dd-0a2a45019724-46
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 14:49:02 +0100
Received: from [185.255.28.35] (helo=prod-mta-13-02.swg-srv.net)
 by tlsNG-d62444.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a26036ddc40002bdb@swg.vates.tech>)
 id 6b1aadce-5bcc-0a2a45010019-b9ff1c239b1d-3
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 14:49:02 +0100
Received: from mail2.vates.fr ([37.26.189.201] mail2.vates.fr)
 by prod-mta-13-02.swg-srv.net (ZoneMTA - prod-mta-13) with ESMTPSA id
 1a26036ddc40002bdb.005 for <xen-devel@lists.xenproject.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Thu, 10 Dec 2026 13:48:58 +0000
Received: from bazzite.gpn.vates.fr (88-188-240-210.subs.proxad.net
 [88.188.240.210]) (Authenticated sender: teddy.astie@vates.tech)
 by mail2.vates.fr (Postfix) with ESMTPSA id 705D780AC4;
 Thu, 10 Dec 2026 14:48:57 +0100 (CET)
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
 q=dns/txt; s=selector1; bh=S+Lfsx6zPM7V9Kjvq0VXDGM2Bo9focTw136E7lxuEyQ=;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:in-reply-to:references:feedback-id;
 b=sVb1YFeUcGp/DE+rFWQq2AuRNOFBEOVCSCv3+G9RK9iknLn6uicDCBTDsfHzzwTIDflusDHM1
 xW7Iltgqsq5PC+p0yvbTJ8/xIGAeZW0B66L0CHUtoqD5t+F8N3qbeVNnCJCyb+XGtJgyQTmGYqy
 mnlWT61FIdyfa/mcN8Hcj9qpjxBudFJ87mCPYimQil/rHCiSvdlBZRkZhoorLGLpoeuJOAdZz6t
 PfghnBk4M9/Tg2ohPoDyq8paIaiW9znX0jxfK0b1GqtFhKI3h+YoUdPoWyAYNvJFZUPXOpevXBd
 mW1fgv7Qd7WE1YjN0x9aMWAoqz9Chxf4THPeYw9QRD8Q==
X-Zone-Loop: 069850325c470bfac1ca79fc3669694590bef054e1dd
x-campaign-type: default
x-transaction-id: aa3248f7-309c-4ab1-91d1-41f79f7f444f
x-swg-uid: 01-2fec730b-0609-4c5c-a0aa-3947ee55e5e6
X-Mailer: Sweego
Message-ID:
 <1796910538.8631fc262581453bbf619ec5b2062170.1a26036ddc40002bdb@vates.tech>
x-swg-bid: 1796910538.8631fc262581453bbf619ec5b2062170.1a26036ddc40002bdb
Feedback-ID: default:8631fc262581453bbf619ec5b2062170:Sweego
x-campaign-id: default
x-client-id: 8631fc262581453bbf619ec5b2062170
From: Teddy Astie <teddy.astie@vates.tech>
To: xen-devel@lists.xenproject.org
Cc: Teddy Astie <teddy.astie@vates.tech>,
	Andrew Cooper <andrew.cooper3@citrix.com>,
	Anthony PERARD <anthony.perard@vates.tech>,
	Michal Orzel <michal.orzel@amd.com>,
	Jan Beulich <jbeulich@suse.com>,
	Julien Grall <julien@xen.org>,
	=?UTF-8?q?Roger=20Pau=20Monn=C3=A9?= <roger@xenproject.org>,
	Stefano Stabellini <sstabellini@kernel.org>,
	Juergen Gross <jgross@suse.com>,
	=?UTF-8?q?Marek=20Marczykowski-G=C3=B3recki?= <marmarek@invisiblethingslab.com>
Subject: [RFC PATCH 1/2] tools/migration: Introduce the X86_TSC_INFO_V2 optional record
Date: Thu, 10 Dec 2026 14:48:46 +0100
In-Reply-To: <1796910455.8631fc262581453bbf619ec5b2062170.1a2603599cc0002bdb@vates.tech>
References: <1796910455.8631fc262581453bbf619ec5b2062170.1a2603599cc0002bdb@vates.tech>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-BM-Disclaimer: Yes
Content-Type: multipart/alternative; boundary="-=Part.548.fa602706eb55fe5d.1a26036dbdd.e09412dad2647abc=-"
X-Bm-Milter-Handled: 4ffbd6c1-ee69-4e1b-aabd-f977039bd3e2
X-Bm-Transport-Timestamp: 1796910537694
X-purgate-ID: tlsNG-d62444/1796910542-4F94F5FD-0BE8EA32/0/0
X-purgate-type: clean
X-purgate-size: 8541
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

---=Part.548.fa602706eb55fe5d.1a26036dbdd.e09412dad2647abc=-
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Currently, the guest TSC is paused for the duration of a migration: the TSC
values found in the HVM context are reloaded as-is on the receiving side,
making the guest observe a TSC which stopped counting during the downtime,
while wallclock time kept moving=2E

Introduce a new optional record, carrying the guest TSC value along with t=
he
wallclock time at which it was sampled, and the guest TSC frequency=2E  Th=
is
allows a receiver to account for the time elapsed during the migration, wh=
en
both hosts have synchronised wallclocks=2E

Being optional, older receivers will just ignore it and keep the existing
behaviour=2E

Signed-off-by: Teddy Astie <teddy=2Eastie@vates=2Etech>
---
 docs/specs/libxc-migration-stream=2Epandoc | 52 +++++++++++++++++++++++-
 tools/libs/guest/xg_sr_common=2Ec          | 13 ++++++
 tools/libs/guest/xg_sr_stream_format=2Eh   | 11 +++++
 tools/python/xen/migration/libxc=2Epy      | 24 +++++++++++
 4 files changed, 99 insertions(+), 1 deletion(-)

diff --git a/docs/specs/libxc-migration-stream=2Epandoc b/docs/specs/libxc=
-migration-stream=2Epandoc
index 1319ce1f1e=2E=2E5817c4a47f 100644
--- a/docs/specs/libxc-migration-stream=2Epandoc
+++ b/docs/specs/libxc-migration-stream=2Epandoc
@@ -236,7 +236,9 @@ type         0x00000000: END
              0x00000013 - 0x7FFFFFFF: Reserved for future _mandatory_
              records=2E
=20
-             0x80000000 - 0xFFFFFFFF: Reserved for future _optional_
+             0x80000000: X86_TSC_INFO_V2
+
+             0x80000001 - 0xFFFFFFFF: Reserved for future _optional_
              records=2E
=20
 body_length  Length in octets of the record body=2E
@@ -491,6 +493,53 @@ incarnation      Incarnation=2E
=20
 \clearpage
=20
+X86_TSC_INFO_V2
+---------------
+
+Optional record carrying the guest TSC value together with the wallclock
+time at which it was sampled, allowing the receiver to account for the
+time elapsed during the migration so that the guest TSC keeps counting
+across it=2E
+
+     0     1     2     3     4     5     6     7 octet
+    +-------------------------------------------------+
+    | tsc_value                                       |
+    +-------------------------------------------------+
+    | tv_sec                                          |
+    +------------------------+------------------------+
+    | tv_nsec                | tsc_khz                |
+    +------------------------+------------------------+
+
+--------------------------------------------------------------------
+Field            Description
+-----------      ---------------------------------------------------
+tsc_value        Guest TSC value at the time of the snapshot=2E  For
+                 HVM guests, this is the TSC of the first VCPU
+                 present in the following HVM_CONTEXT record=2E
+
+tv_sec           Wallclock (CLOCK_REALTIME) time of the snapshot,
+                 seconds part=2E
+
+tv_nsec          Wallclock (CLOCK_REALTIME) time of the snapshot,
+                 nanoseconds part=2E
+
+tsc_khz          Guest TSC frequency, in kHz=2E
+--------------------------------------------------------------------
+
+For HVM guests, this record describes the HVM_CONTEXT record sent in the
+same checkpoint, and must follow it=2E  A receiver supporting it advances=
 the TSC of every VCPU
+in the HVM_CONTEXT by the time elapsed between tv_sec/tv_nsec and the tim=
e
+the context is loaded, converted to TSC ticks using tsc_khz=2E  This reli=
es
+on the sender and receiver wallclocks being synchronised=2E  If the
+receiver's wallclock is behind the snapshot time, no adjustment is made=
=2E
+
+A receiver which doesn't support this record keeps the guest TSC paused
+for the duration of the migration, as with older streams=2E
+
+This record is only sent for live migrations=2E
+
+\clearpage
+
 HVM_CONTEXT
 -----------
=20
@@ -738,6 +787,7 @@ A typical save record for an x86 HVM guest image would=
 look like:
 * X86_TSC_INFO
 * HVM_PARAMS
 * HVM_CONTEXT
+* X86_TSC_INFO_V2 (optional)
 * END record
=20
 HVM_PARAMS must precede HVM_CONTEXT, as certain parameters can affect
diff --git a/tools/libs/guest/xg_sr_common=2Ec b/tools/libs/guest/xg_sr_co=
mmon=2Ec
index 9b2782b5cf=2E=2E595b0c10aa 100644
--- a/tools/libs/guest/xg_sr_common=2Ec
+++ b/tools/libs/guest/xg_sr_common=2Ec
@@ -41,6 +41,11 @@ static const char *const mandatory_rec_types[] =3D
     [REC_TYPE_X86_MSR_POLICY]               =3D "x86 MSR policy",
 };
=20
+static const char *const optional_rec_types[] =3D
+{
+    [REC_TYPE_X86_TSC_INFO_V2 & ~REC_TYPE_OPTIONAL] =3D "x86 TSC info v2"=
,
+};
+
 const char *rec_type_to_str(uint32_t type)
 {
     if ( !(type & REC_TYPE_OPTIONAL) )
@@ -49,6 +54,14 @@ const char *rec_type_to_str(uint32_t type)
              (mandatory_rec_types[type]) )
             return mandatory_rec_types[type];
     }
+    else
+    {
+        type &=3D ~REC_TYPE_OPTIONAL;
+
+        if ( (type < ARRAY_SIZE(optional_rec_types)) &&
+             (optional_rec_types[type]) )
+            return optional_rec_types[type];
+    }
=20
     return "Reserved";
 }
diff --git a/tools/libs/guest/xg_sr_stream_format=2Eh b/tools/libs/guest/x=
g_sr_stream_format=2Eh
index 99dca5d490=2E=2E2d8ef708ff 100644
--- a/tools/libs/guest/xg_sr_stream_format=2Eh
+++ b/tools/libs/guest/xg_sr_stream_format=2Eh
@@ -79,6 +79,8 @@ struct xc_sr_rhdr
=20
 #define REC_TYPE_OPTIONAL             0x80000000U
=20
+#define REC_TYPE_X86_TSC_INFO_V2            0x80000000U
+
 /* PAGE_DATA */
 struct xc_sr_rec_page_data_header
 {
@@ -124,6 +126,15 @@ struct xc_sr_rec_x86_tsc_info
     uint32_t _res1;
 };
=20
+/* X86_TSC_INFO_V2 */
+struct xc_sr_rec_x86_tsc_info_v2
+{
+    uint64_t tsc_value;
+    uint64_t tv_sec;
+    uint32_t tv_nsec;
+    uint32_t tsc_khz;
+};
+
 /* HVM_PARAMS */
 struct xc_sr_rec_hvm_params_entry
 {
diff --git a/tools/python/xen/migration/libxc=2Epy b/tools/python/xen/migr=
ation/libxc=2Epy
index e52e632cb1=2E=2E514ebf28a8 100644
--- a/tools/python/xen/migration/libxc=2Epy
+++ b/tools/python/xen/migration/libxc=2Epy
@@ -58,6 +58,7 @@ REC_TYPE_checkpoint_dirty_pfn_list  =3D 0x0000000f
 REC_TYPE_static_data_end            =3D 0x00000010
 REC_TYPE_x86_cpuid_policy           =3D 0x00000011
 REC_TYPE_x86_msr_policy             =3D 0x00000012
+REC_TYPE_x86_tsc_info_v2            =3D 0x80000000
=20
 rec_type_to_str =3D {
     REC_TYPE_end                        : "End",
@@ -79,6 +80,7 @@ rec_type_to_str =3D {
     REC_TYPE_static_data_end            : "Static data end",
     REC_TYPE_x86_cpuid_policy           : "x86 CPUID policy",
     REC_TYPE_x86_msr_policy             : "x86 MSR policy",
+    REC_TYPE_x86_tsc_info_v2            : "x86 TSC info v2",
 }
=20
 # page_data
@@ -112,6 +114,9 @@ X86_PV_VCPU_HDR_FORMAT    =3D "II"
 # x86_tsc_info
 X86_TSC_INFO_FORMAT       =3D "IIQII"
=20
+# x86_tsc_info_v2
+X86_TSC_INFO_V2_FORMAT    =3D "QQII"
+
 # hvm_params
 HVM_PARAMS_ENTRY_FORMAT   =3D "QQ"
 HVM_PARAMS_FORMAT         =3D "II"
@@ -385,6 +390,22 @@ class VerifyLibxc(VerifyBase):
                   (mode, khz, nsec, incarn))
=20
=20
+    def verify_record_x86_tsc_info_v2(self, content):
+        """ x86 tsc info v2 record """
+
+        sz =3D calcsize(X86_TSC_INFO_V2_FORMAT)
+
+        if len(content) !=3D sz:
+            raise RecordError("Length should be %u bytes" % (sz, ))
+
+        tsc, sec, nsec, khz =3D unpack(X86_TSC_INFO_V2_FORMAT, content)
+
+        if nsec >=3D 1000000000:
+            raise RecordError("Invalid tv_nsec %u" % (nsec, ))
+
+        self=2Einfo("  TSC 0x%x at %u=2E%09u, %u kHz" % (tsc, sec, nsec, =
khz))
+
+
     def verify_record_hvm_context(self, content):
         """ hvm context record """
=20
@@ -525,4 +546,7 @@ record_verifiers =3D {
         VerifyLibxc=2Everify_record_x86_cpuid_policy,
     REC_TYPE_x86_msr_policy:
         VerifyLibxc=2Everify_record_x86_msr_policy,
+
+    REC_TYPE_x86_tsc_info_v2:
+        VerifyLibxc=2Everify_record_x86_tsc_info_v2,
     }
--=20
2=2E56=2E1



-- 
Teddy Astie | Vates XCP-ng Developer

XCP-ng & Xen Orchestra - Vates s=
olutions

web: https://vates=2Etech
---=Part.548.fa602706eb55fe5d.1a26036dbdd.e09412dad2647abc=---


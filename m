Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F384C606A31D
	for <xen-devel@archiver.kernel.org>; Tue, 15 Dec 2026 21:34:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=H4t9hdon;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KCoFrs/8
Received: from list by lists.xenproject.org with outflank-mailman.1533228.1715187 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xda9J-0005x4-UT; Tue, 15 Dec 2026 21:33:29 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1533228.1715187; Tue, 15 Dec 2026 21:33:29 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xda9J-0005wu-Q6; Tue, 15 Dec 2026 21:33:29 +0000
Received: by outflank-mailman (input) for mailman id 1533228;
 Tue, 15 Dec 2026 21:33:29 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <philmd@oss.qualcomm.com>) id 1xda9I-0005wo-PN
 for xen-devel@lists.xenproject.org; Tue, 15 Dec 2026 21:33:28 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xda9I-002qch-6R
 for xen-devel@lists.xenproject.org; Tue, 15 Dec 2026 22:33:28 +0100
Received: from [10.42.69.10] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <philmd@oss.qualcomm.com>)
 id 6b21b1eb-2eae-0a2a0a5409dd-0a2a450a8d86-28
 for <xen-devel@lists.xenproject.org>; Tue, 15 Dec 2026 22:33:27 +0100
Received: from [205.220.180.131] (helo=mx0b-0031df01.pphosted.com)
 by tlsNG-4011c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <philmd@oss.qualcomm.com>)
 id 6b21b226-f2d2-0a2a450a0019-cddcb4831f5a-3
 for <xen-devel@lists.xenproject.org>; Tue, 15 Dec 2026 22:33:27 +0100
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BFLGOK73717841
 for <xen-devel@lists.xenproject.org>; Tue, 15 Dec 2026 21:33:26 GMT
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com
 [209.85.160.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkbqvgd1d-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <xen-devel@lists.xenproject.org>; Tue, 15 Dec 2026 21:33:25 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id
 d75a77b69052e-53661e036a2so20511071cf.1
 for <xen-devel@lists.xenproject.org>; Tue, 15 Dec 2026 13:33:25 -0800 (PST)
Received: from localhost.localdomain (pmd666.hd.free.fr. [82.67.153.177])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd92e49c51sm9723755e9.6.2026.12.15.13.33.23
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Tue, 15 Dec 2026 13:33:23 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=qcppdkim1 header.d=qualcomm.com header.i="@qualcomm.com" header.h="Cc:Content-Transfer-Encoding:Content-Type:Date:From:Message-ID:MIME-Version:Subject:To"; dkim=pass header.s=google header.d=oss.qualcomm.com header.i="@oss.qualcomm.com" header.h="Content-Transfer-Encoding:Content-Type:MIME-Version:Message-ID:Date:Subject:Cc:To:From"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=shsBwqWK940aaKqcnU9UKD
	BdMKVn7ygsL9SeBJuET5k=; b=H4t9hdonGNCI7YWsse6OD8lbV01zomDhdvB34K
	EvwxDx16N95shjrh91/iMzs7oa3uq1RdS3D/yVruZjZDxlHySVTXfp7ahgUNMT7v
	qky/m0WofSdeMI9s1OpDAKy9KRe6cCNEAqas0pdWTDe5vpdmGplAvbk63TECkn1J
	ZQLshk6dMDy3CWNSdvq1yHfGSbzKlMybLen8MWEAyhjgZ0B2XOCfiGMHMP15yDqq
	CHr0tqwBB3lpbHr8C8RxSNCLzLpz2p3kWqXHODBCpGutYBgqX/QY4Mj1shEWMWUe
	fbMz4PbrL2eiR5XdUEDWrLCHKldXNxDw+ssNL/VKsUfo5aCg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797370405; x=1797975205; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=shsBwqWK940aaKqcnU9UKDBdMKVn7ygsL9SeBJuET5k=;
        b=KCoFrs/8r/nK9FvjFacoQmxlbYi4uhAaCma/TZdJx+VXVUD8nhxvBq23yTmA/6r1oI
         5Rv3vSbNrjhV9ExMbF04b/WpYXMTvmiacuTDzHCloIho0giSI3L47tRTdxuez9DeM0iS
         dR16W4Kg2UQncVCcwp29VBllmVvsYOazJelxgijMB7ZCNT1liy+JGwYqNmSwwIJXmBoG
         xdegHd41DaQCfwuyGet4xkhmcsg+KxM0MShv5D0MMaNv+I6nl/6O2ZP/5HPDnqyII/l4
         LpCZVgJIqOSJWfrO88qZwvQoYABCNgjfoFjPR3Hxh3EZKo69U7Fdo1EVe9XzbUxG2+6E
         4IfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797370405; x=1797975205;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=shsBwqWK940aaKqcnU9UKDBdMKVn7ygsL9SeBJuET5k=;
        b=ufyz4PMQAs8mf0w87IEBkDle94e1SbJUy43IXQvqJz3g5KLtZcT7OxmYfN/TnEdQYN
         G37cALhpTev50hop5lU9wAGDacoR0BQrmYRdGIskNTycLmLdX2+j5emo2SSTXjGYD5Vr
         jZL99LSdXlnW26W0N9tpbE175iDF/m3dNv9fVS1dPhRon2k1pwGFy6mIqlQeR8ItNNvS
         5NA1W04lMujmZhcJcgJT2g0GI4HpbXbD4aWmIaePD8TCBAwfADjfjq86Y/i8s0af4mX1
         n1e+JYJUNV4BC8vgcubFbp2of6xTTOA+N4vQyfSWkaqCezJ671UCzHjcMJ0tZkzSVOlg
         a4Og==
X-Forwarded-Encrypted: i=1; AL+hErGeVb9FW6JC6Z4QAjbOkCG0ft6Ji5GOWgHcK5bwfJGrD8n9kGvuqYZKsx9wkbDyNCYHu4d5Ark9Xcg=@lists.xenproject.org
X-Gm-Message-State: AB4q+uEdTbzAFZgh2R3CEJRSKoKHKw8kZEDG2mJNtOY7XwSDpvTOMgmi
	JjqA/xqb3mu0YVZR0oLC3kJykD0Nn5GHVaE4nH5Ao68vIcFc6BOFTm+v14NT+/egvG2OSDqTNF7
	377LC9BKNVITbOAyvxh2yo35Znu3pw5GSTB38vnIAfiGpIhSvPhZEran8kPtaqxCluBd8Dw==
X-Gm-Gg: AZFdTZfxI9oqBb37nDcGJ8+fTWqARr54MxduaOHfuGJloUrDBotL7FNNYowO/5yw1bF
	zD1Ge0fhg8YxYzFwHCphSb4TIh2g4LC8HltX+e9cd3G0F9wS9diL36BxKfQgzM3uwPbekiPiJKv
	BTOwOoqjQeIwASZQY7DCug4Hm6LMFL1UmE5Txu05jjfl+7rR/VibzTa+YyibvjXXhdsMflab8+2
	ujdqhnxfhLYG1tbEtitRLiZpgQA2JEQ0eQNWMIjlLKELZ1ZeGr+pqCx0CCRtbraNOIRmVPc6B8h
	ssauNrlKGawqOvOy2EwQZCE/dlPcmrqzu/dHfPnWhYDBvhOy0Z/q3/pBJJkgSB2eIJWQ77TYBwW
	awgCNFmAbR1R7n25TXF2bOWEA2mcqLujz7iY740wJo3JEpsUtkHLUXgCXpgAqbd55+kCY0hOREl
	zO4PCD6ylJrrU2qJUw1v5YeFt4
X-Received: by 2002:ac8:47cf:0:b0:560:29bc:7c20 with SMTP id d75a77b69052e-5603ddf1aaemr13241771cf.47.1797370405284;
        Tue, 15 Dec 2026 13:33:25 -0800 (PST)
X-Received: by 2002:ac8:47cf:0:b0:560:29bc:7c20 with SMTP id d75a77b69052e-5603ddf1aaemr13241431cf.47.1797370404664;
        Tue, 15 Dec 2026 13:33:24 -0800 (PST)
From: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: Stefano Stabellini <sstabellini@kernel.org>,
        Markus Armbruster <armbru@redhat.com>, xen-devel@lists.xenproject.org,
        Anthony PERARD <anthony@xenproject.org>,
        "Edgar E. Iglesias" <edgar.iglesias@gmail.com>,
        =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
Subject: [RFC PATCH] hw/xen: Remove dead xen_set_dynamic_sysbus()
Date: Tue, 15 Dec 2026 22:33:22 +0100
Message-ID: <20261215213322.71121-1-philmd@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA4NSBTYWx0ZWRfX4vpYsidX7cWS
 AZjDRUC9dZ5ldYRGGULexShjuXt8UsbaQa8xPPSt9TgjyPi39RYJiCX5w928sKVgXgJoKJ5ei26
 TBhu1y90LP9PAMjsw5YX1Bs2GJVe4Mo=
X-Authority-Analysis: v=2.4 cv=bb3+w+PB c=1 sm=1 tr=0 ts=6b21b225 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=nz36NW0qrpeEijYxj/H2Ew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=-J31N3aERdEwpNg_7ckA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-ORIG-GUID: IAx2iex-LqyXAS2ASYK1qgb3sT8xz3g3
X-Proofpoint-GUID: IAx2iex-LqyXAS2ASYK1qgb3sT8xz3g3
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA4NSBTYWx0ZWRfX0LRKN0RNVe1C
 Bm3yT2dodWp0Ud4FzdXR9ZHqClE9HuHGNV5Za3abfjpSlxgIhz2j4MKFY7hxAa05Hn6rC7TOT85
 bgKIjsAqVtH7pL77G+c3szR0v12w9dMzbKfWIvyanWxsveXYgMn4wqo2QNb/5sXRwv6sTfWFAqY
 ZskHOHS8MPQsbuCI/NwnB0pDTLebnzTss4SSPfMEDjTNI3TLmaKAd6wgpXhvk1bV7YFRmbVARyQ
 VlENpRElLNDaZOZCAMsjJblzMaSO1KM8uOSp3BzT0mXb4/QxhIyQBlr7vde4Fyeg1cdy0m+/5Ts
 ygv4UsJAnbG8C3rCuLpqyhvNMMcc39w6XRM3kvNNPRTwNdt71L5GiDn3AC1KpJ7jYfuCbTgMabh
 V0y4ZqpMW9UKGZWvsS5HR06mW6w28ZoRaPnjFmpPmUBStVU9M+fyMTHftcCgBBFOlX3u+TVRZA5
 YIR5w8aL3B4n7x7ZEIw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 clxscore=1015 phishscore=0 bulkscore=0
 priorityscore=1501 adultscore=0 malwarescore=0 lowpriorityscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150085
X-purgate-ID: tlsNG-4011c0/1797370407-4ABD8CFC-23CC61F6/0/0
X-purgate-type: clean
X-purgate-size: 1868
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Since commit b1b68e1094af ("xen: Add only xen-sysdev to
dynamic sysbus device list") xen_set_dynamic_sysbus()
allows only TYPE_XENSYSDEV, and then with commit
74c505c6fde4 ("xen-sysdev: Remove user_creatable flag")
that type can only be used internally by xen_be_init(),
so the allow list entry is dead. No machine allowed
TYPE_XENBACKEND either. Remove the function.

Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
---
RFC because I'm having hard time figuring how legacy backend work.
---
 hw/xen/xen-legacy-backend.c | 12 ------------
 1 file changed, 12 deletions(-)

diff --git a/hw/xen/xen-legacy-backend.c b/hw/xen/xen-legacy-backend.c
index 54af62467258..e227e528f8df 100644
--- a/hw/xen/xen-legacy-backend.c
+++ b/hw/xen/xen-legacy-backend.c
@@ -25,7 +25,6 @@
 #include "qemu/osdep.h"
 
 #include "hw/core/sysbus.h"
-#include "hw/core/boards.h"
 #include "hw/core/qdev-properties.h"
 #include "qemu/main-loop.h"
 #include "qapi/error.h"
@@ -576,15 +575,6 @@ static int xenstore_scan(const char *type, int dom, const struct XenDevOps *ops)
 
 /* -------------------------------------------------------------------- */
 
-static void xen_set_dynamic_sysbus(void)
-{
-    Object *machine = qdev_get_machine();
-    ObjectClass *oc = object_get_class(machine);
-    MachineClass *mc = MACHINE_CLASS(oc);
-
-    machine_class_allow_dynamic_sysbus_dev(mc, TYPE_XENSYSDEV);
-}
-
 void xen_be_init(void)
 {
     xenstore = qemu_xen_xs_open();
@@ -602,8 +592,6 @@ void xen_be_init(void)
     sysbus_realize_and_unref(SYS_BUS_DEVICE(xen_sysdev), &error_fatal);
     xen_sysbus = qbus_new(TYPE_XENSYSBUS, xen_sysdev, "xen-sysbus");
     qbus_set_bus_hotplug_handler(xen_sysbus);
-
-    xen_set_dynamic_sysbus();
 }
 
 int xen_be_register(const char *type, const struct XenDevOps *ops)
-- 
2.55.0



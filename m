Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3D1E606A6A4
	for <xen-devel@archiver.kernel.org>; Fri, 11 Dec 2026 09:46:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vates.tech header.i=@vates.tech header.a=rsa-sha256 header.s=selector1 header.b=euzyM81Z
Received: from list by lists.xenproject.org with outflank-mailman.1523548.1710300 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbxCz-00074P-Dx; Fri, 11 Dec 2026 09:46:33 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1523548.1710300; Fri, 11 Dec 2026 09:46:33 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbxCz-000748-93; Fri, 11 Dec 2026 09:46:33 +0000
Received: by outflank-mailman (input) for mailman id 1523548;
 Fri, 11 Dec 2026 09:46:32 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2647f111e000607d@swg.vates.tech>)
 id 1xbxCy-0006ty-5C
 for xen-devel@lists.xenproject.org; Fri, 11 Dec 2026 09:46:32 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xbxCw-008bat-U9
 for xen-devel@lists.xenproject.org; Fri, 11 Dec 2026 10:46:30 +0100
Received: from [10.42.69.2] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2647f111e000607d@swg.vates.tech>)
 id 6b1bc660-e002-0a2a0a5209dd-0a2a4502df8a-44
 for <xen-devel@lists.xenproject.org>; Fri, 11 Dec 2026 10:46:30 +0100
Received: from [185.255.28.35] (helo=prod-mta-13-02.swg-srv.net)
 by tlsNG-720697.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2647f111e000607d@swg.vates.tech>)
 id 6b1bc676-4900-0a2a45020019-b9ff1c23a567-3
 for <xen-devel@lists.xenproject.org>; Fri, 11 Dec 2026 10:46:30 +0100
Received: from mail2.vates.fr ([37.26.189.201] mail2.vates.fr)
 by prod-mta-13-02.swg-srv.net (ZoneMTA - prod-mta-13) with ESMTPSA id
 1a2647f111e000607d.00b for <xen-devel@lists.xenproject.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Fri, 11 Dec 2026 09:46:18 +0000
Received: from leducb.tail4c4a28.ts.net (lfbn-lyo-1-344-32.w2-7.abo.wanadoo.fr
 [2.7.177.32]) (Authenticated sender: baptiste.le-duc)
 by mail2.vates.fr (Postfix) with ESMTPSA id E2C5481E26;
 Fri, 11 Dec 2026 10:46:17 +0100 (CET)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=selector1 header.d=vates.tech header.i="@vates.tech" header.h="From:Subject:Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:In-Reply-To:References:Feedback-ID"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vates.tech;
 q=dns/txt; s=selector1; bh=ioWgBAV1dYF4EkhbjzCNVwW4umq+O026CSwSAX69VPc=;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:content-transfer-encoding:in-reply-to:references:feedback-id;
 b=euzyM81Zq3g6o3U9MHke/cycMDTZtAPKFCyyBSMiczf9kbCo0CnMsK5pPbfT81ZHxfeafEEoC
 rmTOIFvb3ATu4jTZMsAmKGTWAwfYUC2JLNxWGsisyXrlDz328gJJyBzePN6sf07hGhLYHmx2riM
 IzDGV31Z72Unvup0/pcjBxTCQSkQUjkqAVNKeMP3y6BaK/ZqZvU6uUFBxOpw4yASRMlDlfg23dn
 8T1/vnp7rr5uWxjI8LXVMFYJi/S+dxl9OY+hbNzznLITaRUGtyCQDB5he9Hvslx3b80E+i2FFgR
 9KzVgqz0eHTIH5+Cv+YS0Y5Z8bFXlufVKiGmYogyX+8Q==
X-Zone-Loop: 986af95b1ac74ec8506494436e55d31d2f241b3ec814
x-campaign-type: default
x-transaction-id: 4519f9a1-24fe-4abf-99aa-2aad241dd8f8
x-swg-uid: 01-ec443fe0-5177-49b3-ad13-5edf5df9e441
X-Mailer: Sweego
Message-ID:
 <1796982378.8631fc262581453bbf619ec5b2062170.1a2647f111e000607d@vates.tech>
x-swg-bid: 1796982378.8631fc262581453bbf619ec5b2062170.1a2647f111e000607d
Feedback-ID: default:8631fc262581453bbf619ec5b2062170:Sweego
x-campaign-id: default
x-client-id: 8631fc262581453bbf619ec5b2062170
From: Baptiste Le Duc <baptiste.le-duc@vates.tech>
To: xen-devel@lists.xenproject.org
Cc: Baptiste Le Duc <baptiste.le-duc@vates.tech>,
	Doug Goldstein <cardoe@cardoe.com>,
	Stefano Stabellini <sstabellini@kernel.org>,
	Anthony PERARD <anthony.perard@vates.tech>,
	Andrew Cooper <andrew.cooper3@citrix.com>,
	Alistair Francis <alistair.francis@wdc.com>,
	Connor Davis <connojdavis@gmail.com>,
	Oleksii Kurochko <oleksii.kurochko@gmail.com>,
	Alejandro Vallejo <alejandro.garciavallejo@amd.com>,
	Zhang Zheng <zhangzheng@iscas.ac.cn>,
	Denis Mukhin <dmukhin@ford.com>,
	Michal Orzel <michal.orzel@amd.com>,
	Jan Beulich <jbeulich@suse.com>,
	Julien Grall <julien@xen.org>,
	=?utf-8?q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>,
	Hiago De Franco <hfranco@baylibre.com>
Subject: [PATCH v4 5/7] automation/qtb: add QTB framework README
Date: Fri, 11 Dec 2026 10:46:10 +0100
In-Reply-To: <1796982117.8631fc262581453bbf619ec5b2062170.1a2647b1343000607d@vates.tech>
References: <1796982117.8631fc262581453bbf619ec5b2062170.1a2647b1343000607d@vates.tech>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796978644; l=5764; i=baptiste.le-duc@vates.tech; s=20260810; h=from:subject:message-id; bh=muzCVHK/NUsbShWunGCX9O9Wf5L6rpz3lEkbh5B/67w=; b=VwgVwmbgORQRbwtBKH8qo1U5hKygjdEHVZYdgycctZjQntP9LcC3CbS4whnEEMZBBQ6c6hWVm Tf1Cp84UYUTDLXRyN8/jtsTgDWozeY95xU4nGPBrC3N8pycZPPl4bZd
X-Developer-Key: i=baptiste.le-duc@vates.tech; a=ed25519; pk=N+BbdvMXRzrCuX/ieh4RWodiAKcLNvI+KjflcZ0oXCo=
Content-Transfer-Encoding: 8bit
X-Bm-Milter-Handled: 4ffbd6c1-ee69-4e1b-aabd-f977039bd3e2
X-Bm-Transport-Timestamp: 1796982378183
X-purgate-ID: tlsNG-720697/1796982390-F8D216C6-5BB4EEE9/0/0
X-purgate-type: clean
X-purgate-size: 5766
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Document the qtb riscv64 test framework in a README.

It covers:
  - the core concepts: a test type is a pytest module under tests/, a test
    is a function parametrizing the `machine` fixture with what it boots
  - the source files layout
  - the prerequisites and how to run the tests with pytest, with logs and
    a JUnit report as CI does
  - how to run them in the CI container
  - how to add a test and how to add a new test type.

Signed-off-by: Baptiste Le Duc <baptiste.le-duc@vates.tech>
Reviewed-by: Hiago De Franco <hfranco@baylibre.com>
---
Changes in v4:
- Add Reviewed-by from Hiago.
- Drop the Assisted-by: tag, which has been removed from the contribution
  rules.
---
Changes in v3:
- Rewrite for the pytest-based framework.
---
 automation/scripts/qtb/riscv/README.md | 127 +++++++++++++++++++++++++++++++++
 1 file changed, 127 insertions(+)

diff --git a/automation/scripts/qtb/riscv/README.md b/automation/scripts/qtb/riscv/README.md
new file mode 100644
index 0000000000..f074a70c4a
--- /dev/null
+++ b/automation/scripts/qtb/riscv/README.md
@@ -0,0 +1,127 @@
+qtb riscv64 test framework
+==========================
+
+A small pytest framework built on qtb (QEMU Test Bench), a Python package that
+controls a QEMU process over QMP and qtest and gives access to its consoles.
+Each test drives Xen and its guests through these interfaces and turns what
+it observes into a pass/fail verdict.
+
+Prerequisites
+-------------
+
+- `qemu.qtb`: the QEMU Test Bench Python package. It is not upstream yet, so
+  install it with its `[qtb]` extra (which pulls `pexpect`) from the `python/`
+  directory of the `QEMU_REPO` fork, at the `QEMU_COMMIT` pinned in
+  `automation/build/debian/13-riscv64-qtb.dockerfile`.
+- `pytest`.
+- `qemu-system-riscv64` in PATH, with its bundled OpenSBI.
+- A riscv64 `xen` binary, in the directory given with `--binaries-dir`.
+
+The simplest way to get the Python ones is to use the CI container, see
+"Running in the container" below.
+
+Running the tests
+-----------------
+
+Run from the top level of the source tree, as CI does. Here the binaries are
+in `binaries/`:
+
+```
+T=automation/scripts/qtb/riscv/tests
+
+# List every test:
+python3 -m pytest $T --collect-only -q
+
+# Run every test, one file, one test, or by name substring:
+python3 -m pytest $T --binaries-dir binaries
+python3 -m pytest $T/test_console.py --binaries-dir binaries
+python3 -m pytest $T/test_console.py::test_host_boot --binaries-dir binaries
+python3 -m pytest $T -k 1pcpu --binaries-dir binaries
+
+# With logs and per-test results as JUnit XML (what CI does):
+python3 -m pytest $T --binaries-dir binaries --log-dir qtb-logs \
+    --junitxml tests-junit.xml
+```
+
+pytest finds the `qtb` package on its own, as `automation/scripts/` is the
+first directory above the tests without an `__init__.py`.
+
+The `machine` fixture understands the following options.
+
+- `--binaries-dir DIR`: The directory holding the binaries. It is required to
+  boot a test.
+
+- `--log-dir DIR`: The directory collecting the logs, in one
+  `<module>/<test>/` subdirectory per test. It holds QEMU's stdout/stderr
+  (`riscv64-qtest-<pid>.log`, named after the host) and Xen's console as
+  `con0.log`. Without it, no logs are written.
+
+`--log-cli-level=DEBUG` shows the debug logs live.
+
+Running in the container
+------------------------
+
+Build the CI container once, then run the tests in it with `containerize`,
+which mounts the Xen tree as the working directory. In this example, we assume
+the binaries were copied to `binaries/` at the top of the tree.
+
+```
+make -C automation/build debian/13-riscv64-qtb
+CONTAINER=trixie-riscv64-qtb ./automation/scripts/containerize \
+    python3 -m pytest automation/scripts/qtb/riscv/tests --binaries-dir binaries
+```
+
+Layout
+------
+
+```
+qtb/env.py                   QtbEnv: directories handed to each host
+qtb/utils.py                 Generic helpers, not riscv specific
+
+qtb/riscv/                   This framework
+  machine.py                 HostConfig: what a host boots; RiscvTestMachine:
+                             QEMU command line, console helpers
+
+  tests/                     The QEMU tests, one module per test type
+    conftest.py              `machine` fixture and its options
+    test_console.py          console-test
+```
+
+Test types and tests
+--------------------
+
+A test type is one module under `tests/`. Each test is a short function
+taking the `machine` fixture, which it parametrizes indirectly with the
+pCPU counts it runs on:
+
+```
+@pytest.mark.parametrize(
+    "machine",
+    [pytest.param(1, id="1pcpu")],
+    indirect=True,
+)
+def test_a(machine):
+    ...
+```
+
+Before the test body runs, the `machine` fixture launches QEMU with Xen. Once
+the test body returns, QEMU is shut down.
+
+An exception raised before the test body (a bad parameter, a missing binary,
+QEMU not starting) is reported by pytest and JUnit as an *error*. An
+exception raised in the test body (an `expect_console` timing out) is
+reported as a *failure*.
+
+Adding a test
+-------------
+
+Add a function to the module of the test type, parametrize `machine`
+indirectly with the machines it runs on, and check their consoles.
+
+Adding a test type
+------------------
+
+Add `tests/test_<type>.py`, holding the logic of the type in one function
+that takes the machine and the parameters of the type, and the tests that
+call it. Host-side helpers shared between types go to `RiscvTestMachine` or
+`machine.py`. State the requirements of the type in the module docstring.

-- 
2.56.1



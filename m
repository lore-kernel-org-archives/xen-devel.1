Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 653D3606A6A5
	for <xen-devel@archiver.kernel.org>; Fri, 11 Dec 2026 09:46:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vates.tech header.i=@vates.tech header.a=rsa-sha256 header.s=selector1 header.b=sllvM3FH
Received: from list by lists.xenproject.org with outflank-mailman.1523547.1710291 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbxCx-0006oY-2L; Fri, 11 Dec 2026 09:46:31 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1523547.1710291; Fri, 11 Dec 2026 09:46:31 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbxCw-0006oO-V2; Fri, 11 Dec 2026 09:46:30 +0000
Received: by outflank-mailman (input) for mailman id 1523547;
 Fri, 11 Dec 2026 09:46:29 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2647f0ef5000607d@swg.vates.tech>)
 id 1xbxCv-0006aO-0p
 for xen-devel@lists.xenproject.org; Fri, 11 Dec 2026 09:46:29 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xbxCu-005rwM-DU
 for xen-devel@lists.xenproject.org; Fri, 11 Dec 2026 10:46:28 +0100
Received: from [10.42.69.1] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2647f0ef5000607d@swg.vates.tech>)
 id 6b1bc672-2eae-0a2a0a5409dd-0a2a4501cea6-12
 for <xen-devel@lists.xenproject.org>; Fri, 11 Dec 2026 10:46:28 +0100
Received: from [185.255.28.34] (helo=prod-mta-13-01.swg-srv.net)
 by tlsNG-d62444.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2647f0ef5000607d@swg.vates.tech>)
 id 6b1bc670-5bcc-0a2a45010019-b9ff1c228837-5
 for <xen-devel@lists.xenproject.org>; Fri, 11 Dec 2026 10:46:28 +0100
Received: from mail2.vates.fr ([37.26.189.201] mail2.vates.fr)
 by prod-mta-13-01.swg-srv.net (ZoneMTA - prod-mta-13) with ESMTPSA id
 1a2647f0ef5000607d.00b for <xen-devel@lists.xenproject.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Fri, 11 Dec 2026 09:46:18 +0000
Received: from leducb.tail4c4a28.ts.net (lfbn-lyo-1-344-32.w2-7.abo.wanadoo.fr
 [2.7.177.32]) (Authenticated sender: baptiste.le-duc)
 by mail2.vates.fr (Postfix) with ESMTPSA id 53147834E3;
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
 q=dns/txt; s=selector1; bh=5+ogbWKIMCyhSQf7ExO/dDIUfSqp6xh3RcFrQETDzjw=;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:content-transfer-encoding:in-reply-to:references:feedback-id;
 b=sllvM3FHpiiB/7Q42A9mMELJ9p5zKbvDovBamu1Mz8HipZwLj+dU9C4YRCdaQ/9b6CkJ0JxDN
 QrAys3EvnN5F9M+rdwlsw8AVtcRsZIDf43ak8GJvjVUReLPV7MyScWsfM3kHUF7O57XkUQELJSh
 8U5RsYoP+6kEZu8qyc82yg9/ef/V3x2TtO1phjdR+/gcff0Xkfxmen7mxdqnpwjCh38g2EXEfoD
 39hOPoC/8lsuBGG5XxnKjIdHR5plEarvoILnJ932QubtS765ynnOFqMSAhQ3H0e+W91oeKKnzpm
 rhYlMfl5d43WE3UHAsbEuvOl8ZMsHos4ei1wlZVK6IaQ==
X-Zone-Loop: c08d10e8864ef4edfac7648fab07cc3d421f96a54501
x-campaign-type: default
x-transaction-id: 33b89d66-0904-47df-87ab-6612ae68f7ab
x-swg-uid: 01-73395b56-036e-4c78-961f-5e15f73eeede
X-Mailer: Sweego
Message-ID:
 <1796982378.8631fc262581453bbf619ec5b2062170.1a2647f0ef5000607d@vates.tech>
x-swg-bid: 1796982378.8631fc262581453bbf619ec5b2062170.1a2647f0ef5000607d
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
Subject: [PATCH v4 4/7] automation/qtb: add the console-test type with a Xen boot test
Date: Fri, 11 Dec 2026 10:46:09 +0100
In-Reply-To: <1796982117.8631fc262581453bbf619ec5b2062170.1a2647b1343000607d@vates.tech>
References: <1796982117.8631fc262581453bbf619ec5b2062170.1a2647b1343000607d@vates.tech>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796978644; l=6064; i=baptiste.le-duc@vates.tech; s=20260810; h=from:subject:message-id; bh=mIi6UUXo3yyYcsv/pZxyHNDeKCSDaeApAdQCyAYh7mQ=; b=6OPlXWf7wHBbqA5v7xtuyhNLQEGUFyfSJAeB0iPtvrQ/50NmGL6SUPglmkvAw+DllEWQEiHB3 krqAFzosH6QDNzUhUccMrYF+OMWaRxoHrdgW/W563AYZ8KE1ryX1Otr
X-Developer-Key: i=baptiste.le-duc@vates.tech; a=ed25519; pk=N+BbdvMXRzrCuX/ieh4RWodiAKcLNvI+KjflcZ0oXCo=
Content-Transfer-Encoding: 8bit
X-Bm-Milter-Handled: 4ffbd6c1-ee69-4e1b-aabd-f977039bd3e2
X-Bm-Transport-Timestamp: 1796982377598
X-purgate-ID: tlsNG-d62444/1796982388-CBF485FD-C7EE72DE/0/0
X-purgate-type: clean
X-purgate-size: 6066
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add a first console test, which boots Xen under QEMU and waits for "All set
up" on its console. It is the equivalent of qemu-smoke-riscv64.sh, with the
finer control QTB gives, and new configurations are added as test
parameters instead of new scripts.

The tests get their machine through the `machine` pytest fixture. A test
parametrizes the fixture indirectly with the pCPU count, and the fixture
builds the matching RiscvTestMachine from it, so a new configuration only
takes a pytest.param() above the test function. The fixture launches QEMU
before the test body and shuts it down after, so setup problems (missing
binary, QEMU not starting) are reported as pytest errors and only console
checks are reported as test failures.

--binaries-dir gives the directory holding the binaries to boot, and is
mandatory. --log-dir gives where to keep the QEMU and console logs, one
<module>/<test> subdirectory per test. The timeout of each expected string
is 1500 seconds, as in console.exp, overridden by TEST_TIMEOUT_OVERRIDE or
TEST_TIMEOUT.

Suggested-by: Stefano Stabellini <sstabellini@kernel.org>
Signed-off-by: Baptiste Le Duc <baptiste.le-duc@vates.tech>
Reviewed-by: Hiago De Franco <hfranco@baylibre.com>
---
Changes in v4:
- Add Reviewed-by from Hiago.
- Drop the Assisted-by: tag, which has been removed from the contribution
  rules.
---
Changes in v3:
- New patch, split out of v2 "automation/qtb: add Python QTB framework
  with the console-test type".
- Rework on top of pytest: tests are pytest functions parametrizing the
  `machine` fixture. The CLI, config.yaml, the per-type YAML files, the
  test class hierarchy and the attempts/retry logic are gone.
- Take the binaries and logs directories from --binaries-dir and
  --log-dir, no environment variable.
- Take the per-string timeout from TEST_TIMEOUT_OVERRIDE/TEST_TIMEOUT,
  like console.exp.
---
 automation/scripts/qtb/riscv/tests/__init__.py     |  2 +
 automation/scripts/qtb/riscv/tests/conftest.py     | 65 ++++++++++++++++++++++
 automation/scripts/qtb/riscv/tests/test_console.py | 35 ++++++++++++
 3 files changed, 102 insertions(+)

diff --git a/automation/scripts/qtb/riscv/tests/__init__.py b/automation/scripts/qtb/riscv/tests/__init__.py
new file mode 100644
index 0000000000..24d34ae2d1
--- /dev/null
+++ b/automation/scripts/qtb/riscv/tests/__init__.py
@@ -0,0 +1,2 @@
+# SPDX-License-Identifier: GPL-2.0-only
+"""qtb riscv64 tests: boot Xen under QEMU and check what it does."""
diff --git a/automation/scripts/qtb/riscv/tests/conftest.py b/automation/scripts/qtb/riscv/tests/conftest.py
new file mode 100644
index 0000000000..be6c7223a3
--- /dev/null
+++ b/automation/scripts/qtb/riscv/tests/conftest.py
@@ -0,0 +1,65 @@
+# SPDX-License-Identifier: GPL-2.0-only
+"""Fixtures booting Xen under QEMU for the qtb riscv64 tests.
+
+A test takes the `machine` fixture and parametrizes it indirectly with its
+pCPU count.
+"""
+
+from __future__ import annotations
+
+from pathlib import Path
+
+import pytest
+
+from qtb.env import QtbEnv
+from qtb.riscv.machine import HostConfig, RiscvTestMachine
+
+def pytest_addoption(parser: pytest.Parser) -> None:
+    parser.addoption(
+        "--log-dir",
+        default=None,
+        metavar="DIR",
+        help="Directory for all logs (QEMU process log, qtest and the "
+        "consoles as con<N>.log), one subdirectory per test. When unset, "
+        "no logs are written.",
+    )
+
+    parser.addoption(
+        "--binaries-dir",
+        default=None,
+        metavar="DIR",
+        help="Directory holding the build artifacts (xen, ...) the tests boot.",
+    )
+
+
+@pytest.fixture
+def machine(request: pytest.FixtureRequest, qtb_env: QtbEnv):
+    """The test's machine: QEMU launched."""
+    if not hasattr(request, "param"):
+        pytest.fail("machine fixture needs indirect parametrization with the "
+                    "pCPU count")
+    machine = RiscvTestMachine(
+        HostConfig(request.param),
+        env=qtb_env,
+    )
+    with machine:
+        machine.launch()
+        yield machine
+
+
+@pytest.fixture
+def qtb_env(request: pytest.FixtureRequest) -> QtbEnv:
+    log_dir = request.config.getoption("log_dir")
+    if log_dir:
+        # One <module>/<test> subdirectory per test
+        log_dir = Path(log_dir) / request.node.path.stem / request.node.name
+        log_dir.mkdir(parents=True, exist_ok=True)
+
+    binaries_dir = request.config.getoption("binaries_dir")
+    if binaries_dir is None:
+        pytest.fail("no binaries dir: pass --binaries-dir")
+
+    return QtbEnv(
+        binaries_dir=Path(binaries_dir),
+        log_dir=log_dir,
+    )
diff --git a/automation/scripts/qtb/riscv/tests/test_console.py b/automation/scripts/qtb/riscv/tests/test_console.py
new file mode 100644
index 0000000000..10169e03a8
--- /dev/null
+++ b/automation/scripts/qtb/riscv/tests/test_console.py
@@ -0,0 +1,35 @@
+# SPDX-License-Identifier: GPL-2.0-only
+"""Console string expectation tests (console-test).
+
+Boot Xen under QEMU and check its console, within the timeout.
+"""
+
+from __future__ import annotations
+
+import os
+
+import pytest
+from qemu.qtb import GuestConsoleSession
+
+from qtb.riscv.machine import RiscvTestMachine
+
+# Per expected string (seconds)
+TIMEOUT: int = int(
+    os.environ.get("TEST_TIMEOUT_OVERRIDE") or os.environ.get("TEST_TIMEOUT")
+    or 1500
+)
+
+
+def _check_console(console: GuestConsoleSession, expect: list[str]) -> None:
+    """Assert each string in `expect` is printed on console, in order."""
+    for s in expect:
+        RiscvTestMachine.expect_console(console, s, TIMEOUT)
+
+
+def _check_host_boot(machine: RiscvTestMachine) -> None:
+    _check_console(machine.get_host_console(), ["All set up"])
+
+
+@pytest.mark.parametrize("machine", [pytest.param(1, id="1pcpu")], indirect=True)
+def test_host_boot(machine):
+    _check_host_boot(machine)

-- 
2.56.1



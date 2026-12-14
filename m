Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1631A60A2605
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 11:18:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=gtz+gIvT;
	dkim=pass (1024-bit key) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=alP2nIuH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Message-ID:Date:Subject:To:From:Reply-To:Cc:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=+vwEi4TcNwyR0sngBu8G/S3+NHgujV2YWgKTLNfjq6Y=; b=gtz+gIvTqGvR4NoxD0H7UIYPCO
	vvBjevoegmA2zvqhlLSVVZLTS6L5E3AwRsVFvNjQIIHSx4bGnlVJ/V0tDwulesQ4o++U63OiGwdHT
	npuLqvdy7QX/pgn9/nsRHKz19wobmBUdgez2GgX074XzCzoEOCp4iSTug6bWDYbnCdwMTQDIgJpQS
	Y7UBXaETIUQz31Z5MGBrQq/3FQztiRw7J1NTj8qqatVQwzK0PaBXynmDd2flA3X0+iXuVxQa25IEW
	7GMd0cvtkZsuifCMlAAaYs5MnUsd/em6q0hH3O0MmX+d6fN8355bBE5jX2Q3oPrYMG9S/D3YEmXpe
	A+JaiYOQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd44a-00000007JU0-3Bu2;
	Mon, 14 Dec 2026 11:18:28 +0000
Received: from linux.microsoft.com ([13.77.154.182])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd44X-00000007JSE-3FUP
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 11:18:27 +0000
Received: from linuxonhyperv3.guj3yctzbm1etfxqx2vob5hsef.xx.internal.cloudapp.net (linux.microsoft.com [13.77.154.182])
	by linux.microsoft.com (Postfix) with ESMTPSA id 3127720B7168;
	Mon, 14 Dec 2026 03:18:17 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com 3127720B7168
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1797247097;
	bh=+vwEi4TcNwyR0sngBu8G/S3+NHgujV2YWgKTLNfjq6Y=;
	h=From:To:Subject:Date:From;
	b=alP2nIuHJcZqt4HERy8NdniMv9Sw/6efmUg46jvPGlx6m9ZBCO1FcYuM4BMQ5VGiK
	 rG/criMAv8ZKZVm+VrskmhFkBaCgHUBLEPsU/evWVs4i43Z0w56XpqNL64Ot2Czbm8
	 eQTTeIjD/8yK8/Wrr0ZTe8S3VMfA9kGa2+V3Q0GY=
From: Prasanna Kumar T S M <ptsm@linux.microsoft.com>
To: ptsm@linux.microsoft.com,
	corbet@lwn.net,
	skhan@linuxfoundation.org,
	rdunlap@infradead.org,
	catalin.marinas@arm.com,
	will@kernel.org,
	mark.rutland@arm.com,
	akpm@linux-foundation.org,
	dianders@chromium.org,
	mrungta@google.com,
	pmladek@suse.com,
	ruanjinjie@huawei.com,
	kas@kernel.org,
	vladimir.murzin@arm.com,
	fuad.tabba@linux.dev,
	zhangpengjie2@huawei.com,
	sean@starlabs.systems,
	tzungbi@kernel.org,
	tzimmermann@suse.de,
	wenst@chromium.org,
	jonathan.cameron@oss.qualcomm.com,
	suzuki.poulose@arm.com,
	aneesh.kumar@kernel.org,
	steven.price@arm.com,
	edcr1790@gmail.com,
	feng.tang@linux.alibaba.com,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	ssengar@linux.microsoft.com,
	asdesai@microsoft.com,
	tgopinath@linux.microsoft.com
Subject: [RFC PATCH 0/3] arm64: Report EL3 residency after a backtrace timeout
Date: Mon, 14 Dec 2026 03:18:14 -0800
Message-ID: <20261214111817.1971632-1-ptsm@linux.microsoft.com>
X-Mailer: git-send-email 2.43.7
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Spam-Status: No, score=-15.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_031825_845545_172F4B12 
X-CRM114-Status: GOOD (  11.85  )
X-Spam-Score: -4.4 (----)
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>

A CPU that remains in EL3 cannot answer a kernel backtrace request.
When the request times out, the requesting CPU knows which CPU did not
respond, but not whether it was executing firmware.

This series makes the existing backtrace stall-check hooks available on
arm64 without changing x86 behavior. On systems with the optional
Trusted Firmware-A (TF-A) EL3 statistics service [1], the requesting
CPU can query a nonresponding CPU without interrupting it. If the
target is still in EL3, the report includes the duration of its current
visit and the saved lower-EL PC and PSTATE. This is a snapshot at query
time, not a determination of what caused the timeout. If the service is
absent, backtrace behavior is unchanged.

Tested on arm64 QEMU by holding one CPU in a TF-A FIQ handler. The buddy
watchdog on the other CPU detected the hard lockup. After the backtrace
timed out, it reported that the target was still in EL3, about 16
seconds into its current visit.

Log:
NOTICE:  QEMU TEST: CPU1 in EL3 FIQ, SGI 8; holding for 30 s
[   11.240693] watchdog: CPU0: Watchdog detected hard LOCKUP on cpu 1
[   11.241003] Sending NMI from CPU 0 to CPUs 1:
[   21.255123] After 10 seconds, these CPUS still haven't responded to
the NMI: 1
[   21.255745] el3-stall: CPU1: still in EL3 firmware at query time,
visit #13: 15902 ms so far (ELR_EL3 0xffff8000801cf3f0, SPSR_EL3
0x400000c5)
[   21.255809] el3-stall: CPU1: 12 completed EL3 visits: <1 ms total
[   21.256174] Kernel panic - not syncing: Hard LOCKUP
(note: log starting with "NOTICE:" are from TF-A)

[1] Proposed TF-A ABI and documentation:
    https://review.trustedfirmware.org/c/TF-A/trusted-firmware-a/+/57400
    https://review.trustedfirmware.org/c/TF-A/trusted-firmware-a/+/57401

Prasanna Kumar T S M (3):
  nmi: decouple backtrace stall-check hooks from NMI_CHECK_CPU
  arm64: add NMI backtrace stall-check dispatcher
  firmware: report EL3 residency after an arm64 backtrace timeout

 .../admin-guide/lockup-watchdogs.rst          |  29 +++
 MAINTAINERS                                   |   6 +
 arch/arm64/include/asm/irq.h                  |   4 +
 arch/arm64/kernel/smp.c                       |  27 +++
 drivers/firmware/Kconfig                      |  12 ++
 drivers/firmware/Makefile                     |   1 +
 drivers/firmware/el3_stall_check.c            | 180 ++++++++++++++++++
 include/linux/nmi.h                           |   2 +-
 lib/Kconfig.debug                             |   4 +
 9 files changed, 264 insertions(+), 1 deletion(-)
 create mode 100644 drivers/firmware/el3_stall_check.c

-- 
2.49.0



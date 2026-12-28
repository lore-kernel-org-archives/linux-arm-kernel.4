Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3954606A687
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 28 Dec 2026 20:34:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OysOM8l+;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=rK2PUzkC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=CJxEDiwQdND90CFzkI6BgzDM6Ceko24nbX2FzhfQw+c=; b=OysOM8l+ilYCXDJz8oYeFfgObC
	sVPTZl6WggJT+IICTlLaHktA63kXS9IEIpVyn+/NNNfeXQe7FUjuxPmxUAO2FCkHey3uSAcnS/15t
	0OQNK1fas2F/4t3gl8a28vK6MuxJiYXT1W3VV0xeiwyEbeIspaW/Kw1oSC4fAtvkwNhFg+6GJiNzJ
	iujCUBgIeM12zPeXzBXRfCChLNkd3h4pdoxwTQROdhDPgFsqwrIlwv9+/1N/fmCndaZbshi5kPzLa
	F00PCTy4BmMNvDvhw/hiAl3enZITMu2xZUmZv9O3YSfZCTX+IFM6swIeQEDv1VyV54Gd7VWww5uaf
	m2Wf6mGw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiHQK-00000002p6P-0Cc9;
	Mon, 28 Dec 2026 20:34:28 +0000
Received: from out-215.mta0.migadu.com ([2001:41d0:1004:224b::d7])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiHQH-00000002p5T-12FW
	for linux-arm-kernel@lists.infradead.org;
	Mon, 28 Dec 2026 20:34:27 +0000
X-Envelope-To: linux-arm-kernel@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=QQZnAat8Ei4cfuF5sPwxezC0gQhfOwV35R55ujgIgik=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798490061; v=1; x=1799094861;
 b=rK2PUzkCJbaflrWJ++byCfqS/jZIUDgZEZ3b1a1OOh2+CCrd1s2EzMXCrxkdwKWh03oSt1e6
 1jRAsqK00TW5zp8kpHzZQ+qZta3Z6kIoSDckfujEBI4dHRT+Sz7Pl7lJOSSC8PrHI+i5WdNpopq
 blB663MNXtgE3Ot7ha1BYMrE=
X-Envelope-To: linux-arm-kernel@lists.infradead.org
Received: by mta12.migadu.com with ESMTPS id ecb2f04eaf8c77f6;
	Mon, 28 Dec 2026 20:34:21 +0000
X-Mizu-Trace-ID: ecb2f04eaf8c77f6
X-Migadu-Flow: FLOW_OUT
From: Atish Patra <atish.patra@linux.dev>
Subject: [PATCH v2 0/8] drivers/perf: riscv: Fix various issues reported by
 sashiko in counter delegation
Date: Mon, 28 Dec 2026 12:34:15 -0800
Message-Id: <20261228-riscv-pmu-cdeleg-fixes-v2-0-b89216655b07@meta.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAMfHMmsC/3WNzQrCMBCEX6Xs2ZVka0rx5HtIDzFZ2wX7Q1KDU
 vLuxuLV4zfDN7NB5CAc4VxtEDhJlHkqQIcK3GCnnlF8YSBFjSbdYJDoEi7jE53nB/d4lxdHNGR
 PvvWqtjVBkZfAe1Hca1d4kLjO4b3/JP1Nf5NE/yaTRoW6VcqYG3vVmsvIqz26eYQu5/wBDnxgw
 rsAAAA=
To: Atish Patra <atish.patra@linux.dev>, Anup Patel <anup@brainfault.org>, 
 Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
 Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
 Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, 
 Charlie Jenkins <thecharlesjenkins@gmail.com>
Cc: linux-riscv@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
 linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Atish Patra <atishp@meta.com>, Sashiko <sashiko-bot@kernel.org>
X-Mailer: b4 0.13.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_123425_929126_427649CD 
X-CRM114-Status: UNSURE (   6.00  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-14.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Address the issues reported by Sashiko's AI review [2-5] against the v10
counter delegation series [1] merged for v7.5-rc1 (riscv-for-linus-7.5-mw1),
as noted in [6]. Most of the issues do not affect normal operation, but
are needed for correctness/spec compliance/avoiding unintended side effects
from misconfiguration.

This v2 includes the previously posted rebase-regression fix [7] as
patch 1 as v10 was already pulled into Linus's tree. Pre-existing
SBI PMU fixes are left out intentionally and will be part of a follow-up
series.

Tested in QEMU with OpenSBI across SBI and counter delegation modes
(non-retentive idle, kdump, KVM with/without SBI PMU, SBI v2.0, and
legacy perf_user_access with/without Smcntrpmf).
RV32 changes are compile-tested only.

[1] https://lore.kernel.org/r/20261211-counter_delegation-v10-0-f1cf3eba83ab@meta.com
[2] https://lore.kernel.org/r/sashiko-outbox-263201@kernel.org
[3] https://lore.kernel.org/r/sashiko-outbox-263247@kernel.org
[4] https://lore.kernel.org/r/sashiko-outbox-263282@kernel.org
[5] https://lore.kernel.org/r/sashiko-outbox-263325@kernel.org
[6] https://lore.kernel.org/r/4ea46c9f-8b54-4d53-925a-ca541548366d@linux.dev
[7] https://lore.kernel.org/r/20261215-riscv-pmu-restore-sbi-fixes-v1-1-c4fb790358e7@meta.com

---
Changes in v2:
- Included "drivers/perf: riscv: Restore SBI PMU fixes lost in a rebase" [7]
  as patch 1, since v10 was merged into v7.5-rc1 (riscv-for-linus-7.5-mw1)
  without it.
- Addressed couple of more sashiko comments around legacy mode filtering.
- Patch 7: gate firmware events and format/firmware on SBI firmware
  counters rather than SBI PMU presence (Sashiko).
- Link to v1: https://lore.kernel.org/r/20261222-riscv-pmu-cdeleg-fixes-v1-0-180055bed085@meta.com

---
Atish Patra (8):
      drivers/perf: riscv: Restore SBI PMU fixes lost in a rebase
      drivers/perf: riscv: Fix cyclecfg and instretcfg writes for counter delegation
      drivers/perf: riscv: Fix legacy user access with counter delegation
      drivers/perf: riscv: Reject raw event codes wider than hpmevent
      drivers/perf: riscv: Fix counter state inherited across kexec/kdump
      drivers/perf: riscv: Reprogram delegated counters after suspend
      drivers/perf: riscv: Handle missing or pre-v3.0 SBI PMU with delegation
      drivers/perf: riscv: Unify counter mask lookup and fixed-counter selection

 drivers/perf/riscv_pmu_sbi.c | 343 ++++++++++++++++++++++---------------------
 1 file changed, 174 insertions(+), 169 deletions(-)
---
base-commit: 204d9a62039b78714199e4e77b03d07618af1f3e
change-id: 20261216-riscv-pmu-cdeleg-fixes-52a4d8d03a32

Best regards,
-- 
Atish Patra <atishp@meta.com>



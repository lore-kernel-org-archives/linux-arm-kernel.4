Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CA29606A689
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 13:37:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hCMG+kBa;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=HiniH4mP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=hhXLUrR3ohXRg+VyFtcZ0l1kMO1xGH0ZMokpkND00U8=; b=hCMG+kBac51xjwIFWjVlpZJ1Y4
	TVx0jBAcoxF/eW4pKa8a06O7wXl372HmeARmi8ZNALrh4KP9sL1l0GwbYH84zPonzqIs8/hUb0Jwf
	9DCz2e+aE7HYDDEp6LWKBiEiJOsvUTQDhnqGA9N/Dqa7DyJFC4JqxAZalIqZzqRnjkuDTPRVSqwae
	cSqfeV7SNk5EWWajSEtsXqjJJtDlsGSCYFfZ9HZ+sSxDSVn201bZk9ferWhsmTk7XH1S5ZslIPkCj
	zXMmcSHgxrNxgd9gIt+9VZMEgw4+K0Sm1ZlKpqs3JFgz21mNfk22eqEY9osiE/4tAv/XCx6cWO7Au
	w/TRhCcA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgMWk-0000000DWev-2C1E;
	Wed, 23 Dec 2026 13:37:12 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgMWh-0000000DWcf-1wTt
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 13:37:09 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 545AB1477;
	Wed, 23 Dec 2026 05:37:01 -0800 (PST)
Received: from e132581.arm.com (unknown [10.2.196.114])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 0A4443F85F;
	Wed, 23 Dec 2026 05:37:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1798033024; bh=Uv0q+QTrLCI6ojuGbTHVQLkUa+1sALDDV1RoHopK+iw=;
	h=From:Subject:Date:To:Cc:From;
	b=HiniH4mPSNvf6kEKgALgs4sNRejVN6WJs2+kX747JGQL/wBoopAvlLZTwNwZVzIxI
	 mEsVTqJ+V+ecDus9FsF8WTmeRATz/sJq8G9Z+ZK1LuRWKaCqLFk7vTzsdvMbD+carU
	 V46GAAk8l9lBcnHMnykXphOWeAT98mXhFXr4FfOA=
From: Leo Yan <leo.yan@arm.com>
Subject: [PATCH v4 00/20] coresight: trbe: Refactor buffer and IRQ handling
Date: Wed, 23 Dec 2026 13:36:44 +0000
Message-Id: <20261223-trbe_enable_disable_irq_handle_refactor-v4-0-584bcc1bd974@arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAGzOK2sC/5WQwW7DIBBEf8XiXFcLGGN8yn9UlbXAUiM1doJdq
 1WUf+/aOeTanmBg9WZnbmKhkmkRfXUThba85Hli0bxUIow4fVCdI2uhQLUSZFuvxdNAE/pPGmJ
 ejjOX68DDka+FEoZ1LjWgbgwk0I3VgmkX/snfh9PbO+sxLzz2cxhvan/9v8emaqh1MjYkLZ3z8
 oTl/Brms9gdNv2kKmn/TtVMNTFKZWLwQZon9f4IUuj6xU2tjzTigmsYuae+apMnAKSYAJ1F6nS
 SESy6EI1VyiQEREV+L8TjQjVTz3ntq9AGsp3lKK1vnDbOYGtiih2QbZwxyXuIUna8wv0Xkm6+v
 rQBAAA=
X-Change-ID: 20261016-trbe_enable_disable_irq_handle_refactor-0a3450f03473
To: Suzuki K Poulose <suzuki.poulose@arm.com>, 
 Mike Leach <mike.leach@arm.com>, James Clark <james.clark@linaro.org>, 
 Alexander Shishkin <alexander.shishkin@linux.intel.com>, 
 Anshuman Khandual <anshuman.khandual@arm.com>, 
 Tamas Petz <tamas.petz@arm.com>, Tamas Zsoldos <tamas.zsoldos@arm.com>, 
 Suyash Mahar <smahar@meta.com>, Amir Ayupov <aaupov@fb.com>
Cc: linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 coresight@lists.linaro.org, Leo Yan <leo.yan@arm.com>, 
 Song Liu <song@kernel.org>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798033021; l=4566;
 i=leo.yan@arm.com; s=20250604; h=from:subject:message-id;
 bh=Uv0q+QTrLCI6ojuGbTHVQLkUa+1sALDDV1RoHopK+iw=;
 b=o82mc6CNappsT4swi1yTvhhDTtVIF3gjVrBDlP/JV4bgvdVfjYQu7As1XoBbz5nJznvmmHB2O
 4N0P7GzTgjdA8RkHhyreaV6JL8DPkeM57RT5cllWhL1eRijiea3LMDy
X-Developer-Key: i=leo.yan@arm.com; a=ed25519;
 pk=k4BaDbvkCXzBFA7Nw184KHGP5thju8lKqJYIrOWxDhI=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_053707_629104_B158223B 
X-CRM114-Status: GOOD (  12.54  )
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
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series refactors TRBE interrupt handling and fixes bugs in AUX
buffer management, session teardown and error reporting.

The IRQ handler and the perf stop path share the logic for decoding
TRBSR_EL1 and accounting for trace data. This prepares the driver for
Wrap and Trigger modes.

  Patches 01-09  Buffer, session and IRQ fixes
         Fix the watermark check and snapshot alignment. Clear stale
         status and guard against late interrupts. Clean up session
         state if TRBE fails to start and report lost trace on buffer
         update errors.

         Patch 05 moves the TRBSR_EL1 clear from enable to disable and
	 relies on patch 04 to clear stale status after CPU powerdown.
	 For stable backports, apply patch 04 first.

  Patches 10-13  Session management
         Simplify erratum checks, remove redundant disables and keep
         the perf handle for the lifetime of the enabled session.

  Patches 14-18  Status decoding and trace accounting
         Decode TRBSR_EL1 on interrupts and when perf stops tracing.
         Handle faults and account for trace across a buffer wrap.

  Patches 19-20  IRQ handling
         Store the perf handle in per-CPU data. Prohibit and flush
         trace before reading TRBSR_EL1 in the IRQ handler.

Signed-off-by: Leo Yan <leo.yan@arm.com>
---
Changes in v4:
- Drop the arm64 sysreg patch as it has been merged in mainline.
- Clear TRBSR_EL1 on CPU resume even when no trace path is active.
- Add an ISB after clearing TRBSR_EL1 when disabling TRBE.
- Move the perf handle cleanup into the IRQ validation fix so that a
  late interrupt cannot access a subsequent session's sink data.
- Move the patches for TRBE enable failures and AUX truncation to
  the start of the series with the other fixes. Add Fixes tags to both.
- Link to v3: https://lore.kernel.org/r/20261217-trbe_enable_disable_irq_handle_refactor-v3-0-5dd125dcbc15@arm.com

Changes in v3:
- Use the arm64 version of patch 1, including the buffer status codes.
- Group the fixes in patches 2-7. Add snapshot padding and document
  the pending interrupt reported by Song Liu during event throttling.
- Drop the unused perf handle argument from trbe_get_fault_act().
  Clarify why WRAP is reliable despite the overwrite erratum and how
  trace accounting differs between Fill and Wrap modes.
- Pass the validated handle to the IRQ helpers and add an ISB after
  draining trace, before reading TRBSR_EL1.
- Defer the overflow restart, source restart and trace-gap reporting
  changes from v2 (patches 19, 20, 22 and 23).
- Link to v2: https://lore.kernel.org/r/20261016-trbe_enable_disable_irq_handle_refactor-v2-0-3f57cf3199b1@arm.com

---
Leo Yan (20):
      coresight: trbe: Make watermark range check overflow safe in __trbe_normal_offset()
      coresight: trbe: Pad snapshot buffers
      coresight: trbe: Clear stale external abort status
      coresight: trbe: Clear buffer status on CPU resume
      coresight: trbe: Clear pending interrupts when disabling TRBE
      coresight: trbe: Check the buffer association before IRQ validation
      coresight: trbe: Validate perf handle before using sink data
      coresight: trbe: Avoid stale session state on enable failure
      coresight: trbe: Report truncated trace on buffer update errors
      coresight: trbe: Use helpers for checking errata
      coresight: trbe: Drop redundant disable from enable path
      coresight: trbe: Drop redundant disables
      coresight: trbe: Keep the perf handle for the enabled session
      coresight: trbe: Decode TRBSR status codes
      coresight: trbe: Simplify wrap status handling
      coresight: trbe: Treat access not allowed stops as fatal
      coresight: trbe: Always classify TRBSR when updating buffer
      coresight: trbe: Calculate trace size across buffer wrap
      coresight: trbe: Keep the perf handle in per-CPU data
      coresight: trbe: Read TRBSR after prohibiting and flushing trace

 drivers/hwtracing/coresight/coresight-core.c |  15 +
 drivers/hwtracing/coresight/coresight-trbe.c | 407 +++++++++++++++++----------
 drivers/hwtracing/coresight/coresight-trbe.h |   8 -
 include/linux/coresight.h                    |   1 +
 4 files changed, 268 insertions(+), 163 deletions(-)
---
base-commit: c6ce787f576b493595a65dfd80e74955fbb0d118
change-id: 20261016-trbe_enable_disable_irq_handle_refactor-0a3450f03473
prerequisite-patch-id: 6fbe00aedf0a97ae83f1d07a9cd57225fa0aa2eb

Best regards,
-- 
Leo Yan <leo.yan@arm.com>



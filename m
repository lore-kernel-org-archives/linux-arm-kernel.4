Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14EA860A380F
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 16:03:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ulQ58x7N;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=CDFjmhqm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=dmfLPm7aJ0awd8/19EEDoIYuiC7EBd5VcnKbDBnEAIc=; b=ulQ58x7Nw8/xaddHhyVYzocYlz
	bNF77itK/nvYx5n5uJr0NW096UT0DhpBzJixPdI/jZ5UKsym8vZCVZh8PxvwHzXuprJjpgs3lqBKv
	+PpY9EK5nQBzGIhc3All3jJVndCKXpuX4y37jFojBg55u8Q9jcNCnPZGB/NmerNdO3WtVF4URGcTs
	CM7VwDzPFZAULffegZBe7W43Zi0sd52fAjBqRoUsEyATz30NbpKEC3+uydhKgbuKK+4cxMgbXYgLx
	ny24VWqGstRRKm+mK/ZwTzvIYZM3OBDHkpEfd8HdRxY4neBx53IO6b1Yoi6taJJJW7dFyttI3fVm/
	CUyWVSww==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeDwY-0000000HHLU-07ff;
	Thu, 17 Dec 2026 16:02:58 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeDwV-0000000HHKp-0juy
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 16:02:56 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 02C9B143D;
	Thu, 17 Dec 2026 08:02:51 -0800 (PST)
Received: from e132581.arm.com (unknown [10.2.196.114])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 8FF9A3F632;
	Thu, 17 Dec 2026 08:02:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797523373; bh=mXjFg4DcF1CSZsd1HQh02XGsey67ewGOXILsLbFQQIs=;
	h=From:Subject:Date:To:Cc:From;
	b=CDFjmhqm5P1SHMgZ+wO42toWHpmduzfuFY9UwHKvwORdUrYXVc4yNpG9yBnyzEzl0
	 h64HiAgkcW6neqbblRhz4k/j9geaZybLx7S3vqvgCIkjDHd2dCiLT/sQLL2uALvuvw
	 Ej57ZkLO03SsRHWsGPkRPTlbXVprSiBZrRSR72YE=
From: Leo Yan <leo.yan@arm.com>
Subject: [PATCH v3 00/20] coresight: trbe: Refactor buffer and IRQ handling
Date: Thu, 17 Dec 2026 16:02:39 +0000
Message-Id: <20261217-trbe_enable_disable_irq_handle_refactor-v3-0-5dd125dcbc15@arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAJ8HJGsC/5WPTY7CMAyFr1JlTVDSNEnDinsgVOXHAUu0haRTz
 Qhx9zHlBKzsZz+/T36yCgWhskPzZAVWrDhPJNSuYfHqpwtwTKRZK1ojhTR8KQEGmHy4wZCwbhX
 LYyBzorZA9nGZCxdedVpkoTqrGKXdaYO/G+l0Jn3FSra/Dby27+n3jLXlgqusbcxKOhfk0ZdxH
 +eRnV8fZIHHD/20fLgs+Aqc9iMuhyaaCLa3dG5C55R22hudcuoF2M5pnUMQScqewl7/4d6OPyg
 BAAA=
X-Change-ID: 20261016-trbe_enable_disable_irq_handle_refactor-0a3450f03473
To: Suzuki K Poulose <suzuki.poulose@arm.com>, 
 Mike Leach <mike.leach@arm.com>, James Clark <james.clark@linaro.org>, 
 Alexander Shishkin <alexander.shishkin@linux.intel.com>, 
 Anshuman Khandual <anshuman.khandual@arm.com>, 
 Tamas Petz <tamas.petz@arm.com>, Tamas Zsoldos <tamas.zsoldos@arm.com>, 
 Suyash Mahar <smahar@meta.com>, Amir Ayupov <aaupov@fb.com>
Cc: linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 coresight@lists.linaro.org, Leo Yan <leo.yan@arm.com>, 
 Will Deacon <will@kernel.org>, Song Liu <song@kernel.org>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797523371; l=3819;
 i=leo.yan@arm.com; s=20250604; h=from:subject:message-id;
 bh=mXjFg4DcF1CSZsd1HQh02XGsey67ewGOXILsLbFQQIs=;
 b=zlcE7uQWGoctZbjJy5sRoKSUllOWRbs4VYo69MzuxfidRgTeGVrYqJyM0Ppdd0Bcrpn9t5nSp
 OrnrWYogKY8B+fK3sBG5h2mTs6ABw6qje3VWO7beZsEPVtW0GMc9ABq
X-Developer-Key: i=leo.yan@arm.com; a=ed25519;
 pk=k4BaDbvkCXzBFA7Nw184KHGP5thju8lKqJYIrOWxDhI=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_080255_309685_264C046B 
X-CRM114-Status: UNSURE (   9.44  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series refactors TRBE interrupt handling and fixes bugs in AUX
buffer management, session teardown and error reporting.

The IRQ handler and the perf stop path now use the same logic to
decode TRBSR_EL1 and account for trace data. This lays the groundwork
for adding support for Wrap and Trigger modes.

  Patch 01       arm64 prerequisite
         Define the TRBSR_EL1 event classes and buffer status codes.
         The arm64 tree already carries this patch.

  Patches 02-07  Buffer and IRQ fixes
         Avoid overflow in the watermark check, align snapshot buffers,
         clear stale status and guard against late interrupts.

  Patches 08-12  Session management
         Simplify erratum checks, remove redundant disables and bind
         the perf handle to the sink from successful enable to disable.

  Patches 13-18  Status decoding and trace accounting
         Decode TRBSR_EL1 on interrupts and when perf stops tracing.
         Report truncation on errors and prepare the trace size
         calculation for Wrap mode.

  Patches 19-20  IRQ handling
         Store the handle in per-CPU data. Prohibit and flush trace
         before reading TRBSR_EL1 in the IRQ handler.

Signed-off-by: Leo Yan <leo.yan@arm.com>
---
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
      arm64/sysreg: Define TRBSR_EL1.EC event classes
      coresight: trbe: Make watermark range check overflow safe in __trbe_normal_offset()
      coresight: trbe: Pad snapshot buffers
      coresight: trbe: Clear stale external abort status
      coresight: trbe: Clear pending interrupts when disabling TRBE
      coresight: trbe: Check the buffer association before IRQ validation
      coresight: trbe: Validate perf handle before using sink data
      coresight: trbe: Use helpers for checking errata
      coresight: trbe: Drop redundant disable from enable path
      coresight: trbe: Publish the session after successful enable
      coresight: trbe: Drop redundant disables
      coresight: trbe: Assign the perf handle in enable and disable
      coresight: trbe: Decode TRBSR status codes
      coresight: trbe: Simplify wrap status handling
      coresight: trbe: Treat access not allowed stops as fatal
      coresight: trbe: Report truncated trace on buffer update errors
      coresight: trbe: Always classify TRBSR when updating buffer
      coresight: trbe: Calculate trace size across buffer wrap
      coresight: trbe: Keep the perf handle in per-CPU data
      coresight: trbe: Read TRBSR after prohibiting and flushing trace

 arch/arm64/include/asm/sysreg.h              |   7 +
 arch/arm64/tools/sysreg                      |   8 +-
 drivers/hwtracing/coresight/coresight-trbe.c | 393 ++++++++++++++++-----------
 drivers/hwtracing/coresight/coresight-trbe.h |   8 -
 4 files changed, 253 insertions(+), 163 deletions(-)
---
base-commit: c6ce787f576b493595a65dfd80e74955fbb0d118
change-id: 20261016-trbe_enable_disable_irq_handle_refactor-0a3450f03473

Best regards,
-- 
Leo Yan <leo.yan@arm.com>



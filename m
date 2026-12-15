Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0A56606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 13:22:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MnMdP692;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=WcvwyoP5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:Mime-Version:Date:Reply-To:Content-Transfer-Encoding:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=ykzj8O7bKpvNYiaiQsLHdO3xZ4nT82iKN46jSw/lkfg=; b=MnMdP692aDLCMPWvme14nV2HJ1
	UJIW66x791uIC6qmLjsRtFALRyi/C92Zs0creB3ve5uLLAQPuUNZpUD1GPsvWd5Zop/lGWlOj1ahQ
	aljsKsc7cBrechgTh2a2aySSttg26S1TYS0SplMHMN8gB8XOyUB1Oy0dW1frHrbyQl7ls4R0RySgd
	HU9b+GcK2btEJhDPulxqz/UzZAYG1fWxGCoGWMHx5evonUaVVYJ/z3x87RHcBIn/JTI0jYE8IiPWX
	cMGtFvCK1OMeO9vzYIQAYQ5JChyJEQEbDv9gfDPCKbAhrZvMUBwnPaugeYKEyDnVaWiK6RqqA7pYI
	qtg6NwOQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdSUJ-0000000Ac5N-2WQk;
	Tue, 15 Dec 2026 13:22:39 +0000
Received: from mail-pg1-x546.google.com ([2607:f8b0:4864:20::546])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdSUH-0000000Ac3h-0wzd
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 13:22:38 +0000
Received: by mail-pg1-x546.google.com with SMTP id 41be03b00d2f7-cdd97f89731so443337a12.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 05:22:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797340955; x=1797945755; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ykzj8O7bKpvNYiaiQsLHdO3xZ4nT82iKN46jSw/lkfg=;
        b=WcvwyoP5Pc338KHzec36aEZ4oDLzkycFDvmNvuXZYKFTzG0ghwq7sqLkEKEIng8M0f
         BzwvWbcC3+kvZPPMukEHZKQl2Rk4uDcvQTacOrjshEcmcGM4GQLVlSiSqXrmbzyXDKvT
         L4Dd49RdcxDcBg6axdcid5OKsILvJlZb6Er+4pJjrHFY/YtYQTJ9VYfA5ui528WZVyPE
         u9LdYsbsZFXd/nULHIq7fBWdJlKOZedVGmLCdVDoxMvA/qAmtPrRT4XoYOjzWCQWRTf1
         mFTIngjdPDi311rgHXjzRDPHf8svSpuXYEBdsTzauF1BR/la+fj/5Ra63nZHNsGQY96T
         Nb9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797340955; x=1797945755;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ykzj8O7bKpvNYiaiQsLHdO3xZ4nT82iKN46jSw/lkfg=;
        b=rwBpRht3wSGkXZnqkI2DEUaOub46wdaEeIM3VNfn7APcbUuzHuxs1LmRf09kPCsDju
         5/ACEJMyaNHeARCQDWmm01VRXCpl6tI3+Q+tXvmMgguEWYRDztOX+4WPANS9WqEe85o7
         nWLnyMYZJOzBD1VVGPFuIsZmupED4wQ5PcX/ZJH9FqhO71WV4nW5aUKf3R/UQgJQVGQ9
         MYqFKo0gFCbt/nQ+GLzYiJ/KpD4CBu88BB0QZdqKPM139jdpi5+prxcHoRhvGdS7LVfY
         6OKzaNs+2IM+QUwePiV9F7JyV0lK1QP1GqD59BIegmsa+TSZm2u9VYw2U6Jeg/fySa/X
         s2GA==
X-Forwarded-Encrypted: i=1; AL+hErHC6jyCpLGnjUbZlpquhZ87b3oRhBT+KtmMPIBZIIX7AADBRrZt0aYIF2pgu9HUxBAfDesAQd1+8zi7xuapemfC@lists.infradead.org
X-Gm-Message-State: AB4q+uHBVWluMmoBLlLybcxqHnuXWo4aFkREopdIaaaz83zFGrqNFDp2
	Iz8UQiyawvjKCy8MuPwEklQMSPvOEm3dpmbmEOGeN8R9XELq20YoFafRkuSbYF/DC//FxKxw4QQ
	H30NtUC4R3GZO91znHGrx/Q==
X-Received: from pgvc25.prod.google.com ([2002:a65:6199:0:b0:ce1:cd5c:2b87])
 (user=ericchancf job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a20:4309:b0:3e2:28f0:b360 with SMTP id adf61e73a8af0-426df0d17f9mr1809441637.0.1797340955116;
 Tue, 15 Dec 2026 05:22:35 -0800 (PST)
Date: Tue, 15 Dec 2026 13:22:30 +0000
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261215132233.3017967-1-ericchancf@google.com>
Subject: [PATCH v2 0/3] coresight: tmc: Add Embedded Trace Streamer (ETS) support
From: Eric Chan <ericchancf@google.com>
To: Suzuki K Poulose <suzuki.poulose@arm.com>, Mike Leach <mike.leach@arm.com>, 
	James Clark <james.clark@linaro.org>, Leo Yan <leo.yan@arm.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>
Cc: Alexander Shishkin <alexander.shishkin@linux.intel.com>, 
	Mathieu Poirier <mathieu.poirier@linaro.org>, coresight@lists.linaro.org, 
	linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Eric Chan <ericchancf@google.com>
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_052237_267368_BA49F2C5 
X-CRM114-Status: GOOD (  11.92  )
X-Spam-Score: -9.5 (---------)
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
X-Spam-Status: No, score=-23.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series adds support for the Embedded Trace Streamer (ETS)
configuration of the Arm CoreSight Trace Memory Controller (TMC,
DEVID[7:6] = 0b11).

Unlike ETB, ETF, and ETR, ETS has no internal SRAM or system memory
buffer; it formats incoming ATB trace data and streams it directly to an
external output port (such as a USB trace bridge).

- Patch 1 documents the ETS configuration in the existing
  arm,coresight-tmc DT binding (no schema change).
- Patch 2 extracts the common TMC sink enable sequence (TMC_FFCR,
  TMC_TRG, tmc_enable_hw()) into tmc_enable_hw_sink() in
  coresight-tmc-core.c.
- Patch 3 adds ETS sink support in coresight-tmc (sysfs mode, no
  miscdev, omitting buffer_size) using tmc_enable_hw_sink().

Changes in v2 (thanks to James Clark for the review):
- Extract the common TMC_FFCR / TMC_TRG / tmc_enable_hw() sequence from
  ETB, ETR, and ETS into tmc_enable_hw_sink() in coresight-tmc-core.c
  (new Patch 2/3).
- Use guard()/scoped_guard(raw_spinlock_irqsave) in
  tmc_enable_ets_sink_sysfs() and tmc_disable_ets_sink() to avoid goto
  and manual unlocks.
- Fold buffer size and max_burst_size initialization into the existing
  switch (drvdata->config_type) in __tmc_probe(), and generalize the
  buffer_size ABI doc description from TMC-ETR to TMC.
- Keep tmc_shutdown() matching the existing ETR pattern as discussed on v1.

v1: https://lore.kernel.org/all/20261211191316.1122535-1-ericchancf@google.com/

Eric Chan (3):
  dt-bindings: arm: coresight-tmc: Document ETS configuration
  coresight: tmc: Extract common sink enable helper
  coresight: tmc: Add support for Embedded Trace Streamer (ETS)

 .../testing/sysfs-bus-coresight-devices-tmc   |   3 +-
 .../bindings/arm/arm,coresight-tmc.yaml       |   5 +-
 drivers/hwtracing/coresight/Makefile          |   2 +-
 .../hwtracing/coresight/coresight-tmc-core.c  |  55 ++++++-
 .../hwtracing/coresight/coresight-tmc-etf.c   |  10 +-
 .../hwtracing/coresight/coresight-tmc-etr.c   |  11 +-
 .../hwtracing/coresight/coresight-tmc-ets.c   | 141 ++++++++++++++++++
 drivers/hwtracing/coresight/coresight-tmc.h   |   6 +
 8 files changed, 205 insertions(+), 28 deletions(-)
 create mode 100644 drivers/hwtracing/coresight/coresight-tmc-ets.c

-- 
2.56.1.987.g2ec0ab4260-goog



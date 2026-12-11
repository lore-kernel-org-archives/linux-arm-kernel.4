Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6239606A6A4
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 19:13:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3+G+Zlq1;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=puo1tJSk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:Mime-Version:Date:Reply-To:Content-Transfer-Encoding:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=K917mvtMSd8M5Kf17xgp8vHsrHBFinHDJ6NEV6NnLOE=; b=3+G+Zlq1olNY1W1lyRhKyb2z86
	8oTtyk/0kaTw9NE1BClHDSKlDovnjzpkFDsA+mmvuXPU9E+sIGcV3UE2wy4IYVjfHLIpMAQZVwIcc
	khFJYZVty2tfuAbndgT6sfRqDfDfIswqi/VaYx1LOLVQRtepwm6IIRDodVRBYI/YTe6x60Q9CX3bA
	679OGvd2hNNVnp7D0Uu3JXuaOWtfcfeR39EdNcDIZcSYdpvBL5SQShorocsw6iXLNmGUzQ9IcHINi
	qjyZ+ugZ7/iyXvsoGwl9vMnW1UFP+LoWS+dTq+H8OMHQwWkDZWB/ms6V0dn6lrEGEbOLopEC35e1h
	95KO3awg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc63R-00000001lWI-0RyN;
	Fri, 11 Dec 2026 19:13:17 +0000
Received: from mail-pg1-x545.google.com ([2607:f8b0:4864:20::545])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc63O-00000001lVK-24Vh
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 19:13:15 +0000
Received: by mail-pg1-x545.google.com with SMTP id 41be03b00d2f7-ce1655b89d2so790242a12.0
        for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 11:13:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797016393; x=1797621193; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=K917mvtMSd8M5Kf17xgp8vHsrHBFinHDJ6NEV6NnLOE=;
        b=puo1tJSk4ZfhN2GqFxSxi5IM+7QsvNghGAxO75y3TXUp00vidKJCsOi5DHQSqmaDNO
         F2+DHVFyQVY8LW5UHIhubDA6Juc4u3GjC8duDelosawAzP1On8FXpgUjutttKUpfk+F7
         go/N6RIdLa5bWB5mYEuSla375F6ARnVrGdzVMxr0aNVR6Jnt/ihuC6uImIT1T5jCHx3G
         SgdTFdk/56zau+f0nQjYrsX+rDaCQPnY2vsHS2nhWmsazZ7r3UGORjav3U0q90gIzlr6
         1NGKW268cWW9mC2km0rcbwr6HBOgFR94+BHoyMqc9EUEBz8H3x9FuOQ5uexDDe24VPkD
         /7Hw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797016393; x=1797621193;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=K917mvtMSd8M5Kf17xgp8vHsrHBFinHDJ6NEV6NnLOE=;
        b=MY2i/0PA2IXZaVC8c172EO47bPRL/oi0DNbjGW4ukTqnBz25R6YNpsykKb+GvAATLW
         hGwcoeruBa1DF0gzUov7gbHXByW9qzQo6wPRO3QTrbOy2BK4MGCHFYosVZESAiYDH7Y0
         wobGs8TW7n5pfnsHGHMiuOpwtb35CgAye+kMWhZIAdcKzFFNXjCunfac/oq0nG19WzeM
         Svu3oHDQ9YdbBXAY4cX4xAc7hLBe3IZys5Kbz9QQxcjz0iN/Po1uhnBUeD8iVN2BPkxM
         26qXESq+VG1jqrbq1KtgOr9XGHuy9Pef4Z7lhD5+dk1rGTjpsEj+uKGimMJqKajPSbtV
         Efjg==
X-Forwarded-Encrypted: i=1; AL+hErFqm4MdO+x6RvrIHrwnQzWySBXw5txNJquJwscxg0rQ50SZ8cfu1soONS9DZS/b572ysBnHyZWDnadBG50lylmQ@lists.infradead.org
X-Gm-Message-State: APuU4Z8mqyn7TKiHHOMBMPpEOMgM7HwLk9ZndzPJ2txrRZwZZ+jMHZD1
	dwry7vCXpzr2z6den14yvKyfUi6ZFRMfRHxKOo/uG06ZZ5g5x3VvrzTM5VEn0Uz/OZNsWVVxdTB
	LlWJx/EE5ET68kLxyotvW7Q==
X-Received: from pggo10-n2.prod.google.com ([2002:a05:6a02:828a:20b0:ce1:403b:b757])
 (user=ericchancf job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a20:a11a:b0:414:2f28:b3ad with SMTP id adf61e73a8af0-41f3248963amr3656273637.55.1797016392888;
 Fri, 11 Dec 2026 11:13:12 -0800 (PST)
Date: Fri, 11 Dec 2026 19:13:09 +0000
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261211191311.1121886-1-ericchancf@google.com>
Subject: [PATCH 0/2] coresight: tmc: Support stopping trace capture in ETF
 link mode
From: Eric Chan <ericchancf@google.com>
To: Suzuki K Poulose <suzuki.poulose@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>
Cc: Mike Leach <mike.leach@arm.com>, James Clark <james.clark@linaro.org>, 
	Leo Yan <leo.yan@arm.com>, coresight@lists.linaro.org, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	Eric Chan <ericchancf@google.com>
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_111314_534334_36AF0973 
X-CRM114-Status: UNSURE (   9.19  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-22.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The stop_on_flush sysfs attribute was originally introduced to stop a
TMC sink on a CTI flush during a kernel panic so the crash trace is not
overwritten (see Documentation/trace/coresight/panic.rst).

This series extends stop_on_flush to ETF hardware FIFO (link) mode and
exposes the LBUFLEVEL register under mgmt/ to support trace bandwidth
and bottleneck diagnostics:

- Link mode (hardware FIFO):
  In a multi-level ETF topology, routing a sink-full or CTI trigger to
  FLUSHIN stops upstream link ETFs and preserves their latched fill
  levels in LBUFLEVEL. Comparing LBUFLEVEL across ETFs shows which FIFO
  reached 100% first (the bottleneck) versus upstream ETFs that only
  reached a lower fill level.

- Sink mode (circular buffer):
  Stopping capture on buffer full with a known buffer_size and trigger
  or timestamp interval lets users estimate average trace packet
  throughput up to overflow.

Patch 1 honors drvdata->stop_on_flush in __tmc_etf_enable_hw() by
setting TMC_FFCR_FON_FLIN and TMC_FFCR_STOP_ON_FLUSH (leaving the
default FFCR unchanged when stop_on_flush is 0). Patch 2 exposes
mgmt/lbuflevel (with CS_UNLOCK/CS_LOCK as required by the TMC TRM) and
documents the new ABI entry.

Eric Chan (2):
  coresight: tmc: Support stop_on_flush in ETF link mode
  coresight: tmc: Expose LBUFLEVEL in mgmt sysfs

 .../testing/sysfs-bus-coresight-devices-tmc   | 13 ++++++++
 .../hwtracing/coresight/coresight-tmc-core.c  | 30 +++++++++++++++++++
 .../hwtracing/coresight/coresight-tmc-etf.c   | 15 ++++++++--
 3 files changed, 56 insertions(+), 2 deletions(-)


base-commit: b3b75d4f18c4fe2f2be3cb718095483d46330808
-- 
2.56.1.987.g2ec0ab4260-goog



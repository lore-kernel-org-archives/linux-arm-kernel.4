Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADDA5606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 19:13:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=aCpwlLpo;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ZnGEznws
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:Mime-Version:Date:Reply-To:Content-Transfer-Encoding:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=/qwAkVlt+WfQWGqpBD9qoMOystsv6nzrplz6qv2UTi4=; b=aCpwlLponOAvqk3TDRYgPV9K29
	9pVUmS2lyNRS2z+H9XkHnoKo820Qu6YCgPIjoR5NHkSl6gacOFcRFC5AJlciNXc/efbRFR2XSIB3Y
	fWuZ4M2OnbGkBn+UQPILEePUuHLiw0finMFVUMLvsG9HCBZnaGTF1UrAFFFDoNqZCVegzFWVtNSV1
	RcunlyNgc+6YS9iDDxUoLk2BweX6JlBYM2NmVPeu9GHqS/wN/8gnzg4kUC/TwFuWpoCNV5yG5xYQR
	xPOCfgpgBnCrMbvbmv/Lb2u+U8Fb6sOBWKtgMm4eFME7GkpHobj9T03iRuH3W3PNX7+cafG3R7y5T
	MPsMRL3g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc63e-00000001lg6-2cwb;
	Fri, 11 Dec 2026 19:13:30 +0000
Received: from mail-dy1-x1348.google.com ([2607:f8b0:4864:20::1348])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc63U-00000001lXc-0WgN
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 19:13:22 +0000
Received: by mail-dy1-x1348.google.com with SMTP id 5a478bee46e88-38531c1a566so3412540eec.1
        for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 11:13:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797016399; x=1797621199; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/qwAkVlt+WfQWGqpBD9qoMOystsv6nzrplz6qv2UTi4=;
        b=ZnGEznws31mvh62Y6ZCHymBg5rnGF9rxbKS+8DED2bGlCbUvGmMfI6t0LPtMKLzeg5
         m0bE7n2oARcU++wQDYmA/kTXIUX8Yzk6L6UzN7UaFmv0ZhGI7kz4fABQtd80AyxsWvZ7
         QNNwSfYlL7C9nvrINV+7lJNBJcH366aB+YoHOK9g+Xs+RbsTv6VNfUDMr5gGo9YWET0+
         9WKZKeF5qtw3iC8HHSNyVZSZBnFLhOHApnPuCAGO642B01/pk20SwBau9oIzCnz6pvWU
         7oOSj5bUQRmtQbVnypOi/h07NW7lDplTi1xyJ3ICeAJjhKkMaXarCYIipEBgBWkOnj0h
         /T2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797016399; x=1797621199;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/qwAkVlt+WfQWGqpBD9qoMOystsv6nzrplz6qv2UTi4=;
        b=N16ZRszI3lSDTg/PJrsv0d8yHh1A68TTT/IXMH+MFR9wGZLyrXWhPRHHg6lPHg/mM2
         2rXn8kpK388MpFv4jJgcs0WFNGzcTQLr8CmQdXmX6tWYX7AKQD03DOqXuPtwkSv4Ve2o
         lARfcTevI7O3Wn6RFnYGgQhRFFv7mOIJZPe68Y13qudV839uWhdGE3ArkiLK6QEwA73N
         adxvBLlbRJGQd7cxI4JyPH4dmOmJNY+0x24Tu61U1hUrCa7RKuvuhWRm3Xfizuhsede2
         eQ0IYGcDOcN5iaVu7srNZ9e2TX2T7Il7YQ7I9wY5WzD4olL4KUgYMmoYIKc6r5L3zHv8
         RUgQ==
X-Forwarded-Encrypted: i=1; AL+hErFZOymrxoHPToMoRsb+dmK62YC3cJ/jojq7W9wEqBAem0UHOIpIueDH20KAqNirBuuMFB44l4dCjdqpb9QCE7Er@lists.infradead.org
X-Gm-Message-State: AB4q+uFha9kxFfcJ9qDojwFsX7g5UTdQtR6SsObX5L59me7NC+7JoKyS
	DR3mLQiXnTInPxU6RMdZT4iqRfFvAmaNHeQcx/XyrhpT1GL4tgRrVqd9s+Df/nlGSlVezMCSQek
	JJiZs1pojNl1SHfFmEbbm6Q==
X-Received: from dlgy19-n1.prod.google.com ([2002:a05:7023:c9d3:10b0:1b5:d4a9:9c68])
 (user=ericchancf job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:7300:510:b0:385:c28b:a4d5 with SMTP id 5a478bee46e88-389e35db517mr3903786eec.17.1797016398283;
 Fri, 11 Dec 2026 11:13:18 -0800 (PST)
Date: Fri, 11 Dec 2026 19:13:14 +0000
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261211191316.1122535-1-ericchancf@google.com>
Subject: [PATCH 0/2] coresight: tmc: Add Embedded Trace Streamer (ETS) support
From: Eric Chan <ericchancf@google.com>
To: Suzuki K Poulose <suzuki.poulose@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>
Cc: Mike Leach <mike.leach@arm.com>, James Clark <james.clark@linaro.org>, 
	Leo Yan <leo.yan@arm.com>, coresight@lists.linaro.org, 
	linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Eric Chan <ericchancf@google.com>
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_111320_213356_C7BF9A83 
X-CRM114-Status: GOOD (  10.69  )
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

This series adds support for the Embedded Trace Streamer (ETS)
configuration of the Arm CoreSight Trace Memory Controller (TMC).

Unlike ETB, ETF, and ETR, ETS has no internal SRAM or system memory
buffer; it formats incoming ATB trace data and streams it directly to an
external output port (such as a USB trace bridge).

Patch 1 documents the ETS configuration in the existing arm,coresight-tmc
DT binding. Patch 2 adds ETS support to the coresight-tmc driver
(coresight-tmc-ets.c) and updates the TMC sysfs ABI documentation.

Eric Chan (2):
  dt-bindings: arm: coresight-tmc: Document ETS configuration
  coresight: tmc: Add support for Embedded Trace Streamer (ETS)

 .../testing/sysfs-bus-coresight-devices-tmc   |   3 +-
 .../bindings/arm/arm,coresight-tmc.yaml       |   5 +-
 drivers/hwtracing/coresight/Makefile          |   2 +-
 .../hwtracing/coresight/coresight-tmc-core.c  |  41 ++++-
 .../hwtracing/coresight/coresight-tmc-ets.c   | 157 ++++++++++++++++++
 drivers/hwtracing/coresight/coresight-tmc.h   |   4 +
 6 files changed, 202 insertions(+), 10 deletions(-)
 create mode 100644 drivers/hwtracing/coresight/coresight-tmc-ets.c


base-commit: b3b75d4f18c4fe2f2be3cb718095483d46330808
-- 
2.56.1.987.g2ec0ab4260-goog



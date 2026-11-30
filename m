Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47070606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 12:51:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=N9hXRcxl;
	dkim=temperror header.d=mobileye.com header.i=@mobileye.com header.a=rsa-sha256 header.s=MoEyIP header.b=c76kywHq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=KHh2YS8GHYJJDyhCGrUh+QdmQdE1h95AIYfygU+2l7o=; b=N9hXRcxl+LyJlgrWqDG0xa3kPb
	sEx1Mc2uidrbCGNdcsKS081AX5wd0cYZx3flA8IaowIJ0GIqrxN78kOqVuEnIKIIwNBE2IXaGkYzi
	eQQ/rNVRgg9O1A0vrorT8K6FLSkP0p9xXZpN0Bmb9AxRJ74l+jGvMf479eEhtVe8UpyVqiCKP+DDL
	qesOVlTT8BdaZ3HMM8dQ5wclH/78La1dEiM9YEDLefByyNasCtHdcLUwkCYmbgtrkUeE6eDrL1oi1
	z9gp//jf41Ip7sWAblORi6B84ulWJJX5pfjEdgSuDKkwiipzew5Ghv31dIGSBkExZTc7wy7KkS2eC
	c32RRQLw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY0r5-00000004Xmi-47fg;
	Mon, 30 Nov 2026 12:51:40 +0000
Received: from esa3.hc555-34.eu.iphmx.com ([207.54.77.50])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY0r2-00000004Xl6-2XD3
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 12:51:39 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=mobileye.com; i=@mobileye.com; q=dns/txt; s=MoEyIP;
  t=1796043096; x=1827579096;
  h=from:subject:date:message-id:mime-version:
   content-transfer-encoding:to:cc;
  bh=+SuKYt8//Rj8x61dxg5PU1mDFpHnFBXXwQReFWLHnhU=;
  b=c76kywHqipsJV2VM1sML4yJq1dlsfYD4JstSjVsuHONFWMtfQO50NGZr
   NE9J9FjCs8upE38zoVKxXndfqa/8ka29+R4Mb6k5xDpuEFyTxiNd0/IDy
   bAewovTl2DisxnJ+BP9b6rQP23ftIwLipRAEQx2Vb0KqIeYFxZERNgOXp
   tb5BVWCoRvcpnj91TAck065dBDcx2M/qjUapmeKvqWXRuKza7Ugw9mtdm
   LmfDTK5CDA/5mQcttBi6DcVI2XpVT0FQvlyB7uSqoNo6wWn4wBoCqEe40
   c2eXIz00GEU4mbhOvxtKt1As1XP6IiWOZfmiqg4Us88/zF+eAqd3USgn3
   w==;
X-CSE-ConnectionGUID: 0toOlNhlSvatwQeS9uCJSQ==
X-CSE-MsgGUID: z3byJYJZS0u0Z8aDKNdfxw==
X-Amp-Result: SKIPPED(no attachment in message)
X-Amp-File-Uploaded: False
Received: from unknown (HELO ces04_data.me-crop.lan) ([146.255.191.134])
  by esa3.hc555-34.eu.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 14:51:32 +0200
X-CSE-ConnectionGUID: 8mo3wV4cRgKcrzIgvOhAaA==
X-CSE-MsgGUID: SMcMtal2SaebO88pthyZMA==
Received: from unknown (HELO epgd071.me-corp.lan) ([10.154.54.3])
  by ces04_data.me-crop.lan with SMTP; 30 Nov 2026 15:00:00 +0200
Received: by epgd071.me-corp.lan (sSMTP sendmail emulation); Mon, 30 Nov 2026 14:51:31 +0200
From: Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>
Subject: [PATCH 0/6] perf: PMU for Arteris FlexNoC
Date: Mon, 30 Nov 2026 14:51:08 +0200
Message-Id: <20261130-flexnoc-pmu-v1-0-76c1ecf6f188@mobileye.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAD1xDWsC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDQyNj3bSc1Iq8/GTdgtxS3SSLRLOUVNM0o5RUEyWgjoKi1LTMCrBp0bE
 QfnFpUlZqcgnICKXaWgAJe+tnbwAAAA==
X-Change-ID: 20261123-flexnoc-pmu-b8a6de5f2de4
To: Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Jonathan Corbet <corbet@lwn.net>, 
 Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, 
 =?utf-8?q?Beno=C3=AEt_Monin?= <benoit.monin@bootlin.com>, 
 Gregory CLEMENT <gregory.clement@bootlin.com>, 
 =?utf-8?q?Th=C3=A9o_Lebrun?= <theo.lebrun@bootlin.com>, 
 Thomas Bogendoerfer <tsbogend@alpha.franken.de>
Cc: linux-arm-kernel@lists.infradead.org, linux-perf-users@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-doc@vger.kernel.org, linux-mips@vger.kernel.org, 
 Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>
X-Mailer: b4 0.16.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_045137_082078_A82AC508 
X-CRM114-Status: GOOD (  11.77  )
X-Spam-Score: -4.0 (----)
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Arteris FlexNoC interconnects include packet probe units with statistics
counters for observing NoC traffic. Counters are one-shot (no wrap-around
or interrupt) and saturate at all ones (-1), with optional pairing to chain
two counters for double width.

Patch 1 adds the "arteris" Device Tree vendor prefix.
Patch 2 adds the Device Tree binding for Arteris FlexNoC interconnects.
Patch 3 adds the packet probe perf PMU driver and admin-guide
  documentation covering the perf interface, events, and packet filters.
Patch 4 adds a MAINTAINERS entry for the binding, driver, and docs.
Patch 5 adds FlexNoC interconnect nodes for the Mobileye EyeQ6H SoC.
Patch 6 enables CONFIG_PERF_EVENTS and builds CONFIG_ARTERIS_FLEXNOC_PMU
  as a module in eyeq6_defconfig.

Signed-off-by: Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>
---
Vladimir Kondratiev (6):
      dt-bindings: vendor-prefixes: Add arteris
      dt-bindings: perf: Add Arteris FlexNoC interconnect
      perf: Add Arteris FlexNoC packet probe PMU driver
      MAINTAINERS: Add entry for Arteris FlexNoC PMU
      mips: dts: eyeq6h: Add FlexNoC interconnects
      MIPS: eyeq6_defconfig: Enable Arteris FlexNoC PMU

 .../admin-guide/perf/arteris_flexnoc_pmu.rst       |  209 +++
 Documentation/admin-guide/perf/index.rst           |    1 +
 .../devicetree/bindings/perf/arteris,flexnoc.yaml  |   74 +
 .../devicetree/bindings/vendor-prefixes.yaml       |    2 +
 MAINTAINERS                                        |    7 +
 arch/mips/boot/dts/mobileye/eyeq6h.dtsi            |   12 +
 arch/mips/configs/eyeq6_defconfig                  |    2 +
 drivers/perf/Kconfig                               |   13 +
 drivers/perf/Makefile                              |    1 +
 drivers/perf/arteris_flexnoc_pmu.c                 | 1486 ++++++++++++++++++++
 10 files changed, 1807 insertions(+)
---
base-commit: c03c1a14507dfaf8b856c2608f9ac216021fc222
change-id: 20261123-flexnoc-pmu-b8a6de5f2de4

Best regards,
--  
Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>



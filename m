Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13B74606A335
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 17:00:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=X13oq+hp;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hk0DdGAY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=og9rQtKHxy/lWG7kC7zAQYYyIuL8ktJObYpkE3VbPyA=; b=X13oq+hpTlYenyryjs6ckQsJyb
	Vpq2WKtNy3ZFqXlqWqevo/xx4bw7tBFqyx2GFs+9eyKUBYPCNR+Zfzv3tWqy4wXsoskV/oqS/uxQq
	ETmE1LFkXfZK4NOO9xXBlt13TDptlf3mxgcahltvwNV07/1f6qWm0qisYmDNOH4er79Q8Kls+RoNz
	Xlud3FZK6B2wxGwgNT4IVaFRKjBjzZPW0MxBWhLRqbgVIzdX/4ziH19WOrsLtRdIgXKd7KC4NnCxc
	IYBgVLtu7ZoOhc4TJR/NvhGOH4ZM2J6kV0v/Vu79tVh2bZbmAmvsLTqirzftR9vhyuNF1Oe+9kNv0
	FHu5zCpQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xayXu-00000009kHm-2GgU;
	Tue, 08 Dec 2026 17:00:06 +0000
Received: from mail-dy1-x1330.google.com ([2607:f8b0:4864:20::1330])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xayXi-00000009k5I-3JRO
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 16:59:58 +0000
Received: by mail-dy1-x1330.google.com with SMTP id 5a478bee46e88-38699cf08dfso7194925eec.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 08 Dec 2026 08:59:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796749193; x=1797353993; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=og9rQtKHxy/lWG7kC7zAQYYyIuL8ktJObYpkE3VbPyA=;
        b=hk0DdGAYWROoiCWAnYz/HffUAuZwnVrDdmDUECFcvU7zcABoRiJHLsKy1qxJ3M65tK
         Xa2vOScojGSYz+YlzT6bs1JQS/lo7D5pn/gzrfOrG5rQ/b/GxM5Vl1KUCDjTrOD6PefA
         rJVrxwHMfLFXznV6sH1B4UM4XaOKFmYK0JIb/EQf5WCn2mm7Aad3O5ThJl9oTQr+6VAZ
         yBuCpB8MQvKoRnRR+JtkGkJhhGCkn/rSHVp+jj91EkLeVZw0X0cpS2jBBNqm2CWYpsTq
         FQ3eriwa671F+30gBkU4/rRIXbsLUSOH4UFyy15BhFYKYfbnyLh1xUL7g9/AGqkTo6Qt
         Z33g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796749193; x=1797353993;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=og9rQtKHxy/lWG7kC7zAQYYyIuL8ktJObYpkE3VbPyA=;
        b=YrDaJodcXPKi95fQBA9TqdwYRx9OZy5pj17kdID2RSrIHDybhtQpmjfIWJmQbtPlGb
         UvTWiEPAuZnMZSrcfqjUtDiE1pq1MQirXoLQfjklHWGUK6NWkHf57x3AXU40WQhylpGC
         VHU+6yHerIhcGum1cpmQsGG87t6PcF4MQPrnejuT90KsMK4zdUdVV+Shawm6b0GlA7ku
         e+YTPmpS2SaqwlM6HaInkOFsi88iCPmPfXSg1WrGjvDzltWOGI2HpCN+mklhtMUENg0G
         h02R/SSX0YupG4AHzjS4vYLa/uVhc7E+mOKdBzQuXTLA/CoUC05Ub4xVKWJPiz60h3/l
         peVg==
X-Forwarded-Encrypted: i=1; AL+hErEeM8nU/5v69bhCDqcWrGnZQO7Uu+ueo26QiiVc6CQD27GmcZOHZb/tu0r6aJF8sncJ9X/5TLJqJS9Unfgpun9k@lists.infradead.org
X-Gm-Message-State: APuU4Z8vFpTd8L3auK4DaHR0ltt4Mtvs6Z90wnsudjkMhBN+a8JNLd6/
	kUYtwNbIPj4GK5c+0YBmtG9FGp8tAMKk5itimch01W8djQKh7dojRZUBLd4jk5dp
X-Gm-Gg: AZFdTZf1MIMf5B2pC8Ewwu+RlbQVfypiXaqMJB1izSI/7Cy35Y9aMKESitTEEMfmEoQ
	6P0RyObkXFgS50RZt1PuD/Y6V58kvrjmM4CCksOr0pY3KQuXiWbYrFyAAi37CgzKVir31TNaPAd
	bw88Uj9YlzRKxeVUVHetifynLxvluBpVBJUCSis/LtsL1EfXYtq6ujrQgcRu6ZWPJvqpxNs2oaL
	XxpdV5nApW2xZlJ8Ngl2D1hMhLPdRBt6Yu2xGq/ES6T5c81DlGtsnxvTBYCS2S7BUG6x7y/3RcN
	QL890zw74bOx380+1M0IAXVMRTLdDajkNYWE50yDVvmLrYberFXEPCjo1fwqJpO7fZ7bBESyRHU
	6VinJuu/2RYUOEsvAexCwdgjnMMAXB2tUZG0XhI6QMBtRvQ7uO2v7tueo2RMQ/Kw8fnZZW7QBBo
	3JY+JurYa1AXZTUfhDuRuYENPOpBcojq449C2GJcQXe7oSKv5SWVYfQGmLrEDSoqu/HCTQDvHFY
	OGCCxKHVE/2W8C6AzpWdQKclKhvWmyxTt5ViSEDnVx9BP0kcbvouOX+o4LjAYI4bVv9CiTsvrVs
	5M3nOR6Oo4KonKNWgSCNOGm9q7tieFvlp8Ri27F5HYsrBIwfUYDXGK6AaYYZukyaBUQuRwD0t7k
	=
X-Received: by 2002:a05:693c:69c5:b0:386:d2a2:135b with SMTP id 5a478bee46e88-389bc40ca7fmr98556eec.39.1796749192528;
        Tue, 08 Dec 2026 08:59:52 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218bc9fsm51987381eec.6.2026.12.08.08.59.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 08:59:51 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Heiko Stuebner <heiko@sntech.de>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Simon Glass <sjg@chromium.org>,
	Jonas Karlman <jonas@kwiboo.se>,
	Vladislav Leonov <vlad@zlab.su>,
	Angelo Compagnucci <angelo.compagnucci@gmail.com>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v4 0/4] Add support for the Rockchip RV1106 and RV1103
Date: Tue,  8 Dec 2026 16:59:44 +0000
Message-ID: <20261208165948.1280063-1-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_085955_281424_E84B0535 
X-CRM114-Status: GOOD (  22.54  )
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series adds the devicetree support for the Rockchip RV1106, a
Cortex-A7 SoC aimed at IP cameras, its RV1103 package variant, and the
Luckfox Pico Mini B, a small RV1103 board.

It is v4 of Simon Glass's series [1]. The clock binding and driver from
v3 are in mainline, as are his pinctrl series and the serial, watchdog
and SARADC compatibles; the four patches left are the GRF compatibles,
the SoC devicetree and the Mini B. With no v4 since July, I'm carrying
them on as offered on v3 [2], keeping Simon's authorship, with the
review of v3 addressed. Angelo Compagnucci has a Mini B running v3 and
offered to test this [3].

Changes in v4, all in patch 2 bar the last:
- List all four arch timer PPIs: with only the physical ones, a 32-bit
  kernel outside hyp mode takes the physical counter for its
  clocksource while the vDSO reads the virtual one, and with the boot
  firmware leaving CNTVOFF nonzero user space's clock ran about 146 s
  off the kernel's on our boards
- Jonas's review of v3 [4]: gpio-ranges cover only the pins each bank
  has; a comment names the GRFs the syscon node groups; the eMMC, SD
  and SFC nodes take default pinctrl. The SARADC stays without: its
  inputs share GPIO4_C0/C1, and the pin data (from the vendor kernel)
  has no SARADC function to mux them to. GPIO4_A0 exists (EMMC_D7,
  ball U3 in the RV1106 datasheet), so gpio4's first range starts at
  A0, not A1
- The GIC's unit address is its first reg address (Sashiko). Its other
  two points on v3 need no change: rockchip,gpio-bank.yaml allows
  rockchip,grf in a bank node, and for the RV1106 the pinctrl driver
  takes each bank's IOC regmap from that node, never the parent's
  rockchip,grf (it returns -EINVAL without one); the gpio2 delete is
  tested below
- The SARADC compatible is rockchip,rv1106-saradc alone, as the
  binding has it (dtbs_check)
- Vladislav's Tested-by on patch 2 is dropped, as the patch changed
- Patch 4: the SD and SFC pinctrl go, now the dtsi's defaults

Tested on a Luckfox Pico Mini B, on v7.4-rc6, SMP and UP builds: the
kernel loaded into RAM by U-Boot, the root filesystem on the microSD
card.
- The arch timer runs from the virtual counter (PPI 11), the one the
  vDSO reads
- The SPI NAND: the first 10.25 MiB read through the SFC match the same
  bytes read by a 7.3 kernel; nanddump reads as the mtd device does.
  Nothing was written to the NAND
- GPIO: a line that exists is requested and read; lines in the gaps of
  the ranges (GPIO0_A7, GPIO1_A5, GPIO1_B4, GPIO3_A0, GPIO4_B2) are
  refused
- The pinctrl debugfs files (pins, pinconf-pins, pinmux-pins,
  pingroups, pinmux-functions) read whole, gpio2 deleted on the
  RV1103
- The SD card and the SFC hold their pins from the dtsi's default
  states (pinmux-pins)
- reboot restarts the board
dt_binding_check (grf, arm/rockchip) and dtbs_check with W=1 are clean.

A note for anyone booting this with CONFIG_SMP=n: arm_dt_init_cpu_maps()
then WARNs ("DT /cpu 2 nodes greater than max cores 1"), since a UP
kernel takes the MPIDR as 0 while the cpu node's reg is 0xf00. The SMP
kernel reads MPIDR 0x80000f00 on the board, so the reg is right; the
RV1108 is the same.

[1] https://lore.kernel.org/r/20260729133609.3465563-1-sjg@chromium.org
[2] https://lore.kernel.org/r/20261203145959.700574-1-weihong.guan@gmail.com
[3] https://lore.kernel.org/r/20261208133033.2212023-1-angelo.compagnucci@gmail.com
[4] https://lore.kernel.org/r/77db5493-8f9b-45e3-b313-a90f7a2a8187@kwiboo.se

Simon Glass (4):
  dt-bindings: soc: rockchip: grf: Add RV1106 compatibles
  ARM: dts: rockchip: Add support for RV1106 and RV1103
  dt-bindings: arm: rockchip: Add Luckfox Pico Mini B
  ARM: dts: rockchip: Add Luckfox Pico Mini B

 .../devicetree/bindings/arm/rockchip.yaml     |    5 +
 .../devicetree/bindings/soc/rockchip/grf.yaml |    6 +
 arch/arm/boot/dts/rockchip/Makefile           |    1 +
 .../rockchip/rv1103-luckfox-pico-mini-b.dts   |   89 ++
 arch/arm/boot/dts/rockchip/rv1103.dtsi        |   16 +
 .../arm/boot/dts/rockchip/rv1106-pinctrl.dtsi | 1398 +++++++++++++++++
 arch/arm/boot/dts/rockchip/rv1106.dtsi        |  339 ++++
 7 files changed, 1854 insertions(+)
 create mode 100644 arch/arm/boot/dts/rockchip/rv1103-luckfox-pico-mini-b.dts
 create mode 100644 arch/arm/boot/dts/rockchip/rv1103.dtsi
 create mode 100644 arch/arm/boot/dts/rockchip/rv1106-pinctrl.dtsi
 create mode 100644 arch/arm/boot/dts/rockchip/rv1106.dtsi


base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
--
2.56.1


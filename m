Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85E40606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 09:13:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=iiIFrKOZ;
	dkim=pass (2048-bit key) header.d=bytesatwork-ch.20260707.gappssmtp.com header.i=@bytesatwork-ch.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=cNdeN955
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=chM+lUCWTz/GUIQH4ncpzGwQ0NMhyq9TFOGPALyYdTg=; b=iiIFrKOZ0WCbHkx+cPRMWBNFby
	RuLz3kTATmqhDk6vmlumITEhzeaZCrx4w2Vsgt1UxmY6CFXZc0S13AWgcjDqdAgBfn/lZheKuLNh0
	bogYK1kRKv23VNRXkvFH9QA12z0BDrHEFcg0rHKr8y1AdKuKlViYwkQW0OIsw/6z+YC4Y+gCfrBWR
	orEzz/W18BI6OEt8/YMoWYbLUiVU2YfedyP75te+c7greudLSn1Yck0WsT0MFCpxyRlUWJeA8sj2q
	Bl/oIS57q4vBRAZW7cB5ACuBPyqrk0AuDyAt4nXYWP1Ivfmu6G42RgtyBi5KVGTfrmUrcV7I+/gi+
	K1vfcfpQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbDjr-0000000BKyr-1dEC;
	Wed, 09 Dec 2026 09:13:27 +0000
Received: from mail-wm1-x32a.google.com ([2a00:1450:4864:20::32a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbDiv-0000000BKqp-1LDE
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 09:12:45 +0000
Received: by mail-wm1-x32a.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so4014555e9.2
        for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 01:12:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytesatwork-ch.20260707.gappssmtp.com; s=20260707; t=1796807546; x=1797412346; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=chM+lUCWTz/GUIQH4ncpzGwQ0NMhyq9TFOGPALyYdTg=;
        b=cNdeN9557ORdrJYHcbuGvpqMM0YzI7F5PnRIXyDkIBMloe0XITvZIWEyU9NKavXVUD
         IR+PtIpo3Yd/Ed0OoyncoPPnQbdJZDARKoISnpaHzNoubz6PEP0M/dWLa0Qu4Hn2xt4e
         GXsWK81hNkRuYX/L0Byi4HXtAKwRlL6okFyII2nopYdR3HvFuNtOCzMVc3LrJsluehkp
         YDmbm4VncH3P0AnIR/JhR/lHMflZ0Ho7nt3KAq5XdG17UxblLf88FB1XUUNeuG9kzktZ
         eL7YUhGFsk/dha/gHC6fjkk1rjd0by22Ye060A7uP7rQaTCh6QSZ75qG1WBGO2Nj4lfc
         JFuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796807546; x=1797412346;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=chM+lUCWTz/GUIQH4ncpzGwQ0NMhyq9TFOGPALyYdTg=;
        b=W78y32R0z1/TQaOuDSorwK/dPZH7pI5117B7orxp2xALrpXcAim7IjGPcvHOo68BFL
         yTq987+ESnHSW+XVd7g7MemkXSMXcNudsuGt2+JiWGiuaQ0u+YMUHnBLq8vJmwONc3hi
         JNFJ0UgNRRKTuhrhzjOugc1ei4qQTxarIlMpiGnIkg7V6jfSKRNExZCMpK+f+Vxt0ohZ
         TcMkTJS73tf4cKmQZkNOgWhI4PXAJe7CDdXpkAs8SYcGc7s3fJOTR7yWXqll8br5ttxC
         59jEsckVPbRIURqpo6u/oDH7Y4LD+snVsReYm2cbtrsHMpeuw6uSk1FMAndRPeoYH1Vd
         84CQ==
X-Gm-Message-State: APuU4Z8yKHGEFhA/ojA9yjxRq9CAsPVJ3uJgM1mH1TocVPR+OZIaQtTk
	Utx057Qyyf3gB7fjm+gK8AH11LmSw72im/Pat42nr3A/QHlbDEhmK9bC/cv+ukpJsGo=
X-Gm-Gg: AZFdTZcrE8EEg+WUJkyH82sZHWRwboe8DsY+AVhz4jjVa4FBQIj2+8Ux/s+61fuoxQy
	VWLRt1a1riMQAmgydhF6MJTHj3almb/pbiVezfZ5bHVchCN6k/uUSkSZdDp+anuv7kVlKyDIH6y
	xv/BDWoWET65wqAiGWSWxpTaSPSBhFj2nxoYPLnyA7lm7F8f4aP5v+7ChcQpHVCU5nuR70Pg3uY
	DslCJamRjWGlJvWaHVwZtQVgp0VyhjSQzguvPlc7dV0Ki7K07CBIMwRmMf/leaQYcWRWPr1HS5F
	hDlqsQ/Rp44GulDt8Wjm1X7sXrV0p+5E07P0PiSH5rR+QALhrK1lg78vbdIJA4afOAPkt5GnYkK
	fBthVWrTxxJiGw/gP1dtI7aB/80E0DvIEUbugAWwegxRstdzzOjMVtH3FFf4pgWl/h8J4nQOSrb
	h7e7nniCzMIy6Ab9b3Ddtv5vFDEmOeXOgQRWrDTVVlLYEKXzjvSpFn6CzWVglCdUcAfrEJypvAY
	cS1+cd7x3WpP8s3geGsBk836/A3OoivMAoEHAXeGSW5sNmBW3YQ5Xryt3K6HIapJpEl1NcTXkNy
	aEaBnhO/JWo8oHI6MRjh/VqOiH/Zlgyd3oIb76j+/MxqqL85JQqC7Sh/3eB64N8WF9V+j9Yps/e
	KlGTDXU+nllDKdDc9hY1Psl3NYJq9S80=
X-Received: by 2002:a05:600c:1989:b0:4bb:e751:e04d with SMTP id 5b1f17b1804b1-4bc0ed1bf00mr40021125e9.13.1796807546086;
        Wed, 09 Dec 2026 01:12:26 -0800 (PST)
Received: from frobdeb.bytesatwork.ch (162.40.150.83.ftth.as8758.net. [83.150.40.162])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc11c83ca8sm20606485e9.1.2026.12.09.01.12.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 01:12:25 -0800 (PST)
From: Frank Obergfell <frank.obergfell@bytesatwork.ch>
To: Vignesh Raghavendra <vigneshr@ti.com>,
	Nishanth Menon <nm@ti.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Alexander Forsch <alexander.forsch@bytesatwork.ch>,
	Frank Obergfell <frank.obergfell@bytesatwork.ch>
Subject: [PATCH v4 0/2] arm64: dts: ti: Add support for bytesatwork byteENGINE AM625
Date: Wed,  9 Dec 2026 10:12:12 +0100
Message-ID: <20261209091214.674690-1-frank.obergfell@bytesatwork.ch>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_011241_476045_EE54CAF6 
X-CRM114-Status: GOOD (  11.71  )
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series adds Device Tree bindings and board support for the
bytesatwork byteENGINE AM625 System-on-Module (SoM) and the
byteDEVKIT carrier board.

The byteENGINE AM625 SoM is based on the TI AM6254 SoC and features
LPDDR4 RAM, eMMC, SPI NOR flash, and RGMII Ethernet PHYs. The
byteDEVKIT carrier board exposes interfaces such as Ethernet, USB,
CAN, UART, I2C, and an OLDI/LVDS display interface.

Note: The display node references the "youritech,et050wv05" panel
compatible, whose binding patch has already been acked by Conor Dooley
and is queued via drm-misc.

Changes in v4:
- Fixed touchscreen interrupt type (IRQ_TYPE_NONE) and reset polarity
  (GPIO_ACTIVE_HIGH) verified on hardware.
- Renamed lpm_ctx_ddr reserved-memory node to generic memory@9e700000.
- Collected Acked-by on patch 1.

Changes in v3:
- Addressed Sashiko AI review comments:
  - Added interrupt-parent and interrupts properties to goodix
    touchscreen@5d to avoid polling fallback.
  - Added no-map property to lpm_ctx_ddr reserved-memory region.
  - Renamed R5F reserved-memory nodes to generic memory@<addr> names.
  - Removed disable-wp property from non-removable eMMC sdhci0 node.

Changes in v2:
- Addressed Sashiko AI review comments:
  - Replaced conflicting extcon/usb-role-switch setup on usb0 with a
    gpio-usb-b-connector node.
  - Switched OLDI configuration to single-link (removed unused oldi1
    and secondary graph endpoints).
  - Kept PMIC ldo1_reg (VDDSHV_SD_IO_PMIC) enabled with
    regulator-always-on.
  - Switched CPSW ports to phy-mode = "rgmii-id", replaced deprecated
    ti,fifo-depth with tx-fifo-depth/rx-fifo-depth, and moved MDIO
    pinctrl to cpsw3g_mdio.
  - Set MMC0_CLK and MMC1_CLK pinmux to PIN_OUTPUT.
  - Added EXTINTn pinctrl for tps65219 PMIC, moved backlight pinctrl to
    lcd_bl, and moved touchscreen pinctrl to touchscreen@5d.
  - Switched remoteproc/mailbox setup to k3-am62-ti-ipc-firmware.dtsi.
  - Renamed main-supply to regulator-vsys, removed status property from
    dss_ports, and dropped custom/unused aliases.

Frank Obergfell (2):
  dt-bindings: arm: ti: Add byteENGINE K3-am625
  arm64: dts: ti: Add support for K3-am625 byteENGINE on byteDEVKIT

 .../devicetree/bindings/arm/ti/k3.yaml        |   7 +
 .../devicetree/bindings/vendor-prefixes.yaml  |   2 +
 arch/arm64/boot/dts/ti/Makefile               |   1 +
 .../arm64/boot/dts/ti/k3-am625-bytedevkit.dts | 329 ++++++++++++++++++
 .../boot/dts/ti/k3-am625-byteengine.dtsi      | 290 +++++++++++++++
 5 files changed, 629 insertions(+)
 create mode 100644 arch/arm64/boot/dts/ti/k3-am625-bytedevkit.dts
 create mode 100644 arch/arm64/boot/dts/ti/k3-am625-byteengine.dtsi

-- 
2.47.3



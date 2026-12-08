Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36C44606A68C
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 13:53:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FP8xxSpZ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=j3vW4LBo;
	dkim=pass (2048-bit key) header.d=bytesatwork-ch.20260707.gappssmtp.com header.i=@bytesatwork-ch.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=YOnwVxxL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=Mi6IfmgR+Jy1Ds9PitqH11rbpZckqaR+o7P807DvZb4=; b=FP8xxSpZueO+2Zq8UjaRuQ6ZJD
	B32Mo+hGTOtjxN4FQPNtf5+HRY1TAODpJ/ZyKAnsl10gLks8mf4dhIg3dh4fl3B+CA5qmltU5OLJc
	bH5AoDO898aZWx9vZcqeRAJqebxc+x4rjIs6NbCAtCKbRHZWXhhS6fv0c8EawnxhDKvVr74sKrj4y
	KKgrSliG8bRNKqjyG1+W9R0v22xEBT8jhETGWYSCLdrdEecoy4yV966VeQA7gsfJXf1UROulv/LEW
	LAeeb99wXvJ1f2XGuU8/rh0yKsAPvrL8sH/MGAjDRO1q7TieABP2mC+X5JuWf7o+trRRCDXsmSUoh
	MlQxnA7Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xavdV-000000099Dk-0gKS;
	Tue, 08 Dec 2026 13:53:41 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xavdU-000000099Co-08GH
	for linux-arm-kernel@bombadil.infradead.org;
	Tue, 08 Dec 2026 13:53:40 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:MIME-Version
	:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
	Content-Description:In-Reply-To:References;
	bh=Mi6IfmgR+Jy1Ds9PitqH11rbpZckqaR+o7P807DvZb4=; b=j3vW4LBojk4bDD9Npp8W9wAWn9
	5a2tdmE3DezEnuqUPeOhIEybicmOaixeNW5f4xuzeX1FsuOnGu/sTB1u/U6ssqAO7GwUTE0LrCKVe
	bpWG429x+LSOGGEgBXlRfzFcJAJpqwPzuxPpVELp3c9bo4ZPbFqC0jj03uBTPF9IMtANIC8YLyNnJ
	3soPI46HARDGOLYfLY8uXlIzjZeZAqMMdSMX9h+gidC+um81YJjCzVdxKw0tfEdGG3mJsF3ELwSPC
	G9s4PEbrLLmLuvD8628sL8WM5lx4+5NjQVKWFb6jg3BwOCXU3xtKeKaJxG936D/WgvRV5rwLKJdHe
	J0E1AcCA==;
Received: from mail-wm1-x333.google.com ([2a00:1450:4864:20::333])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xavdO-0000000HQ02-3C8M
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 13:53:38 +0000
Received: by mail-wm1-x333.google.com with SMTP id 5b1f17b1804b1-4a5b2be99a8so31902405e9.2
        for <linux-arm-kernel@lists.infradead.org>; Tue, 08 Dec 2026 05:53:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytesatwork-ch.20260707.gappssmtp.com; s=20260707; t=1796738012; x=1797342812; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Mi6IfmgR+Jy1Ds9PitqH11rbpZckqaR+o7P807DvZb4=;
        b=YOnwVxxLNy1JFApRBHixWL0Bp1cDMh+wzEa5d9JBQO2J2+QrrHv6HBsv9zTjwOFH12
         Djt2se2dN+uOW+khoT6GNMiDHAU0HFX+9qDHOHw3+mElIoRbu5bRgfdPjNDi+T4lYsP7
         OY5orCbwxaTLvM3T2bTKjZG85ZzN+2dCUOIHLESzU/300dt00fhjmi8VWzLfw3G4u1lG
         GNEdT9Oo/fNcZCyr3+LbJb3msrGZaivJI4jXwE5IoXCVHH8hHzIWC4v/4fnY7/StNPzd
         ORJHTbklfnEUxBCz2az+FvixItYiK+v3Xw+VirbWGtCCBZ9DrmwzbCN9EEMWGF1BCrpT
         IqWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796738012; x=1797342812;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Mi6IfmgR+Jy1Ds9PitqH11rbpZckqaR+o7P807DvZb4=;
        b=BvP7qonbLsSllc8GRR27ZjwFGql33yC1RlUGhAnYONr140XawXriceZOXAzPRTDTFH
         DpWcIqMG8v1VkvVI5Y9i38q1/DN22ZD3j9Vcb+R/d0go96VrpVVxICyKwl+7Rn4MklE2
         ZCOjooeHDfRNpVX6oBUszcPIy+hrhTGIoLtj3RMI5aobaupAbYpWQybGewRAeJQWeMPh
         7y7wGeHkaAgsLXOB38n7v9sci4qF6uZU8IbSe2HwDJGWwn4P0FHaNpvnmlt5NHApndoY
         ILFWhqAgEgb4NSegOuWsO9pTZaF6zJ84awm66phzRDPfwazcETwPz2flyU+1JZLzFByF
         VWXA==
X-Gm-Message-State: APuU4Z/pVRQ1GXKLDquBBGA/DI5aEvP3JnBGbEkxMYdwbR+SdWcUmrvq
	j+XLtduGThA74HWMvOja1lYHunoopbdP+8qNYT9W6AOxlQcptxx6b41JDSAEXULqc6A=
X-Gm-Gg: AZFdTZeMjV5K9ZHkZMtXplLO7y6z86jLNY5u2kaBhGbrjm/bc4AG6RDFRWu7tdIvJLq
	cjQje8NitNG+azUaAS+3GVKCE+F61L/OWaiiDT16ecGU/iGxCiKotyw9W2BpLWBLbCG7MivBVI9
	gGfe/pM4p22ItZwNvpP7Jq1C/5kh9PCBiLgIedQLKhNk8p3KxceW3AqLRuSscpws4QuxmEHABDB
	F+/fCGME9FXb1SGRvxnMpbVGehh/+fntsuEaotNler+t4RjhldHpHZt9+hPiAPpzhf0SfKXJe8p
	v/KaGPQzJmhl5nJJjWWqo901EdAn+tnDpCr/zcOQR9uSRdqM3RmEj64WI4FTcwnynJ317He7n5b
	fMRUz8H3hIUoevb6Z3kLgO6+Vuc4vDeIdOrnT7HFE6cj1U2lVTP3IB4fUfTWi9DAuD57k38MWxG
	2H7nxotdAKDmO8dcyU2ktgdd76QrRYj3++t75pxrdspSJQf4WqSKf7NhJLgG9Ph2197BvZrEjyC
	8lZ+TLZ34reUqZZPgkIvz+oeiG+mtABXqenl8zhlqYL+Qpa/980D3r9mIHpvD4l2HBSm2FRQDHX
	25FLHdn+11Xh5K3byPYkAbKRodp3VnCJAFvUMn+7FEUsVRw2uSfHkWjo4blhqtnDJDIdgZVtawg
	JkUN6siIPLA==
X-Received: by 2002:a05:600c:c8c:b0:4bb:e7e2:ad1b with SMTP id 5b1f17b1804b1-4bbeb8bda06mr292685155e9.6.1796738012574;
        Tue, 08 Dec 2026 05:53:32 -0800 (PST)
Received: from frobdeb.bytesatwork.ch (162.40.150.83.ftth.as8758.net. [83.150.40.162])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc06c3b1easm82158535e9.10.2026.12.08.05.53.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 05:53:32 -0800 (PST)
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
Subject: [PATCH v3 0/2] arm64: dts: ti: Add support for bytesatwork byteENGINE AM625
Date: Tue,  8 Dec 2026 14:53:05 +0100
Message-ID: <20261208135307.595603-1-frank.obergfell@bytesatwork.ch>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_135334_752216_A7D9A4F7 
X-CRM114-Status: GOOD (  12.33  )
X-Spam-Score: -0.0 (/)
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



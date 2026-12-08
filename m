Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C47AE606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 13:08:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=yoaNHHer;
	dkim=pass (2048-bit key) header.d=bytesatwork-ch.20260707.gappssmtp.com header.i=@bytesatwork-ch.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=RaRKPY3J
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=zTdT0j68S7S5gzAW4BRzAnt5VNEgkak+pJhvbds0v48=; b=yoaNHHerd62dLWD2E6sXnPBCwX
	+XSDXG7RSvGjhPSe9W1OleFbAjwyBsDUvCdIx4RJBZBqSYP+hAaY099ZgvkA11Pl1xMkICTuMFuUY
	bsqMm821ZABR4nSUS86ukFhbD/qxcVirAZswL4m7IpFeHt5kP0K+wnxyZvDH3eVsPeBRO1dSvoh/Q
	1NR6bNxPfom4NTrpC+ApNEayL6JV5qr9Dc/rHKfPEF/wKfF8voGfsUUHJxbjhk3e3okRjs/lliU8p
	mOEg8Aoqzl+JDMxzHKs3hcGNGAEUN1KyV0LXV4HPsaUPHCru/Qy0HZ5ocWWQ95xdboSnKA9P0nirO
	MbtcMYrA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xauvl-000000092uN-1aTi;
	Tue, 08 Dec 2026 13:08:29 +0000
Received: from mail-wm1-x332.google.com ([2a00:1450:4864:20::332])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xauvi-000000092tH-1S6g
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 13:08:28 +0000
Received: by mail-wm1-x332.google.com with SMTP id 5b1f17b1804b1-4bba5e17cbeso40484975e9.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 08 Dec 2026 05:08:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytesatwork-ch.20260707.gappssmtp.com; s=20260707; t=1796735304; x=1797340104; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=zTdT0j68S7S5gzAW4BRzAnt5VNEgkak+pJhvbds0v48=;
        b=RaRKPY3JYnmK3Ym9lhSCFAqlmCq7wj4C9rbq+cn7bqbUUp4PFvv0/e9ahZ70Bw6ug/
         GE3cpilQoWvTFvaLp3B9XDiWZWSaNZ0JqGc7rGcjyDGF7Hb6ugA+9u7PiMTJVkYMmxxn
         zy/munzcKVxjoG19FKiiQc+cgl0fQDzPutRewufz7iLm8RCJyTP1eRugRqYwcCrvL4eC
         hSDLspV5CFalH4YMJq73gDhWbKA1gKm65Yvr7aZ+XRW4BIfOfaBVBHRpknOHpFQZocOa
         30jO9V/3acVaRMEXWfvYjnQvw7TWN8nO/2TnulWNoVUJDPDT6wJ0a8Z+LYvQVI99P3BD
         reWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796735304; x=1797340104;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zTdT0j68S7S5gzAW4BRzAnt5VNEgkak+pJhvbds0v48=;
        b=RmeH+8fr1PBC/Z8o6pI5o5nPLeJU2J7Gtm26V7sYFt5mfk2aYfHMo+Vw9KVYlrhCR4
         mwxb83DX2CSkgJS85AJsEGGwYy2rTQZ7JRPXDhw9VPI9/Tq6GBtxYmjT/OWNH97g/1Cm
         PZKqoaqAtd10VH4b+2CTJtaRoX5TAKOEyeI3GNDW6TPYvHTXbZ5abivHsEuF1YH2JJXm
         osiKpEKP7hUzhUjX5BC+JXcGH6fhfQJt5/mhWMrSIlQLR8jPDJRczmsPHvPEuPXe44Sx
         SKP62IAuKCENMIkDbC2KwBT3zXRa2oUy2JYVWPXw/iamMmQ+0rQtPdY9lZbFLao32T6G
         v3yg==
X-Gm-Message-State: APuU4Z/ABg/je3BTNmxj0uf7aOUohXyYyL0yKPVGN0MhqdE11rmoZOvj
	TVlZDZrRWDLmeDRw4ewYbyir1+VYXKSERcPkbAA91vdS1yATYas7piVpe9gOrjIxLfI=
X-Gm-Gg: AZFdTZeHosPc1g30FsrAyCtjXEL3KCXapuCOf0GoGCWRNQF6kWbOgPK6Y1iNzaip/IH
	yuh6hf7EEeCaDJZntBXea0rOVUp1VtQUBj7FGThixN/KMLlmdkKat216bxghG1sQNcxQozLsGCe
	2KTvUfpd4DaxzFt9OzjT8smLZhsnnPSNyJzaG9XefHQ1Pm0F3Ndoe2oNkzagzHaK9JH+gOi6OAt
	rL0ESphYq2Zkzx9KjwbzJMUoRaX5CCvOkIyqTz3sr5gkWjAZGxLtRddBC0REFNTn9BjtHs3abYM
	wcnogKGOAK5UqyiW0MZ9tSmR1yCTHKp/CiKoPV0exCd4eJhG+NcEUfWwcgW4I5lMyhQM7+1T+pu
	nT0IkLZypyqa8OPACH5uVeVfmRPmcKy2CK/mPnWQtMBXmJwv12q07dDyPg8x7zIaJ+IUiDJKYfY
	qIs7lUFjVQ475Lhcv0Vb/PR1A28oVj6uM1nP1SRSNr90IqHheRCf+b0mXhHMb2YNTv2IuBiyA7D
	qOTk0dS3X4Eq6qrSYj8DseRttsTaDt8qSi2t7wkhiruNv2kDXrpvi1h5HER6pMA7PtKmIGXVGpW
	DZPf5o4qtwRgbTqk0ZxAYcpK2/HinbMj2fas8foBQXfZ+LiWr8lqQbcj1b6wNVUK8bh0LKphagn
	49HGVMeD13w==
X-Received: by 2002:a05:600d:82f2:b0:4bb:6a5a:7834 with SMTP id 5b1f17b1804b1-4bbeb8ae149mr279540735e9.20.1796735304196;
        Tue, 08 Dec 2026 05:08:24 -0800 (PST)
Received: from frobdeb.bytesatwork.ch (162.40.150.83.ftth.as8758.net. [83.150.40.162])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc078a155csm45182975e9.0.2026.12.08.05.08.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 05:08:23 -0800 (PST)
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
Subject: [PATCH v2 0/2] arm64: dts: ti: Add support for bytesatwork byteENGINE AM625
Date: Tue,  8 Dec 2026 14:07:55 +0100
Message-ID: <20261208130757.559408-1-frank.obergfell@bytesatwork.ch>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_050826_593771_0B5B5ED3 
X-CRM114-Status: GOOD (  11.34  )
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
  dt-bindings: arm: ti: Add byteENGINE K3 am625
  arm64: dts: ti: Add support for K3-am625 byteENGINE on byteDEVKIT

 .../devicetree/bindings/arm/ti/k3.yaml        |   7 +
 .../devicetree/bindings/vendor-prefixes.yaml  |   2 +
 arch/arm64/boot/dts/ti/Makefile               |   1 +
 .../arm64/boot/dts/ti/k3-am625-bytedevkit.dts | 327 ++++++++++++++++++
 .../boot/dts/ti/k3-am625-byteengine.dtsi      | 289 ++++++++++++++++
 5 files changed, 626 insertions(+)
 create mode 100644 arch/arm64/boot/dts/ti/k3-am625-bytedevkit.dts
 create mode 100644 arch/arm64/boot/dts/ti/k3-am625-byteengine.dtsi

-- 
2.47.3



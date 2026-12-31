Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA72D606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 31 Dec 2026 20:52:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mER1pJIV;
	dkim=pass (2048-bit key) header.d=sartura.hr header.i=@sartura.hr header.a=rsa-sha256 header.s=sartura header.b=h660p8Uq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=9BXiz4GbpdOEKFAvj6XF5YK4CvaYRQ73v9S3cxslMj8=; b=mER1pJIV+Sldt0tc7NEKB9Fi7T
	9BZuYGkZJs7e1m7+WTCysjzt01bcUpg+K4xsR7d0vgjs5FpgVyhDIlRaUZWZJtuHfIhyVRum0l1OP
	thpGd+19zd5XlC54EM2ldha4MJ6UPf5z61RjLzOBM0rVQDXVQa99qRpWyddLd0YS/eEa/sn55SjLH
	2dynsCYS0b98TbkypLfe/beKCRMvAL9jpsKki8v8b0MZaf+rsw2k2jvQjMuigto0GWC58Uc5AHQuN
	0ng5L0jPvWV4BZkhB5X+lqGep+2BSHAk5Czfi087CBHIXN3/Ke1eopHXSmioFtjdmBnK47EbQtzht
	AbDANuyA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjN8E-00000000Wnw-1Y2n;
	Thu, 31 Dec 2026 20:52:18 +0000
Received: from mail-wr1-x42d.google.com ([2a00:1450:4864:20::42d])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjN8B-00000000Wmr-4AIW
	for linux-arm-kernel@lists.infradead.org;
	Thu, 31 Dec 2026 20:52:17 +0000
Received: by mail-wr1-x42d.google.com with SMTP id ffacd0b85a97d-4ef78b685b8so6644363f8f.3
        for <linux-arm-kernel@lists.infradead.org>; Thu, 31 Dec 2026 12:52:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sartura.hr; s=sartura; t=1798750334; x=1799355134; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=9BXiz4GbpdOEKFAvj6XF5YK4CvaYRQ73v9S3cxslMj8=;
        b=h660p8UqKwpONlT1JRIaCWY0Jhh3PdTLRvlKztrU8seYd7ruJPITw/+VkTCLIbzCCe
         Ln99jMaAKLR5qBEHLWiacYvQvn5o4aM7EltMf3fq56/hLT7svps1O4AZAPGqvRZYCHcc
         5+R+o2ePtBswcty8ou7s07DdA5uLPwEg0twOzF17df0G8/30TgFa9s9PuDg1z9kjfGG6
         RLwV8JgpaX01tZ4VVKsrC1Xc8lIYdccHVEpGRMiyhzFzhSzvMQBsxFKWO6d39zgGZAqU
         dOEkTAE6YbhDVWFAu/Cn1kvB6Ip2cEzAL9QcV4piyY7/3rB/C30dqoI7Uyzeejt6Rki8
         SEww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798750334; x=1799355134;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9BXiz4GbpdOEKFAvj6XF5YK4CvaYRQ73v9S3cxslMj8=;
        b=ndxOLRF7p+mc7VNdGS+MWMxROo2UgTsJ2U7TcGh9Nc1zfuqF58vsWlayxr0+1K65Pk
         5RiFoW9M4AqlGeLYeFhXppK6+RkC7inIlYIerVof2tj8bCjXQyAHOKDzrWjFKk9UafQl
         AJYNSg9MYNMM68g1xgsCjWhC+9MMYQQ7X7e1q1E6tgiM+2SswJuqGd/sHvEDAy0DC1Bv
         ZY5ZgeQ14ZUMHkw/t96XrKlnMIuxFVvInKk5iTf1rJ6h2jo9c2w3056pT4RRPNnXNfdF
         cTOq4J8lGvb01dWwjIEFK6knY9C+bTC9IiW68J8Y2DD9kFFpi45+FBF+Ad11ryazg8RP
         Pz2g==
X-Forwarded-Encrypted: i=1; AL+hErGvrcZ6Souj2Wa4Le0IKwwCaNQTjXRw/gm6HIYxu4LHlj1tkSioR2PBd5sGjl4dwq3a5TKmsZhlPNjSfeyJkxyo@lists.infradead.org
X-Gm-Message-State: AB4q+uEBPXS+tzUlbB3/Sc+aD/XY++BK1zUCOK3AQMasiuacIar4C3So
	YbP70KlxPe6i7U8dCs78A4Q6OXndFwZSjIIzubEqCKDg43zILJhYJ9M3Q/8bT5Bd8bE=
X-Gm-Gg: AZFdTZfd6eAfTih8EQR1t/ikKjDyKOV5MGk11wqXzqjODNKm+2mRMwV4nskoL5cJB8A
	h4tIjg2Y6BsNEKV1moRQJ1vYi+jUiz5VBrWKLuoZ7LGyWYOcoU4J/fv+RkS6DbU9H7uaHUBTPqu
	SI5E7iHpjlVBLBV0wtdi2/GKjTacHX9uq72stBKFxflC+3HUmc39uxhma1gyDD9d0cLxsaMAAWn
	bRCBdneKGqYIaB6OfgAhZNqIz+D8EO4O7CkMeN3QUo9C2i7i8egfEDA8npePzVV61oKob9nVkje
	Mxawb0AG6pEeTL0EDu+D1FuNxjWuXQcfeuVkgnUPa+zSasRCzylQ0nkOW0XPjJOLN4KKi0cBGBl
	BZmmw5On0PLH85+X/LfsN/0ahdI2VtIRuMcMThmom+1LY1zm3TNRTlLnqwttpu5pUAX9bahMvQs
	HaY8JHhCXc9LvoXttyDU2rTFiFn01BS256Y5p3akaVLirX71hLLL0GuYyX4s2YDAM7zhkOIIVkf
	y1VD+KItjItXnTilpbDdH3BQtoIasMun/W7mLuUc5w3ngZ96IwwkYJRI4VSgSjlnSkpkWmoNxU5
	YaUV1t3Sd6XCHM/w5aNaDLvJBcMrcxIXBrYGukD07ORPtkFokse2MYLGNmRmTOSU7gv7VqtQ8hB
	LAv8t4DxESrjT2y3LDN05NGfx29VkjMap4EDzJLwoDr59oeZlcbEfBraJtMkZKL0mxQ7hQpKMMQ
	m9skkz2NZf/UW38oPjSAMi5EtyRL/hkXtZCjLP2b6K
X-Received: by 2002:a05:6000:184a:b0:4ef:df65:eddd with SMTP id ffacd0b85a97d-4f005ffb968mr50230269f8f.28.1798750333716;
        Thu, 31 Dec 2026 12:52:13 -0800 (PST)
Received: from threadripper-fedora-workstation (d-zg2-125.globalnet.hr. [213.149.37.125])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm70883289f8f.6.2026.12.31.12.52.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 12:52:13 -0800 (PST)
From: Robert Marko <robert.marko@sartura.hr>
X-Google-Original-From: Robert Marko <robimarko@gmail.com>
To: ulfh@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	nicolas.ferre@microchip.com,
	alexandre.belloni@bootlin.com,
	claudiu.beznea@tuxon.dev,
	adrian.hunter@intel.com,
	aubin.constans@microchip.com,
	ehristev@kernel.org,
	linux-mmc@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Cc: luka.perkov@sartura.hr,
	Robert Marko <robert.marko@sartura.hr>
Subject: [PATCH v4 0/4] mmc: sdhci-of-at91: add LAN969x support
Date: Thu, 31 Dec 2026 21:51:14 +0100
Message-ID: <20261231205203.1472700-1-robimarko@gmail.com>
X-Mailer: git-send-email 2.98.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261231_125216_054954_F4C32A2C 
X-CRM114-Status: GOOD (  12.89  )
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
X-Spam-Status: No, score=-14.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Robert Marko <robert.marko@sartura.hr>

This series adds support for both SDMMC controllers on Microchip LAN969x
SoCs and enables the onboard eMMC on the EV23X71A evaluation board.

In v3 the driver kept GCLK running during runtime suspend. Sashiko
pointed out that probe error handling could still gate GCLK. Forcing
a deferred probe after enabling the clocks reproduced the reset timeout
on the next probe. Unbinding and rebinding the driver worked. In that
case the SDHCI core already resets the controller on removal.

Stop SDCLK before a full reset and reset the controller before gating
GCLK on runtime suspend or probe failure. This follows the workarounds
for similar SAMA7G5 issues in DS80001016K, sections 21.1 and 21.3.
LAN969x can then use the existing runtime clock management.

Describe both controllers using the fabric clock for the bus interface and
their respective generated clocks for the controller core. Use clock rates
suitable for the supported SD and eMMC modes, including 8-bit eMMC DDR on
the EV23X71A.

Tested on LAN969x hardware with an 8-bit eMMC operating in DDR mode.

Changes in v4:
* Drop the preparatory patch for conditional runtime clock gating.
* Stop SDCLK before full resets on LAN969x.
* Reset the host before gating GCLK on runtime suspend and probe failure.
* Drop disable-wp from the EV23X71A eMMC node.

Link to v3:
https://lore.kernel.org/all/20261231174601.1011498-1-robert.marko@sartura.hr/

Changes in v3:
* Replace the preparatory clock management patch with Claudiu Beznea's
  implementation.
* Adapt LAN969x support to the new clock management implementation.
* Drop the SAM9X60 fallback from the binding and both SDMMC nodes.
  Sashiko flagged that older kernels would gate the LAN969x clocks.
* Drop the EV23X71A QSPI patch, which has already been merged.
* Add no-sd and no-sdio properties to the eMMC node.
* Drop leading zeros from the SDMMC register sizes.
* Collect Reviewed-by tags.
* Rebase onto next-20261229.

Link to v2:
https://lore.kernel.org/all/20260907132617.1198548-1-robert.marko@sartura.hr/

Changes in v2:
* Add driver support for the LAN969x SDMMC controller.
* Add a preparatory option for controllers that must keep clocks enabled.
* Restore capabilities and presets without unbalancing clock enable counts.
* Use the fabric clock for the SDMMC bus interface clock.
* Configure SDMMC1 with an exact 50 MHz generated clock.
* Keep the SDMMC nodes ordered by unit address.
* Remove the unnecessary maximum-frequency property.
* Retain Conor Dooley's Acked-by on the binding patch.
* Rebase onto next-20260904.

Robert Marko (4):
  dt-bindings: mmc: atmel,sama5d2-sdhci: add LAN969x compatible
  mmc: sdhci-of-at91: add LAN969x support
  arm64: dts: microchip: lan969x: add SDMMC nodes
  arm64: dts: microchip: ev23x71a: enable eMMC

 .../bindings/mmc/atmel,sama5d2-sdhci.yaml     |  1 +
 arch/arm64/boot/dts/microchip/lan9691.dtsi    | 22 ++++++++++++++
 .../boot/dts/microchip/lan9696-ev23x71a.dts   | 11 +++++++
 drivers/mmc/host/sdhci-of-at91.c              | 29 +++++++++++++++++++
 4 files changed, 63 insertions(+)

-- 
2.98.0



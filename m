Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0716F606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 31 Dec 2026 17:46:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=licsnBlk;
	dkim=pass (2048-bit key) header.d=sartura.hr header.i=@sartura.hr header.a=rsa-sha256 header.s=sartura header.b=FT8n17Bg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=lXUcU2EVNvWUDmoWek0ggT9XHrx9UUiPgZ94f9Y3GN0=; b=licsnBlkCAWxwLI1NwPyY8lNH9
	tlbAcO7c8k/+8aJloV+LF8dRpsaMy6IYrWn35AOxnFBHwvVgg/EM75aCBLCT12pPn73fFqersHhW/
	g/J2gmUxY8CMpxQimnMxHp/gEeD3vm9y7wSt+Z/CXvcQoe+I1pNxWGhwjXlMPY73fbcSFyrV63iIH
	gBrOhga86BSXIsLWtlf3XWXohR3nCfzYNJqUbibhdZAPqdYVZEsGWQs+T2rTi0zHPFJlnZDkZZyqp
	4RehNn/F890sjwu7dCo4M6eBeKYTnUxffVC6JJW+rEBHFvTxDdQSqX9001gdkjghdpVt3iAr+40Gr
	QhALbLPw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjKE9-00000000Mlv-003M;
	Thu, 31 Dec 2026 17:46:13 +0000
Received: from mail-wm1-x332.google.com ([2a00:1450:4864:20::332])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjKE6-00000000Mkq-2vJN
	for linux-arm-kernel@lists.infradead.org;
	Thu, 31 Dec 2026 17:46:12 +0000
Received: by mail-wm1-x332.google.com with SMTP id 5b1f17b1804b1-4bf48982fa0so5409755e9.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 31 Dec 2026 09:46:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sartura.hr; s=sartura; t=1798739169; x=1799343969; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=lXUcU2EVNvWUDmoWek0ggT9XHrx9UUiPgZ94f9Y3GN0=;
        b=FT8n17BgREmajyLdpDw5bLmOmO/Lte7HBgOLyyM1+qhjk20pq50pAwcceyqke2L3v4
         /Km4WEW8V4NVmCrEOq2XrrHv+dPfFNMVm+5kaNAnuRkd7qyaSuLpxUj4/2Ps7eUGoIsl
         Fb3RxmsXin5uCDMWQXL4rJOzf8NqiSnvPyn4j8unBCKo/Hh5c2AvNRTFu8wodmmkEuy8
         czf/bwqI+AL6pJzXDyO/a/Cwu2rL9D2+d8/2Ab5UZyoHnPwe/6DCHr4/tEDrE4lMSQcL
         tMppAlSO1odbmKdSYOPyaYeKdNdUjTLSWZFN50htd443y/5TYPLPt0+4UDpt00tE0IPP
         SO5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798739169; x=1799343969;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lXUcU2EVNvWUDmoWek0ggT9XHrx9UUiPgZ94f9Y3GN0=;
        b=OUSkNReDmLRSl/ar1zN9HNJNjmajmNTmqZMi8MDfOvDl+nlpp+YVpOc9UlzyzLpL6F
         3n78YzzVRuQReph81zMUBuuEX/lEAsBD9lnFBJi9KDXurZIf0iOy1h8hcwK1MXDgW0GE
         Puj3AvWpDLtqX6lt3Mn2bfUyeBzytZQI4zqzfM6LloNUrrImwHNvhBATvXz607RQgPXu
         0EPtBACAh3CMnWJgMSZdfkCbVXTpe/IKiReElDJUUoDM7X/22urzHKa6vz84Sj/PGCh1
         wNC7RwH7uH/hlFviAGUL4rAchbFfKGIQX2IS/II448+watY6PXq3BaE49TXVYUh4gyke
         wBMQ==
X-Forwarded-Encrypted: i=1; AL+hErF1FPAV0crymD/CSmij6nZx5E/bmwYBhw/RfnMhPDhaRoTSaEua1gDin9HwnJy/ubiRxKuNzhHn62lXM1doqGnF@lists.infradead.org
X-Gm-Message-State: AB4q+uGEZcSgLBD+r/zhLi5xX4kbBeo++27G5qatB2f/Tejrk+xKVA6y
	WnuYlp0IGnqIsyac18BW91ywWe1HJm3atM075PFCWTcRtbWjEMQuito/gxugZKDkMs0=
X-Gm-Gg: AZFdTZdi7H4FLZ4OA2RHbEzHN5Hn9m7Jw0pdHUb+mMAAglIwJwo7xZhAyLH1clFvpf8
	3RLjL7NFOrryKWr8Hv/VL1oSXYITfw+ryl02ex58T7x05U/Ffd0vZD+zCHFXD8wGGTjN3mlCYxh
	zFnTCRv/i9lkZw64W3Km/RiANilW6w1u3U9EP/Sog2WWE8lZUJ3yWtKoMgzkac99x3Aj8hbnrik
	+YOi2b4jA650p7IkWcjFN3FxTbogs7zPP1QL+YrnlbOlKTFXf7ygtsK0HEJXV5qMNfpsho2HgQW
	PU67XEvnrUx64+CTYF340HVU8O5b+8h8DvTGL50TzGgGh8yyq0GLGDAcL8mj0h0pvdCiivEYzHW
	Kb4gB/USyDj1KH5V0stysqY/6npzNgeTQFZP0ShFUOUkrUVtorR9NGHXTlScxcG+F5dQjCh735y
	8OIPfgFsMUBVfyeLaayu0ulOniwUos06tpSmEnakO3SVefr2z0b9riiF65sgmagRAG92Jv3m8hg
	/huiPs13lgC5aed/vorzlPnwk23O23biLfrJb79npn5TUVEUCwQdvGqej39xlEffB0QGRMtrWbn
	WznkYUEj408O21433FeSmPhGNIyW9XSOEK77xfY81lrhxA0hamn3Qx9VTHzRYZ9Xz1va1voAkW1
	BRHFIoelZpWjJMmXtygvOPxMUvAF2YgIptoAOd2v83IiucIPTvtwOVjvqz11gNXa8S0G1vuPvkY
	DePpA3KaFvNOirc7ld4p7TADZgbeMtOg40H12y0RZrmGxw
X-Received: by 2002:a05:600c:6a90:b0:4bd:b9c9:550 with SMTP id 5b1f17b1804b1-4bdcf8bfdbfmr340754005e9.33.1798739168827;
        Thu, 31 Dec 2026 09:46:08 -0800 (PST)
Received: from threadripper-fedora-workstation (d-zg2-125.globalnet.hr. [213.149.37.125])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb101d0a1sm954853875e9.5.2026.12.31.09.46.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 09:46:08 -0800 (PST)
From: Robert Marko <robert.marko@sartura.hr>
To: ulfh@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	nicolas.ferre@microchip.com,
	alexandre.belloni@bootlin.com,
	claudiu.beznea@tuxon.dev,
	aubin.constans@microchip.com,
	ehristev@kernel.org,
	adrian.hunter@intel.com,
	linux-mmc@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Cc: luka.perkov@sartura.hr,
	Robert Marko <robert.marko@sartura.hr>
Subject: [PATCH v3 0/5] mmc: sdhci-of-at91: add LAN969x support
Date: Thu, 31 Dec 2026 18:45:05 +0100
Message-ID: <20261231174601.1011498-1-robert.marko@sartura.hr>
X-Mailer: git-send-email 2.98.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261231_094610_758336_D6B8A343 
X-CRM114-Status: GOOD (  11.55  )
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series adds support for the two SDMMC controllers in the Microchip
LAN969x family. It also enables the onboard eMMC storage on the EV23X71A
evaluation board.

The LAN969x SDMMC controller uses the same internally generated base clock
layout as SAM9X60. However, gating its clocks during runtime suspend leaves
the controller unable to complete software resets or stabilise its internal
clock. This behaviour is similar to the "GCLK cannot be stopped" erratum
documented for SAMA7G5 in Microchip DS80001016.

Use Claudiu Beznea's clock management changes to keep the LAN969x SDMMC
clocks enabled across runtime suspend, while preserving the existing
behaviour on SAMA5D2 and SAM9X60.

Describe both controllers using the fabric clock for the bus interface and
their respective generated clocks for the controller core. Use clock rates
suitable for the supported SD and eMMC modes, including 8-bit eMMC DDR on
the EV23X71A.

Tested on LAN969x hardware with an 8-bit eMMC operating in DDR mode.

Signed-off-by: Robert Marko <robert.marko@sartura.hr>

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

Claudiu Beznea (1):
  mmc: sdhci-of-at91: disable selectively clocks on pm runtime

Robert Marko (4):
  dt-bindings: mmc: atmel,sama5d2-sdhci: add LAN969x compatible
  mmc: sdhci-of-at91: add LAN969x support
  arm64: dts: microchip: lan969x: add SDMMC nodes
  arm64: dts: microchip: ev23x71a: enable eMMC

 .../bindings/mmc/atmel,sama5d2-sdhci.yaml     |  1 +
 arch/arm64/boot/dts/microchip/lan9691.dtsi    | 22 +++++++
 .../boot/dts/microchip/lan9696-ev23x71a.dts   | 12 ++++
 drivers/mmc/host/sdhci-of-at91.c              | 61 +++++++++++++-----
 4 files changed, 81 insertions(+), 15 deletions(-)

-- 
2.98.0



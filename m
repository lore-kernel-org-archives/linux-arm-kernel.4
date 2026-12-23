Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7D75606A339
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 12:01:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hGN2j9Sd;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JQu3reX5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=sSGHhoEy8MNlrw+kmyoINzN/ijLrLCt3ue+yhIkEzGo=; b=hGN2j9SdLPl0Sf
	c9jH2bigd4wDZDNyiw/QRXqGaoSmVRc0+hbaxaauBWa625ZnyyQX7q4jWXcFgH98s4Ry8Q5xHp1c6
	2YSCU4vWfYERxx/aRpFoqdsGEm+Xk2s4Ei6Rb9c14zv5JYeLeVIO3oo8LLuYpZWys9Y20H/INOSii
	Xv9h2KeUQatqcEJYJZCw8Mqqq7d7e1OfxHwf7aW3yQrlJLwronHRAV0DyLAhJpzd83+hM2JGSjpZF
	2EwFU61YDmHsX21gt2E0C7k69w2AqgE8yEbd29gxCnieppUe8O+ufOJ58vGwdUxi4/XjyhvDELcY9
	r+hYnBYZs1B8I1EKwLvg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgL2P-0000000D68n-1BYK;
	Wed, 23 Dec 2026 12:01:45 +0000
Received: from mail-pl1-x634.google.com ([2607:f8b0:4864:20::634])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgL2M-0000000D66U-1JK6
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 12:01:44 +0000
Received: by mail-pl1-x634.google.com with SMTP id d9443c01a7336-2f72cbf9d45so13728645ad.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 23 Dec 2026 04:01:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798027301; x=1798632101; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sSGHhoEy8MNlrw+kmyoINzN/ijLrLCt3ue+yhIkEzGo=;
        b=JQu3reX5zRARhgUDuaCRkHwOiMS5u+bhAbReD9c4V1vCMPLW+RfflYIKdGttnZoErE
         pf7b5jei2aWvki+CatIV1l5RnLXx8FLVmmORt3u1ujDOy1b+x/IXOznEjwwiUzjjH8xy
         3D3rlvbpHICEV0lITBwKLok7jlGNCYvnwtpanOH0iFU0SlW8eS9pvmc+XMUvEOY/CSoh
         FAEpuDu5/hYr9SfqCYtD+KP+QwH679Qe2YRg2g6IEvYAY87ETRuozJFXG9TOrVND3kEw
         +pMRCYP2S/qer+Q086deC1xUk9rVuLd2cLsjHScZhW7wBVyjFVYftF3DklyPZklAsx8H
         yPDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798027301; x=1798632101;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sSGHhoEy8MNlrw+kmyoINzN/ijLrLCt3ue+yhIkEzGo=;
        b=ymV1eVvXQfA3vIGqnHpCYId+Vlow47CpCBi/N2mXRa3GTxPczdO9/i1uM5KJH2o6+A
         6Ua3xVEkMXpVPZfAqZAfhFBiBIcalpSLxSEGb6vKtrT2upkcEo/QEsMqqdetFNkXJ1Mm
         ik5n4RPHP8/QcZtk/nd3yfvYGKR0LeSiSbN0LBtdiL7Yn1wueSC+ySVRmkv45psbY2Tj
         iRGb9iJlbGCuMHbuHibNgs+hzDfkYKSa4MrAVUUofRbxZjjSWc03QcrY+OjxS8S5cMmO
         CewwNyoGF65MGiI3bDG9rQa6Z29bIehR0t8EaLpn8Jlf2rhqP1QNV766mJiiMfLdmqPX
         TltQ==
X-Forwarded-Encrypted: i=1; AL+hErEIGx1zYKRuggu+vnfBRasNl6v661v0gA292tNE2vEUj1YHu6nXukQFE3Th8azz01BWu6FNrjkpnqgt7nysmEYw@lists.infradead.org
X-Gm-Message-State: AB4q+uHSmSE4DxMcWs+z2iFhLGsm9vLtLhWPj8N5+t3YzThTRt9v4v/4
	Pxy5DzqRvjR4H20g7AQbpzYs4jX0THiZdKEfq+MJjIUh1xfdItXLXMUp
X-Gm-Gg: AZFdTZd67w9ARL84vHXHZQcSOSO1T6WFkxyP0K4TrjrgGk3OSQd8R2UZzdkSk1wKdRY
	hkNszEpuM6QYWk90hUac6APgqhFDFqPUIvbkLFHXbBothM3hl8mWpXA4Lo6+rtiBCWNKuRLQ3Ak
	SVAXB3a4nnQokXPIr5vIR5V7B314SwLnc48LMWfYTdI6p0OWFeyHsafj8zt92KCSL2Sfni90YP3
	LFajJf5cc7Kprw1a5eoCAo8tKpNKoL9CgW12hZ0eSNWk8S3A02tADEXyYtWOkMUTwhQwaRMo9PL
	3Fw85x3ZrSaPI5alJgY7PXtN4rF+k8xycaOq2hgL0UHhL489jEpzOG+gAgImIGtsrBK7txR2txV
	AsdxVLag/JpT7gEirhbenWpTsXCkg/g96LU0SzSgDi4frtSXz9I+zK3RfITiF68RjaHqNNnNg/d
	HUoM1jcuLzitypmJbxZtobK9O+ylSAO4E4Spl8J3j4r3dfdBaBeySV4vrjo3Sl37fgS4ug02Gvw
	EN/tb66/WqdC/xBZ6UG0POuCH9uWvHLpiHctm2C1jYAYFN9xt/fTSMCkXPE/ei8/8GKGgSYWwpG
	0l1ngohrBr15VdhdbAmtwfH7b2UI29HAZ1el4jHm8z+NsO/5Telz7vAvPdRqYRbpQ+LvaaizsBP
	yhMl1WEvkslKQ
X-Received: by 2002:a17:903:94b:b0:2f0:a904:dd15 with SMTP id d9443c01a7336-2f77210e90dmr42983215ad.24.1798027301268;
        Wed, 23 Dec 2026 04:01:41 -0800 (PST)
Received: from BIH-L-56496.youdao.internal ([103.135.240.82])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a212744sm92737215ad.22.2026.12.23.04.01.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:01:40 -0800 (PST)
From: Wendi Mao <maowendi230@gmail.com>
To: Mark Brown <broonie@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>
Cc: linux-spi@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	Wendi Mao <maowendi230@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH 1/2] spi: rockchip: Preset mode polarity in prepare_message before CS
Date: Wed, 23 Dec 2026 20:01:15 +0800
Message-ID: <20261223120116.607-2-maowendi230@gmail.com>
X-Mailer: git-send-email 2.56.1.windows.1
In-Reply-To: <20261223120116.607-1-maowendi230@gmail.com>
References: <20261223120116.607-1-maowendi230@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_040142_373125_C1F6AF7E 
X-CRM114-Status: GOOD (  18.00  )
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Commit 3a4bf922d42e ("spi: rockchip: Preset cs-high and clk polarity in
setup progress") presets CPOL/CPHA and native SPI_CS_HIGH (CR0_SOI) in
rockchip_spi_setup() so SCLK and CS reach their idle levels before the
first transfer, because rockchip_spi_config() runs from
rockchip_spi_transfer_one() after the SPI core has already asserted CS.

However, rockchip_spi_setup() only runs on device registration or
reconfiguration. When a shared bus switches between devices with
different clock polarity (e.g. CPOL=0 and CPOL=1 in either direction),
or on the first transfer after system suspend/resume if controller
register state is lost, ROCKCHIP_SPI_CTRLR0 still holds the stale
polarity when chip select is asserted. Updating CTRLR0 in
rockchip_spi_config() can then introduce an unintended SCLK edge or
change the polarity of a native CS while the device is selected.

Implement ->prepare_message() in host mode only (called by the SPI core
after auto_runtime_pm resumes the controller and before asserting chip
select) to program CPOL/CPHA and native SPI_CS_HIGH in
ROCKCHIP_SPI_CTRLR0 before CS is asserted. Skip the write when CTRLR0
is unchanged, and read it back after writel_relaxed() so the update
lands before asserting a GPIO CS.

On RK3562 with a 5.10.160 vendor kernel, bypassing ->prepare_message()
for a dummy mode 0 device left CTRLR0 set to mode 3 from the previous
touchscreen transfer even after SER selected the dummy device. With
the equivalent fix backported, CTRLR0 matched the requested mode
before SER selected either device on all ten mode changes.

Preserving other native CS channels' SOI bits inside
rockchip_spi_config() is left as a separate pre-existing issue.

Fixes: 3a4bf922d42e ("spi: rockchip: Preset cs-high and clk polarity in setup progress")
Cc: stable@vger.kernel.org
Signed-off-by: Wendi Mao <maowendi230@gmail.com>
---
 drivers/spi/spi-rockchip.c | 40 +++++++++++++++++++++++++++++++++++++-
 1 file changed, 39 insertions(+), 1 deletion(-)

diff --git a/drivers/spi/spi-rockchip.c b/drivers/spi/spi-rockchip.c
index 2cd2af3eb..4719b8122 100644
--- a/drivers/spi/spi-rockchip.c
+++ b/drivers/spi/spi-rockchip.c
@@ -681,6 +681,43 @@ static int rockchip_spi_target_abort(struct spi_controller *ctlr)
 	return 0;
 }
 
+static void rockchip_spi_preset_mode(struct rockchip_spi *rs,
+				     struct spi_device *spi)
+{
+	u32 cr0, new_cr0;
+
+	cr0 = readl_relaxed(rs->regs + ROCKCHIP_SPI_CTRLR0);
+	new_cr0 = cr0 & ~(SPI_MODE_X_MASK << CR0_SCPH_OFFSET);
+	new_cr0 |= (spi->mode & SPI_MODE_X_MASK) << CR0_SCPH_OFFSET;
+
+	if (rs->cs_high_supported && !spi_get_csgpiod(spi, 0)) {
+		u8 cs = spi_get_chipselect(spi, 0);
+
+		if (cs < ROCKCHIP_SPI_MAX_NATIVE_CS_NUM) {
+			if (spi->mode & SPI_CS_HIGH)
+				new_cr0 |= BIT(cs) << CR0_SOI_OFFSET;
+			else
+				new_cr0 &= ~(BIT(cs) << CR0_SOI_OFFSET);
+		}
+	}
+
+	if (new_cr0 != cr0) {
+		writel_relaxed(new_cr0, rs->regs + ROCKCHIP_SPI_CTRLR0);
+		/* Ensure the CTRLR0 update lands before asserting a GPIO CS */
+		readl(rs->regs + ROCKCHIP_SPI_CTRLR0);
+	}
+}
+
+static int rockchip_spi_prepare_message(struct spi_controller *ctlr,
+					struct spi_message *msg)
+{
+	struct rockchip_spi *rs = spi_controller_get_devdata(ctlr);
+
+	rockchip_spi_preset_mode(rs, msg->spi);
+
+	return 0;
+}
+
 static int rockchip_spi_transfer_one(
 		struct spi_controller *ctlr,
 		struct spi_device *spi,
@@ -954,8 +991,9 @@ static int rockchip_spi_probe(struct platform_device *pdev)
 	ctlr->max_transfer_size = rockchip_spi_max_transfer_size;
 	ctlr->handle_err = rockchip_spi_handle_err;
 
-	/* Only register atomic transfer in host-mode */
+	/* Only register atomic transfer and prepare_message in host-mode */
 	if (!target_mode) {
+		ctlr->prepare_message = rockchip_spi_prepare_message;
 		ctlr->transfer_atomic = rockchip_spi_transfer_atomic;
 
 		ret = devm_register_sys_off_handler(&pdev->dev,
-- 
2.17.1



Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A03F4606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 29 Dec 2026 07:01:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wo43xAgc;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bPe2weJP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=MPKF+ZEafZ6VoGKvE+2qWRxWNiOKHH57FMH9cvPCC40=; b=wo43xAgcuJkoq2
	cdzIWh8EocwqzU+mbfSfxmCwo7UB9nlQFOdbiTwZj2ijohOm541mGoMpq/SVv4bhHVnXq4hl/kFUl
	V5uqbyAbQjq9x5cfdvvJmVzlnHMfGdEH0/fYPxeLILF8BrH5RcRSezt3wCjZnbbYEVRLi+k6+ES6H
	j7d8NgzGtkV6xmpUfRjNYLTyax/yDleVVzpfu7bSZqXl9nPNqGjfbnSZwN7cKblldglmcSKM85rnA
	RwcgmYuYaPQ0rnx/jN7xXO+rvUt3wjLllywpy/rn/dTz3sH9OBcwyec3NaQHnbMrafIDSQnV+Itmr
	i3BtG/xPGQiB6ikA7aEg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiRCm-00000003V8P-2JUY;
	Tue, 29 Dec 2026 07:01:08 +0000
Received: from mail-dy1-x1330.google.com ([2607:f8b0:4864:20::1330])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiRCi-00000003V6a-2Aqc
	for linux-arm-kernel@lists.infradead.org;
	Tue, 29 Dec 2026 07:01:05 +0000
Received: by mail-dy1-x1330.google.com with SMTP id 5a478bee46e88-38d387cb0a3so2293084eec.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 28 Dec 2026 23:01:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798527664; x=1799132464; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MPKF+ZEafZ6VoGKvE+2qWRxWNiOKHH57FMH9cvPCC40=;
        b=bPe2weJPHdmm/y8FwczYzLBtyqUcfxiimbC796ULDCfDuVChhfg5y0faY+w0ePqGOW
         Wt53RWkjErIzgA1MWf//1uymFUu7Aj2w8a/ffXcEAAiN5eHTLpH8AqliXvmlFKqb7j6m
         Gg4vt7LUWZIZA0WSJK8HoLF/4TND9zyi1g6NQ8PqBlamNcWNbLcs3+91ZrpyI6iu8M9V
         gbhvW4Bi1ZFq4QH7eeOjt1ZzLCT9PYYRO1it2D9LvfOjLyGDLQjnv6CmIuDfLvC13nn1
         dYZS7LN/5fMoV+oItNWDJgaL7U9Dl1hMUyoyQE8govIb+E4YX1BqvY+eeQwk2Pykksfw
         KZoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798527664; x=1799132464;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MPKF+ZEafZ6VoGKvE+2qWRxWNiOKHH57FMH9cvPCC40=;
        b=LCEtHOBEBIm+ARVVK1izZ7zolGXaA10uFdsqqkVtUeuIfts71bEGlg22ECuZrvluer
         32Fuf5z7URaSWigNL2Jt5QwcoiOZ8nULUChkppknwpjYpkFmk08nSiZqzbODqabLWk6z
         ffZRsvClgXSUelsNKVtMHuJadVEd6pf7RI5aKzw9rG5fRX3Nt2vzvkVtTMCYth2sre2R
         AyAIl1yPBJMbCF9ObPtCJD0Rk1du8f5NsfiXA8zrqPOiRGFQgr2lAEiiUBfZeUVkdiIa
         1OuTz9UYHnEGcCktr3lOctKPKn2yP6jm/tn51A5SlOy2bWYH/CFCoE4BL4QlSghUAK9W
         l8AQ==
X-Forwarded-Encrypted: i=1; AL+hErGI6G7VwPQx9rDIWFPDMm5RSQPajFp/lxkEJS24C3FyuWlCdie8V9bjwIqxVf1GeIAkABMxVe3UHXl3YeUVe6hQ@lists.infradead.org
X-Gm-Message-State: AB4q+uHnsaGHgqXrr7iDcqyk5cIR4m3ZRMtJqLaafzwwtIiLwm7j+/L6
	aryiCrIXVAdZImtowseAnZGqJAERNEXjdHm91tI/fUAh7pDrPzwUorf0
X-Gm-Gg: AZFdTZcvzT0ZM3vIiMBNTkGlN5bTsQ7JWzyLNizqUK3sVBZr8ok9GvCJK55ORhmXWew
	ZbWfjf4AzDHScaPgJCBp7PYgtvpQ6QjvtyGJF+U5BdayxhfFmHhsRFD9DRTfevIPl1EByzoDeL+
	XexyentPnCgGGYU9K9n2L6Twfs12F22PaivnBMp0S/h0skT14qn7GDrnCDZKPs5Q9yNDBF/ANCX
	30AQkUPUskUNEYTdN9D7Fs8w4LtJACnpsK9Mj61B5Ej959jH1GDP0WGze6RZaBeyJg/TvxbnSkC
	e5vRH4eS+B0g40hoyBFaxhWbMCM0ntU+sG6u9mbwR+X7+Wracw4w6yMwHlnX5cEH3ufS1wld0TS
	aiYiPSFQJIvGUMvnX+E01tA3gsw0Hsf1zn4GLcVjM4wA9ldo3YHuBtv7N+XGDMvzpCUI8NW8Z1m
	SeHbg4+Nea6BDGofiW5YdDx/GlzUcsgU+aB2omf0ZoDJakhTh+tnVRpKX19ZsNNGytNxJy+6Zo5
	287e9kDmgsJnn5jBD/sKlNphxncLln1B9/xj456sBMmB3xBW6lePoTrGUEw0C8pIIK4ab47taaF
	7KphrfEG4McVBNWMydrK9SMnXdeqlQgdwcLLy4C7KB8XPizCnfiHrVTXv2+AYN8b13w=
X-Received: by 2002:a05:7300:a202:b0:38a:c2d4:6025 with SMTP id 5a478bee46e88-38ad4a71408mr24797180eec.7.1798527663304;
        Mon, 28 Dec 2026 23:01:03 -0800 (PST)
Received: from aaron-m75q ([188.253.120.162])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f8c886csm95240158c88.10.2026.12.28.23.00.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 23:01:03 -0800 (PST)
From: Yaozhong Li <yaozhonguwl@gmail.com>
To: Lee Jones <lee@kernel.org>
Cc: Heiko Stuebner <heiko@sntech.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Joseph Chen <chenjh@rock-chips.com>,
	Chris Zhong <zyw@rock-chips.com>,
	Zhang Qing <zhangqing@rock-chips.com>,
	Sebastian Reichel <sebastian.reichel@collabora.com>,
	mfd@lists.linux.dev,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v8 2/3] mfd: rk8xx: Release power hold GPIOs in power-off prepare
Date: Tue, 29 Dec 2026 15:00:24 +0800
Message-ID: <20261229070025.647-3-yaozhonguwl@gmail.com>
X-Mailer: git-send-email 2.55.0.windows.3
In-Reply-To: <20261229070025.647-1-yaozhonguwl@gmail.com>
References: <20261229070025.647-1-yaozhonguwl@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_230104_562770_90B08815 
X-CRM114-Status: GOOD (  19.73  )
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Some boards require the SoC's power hold GPIOs to be released before
the PMIC shutdown write. Request the GPIOs before adding MFD children
so a deferred GPIO provider does not require tearing them down again.

The final power-off callback runs with interrupts disabled. Release
the GPIOs in order and wait for the optional settling interval in a
blocking power-off prepare handler. Register it only when GPIOs are
present. Leave the PMIC write in the final power-off callback.

OpenAI Codex assisted with the driver changes and commit message.

Signed-off-by: Yaozhong Li <yaozhonguwl@gmail.com>
---
 drivers/mfd/rk8xx-core.c  | 46 +++++++++++++++++++++++++++++++++++++--
 include/linux/mfd/rk808.h |  4 ++++
 2 files changed, 48 insertions(+), 2 deletions(-)

diff --git a/drivers/mfd/rk8xx-core.c b/drivers/mfd/rk8xx-core.c
index 058cd4ed..7d887b68 100644
--- a/drivers/mfd/rk8xx-core.c
+++ b/drivers/mfd/rk8xx-core.c
@@ -11,6 +11,8 @@
  */
 
 #include <linux/bitfield.h>
+#include <linux/delay.h>
+#include <linux/gpio/consumer.h>
 #include <linux/interrupt.h>
 #include <linux/mfd/rk808.h>
 #include <linux/mfd/core.h>
@@ -667,6 +669,21 @@ static const struct regmap_irq_chip rk818_irq_chip = {
 	.init_ack_masked = true,
 };
 
+static int rk808_power_off_prepare(struct sys_off_data *data)
+{
+	struct rk808 *rk808 = data->cb_data;
+	unsigned int i;
+
+	/* Release the power hold lines before the PMIC shutdown write. */
+	for (i = 0; i < rk808->power_hold_gpios->ndescs; i++)
+		gpiod_set_value_cansleep(rk808->power_hold_gpios->desc[i], 0);
+
+	if (rk808->power_hold_delay_ms)
+		msleep(rk808->power_hold_delay_ms);
+
+	return NOTIFY_DONE;
+}
+
 static int rk808_power_off(struct sys_off_data *data)
 {
 	struct rk808 *rk808 = data->cb_data;
@@ -766,6 +783,7 @@ int rk8xx_probe(struct device *dev, int variant, unsigned int irq, struct regmap
 	struct rk808 *rk808;
 	const struct rk808_reg_data *pre_init_reg;
 	const struct mfd_cell *cells;
+	bool system_power_controller;
 	int dual_support = 0;
 	int nr_pre_init_regs;
 	u32 rst_fun = 0;
@@ -851,6 +869,22 @@ int rk8xx_probe(struct device *dev, int variant, unsigned int irq, struct regmap
 	if (!irq)
 		return dev_err_probe(dev, -EINVAL, "No interrupt support, no core IRQ\n");
 
+	system_power_controller =
+		device_property_read_bool(dev, "system-power-controller") ||
+		device_property_read_bool(dev, "rockchip,system-power-controller");
+
+	/* Request the optional GPIOs before registering the MFD children. */
+	if (system_power_controller) {
+		rk808->power_hold_gpios = devm_gpiod_get_array_optional(dev, "power-hold",
+								      GPIOD_OUT_HIGH);
+		if (IS_ERR(rk808->power_hold_gpios))
+			return dev_err_probe(dev, PTR_ERR(rk808->power_hold_gpios),
+					     "Failed to get power hold GPIOs\n");
+
+		device_property_read_u32(dev, "power-hold-delay-ms",
+					 &rk808->power_hold_delay_ms);
+	}
+
 	ret = devm_regmap_add_irq_chip(dev, rk808->regmap, irq,
 				       IRQF_ONESHOT | dual_support, -1,
 				       rk808->regmap_irq_chip, &rk808->irq_data);
@@ -872,8 +906,16 @@ int rk8xx_probe(struct device *dev, int variant, unsigned int irq, struct regmap
 	if (ret)
 		return dev_err_probe(dev, ret, "failed to add MFD devices\n");
 
-	if (device_property_read_bool(dev, "system-power-controller") ||
-	    device_property_read_bool(dev, "rockchip,system-power-controller")) {
+	if (system_power_controller) {
+		if (rk808->power_hold_gpios) {
+			ret = devm_register_sys_off_handler(dev, SYS_OFF_MODE_POWER_OFF_PREPARE,
+							    SYS_OFF_PRIO_HIGH,
+							    rk808_power_off_prepare, rk808);
+			if (ret)
+				return dev_err_probe(dev, ret,
+						     "failed to register poweroff prepare handler\n");
+		}
+
 		ret = devm_register_sys_off_handler(dev,
 				    SYS_OFF_MODE_POWER_OFF, SYS_OFF_PRIO_HIGH,
 				    &rk808_power_off, rk808);
diff --git a/include/linux/mfd/rk808.h b/include/linux/mfd/rk808.h
index 7ffc904c..eda111e4 100644
--- a/include/linux/mfd/rk808.h
+++ b/include/linux/mfd/rk808.h
@@ -1459,6 +1459,8 @@ enum {
 	RK818_ID = 0x8180,
 };
 
+struct gpio_descs;
+
 struct rk808 {
 	struct device			*dev;
 	struct regmap_irq_chip_data	*irq_data;
@@ -1466,6 +1468,8 @@ struct rk808 {
 	long				variant;
 	const struct regmap_config	*regmap_cfg;
 	const struct regmap_irq_chip	*regmap_irq_chip;
+	struct gpio_descs		*power_hold_gpios;
+	u32				power_hold_delay_ms;
 };
 
 void rk8xx_shutdown(struct device *dev);


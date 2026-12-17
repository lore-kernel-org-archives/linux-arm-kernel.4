Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF719606A321
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 04:15:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vTLzleV/;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z/BWorTi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=MPKF+ZEafZ6VoGKvE+2qWRxWNiOKHH57FMH9cvPCC40=; b=vTLzleV/SjlKGQ
	Ras6Gap1P9tWdVPm5EbgwEOR+IzELbHC14QGROfEVRudYvqQ0Z0UI8sA0BYy1AdcdYe0YSbaK2FBJ
	E0I4a+mtR+MUrbtsm0pO/sVMAi4m+bZU4QQkpSiCPQslvYFDZONXRbS9LExk0i14eR4QqL/e37aP7
	jBd28O1aDKNI1Ly2Pbyxch5HPaqlgFlapBrxHc00NXGTsRSCFv76iFa342ECnkBuSvyJaFY3tKRaf
	TnMLZ+EeRNFMTVnLWmGwvhTsPAUc9neNEHGDXIx+j5OuMiEGljZgaDnJqLD2V39hDX4QDjYgn7tYB
	+ErX0PeYjWFkIiU6sg9g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe2tR-0000000FfDF-1gDV;
	Thu, 17 Dec 2026 04:15:01 +0000
Received: from mail-dy1-x1336.google.com ([2607:f8b0:4864:20::1336])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe2tJ-0000000Ff6C-3ZkL
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 04:14:55 +0000
Received: by mail-dy1-x1336.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso804141eec.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 20:14:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797480893; x=1798085693; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MPKF+ZEafZ6VoGKvE+2qWRxWNiOKHH57FMH9cvPCC40=;
        b=Z/BWorTichX8Rl+/6mgxzPJ1K2ZmJ9eAA3usbMSSlNXQL6rhtnnIfHBRJVx1zFRzrF
         nVOAaB9QXtUY+8iaDCjZIRd7Ira9ZaFNQtCLLpaVX5eS6eGeQps86kolGxuRF4OJRCzc
         4+BrTOT3VFvR2gmRFGps00z/EgEp6/zh9Lue0LvX0ORkotrqb7bB/yjBaylEZisirFzq
         uZYgbGugaD121wDeNN7P3C9Omx0yOkA0NwR6yeIzwryuREey4Kf/Mybpsi2DGrifd59U
         SGl9gBgvFc52glaeljNCUhVfkEWRZ/f1IzZtBsGYHx1JHF0oYmY54A5sD99zhIces9EG
         u15g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797480893; x=1798085693;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MPKF+ZEafZ6VoGKvE+2qWRxWNiOKHH57FMH9cvPCC40=;
        b=vdm/K60rU2ols3pn9fLYcrjgBK/E6uijKUZ1tvP4dvE0kt+gVqqXP73KT/SyF2YfDX
         wtXHDjo59E0Ry7Vm0rbUHZsnrz6Zwjkm+SfNYyfDpIG6EPm8FX/I5684m4V9uCw2Pbzw
         4FlRHdrVVyEFAdiFQYLEM6Rr5CYk40wJnDXX8fMvT85t8OpTnOe2mzFSkVCy7VuJJ6S3
         AN2rqKc5t1XSYw7OYq6a8HsS3ArVsdkX7303QUlnc7ktKvb2C4cKrTfe/zGibJCSJMZm
         aNakt9TwslFqbbroR08kcmAlMQr64SZtUDMj3tTSgpWXnPn4g61dr3oSP+t7+mQ8xMUy
         iKAA==
X-Forwarded-Encrypted: i=1; AL+hErEq9mfrTazAMYSBwPTCwU0+zFktY/kk/dYZOfi3dSdoXHASUD6oJ9IQwYNnh/XlsuIiQ/KKTD7X/Qz612g+T9gE@lists.infradead.org
X-Gm-Message-State: AB4q+uEAMXrQPP/piowCRaOJZD3ZhYlaqkr0vZLHt/c7CSgd6R0SYLJQ
	/fFSumzz189NrkUnULysQVhhqv3K2F9IWklcqZ+tZvshjkM5DbKUa6Vx
X-Gm-Gg: AZFdTZfY0GsCIwAjcPCewfYSGwBfws+BNKffPxJtu7jCQZDZoUEn1NF43kCXea9dwWc
	8Y82wIRUk7EYcZKG7T/rohaUdPdqFgUfoT7tbs/6a+HZDS3vdCdreR8AXh3ov2ZaigHo47+ThWj
	VaR7P78batKOs0uYzWvwHYhvwGryJH7e7aHUFLQlSXCPfqZYNXIlI4uti8ArmQPQtAw1qz2apx+
	m3ZQ16p6ZjgGfkfj0jmykQ6d+z3BP8X4cP86BY2cHt0Od/k0BRUwdFhqYwDcfYY8VvUvzSgnkym
	XfPgrOxxclpJ74lXw+qImNN+qkh6B/F/In1jJagLevsxqU9cZtfXEOtLyj1HYvNSUrSc+godN8J
	7M5A8NN39be40LaNssg7YjT2Y7phldTryba0ria/7F+84hXt1rd6efVVqRpwA+btDYhwzXvnuLI
	fvAgXABUGhEvkLkfHfvLRDsn7cUhEswk6Hots8oLFyuZoIIv/VRdSMGnRZb4G/8s34nxg19CKTs
	9ACapGZM1GUnQ9GyCOdOT50NOS/X4gZBp6p2NmImIeWUYxyNoNsExFetXZxEUyWmBiE/Q6oQADB
	iXAx5XgqP6YCJC1Q/TJODylYYzzqw+tHDXhMPQ4Dcrq/nQvpVwReQP5J6Y3CzJQVcbA=
X-Received: by 2002:a05:7301:4593:b0:36d:3c0f:cc6f with SMTP id 5a478bee46e88-38a721ec931mr804278eec.3.1797480892725;
        Wed, 16 Dec 2026 20:14:52 -0800 (PST)
Received: from aaron-m75q ([188.253.120.162])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a682d0sm18143399eec.27.2026.12.16.20.14.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 20:14:52 -0800 (PST)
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
Subject: [PATCH v7 2/3] mfd: rk8xx: Release power hold GPIOs in power-off prepare
Date: Thu, 17 Dec 2026 12:14:25 +0800
Message-ID: <20261217041427.926-3-yaozhonguwl@gmail.com>
In-Reply-To: <20261217041427.926-1-yaozhonguwl@gmail.com>
References: <20261217041427.926-1-yaozhonguwl@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_201453_927117_06218D88 
X-CRM114-Status: GOOD (  18.99  )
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
X-Spam-Status: No, score=-13.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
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


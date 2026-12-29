Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D637606A69F
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 29 Dec 2026 20:26:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=T9+/l/lM;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PtOgkcga
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=qEE8QnzGAwYeOkA1uKkTBEfXRfVsOC/MWvpf8sEhxXU=; b=T9+/l/lMVXSvhf
	AE7mis4o5c5iSP0823O9+oeHDdFes6c+5GBimEUFw8W7/S9ntOSYq2AfnAWW1pU30IymRoljYu0C9
	2s6PfeCWnuj4mmJDhiWZz7BTAi/T1CHyorVb7ec+X1ANzk64XS/vL6sy9DwbVesqlFYYUcZH03n4T
	KY6mecpZIi+wY7Sx5rbHTeTBVIGY8Clm7R99r7xAIEADgXqvynh7UPe0aRO60UaMrkh+SwwjxesCi
	HWo60w8JQg6VHSIl8HH/eazVCWRIP3itrakRuoScUEz3syY8G9zL/ocmf8E7k+7k8EGk4y0hd2BYa
	tNwPNaTWJBhmRLhM4U1Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xidmN-00000004YWe-17QM;
	Tue, 29 Dec 2026 20:26:43 +0000
Received: from mail-qv1-xf2f.google.com ([2607:f8b0:4864:20::f2f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xidmG-00000004YTj-2gga
	for linux-arm-kernel@lists.infradead.org;
	Tue, 29 Dec 2026 20:26:37 +0000
Received: by mail-qv1-xf2f.google.com with SMTP id 6a1803df08f44-926854129c9so16591906d6.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 29 Dec 2026 12:26:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798575995; x=1799180795; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qEE8QnzGAwYeOkA1uKkTBEfXRfVsOC/MWvpf8sEhxXU=;
        b=PtOgkcgat35ev98FCYRpyE6O27HchNfV3J4L/kRRWUo0doi+TG5Vo+lN1+9M/JIgZ2
         J4Sx4FWWP59fqwFiD/ndH15BftwURY1pwW9vuKpi4xXh17pJi9cxR8ovPdUahxCQzVLD
         NhKDJsDfsrLveLScw3Uxr+zPviiX7ZUJGIjntbLsGYahKh1UuNO2CuWA9Y3K8CM5BQNN
         XxHCRb45HbxqTDYKYewqyIqnK06rB5hA5OWsK8lrtASc/AljxK2CdW5gx6bwcDYohlhN
         ehlbWstKR/91B4GW0FKteKlW3dJtYETlC/NQS0BMWr+ZnyEDQmnvARZiicIKrqBD7Itz
         000A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798575995; x=1799180795;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qEE8QnzGAwYeOkA1uKkTBEfXRfVsOC/MWvpf8sEhxXU=;
        b=eLYsUZGd2ClvZ4UqVut2hFsbyqhMUfuuJI6la97yNluvtpyVTuDwP5dfVkyVegUzKH
         vM8ekt5+NgJe8FAxK6d7OIdxK3cJDYscja09Wb1iaQQjB6zT8xUdePYpWF12XATxvCgt
         zom0mIPXmEV5c4iW+WMpaJEInKVXso1u7Knpg+L7SCg5iBaR+JFy+xed/p0iYOfOp52U
         HCsUuJx7xzCK5t8Dsw7gHQrTewC1UAzMJRiYtO6kvvS34JgzSITH6ulvjVWrvGzzgCCW
         uNpAsdSVlUHDT0UPxoSaWezfSAhkj4o9SlvlDRh7op4eaOL/jRmJbJk6BHRFamkVj6LT
         N73g==
X-Forwarded-Encrypted: i=1; AL+hErGXK9HakIE6Tq0Pi3XORV7EEipiOdXmYE+WOdqkSQxuG/va9VxNicLSj0EgC5dcLTcZ2aWeHDZKWkCS8Jo/bVZR@lists.infradead.org
X-Gm-Message-State: AB4q+uFc9WhDKc/Tbxa5QDiF3cKVDUftyFyUhDpOHarXXsf4VqGr+9ea
	+Lceyf6Ekj/5SFKMLMuI/mmEvjkfzoHZndNdxP17pryZ4U5PcOXUs90N
X-Gm-Gg: AZFdTZeVLLQSYjWZs03zEDNWzlX3qla2kEqa1o7LyA9n1O8T+N+nTHR4qJK3KMTHxvy
	41PfQvLoRCoexmXibjzYKyuAyDG9Eu+7de0iU63Ru6AK8d7TzcazhJB9LkBnnr7mTnA5uknEg9X
	aryilZVTLRL4D4xzWSNh7TSsC9ruzqeMBfr0bIaJyfYGyWSQduchSmJmYoYg3oRqMTZRnlnsCvB
	4EdhRQYF3iDme5PbmOUhmdKtlGf+rAqtEli0ybWE9YE1Q3bNI+jdWsm8QH7A6otEsI97XwdiyuY
	Hm528gF8qkh4XLSvo4f8YrEvh2NkBbgdabihRHbISaeDSU0NEqFQlCOhmX8bM4asZQIHJSzcsT8
	o44rG8LbcYTIbUxWHorQ2YvCD7FTXYzaEotgR+/t35G/5Zq8AoA7DFaoxHEEGQZF35YRVxZxfca
	IUJh4LC4LDxgxy1qX5ct32ocsJoxIji0plT20bHfqtBFk6t/uBaSZ/l1vCzrGVhD44oxf8iz/QL
	OLwQzzL+tmiLeganUBJ+8C+0+YgTg+094cvLSEFWtNZ/r1Qvu1KB8ctKW47A+xTk5RHrNbAWliM
	MEd7oceh3ZQ+Q86YHXzrR61eM7Zo19LpuUWiT5cuC45VlSn3o3yGTT9sv4SCg77h0l3RzXY5Xh5
	cP7nYvh+pvNGIFFw7AoCBn4CaN4+vML9dROYq3qjh6svsqelHHCvVSNq1WndZ
X-Received: by 2002:a05:6214:cce:b0:926:5eec:c033 with SMTP id 6a1803df08f44-9265eecc20cmr301468006d6.57.1798575995404;
        Tue, 29 Dec 2026 12:26:35 -0800 (PST)
Received: from cachyos-mpg-x870e ([142.188.21.115])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9246ef15f87sm268036966d6.8.2026.12.29.12.26.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 12:26:34 -0800 (PST)
From: Trijal Saha <trijalsaha2012@gmail.com>
To: Krzysztof Kozlowski <krzk@kernel.org>,
	Sylwester Nawrocki <s.nawrocki@samsung.com>,
	Peter Griffin <peter.griffin@linaro.org>,
	Linus Walleij <linusw@kernel.org>
Cc: Rob Herring <robh@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	=?UTF-8?q?Andr=C3=A9=20Draszik?= <andre.draszik@linaro.org>,
	Tudor Ambarus <tudor.ambarus@linaro.org>,
	Trijal Saha <trijalsaha2012@gmail.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Tomasz Figa <tomasz.figa@gmail.com>,
	Marcus Ramberg <marcus@means.no>,
	Luka Gejak <luka.gejak@linux.dev>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Arjun Talekar <arjun22talekar@gmail.com>
Subject: [PATCH v2 3/6] pinctrl: samsung: Store the wakeup interrupt numbers in the bank data
Date: Tue, 29 Dec 2026 15:26:24 -0500
Message-ID: <20261229202627.735341-4-trijalsaha2012@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261229202627.735341-1-trijalsaha2012@gmail.com>
References: <20261229202627.735341-1-trijalsaha2012@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_122636_696895_28745B17 
X-CRM114-Status: GOOD (  20.88  )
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The number of a wakeup interrupt selects its bit in the wakeup mask
registers of the PMU. The driver gets the numbers by counting the pins of
all banks with wakeup interrupts, in the order in which the pin controllers
probe. This is right for gs101, but on Google Tensor G3 (GS301) and Google
Tensor G4 (GS401) the numbers have gaps and do not follow the order of the
controllers. Counted numbers select the wrong mask bits there, so pins like
the wakeup request of the modem cannot wake up the system.

Only the wakeup mask of gs101 uses the numbers. Store them in the bank data
of gs101 instead of counting, as the vendor driver does. They stay the
same, but no longer depend on the probe order.

Tested-by: Arjun Talekar <arjun22talekar@gmail.com> # Google Pixel 8, Tensor G3 (gs301)
Co-developed-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Trijal Saha <trijalsaha2012@gmail.com>
---
 .../pinctrl/samsung/pinctrl-exynos-arm64.c    | 24 +++++++++----------
 drivers/pinctrl/samsung/pinctrl-exynos.c      |  4 ----
 drivers/pinctrl/samsung/pinctrl-exynos.h      |  6 ++++-
 drivers/pinctrl/samsung/pinctrl-samsung.c     |  1 +
 drivers/pinctrl/samsung/pinctrl-samsung.h     |  4 ++--
 5 files changed, 20 insertions(+), 19 deletions(-)

diff --git a/drivers/pinctrl/samsung/pinctrl-exynos-arm64.c b/drivers/pinctrl/samsung/pinctrl-exynos-arm64.c
index 3983979631c9..73d935bd900c 100644
--- a/drivers/pinctrl/samsung/pinctrl-exynos-arm64.c
+++ b/drivers/pinctrl/samsung/pinctrl-exynos-arm64.c
@@ -2211,22 +2211,22 @@ const struct samsung_pinctrl_of_match_data fsd_of_data __initconst = {
 
 /* pin banks of gs101 pin-controller (ALIVE) */
 static const struct samsung_pin_bank_data gs101_pin_alive[] = {
-	GS101_PIN_BANK_EINTW(8, 0x0, "gpa0", 0x00, 0x00),
-	GS101_PIN_BANK_EINTW(7, 0x20, "gpa1", 0x04, 0x08),
-	GS101_PIN_BANK_EINTW(5, 0x40, "gpa2", 0x08, 0x10),
-	GS101_PIN_BANK_EINTW(4, 0x60, "gpa3", 0x0c, 0x18),
-	GS101_PIN_BANK_EINTW(4, 0x80, "gpa4", 0x10, 0x1c),
-	GS101_PIN_BANK_EINTW(7, 0xa0, "gpa5", 0x14, 0x20),
-	GS101_PIN_BANK_EINTW(8, 0xc0, "gpa9", 0x18, 0x28),
-	GS101_PIN_BANK_EINTW(2, 0xe0, "gpa10", 0x1c, 0x30),
+	GS101_PIN_BANK_EINTW_NUM(8, 0x0, "gpa0", 0x00, 0x00, 0),
+	GS101_PIN_BANK_EINTW_NUM(7, 0x20, "gpa1", 0x04, 0x08, 8),
+	GS101_PIN_BANK_EINTW_NUM(5, 0x40, "gpa2", 0x08, 0x10, 15),
+	GS101_PIN_BANK_EINTW_NUM(4, 0x60, "gpa3", 0x0c, 0x18, 20),
+	GS101_PIN_BANK_EINTW_NUM(4, 0x80, "gpa4", 0x10, 0x1c, 24),
+	GS101_PIN_BANK_EINTW_NUM(7, 0xa0, "gpa5", 0x14, 0x20, 28),
+	GS101_PIN_BANK_EINTW_NUM(8, 0xc0, "gpa9", 0x18, 0x28, 35),
+	GS101_PIN_BANK_EINTW_NUM(2, 0xe0, "gpa10", 0x1c, 0x30, 43),
 };
 
 /* pin banks of gs101 pin-controller (FAR_ALIVE) */
 static const struct samsung_pin_bank_data gs101_pin_far_alive[] = {
-	GS101_PIN_BANK_EINTW(8, 0x0, "gpa6", 0x00, 0x00),
-	GS101_PIN_BANK_EINTW(4, 0x20, "gpa7", 0x04, 0x08),
-	GS101_PIN_BANK_EINTW(8, 0x40, "gpa8", 0x08, 0x0c),
-	GS101_PIN_BANK_EINTW(2, 0x60, "gpa11", 0x0c, 0x14),
+	GS101_PIN_BANK_EINTW_NUM(8, 0x0, "gpa6", 0x00, 0x00, 45),
+	GS101_PIN_BANK_EINTW_NUM(4, 0x20, "gpa7", 0x04, 0x08, 53),
+	GS101_PIN_BANK_EINTW_NUM(8, 0x40, "gpa8", 0x08, 0x0c, 57),
+	GS101_PIN_BANK_EINTW_NUM(2, 0x60, "gpa11", 0x0c, 0x14, 65),
 };
 
 /* pin banks of gs101 pin-controller (GSACORE) */
diff --git a/drivers/pinctrl/samsung/pinctrl-exynos.c b/drivers/pinctrl/samsung/pinctrl-exynos.c
index 6b8ee7c3905d..03dbce29104f 100644
--- a/drivers/pinctrl/samsung/pinctrl-exynos.c
+++ b/drivers/pinctrl/samsung/pinctrl-exynos.c
@@ -679,7 +679,6 @@ static void exynos_irq_demux_eint16_31(struct irq_desc *desc)
 	chained_irq_exit(chip, desc);
 }
 
-static int eint_num;
 /*
  * exynos_eint_wkup_init() - setup handling of external wakeup interrupts.
  * @d: driver data of samsung pinctrl driver.
@@ -728,9 +727,6 @@ __init int exynos_eint_wkup_init(struct samsung_pinctrl_drv_data *d)
 			return -ENXIO;
 		}
 
-		bank->eint_num = eint_num;
-		eint_num = eint_num + bank->nr_pins;
-
 		if (!fwnode_property_present(bank->fwnode, "interrupts")) {
 			bank->eint_type = EINT_TYPE_WKUP_MUX;
 			++muxed_banks;
diff --git a/drivers/pinctrl/samsung/pinctrl-exynos.h b/drivers/pinctrl/samsung/pinctrl-exynos.h
index 92bf8f0f1eb0..223f1e90cd8d 100644
--- a/drivers/pinctrl/samsung/pinctrl-exynos.h
+++ b/drivers/pinctrl/samsung/pinctrl-exynos.h
@@ -245,17 +245,21 @@
 		.name			= id			\
 	}
 
-#define GS101_PIN_BANK_EINTW(pins, reg, id, offs, fltcon_offs) \
+#define GS101_PIN_BANK_EINTW_NUM(pins, reg, id, offs, fltcon_offs, num) \
 	{								\
 		.type			= &exynos850_bank_type_alive,	\
 		.pctl_offset		= reg,				\
 		.nr_pins		= pins,				\
 		.eint_type		= EINT_TYPE_WKUP,		\
 		.eint_offset		= offs,				\
+		.eint_num		= num,				\
 		.eint_fltcon_offset	= fltcon_offs,			\
 		.name			= id				\
 	}
 
+#define GS101_PIN_BANK_EINTW(pins, reg, id, offs, fltcon_offs)		\
+	GS101_PIN_BANK_EINTW_NUM(pins, reg, id, offs, fltcon_offs, 0)
+
 #define ARTPEC_PIN_BANK_EINTG(pins, reg, id, offs)			\
 	{								\
 		.type			= &artpec_bank_type_off,	\
diff --git a/drivers/pinctrl/samsung/pinctrl-samsung.c b/drivers/pinctrl/samsung/pinctrl-samsung.c
index 0094b7350b98..05d7abd75af2 100644
--- a/drivers/pinctrl/samsung/pinctrl-samsung.c
+++ b/drivers/pinctrl/samsung/pinctrl-samsung.c
@@ -1165,6 +1165,7 @@ samsung_pinctrl_get_soc_data(struct samsung_pinctrl_drv_data *d,
 		bank->eint_type = bdata->eint_type;
 		bank->eint_mask = bdata->eint_mask;
 		bank->eint_offset = bdata->eint_offset;
+		bank->eint_num = bdata->eint_num;
 		bank->eint_con_offset = bdata->eint_con_offset;
 		bank->eint_mask_offset = bdata->eint_mask_offset;
 		bank->eint_pend_offset = bdata->eint_pend_offset;
diff --git a/drivers/pinctrl/samsung/pinctrl-samsung.h b/drivers/pinctrl/samsung/pinctrl-samsung.h
index 5390c6d1d7a5..0a8c51c3ff8f 100644
--- a/drivers/pinctrl/samsung/pinctrl-samsung.h
+++ b/drivers/pinctrl/samsung/pinctrl-samsung.h
@@ -141,7 +141,7 @@ struct samsung_pin_bank_type {
  * @eint_type: type of the external interrupt supported by the bank.
  * @eint_mask: bit mask of pins which support EINT function.
  * @eint_offset: SoC-specific EINT register or interrupt offset of bank.
- * @eint_num: total number of eint pins.
+ * @eint_num: number of the first wakeup interrupt of the bank.
  * @eint_con_offset: ExynosAuto SoC-specific EINT control register offset of bank.
  * @eint_mask_offset: ExynosAuto SoC-specific EINT mask register offset of bank.
  * @eint_pend_offset: ExynosAuto SoC-specific EINT pend register offset of bank.
@@ -176,7 +176,7 @@ struct samsung_pin_bank_data {
  * @eint_type: type of the external interrupt supported by the bank.
  * @eint_mask: bit mask of pins which support EINT function.
  * @eint_offset: SoC-specific EINT register or interrupt offset of bank.
- * @eint_num: total number of eint pins.
+ * @eint_num: number of the first wakeup interrupt of the bank.
  * @eint_con_offset: ExynosAuto SoC-specific EINT register or interrupt offset of bank.
  * @eint_mask_offset: ExynosAuto SoC-specific EINT mask register offset of bank.
  * @eint_pend_offset: ExynosAuto SoC-specific EINT pend register offset of bank.
-- 
2.98.0



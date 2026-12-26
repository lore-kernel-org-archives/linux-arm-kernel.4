Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51E95606A320
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 26 Dec 2026 16:59:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FkkmkMv+;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UmsVjO8C
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=v6tktwa3QXSSX9i6/Hi7iAEDt4nAbdnJa+EYvYmhEU4=; b=FkkmkMv+ChxkzL
	OgF3wX3OegKHoG8+0YBc9Gfgl7MbvRkTm8Enm40W1ii2fzA7l8ExV+Aw1ih4G6j00kDpgTSqFFElO
	QQHTOyYeO0WSlUX/ZjEZlK/E6ovhgRrL8kyZ9SVkpG1TERtc5vcvjIISvUB9qWvuEW+XbebRhh238
	yIQYE72Bk13mYCIhB2hIpZWlzyKWpEvVD+9R3mj8Q10Jw4BnXePvrWgYgSZorCeZDR53KuOg1VQSh
	TKWtSdft7YnN1y+rxo7E2qoGYBaz7h8KoUy+M3gDjI+BWzunYMh2P/wvz6YiC+saM0U+dWPQLFANG
	zJBBYUyqQ2T1mjMetVVg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhV6o-000000000jV-2fWy;
	Sat, 26 Dec 2026 16:59:06 +0000
Received: from mail-qt1-x836.google.com ([2607:f8b0:4864:20::836])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhV6f-000000000gi-1Bpx
	for linux-arm-kernel@lists.infradead.org;
	Sat, 26 Dec 2026 16:58:58 +0000
Received: by mail-qt1-x836.google.com with SMTP id d75a77b69052e-5607159eb85so50398261cf.3
        for <linux-arm-kernel@lists.infradead.org>; Sat, 26 Dec 2026 08:58:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798304336; x=1798909136; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=v6tktwa3QXSSX9i6/Hi7iAEDt4nAbdnJa+EYvYmhEU4=;
        b=UmsVjO8C2GR/f5Q+6BMaWUDUixe7pbUaOyD8MLeI43BJI3yrnQPJHj5i8zhwqIaZkB
         a1bbzefryE5c9dlMsE4JpS/R9l8l/NhgbqFMr/ROOqQ1P8z0x02nNW9RzHwZVoTwxUX3
         RZNm5qo2815XEUI5CWHRZ8A5jeRH5dhzg4EYHhtrdRmaMGIP2sodrIl4dE6rVEgQghIR
         L3ZYsp2DlEujwo02tLIpM3hvEMy0V8vJmtDzeaz8N/2HeN/3gNNeT+y7B86mXT+MGGn7
         GnT9WZvmTGntId0vYWO3c/oY70H2FL+7UUDWv3HwygB61XEP9Ss7rK7JtGaiv3qnP5o+
         VVgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798304336; x=1798909136;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=v6tktwa3QXSSX9i6/Hi7iAEDt4nAbdnJa+EYvYmhEU4=;
        b=ePL4F64TJ67SXbUZi4WF+SQh04v+zwk8iJmdtnQt48rJktc75+SV63UlGb247s8A7Z
         /gBwGPLRkVzfc725ug+7tDPZ6Qogx3Jt0MC7v+Uau86AaaEYemlX9imrVuDB7dj0DLaE
         foVLlXkEzaCfQkS4sxDPL0JgLalo4aLWgP1KNJ7Bl8MjF2D96amSimMJwhj0urLWnnYY
         EWXamIhAo57VWhFE5DOmP4y4lMAARjWjqFDKIuPgEyJPWIHt3P+eABvkedcr2yg0Q3g0
         9YrbXJwz+TXtOgQ7VBVxE33wcMYm+lLUaeCPUw8HT2cmzGLsfMPhFj+oDWPqHO0S0Mz3
         Ye4w==
X-Forwarded-Encrypted: i=1; AL+hErF4kTVmAmLtyHzoDf52LwLKx4Y1PVYHdnhHflyhx+chsMhj2Q3en/QOyzlqcd0WcK5SDNZ/GzsaK3g3y3lzQGhR@lists.infradead.org
X-Gm-Message-State: AB4q+uHl3GljxPi3pDX4HTgHoajeuw60EYqLsNA3LYiM2ckdshexegLZ
	zUbZ9jNuw9dfhYRDC4EU8nc35dMi54MEhLYyR5GqyLDlorg0be2QfRtz
X-Gm-Gg: AZFdTZc+DKwZzQoJfKLv15UCP1irBeZpqtw1Nmgjlkxg06aZWrjnc90TL8Bt50ueVYP
	S7Cvb5Enp419IvDdyY9Bnud22t/Q8BWA99KKsQ35246zJzqT7fvbTh9FU9Vw/ZXMCeudNKVVuUb
	EQeyyY+KcT2elB0I9eL+mM5qlD5/ke31NQXg+YZ/AMAJ5CvF/TqIOQv1+2OA5QUCwvdM5gIcXCX
	9fUfrl1KkBa0K1ggKgwuLP7gaglz+AMvCd+COQMkl9+YTSwCKtMx+bcHeF6lrRkxjY2sc1taM8r
	lX1fHLhU67QllemyngJ+7XvT9bnPskQoimEevUUeEnASjRfQevf2O2Ju8+dq8IDDP23CLBxUOb0
	sGHvQJlw6KxnIjEDuQqgVtsaVao09mYWAPhUv8twt5F4Goh7Bft/qtdkVQx7CkCn7+GrK/UucFJ
	c+Hen0/QSSj3Bm85VSJs3z2qwyLCvkqQcdX0K7z14wqXvcJOf61VXEtWFrk10R1kCb5Bjqd41By
	K44VDz/LDzrjblgKI8Q3Mge6LZSL6g20bjQFq6PcvTwFLQ8pMnjjqHPlFu71W9J6esC/E7LbO0W
	Z7v9rAUSL0DuE6g2aF2phZkiLqyNkR0svUWgGluPHx4CfsV2WDlBy6GS8rm7sHEjh+sDuz4+0mQ
	TbSC8i6Uj9QHK8FpiJUog9LiedmGDRaKmcpUK8tvi5MWrS7lNCRj+VgBev1IdaWIrxefutpLSsd
	SVFwl/VvgbEcutPeE52Epi3ZbrTO8zTPPeSKkQudqnItCZ0OjLxoYuWQ==
X-Received: by 2002:a05:622a:8d0e:b0:560:7de8:3364 with SMTP id d75a77b69052e-5608f54489emr206333411cf.75.1798304335908;
        Sat, 26 Dec 2026 08:58:55 -0800 (PST)
Received: from cachyos-mpg-x870e.home (bras-base-toroon0418w-grc-06-70-50-140-205.dsl.bell.ca. [70.50.140.205])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9264c9049a1sm113383736d6.31.2026.12.26.08.58.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 08:58:55 -0800 (PST)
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
	Marcus Ramberg <marcus@means.no>,
	Luka Gejak <luka.gejak@linux.dev>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Arjun Talekar <arjun22talekar@gmail.com>
Subject: [PATCH 3/5] pinctrl: samsung: Allow banks with fixed wakeup interrupt numbers
Date: Sat, 26 Dec 2026 11:58:39 -0500
Message-ID: <20261226165841.95848-4-trijalsaha2012@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261226165841.95848-1-trijalsaha2012@gmail.com>
References: <20261226165841.95848-1-trijalsaha2012@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261226_085857_362559_7DA70A49 
X-CRM114-Status: GOOD (  16.83  )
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

The number of a wakeup interrupt selects its bit in the wakeup mask
registers of the PMU. The driver gets the numbers by counting the pins of
all banks with wakeup interrupts, in the order in which the pin controllers
probe. This is right for gs101, whose two controllers with wakeup
interrupts are numbered in this order.

On zumapro (Google Tensor G4) the numbers have gaps and do not follow the
order of the controllers. Counted numbers select the wrong mask bits there,
so pins like the wakeup request of the modem cannot wake up the system. Add
a flag to struct exynos_irq_chip that makes the driver take the numbers
from the bank data, and use the so far unused eint_num field for them.

Tested-by: Arjun Talekar <arjun22talekar@gmail.com> # Google Pixel 8, Tensor G3 (zuma)
Co-developed-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Trijal Saha <trijalsaha2012@gmail.com>
---
 drivers/pinctrl/samsung/pinctrl-exynos.c  | 7 +++++--
 drivers/pinctrl/samsung/pinctrl-samsung.c | 1 +
 drivers/pinctrl/samsung/pinctrl-samsung.h | 4 ++--
 3 files changed, 8 insertions(+), 4 deletions(-)

diff --git a/drivers/pinctrl/samsung/pinctrl-exynos.c b/drivers/pinctrl/samsung/pinctrl-exynos.c
index 6b8ee7c3905d..5e75564861f4 100644
--- a/drivers/pinctrl/samsung/pinctrl-exynos.c
+++ b/drivers/pinctrl/samsung/pinctrl-exynos.c
@@ -41,6 +41,7 @@ struct exynos_irq_chip {
 	u32 eint_pend;
 	u32 eint_num_wakeup_reg;
 	u32 eint_wake_mask_reg;
+	bool eint_fixed_num;
 	void (*set_eint_wakeup_mask)(struct samsung_pinctrl_drv_data *drvdata,
 				     struct exynos_irq_chip *irq_chip);
 };
@@ -728,8 +729,10 @@ __init int exynos_eint_wkup_init(struct samsung_pinctrl_drv_data *d)
 			return -ENXIO;
 		}
 
-		bank->eint_num = eint_num;
-		eint_num = eint_num + bank->nr_pins;
+		if (!irq_chip->eint_fixed_num) {
+			bank->eint_num = eint_num;
+			eint_num = eint_num + bank->nr_pins;
+		}
 
 		if (!fwnode_property_present(bank->fwnode, "interrupts")) {
 			bank->eint_type = EINT_TYPE_WKUP_MUX;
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



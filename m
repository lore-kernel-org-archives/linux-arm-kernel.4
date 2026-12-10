Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 862AB606A325
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 15:29:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MTnmRABW;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fjw6W/sR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=wt+Hw5tMvHQwv0O8pLLMozDYJr3LWgfCcfuEckmGr4E=; b=MTnmRABWjjKoTv
	J+nb28HnoDXsKbawjYHiWqJgYfYGWZV+Qd9/9o8DpKgvbnxNO0IPuMtDnPZXXgXWdSYWJDPYF59k5
	PNb0NhyDfK3IX/OkRJB+F/SlBhWHpl4ktF39WEm6wM8L4tXirILa/t6GhAekyAJPyF2J3tPfOuZdQ
	WUyPP7NHJxaSFeLa0CyojjPixLPneq7UuLvRERGhnutNpDZD51DLAoMYIlyPd1oiJFV9uMxx80bdh
	ACXWOUP3tlZ8wsv6bovwOsZD7TeRRYMgXXhtHjid2It7P+SAtP2e/ooqsefyXRUZlQ9VdEXh7QeMG
	sxygeBorBjDmMi+qYTQw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbg5d-0000000FkFT-1t2a;
	Thu, 10 Dec 2026 15:29:49 +0000
Received: from mail-wm1-x32d.google.com ([2a00:1450:4864:20::32d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbg5a-0000000FkCZ-0I0L
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 15:29:47 +0000
Received: by mail-wm1-x32d.google.com with SMTP id 5b1f17b1804b1-4bc22955e6cso4942505e9.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 07:29:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796916583; x=1797521383; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wt+Hw5tMvHQwv0O8pLLMozDYJr3LWgfCcfuEckmGr4E=;
        b=fjw6W/sRka89X6FlpVsTN01XfT2Y8Qghc8PgZwp0VZLlSwvWQqSQSP7aKg1eLY8eni
         mZYnBP3fbueUli6qM617gXpquS8xhDgwTNV9VozxJ2obVEycXwE27r4C4aX5YXcap3WK
         M6HT6AbcbSzpCsdvWe4hI6v5fJBH89fcEEcLIKIs4fBj5Lywz4cZkTNvCtSJQwRD5/8k
         cWLLhK9mmkZHjhswPz7W3BelCgje2Iph2fBsyNIsoNTc+2oD8GiobkR7f+OvyllyCzIi
         tSD7fm7OlsqXGqGd0FIjTPyyGI+Lr7siPROl9GXugX9Vu8dy5jFcKTBYKT+w2yvL278h
         KMtA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796916583; x=1797521383;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wt+Hw5tMvHQwv0O8pLLMozDYJr3LWgfCcfuEckmGr4E=;
        b=jV3V2N73GFskTPY4LV157YjeYj8MXgtVQHRs+A6intRpU0eupt2wo6CA5H31TG6p8q
         KlIZZPOyWZY7jnyBXoMOdNBSIQ5tFHwlfjTHGUc7Kw1HGkSgzNaXRVcOtOXu/pLkPMZX
         XF+AQ1TjhOXBRSn2tkSwU70Jgnrz8r1IwA4y2hX76+gN3L554AKkNqwyRx09+2iLOB84
         v/zPgdX8i1c84jQ3F1DXo0euBtxrin2TdsIBpyER3KLRuGezNm5aea4EL1dbDj7RWH8K
         WZBfDyk7ef7Ygm4LWslCyihdaAPgIQ9qmiXasQ5qwmrCVRKKeJEp4eIgjhe9odhFKRGQ
         8y2A==
X-Forwarded-Encrypted: i=1; AL+hErHvDHf+zaJFwYjwjLGBW6H/ZC07WCylb8LTt/NrQUulMo/a2MsQS028mfVD7P3A/03VvWbSO5Cir3nY0ctQ2Ijs@lists.infradead.org
X-Gm-Message-State: APuU4Z9rrqeOLea1OxeOUumOz2csgnl/zQ0LapUjrPY7fho0ID7/6PZs
	2v2JqhswXJX03CKawILr/C6dvhfxpi8dIrM7FW8AX0wsVHeWdk7Rj7ub
X-Gm-Gg: AZFdTZeoeQcj7vLPedqTDJi+/LmRy4Ts/PgToc+muH7Z0P/ZvyHKXcYMJexeWO7sbGi
	OEC98bNF/VOtQuyhTAu5w3k4hxdAskw4+/fcBFXr0i2+EHvXpwp8idjn8WzH7y1Nui0niTp3b/C
	PqG9OJ4QJg1IxKgdC2qZEOjgSs8KxeBupFgQdoYWcSVDXDhnhfkZUk8bW1b0hgBYX5b51GQ+Nh3
	idw/UcVBL6+qPbdHuuweXoPrWQ/F5iJZrztFL8ptOfIi8BJY6bPjEe8RPn8J8zp7ZT7f5xD3BeD
	tzJCAdfHz4cEV7P4xFkUreRjXb2jnSLRTrfeAcST7xM/5RjHXmq90xUXpSBBF9Uh0jiUmEY/c7C
	ZfFu7yWFlrPeyrhqoSeUCt5SK0Qd9w+YE0yObvc8VvMiw2CUPlS73c9W0m7qSMNHhnI1BRF5EfG
	mKLQi64EaHi4jej2YoMNAwvGWdGqmErR/vqnU/chwr0FiDZLizjyxT4MD+I15WzZHvEeAQmrix6
	i7m/Xi2QUhAsovM00q2muNaLwpnehMF7TPsDmzGTwhPT2JRHhbl+LfbBq1ADhtJOAw+7Uwdbq6+
	HjUOtjbPvLEOi0+wguTr819pHE8s2cfWNZk2NkzWyUz7+Mir1ZTuZsRSY6iwdyCZNHBQNg2DLko
	=
X-Received: by 2002:a05:600c:a085:b0:4bc:2675:3733 with SMTP id 5b1f17b1804b1-4bc2675379amr2435685e9.15.1796916583228;
        Thu, 10 Dec 2026 07:29:43 -0800 (PST)
Received: from debian.tfbnw.net ([2620:10d:c092:400::5:7cd8])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1aadb107sm53997405e9.3.2026.12.10.07.29.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 07:29:42 -0800 (PST)
From: Pablo Mazzini <pmazzini@gmail.com>
To: Linus Walleij <linusw@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>
Cc: Pablo Mazzini <pmazzini@gmail.com>,
	Norman Herms <dockseed@proton.me>,
	Alastair D'Silva <alastair@d-silva.org>,
	Andre Przywara <andre.przywara@arm.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-sunxi@lists.linux.dev
Subject: [PATCH v5 1/3] pinctrl: sunxi: dt: number the IRQ banks from the first one that has IRQs
Date: Thu, 10 Dec 2026 15:29:24 +0000
Message-ID: <20261210152926.355111-2-pmazzini@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261210152926.355111-1-pmazzini@gmail.com>
References: <20261210152926.355111-1-pmazzini@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_072946_155921_B60AE421 
X-CRM114-Status: GOOD (  17.42  )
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

prepare_function_table() starts counting the IRQ banks at bank 0, so
on SoCs without PortA the first IRQ bank gets number 1. On the A523
and A733 this numbers PB to PK as 1 to 10, and PK is written past the
end of irq_array. Start counting at -1 instead, so that the IRQ banks
match the interrupts in the DT.

irq_bank_map then maps them to the hardware, and both SoCs need one
for different reasons. The A523 does not implement PortA, but has IRQ
registers for it, which its map skips. The A733 uses the NCAT3 layout,
where the IRQ registers are part of the GPIO bank registers, so its
map gives the GPIO bank. Apply the map to that layout too, which so
far ignored it.

Fixes: f5e2cd34b12f ("pinctrl: sunxi: allow reading mux values from DT")
Fixes: 3fa025dfe1e7 ("pinctrl: sunxi: support A733 generation MMIO register layout")
Signed-off-by: Pablo Mazzini <pmazzini@gmail.com>
Tested-by: Norman Herms <dockseed@proton.me> # Radxa Cubie A7S (A733)
Reviewed-by: Alastair D'Silva <alastair@d-silva.org>
Tested-by: Alastair D'Silva <alastair@d-silva.org> # OrangePi 4 Pro
Reviewed-by: Andre Przywara <andre.przywara@arm.com>
Tested-by: Andre Przywara <andre.przywara@arm.com>
---
 drivers/pinctrl/sunxi/pinctrl-sun55i-a523.c | 6 +++++-
 drivers/pinctrl/sunxi/pinctrl-sun60i-a733.c | 6 +++++-
 drivers/pinctrl/sunxi/pinctrl-sunxi-dt.c    | 4 ++--
 drivers/pinctrl/sunxi/pinctrl-sunxi.h       | 6 ++++--
 4 files changed, 16 insertions(+), 6 deletions(-)

diff --git a/drivers/pinctrl/sunxi/pinctrl-sun55i-a523.c b/drivers/pinctrl/sunxi/pinctrl-sun55i-a523.c
index 001bd42afa3e..9ebe0136d736 100644
--- a/drivers/pinctrl/sunxi/pinctrl-sun55i-a523.c
+++ b/drivers/pinctrl/sunxi/pinctrl-sun55i-a523.c
@@ -17,7 +17,11 @@ static const u8 a523_nr_bank_pins[SUNXI_PINCTRL_MAX_BANKS] =
 /*	  PA  PB  PC  PD  PE  PF  PG  PH  PI  PJ  PK */
 	{  0, 15, 17, 24, 16,  7, 15, 20, 17, 28, 24 };
 
-static const unsigned int a523_irq_bank_map[] = { 0, 1, 2, 3, 4, 5, 6, 7, 8, 9 };
+/*
+ * The A523 does not implement PortA, but has IRQ registers for it, so
+ * the map has to skip them.
+ */
+static const unsigned int a523_irq_bank_map[] = { 1, 2, 3, 4, 5, 6, 7, 8, 9, 10 };
 
 static const u8 a523_irq_bank_muxes[SUNXI_PINCTRL_MAX_BANKS] =
 /*	  PA  PB  PC  PD  PE  PF  PG  PH  PI  PJ  PK */
diff --git a/drivers/pinctrl/sunxi/pinctrl-sun60i-a733.c b/drivers/pinctrl/sunxi/pinctrl-sun60i-a733.c
index c66f57385075..50faeb14f526 100644
--- a/drivers/pinctrl/sunxi/pinctrl-sun60i-a733.c
+++ b/drivers/pinctrl/sunxi/pinctrl-sun60i-a733.c
@@ -21,8 +21,12 @@ static const u8 a733_irq_bank_muxes[SUNXI_PINCTRL_MAX_BANKS] =
 /*	  PA  PB  PC  PD  PE  PF  PG  PH  PI  PJ  PK */
 	{  0, 14, 14, 14, 14, 14, 14, 14, 14, 14, 14};
 
+/* Maps from the interrupts in the DT to the GPIO banks. */
+static const unsigned int a733_irq_bank_map[] = { 1, 2, 3, 4, 5, 6, 7, 8, 9, 10 };
+
 static struct sunxi_pinctrl_desc a733_pinctrl_data = {
-	.irq_banks = 10,
+	.irq_banks = ARRAY_SIZE(a733_irq_bank_map),
+	.irq_bank_map = a733_irq_bank_map,
 	.io_bias_cfg_variant = BIAS_VOLTAGE_PIO_POW_AUTO,
 };
 
diff --git a/drivers/pinctrl/sunxi/pinctrl-sunxi-dt.c b/drivers/pinctrl/sunxi/pinctrl-sunxi-dt.c
index aeaf5534cf80..ea90eb28d9e7 100644
--- a/drivers/pinctrl/sunxi/pinctrl-sunxi-dt.c
+++ b/drivers/pinctrl/sunxi/pinctrl-sunxi-dt.c
@@ -208,8 +208,8 @@ static int prepare_function_table(struct device *dev, struct device_node *pnode,
 	 * Assign the function's memory and fill in GPIOs, IRQ and a sentinel.
 	 * The extra functions will be filled in later.
 	 */
-	irq_bank = 0;
-	last_bank = 0;
+	irq_bank = -1;
+	last_bank = -1;
 	for (i = 0; i < npins; i++) {
 		struct sunxi_desc_pin *pin = &pins[i];
 		int bank = (pin->pin.number - pin_base) / PINS_PER_BANK;
diff --git a/drivers/pinctrl/sunxi/pinctrl-sunxi.h b/drivers/pinctrl/sunxi/pinctrl-sunxi.h
index 1ccdc2545314..0ae82bc3a4d6 100644
--- a/drivers/pinctrl/sunxi/pinctrl-sunxi.h
+++ b/drivers/pinctrl/sunxi/pinctrl-sunxi.h
@@ -261,12 +261,14 @@ static inline u32 sunxi_irq_hw_bank_num(const struct sunxi_pinctrl_desc *desc,
 
 static inline u32 sunxi_irq_base_reg(const struct sunxi_pinctrl *pctl, u16 bank)
 {
+	u32 hw_bank = sunxi_irq_hw_bank_num(pctl->desc, bank);
+
 	if (pctl->flags & SUNXI_PINCTRL_NCAT3_REG_LAYOUT)
-		return pctl->bank_offset + bank * pctl->bank_mem_size +
+		return pctl->bank_offset + hw_bank * pctl->bank_mem_size +
 		       A733_IRQ_REGS_OFFSET;
 
 	return (pctl->desc->irq_reg_base ?: IRQ_REGS_OFFSET) +
-	       sunxi_irq_hw_bank_num(pctl->desc, bank) * IRQ_MEM_SIZE;
+	       hw_bank * IRQ_MEM_SIZE;
 }
 
 static inline u32 sunxi_irq_cfg_reg(const struct sunxi_pinctrl *pctl,
-- 
2.53.1



Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 844DA606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 18:26:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=EL9RnZpX;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Wv4HmRAO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=43G7Janog64ob1TFt7xx6sdIGKSDbJjRsFrahzXdHbU=; b=EL9RnZpXw19dyV
	YaGoMYJ3Nfvpi2RqZ3N2AUYBZD/hqt7PFZqqvLVIesmP4SmDaQ9MKdjfiWmzgbmZwmrfi1FnEQVYc
	rVRTJmSbslMvUGTh3ueYsF9dpwRSijjGRni2Xf4voHqUdQVNk1wYEp3Aix54AOMNYBOsUG3RLWEDA
	YDo0rXN1zwt67nH5hHxP5ga65+aFLcWxm9vw3G2nsGHZ4rauQWx7yULuy1175kjNU8vS6rPclSzzb
	WNYB05TafRblJRTNePAG9FF0aoju7zH7k9bnKARDplUnj1pdwqcMkpg4VHioeqQL8p0ajz0l0al6W
	R9ngmApBgXka0pQ8qElQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbiqq-0000000GINI-1SRg;
	Thu, 10 Dec 2026 18:26:44 +0000
Received: from mail-wr1-x436.google.com ([2a00:1450:4864:20::436])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbiqo-0000000GIMB-1M70
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 18:26:43 +0000
Received: by mail-wr1-x436.google.com with SMTP id ffacd0b85a97d-4c8fef0a906so37905f8f.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 10:26:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796927200; x=1797532000; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=43G7Janog64ob1TFt7xx6sdIGKSDbJjRsFrahzXdHbU=;
        b=Wv4HmRAOVxjdMsmdUCqLqHIBjKFDRbGzGUwanEtWR70kBFePcjrG3xnViajnA1z5Jh
         bwlU/Er/XHHRyOXHSUdl04oS7Twj/Cs+Y6hZ7EUgDBqYZSIRN++Bq7wWOBUL2E4N5xdJ
         zl708pAXA/S0D9qzTniwtkjBvNjywt8Vgkw9Lx1r2IXQrYPKQtqzzB2wK7HEkj73rF/K
         //0hXHzdP1ARU0UQbtOB6n2dojVle+CPsE/0upt38yvZgRmx3mf8UYZQe51rOcXN379/
         3/pt905/VGSjsF/RE7QhHnUZHAlUnjaDk0PiXDsoOsmm8+qP8zKCZg0m2tf6ct2iXkL8
         D6og==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796927200; x=1797532000;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=43G7Janog64ob1TFt7xx6sdIGKSDbJjRsFrahzXdHbU=;
        b=p85ofLMitCOHOm/cP7oGfebqKa0NhV5ihmZ6aKZhiZOY+yshj/X54Fu8YDUlKj1Zem
         HanslsP9JTHpp9LXi+6GJ403KYFhmCbsuNzmoeRBlBQgZFOrBxh9PyznOft2hPfWI9oe
         R0crZZUEunELJAN+lCP1k0TUXKzqLhP25RHwvbAYJ4Xdiv3ShX13Qm9G3XZxxEATkLkh
         1X/2d9Y54zqH//aYqHUS91Fd97LHTCGXGXcigNPBY6h7JNX+91BpkkqVFhQrEXJ64Qjo
         Wvqj7BK1m0DHYpIb3Gje82Taf8gi2Iy/XgmojyVAg7ThNV93wXAbeVSyskaXSDK9g/67
         zjCw==
X-Forwarded-Encrypted: i=1; AL+hErGKbC2bDjFOcbFa75RHj9NPhfNt3oiTkNwAysiH75EwZMo7aGw5FHkYlUE4+9UqaXe2630ibnvyL0hDkBIncC7+@lists.infradead.org
X-Gm-Message-State: AB4q+uH5Qe53NxbdiekqD3cGJ/DphUyMtzOER6hyUZszqNXhznwP2R4n
	DYnn2HWfZJ4DY8lfy5ijErjnCHJ+w0rEhIgfKzkkChoJsSZ3F8O/K4pE
X-Gm-Gg: AZFdTZfM/8I6niPIcPCiZGdTVox4vkmcb6roM6uBplNqEb7+1IggaQs8Sbe1HzpR1mi
	xKnQJhgy0KzdyF5WkB64LRMUQc7H7Z4M62xDgnHsxtAZywxMTJMBJGjPywQiPuHzvg+oPNZS71q
	NRwMrWUW4wghpqE6q7LrJGC2bNoQss3M5qaX2PSjOmXPTZztr9giWdRDNpcq3xzaIavMLQ3Lfam
	4bGdoIWwDNrulTZLsJDNm5FznRuyzrf7kk0TrhclVrifIrCZJpxoUmGDa+mxy8o7Qo2075CjHrf
	DgGT3iTvLYHjIOn7Zr6vdr6k3G6jhBtLa49NT7c7NNJJwBuRPnS8W7eXV5QM+LwqOReaep4wAUu
	WwNqcPBHdgLTi74VEK7RcxtGijnrXl53N6pVfM9vI95ejPhePFSzFjTQAERVo6y7RHLQsfYue7J
	JYBIcaf7r5z99CHoIhSz7Yent+VIIjrPy5OMH5792VKctCE2SMnVp17pTSviy6VgbPs9h41DU2O
	bsYI45rrCwuDOdqEcEYC3FjtNzIsdSrCC3xFcTE7uYXb7WhtcUjamcCTkyQZyC99d5w9/jFXy8p
	QyTdmZi0IUx69vqrH3OSpx+d2DF0G7jXJ9N4yuLeOZwogk85RDNGjw==
X-Received: by 2002:a05:6000:41d2:b0:48f:bf71:2ad9 with SMTP id ffacd0b85a97d-4e3404729d1mr125352f8f.41.1796927200268;
        Thu, 10 Dec 2026 10:26:40 -0800 (PST)
Received: from debian.tfbnw.net ([2620:10d:c092:400::5:7cd8])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3430b7315sm29692f8f.52.2026.12.10.10.26.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 10:26:39 -0800 (PST)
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
Subject: [PATCH RESEND v5 1/3] pinctrl: sunxi: dt: number the IRQ banks from the first one that has IRQs
Date: Thu, 10 Dec 2026 18:26:17 +0000
Message-ID: <20261210182619.377618-2-pmazzini@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261210182619.377618-1-pmazzini@gmail.com>
References: <20261210182619.377618-1-pmazzini@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_102642_390376_A81A8579 
X-CRM114-Status: GOOD (  17.17  )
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
 drivers/pinctrl/sunxi/pinctrl-sunxi.h       | 7 ++++---
 4 files changed, 16 insertions(+), 7 deletions(-)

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
index 7b36c5c2263e..50b4b70e8714 100644
--- a/drivers/pinctrl/sunxi/pinctrl-sunxi.h
+++ b/drivers/pinctrl/sunxi/pinctrl-sunxi.h
@@ -259,12 +259,13 @@ static inline u32 sunxi_irq_hw_bank_num(const struct sunxi_pinctrl_desc *desc,
 
 static inline u32 sunxi_irq_base_reg(const struct sunxi_pinctrl *pctl, u16 bank)
 {
+	u32 hw_bank = sunxi_irq_hw_bank_num(pctl->desc, bank);
+
 	if (pctl->flags & SUNXI_PINCTRL_NCAT3_REG_LAYOUT)
-		return pctl->bank_offset + bank * pctl->bank_mem_size +
+		return pctl->bank_offset + hw_bank * pctl->bank_mem_size +
 		       A733_IRQ_REGS_OFFSET;
 
-	return IRQ_REGS_OFFSET +
-	       sunxi_irq_hw_bank_num(pctl->desc, bank) * IRQ_MEM_SIZE;
+	return IRQ_REGS_OFFSET + hw_bank * IRQ_MEM_SIZE;
 }
 
 static inline u32 sunxi_irq_cfg_reg(const struct sunxi_pinctrl *pctl,
-- 
2.53.1



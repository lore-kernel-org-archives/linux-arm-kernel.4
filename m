Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F1DC606A327
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 09:03:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=A1tXxqR9;
	dkim=pass (2048-bit key) header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=C2cssDcL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=41ezqo8T2ww4d9E/UgGEzyfJyy4f0d7iSwA/soWmtEw=; b=A1tXxqR9LFi6orXA3bk4rmg2f5
	r2JdluC+WIVv6spRSTDzXnXxa85YRvFEdtFUOlStq2ub5lV2DZhDCY9AYtkg+/Lbq90uPaSiUqpln
	u3YLeVsO5+HycJhZde7yECNR+n5sV+ZHsIoRepKwjwyhM5kvJMyAn9WYnuo4GANPrG8sGwa8utGRU
	trcG61YcB8rsNSNZdGRrTMmyn243kDMYPHWPs/3fjYlMs9hVJuXISyDRlF8KDTnC1tW346U3CBK2v
	n5G2Y7vAeCEZQiMObLxyL2OgxUY3UvQu2ydt2Razn1uG4K1S274GIgYouyQlnRRXM9g15M+pP6S16
	RqzN8ouw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbwX2-000000008Sm-3n6U;
	Fri, 11 Dec 2026 09:03:12 +0000
Received: from watt.d-silva.org ([119.15.109.137] helo=www.nmnhosting.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbwWz-000000008SM-3HDe
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 09:03:11 +0000
Received: from Hawking.lan (hawking.lan [10.0.1.4])
	by www.nmnhosting.com (Postfix) with ESMTP id B788D4015B;
	Fri, 11 Dec 2026 20:02:57 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=d-silva.org; s=2025a;
	t=1796979777;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=41ezqo8T2ww4d9E/UgGEzyfJyy4f0d7iSwA/soWmtEw=;
	b=C2cssDcLbronQEoFlEUDzAKPMyhz1blQNQvOOT+agyD/eP+Tudu8xtCLe3n4ZgszRnTOwn
	d5gxC730a5sElUYzhhZCOaJlKxJ9H60ZWxhvFDfkdizibrk9fVShnb141U10j3oKAN7wEu
	KhsEMva3SI4L8sdaRolZD2FIFOdo0cY2gW7q8oP6jWYdTCyZc9bqcrEed/JByYC1BzPDaw
	fniiPbbmJIrp6IZCeN5dxgDI7V5KHHZ0tC6NqWAUt5mcJ43dU48sX2RfpGAwRxeh2Jr5q8
	lVzW7jrIzQCgie9R57AxOfJA7Hbk8F8FM/5hRqsSH5v48Mo0F4g2FOmt7h8HIQ==
X-GPT-Reason: legitimate; the email is a technical software patch
	submission containing a code diff for a Linux kernel driver (sunxi
	pinctrl); the sender (alastair@d-silva.org) matches the personal
	address list provided in the context; the content is highly specific
	to hardware engineering (OrangePi 4 Pro, Allwinner A733, register
	layouts) and contains no marketing, urgency, or phishing indicators;
	no external URLs are present, and the "Signed-off-by" line confirms
	a standard developer workflow.
From: Alastair D'Silva <alastair@d-silva.org>
To: Linus Walleij <linusw@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>
Cc: Andre Przywara <andre.przywara@arm.com>,
	linux-gpio@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Alastair D'Silva <alastair@d-silva.org>
Subject: [PATCH] pinctrl: sunxi: use new disabled mux value on NCAT3 controllers
Date: Fri, 11 Dec 2026 20:02:57 +1100
Message-ID: <20261211090257.3110337-1-alastair@d-silva.org>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_010310_013551_141E8BA9 
X-CRM114-Status: GOOD (  12.28  )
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

NCAT3 pin controllers (such as Allwinner A733) use 0xf
(SUN4I_FUNC_DISABLED_NEW) as the reset pin mux value, matching NCAT2.

sunxi_pinctrl_irq_request_resources() only checks
SUNXI_PINCTRL_NCAT2_REG_LAYOUT when selecting disabled_mux. On NCAT3,
it compares against SUN4I_FUNC_DISABLED_OLD (0x7), leaves reset pins
disabled, and fails gpiochip_lock_as_irq() with -ENODEV.

Check SUNXI_PINCTRL_NCAT3_REG_LAYOUT alongside
SUNXI_PINCTRL_NCAT2_REG_LAYOUT so reset pins switch to GPIO input
before locking as IRQs.

Fixes: 3fa025dfe1e7 ("pinctrl: sunxi: support A733 generation MMIO register layout")
Signed-off-by: Alastair D'Silva <alastair@d-silva.org>
---
Discovery & testing:
Discovered on OrangePi 4 Pro V1.3.2 (Allwinner A733) when requesting an
IRQ on reset-muxed PD9 (HW IRQ 73, PD_CFG1 reset mux 0xf) for the
HYM8563 RTC.

Before:
  gpio gpiochip1: (2000000.pinctrl): gpiochip_lock_as_irq: cannot get GPIO direction
  sun60i-a733-pinctrl 2000000.pinctrl: unable to lock HW IRQ 73 for IRQ
  rtc-hym8563 1-0051: irq 195 request failed, -19

After (arm64 build on OrangePi 4 Pro V1.3.2):
  PD9 switches from reset mux 0xf to GPIO input, locks as IRQ 195
  (sunxi_pio_level, HW IRQ 73), muxes to EINT (0xe), and rtc-hym8563
  probes cleanly.

 drivers/pinctrl/sunxi/pinctrl-sunxi.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/pinctrl/sunxi/pinctrl-sunxi.c b/drivers/pinctrl/sunxi/pinctrl-sunxi.c
index 44495de02573..b33503ebf063 100644
--- a/drivers/pinctrl/sunxi/pinctrl-sunxi.c
+++ b/drivers/pinctrl/sunxi/pinctrl-sunxi.c
@@ -1137,7 +1137,8 @@ static int sunxi_pinctrl_irq_request_resources(struct irq_data *d)
 	muxval = (readl(pctl->membase + reg) & mask) >> shift;
 
 	/* Change muxing to GPIO INPUT mode if at reset value */
-	if (pctl->flags & SUNXI_PINCTRL_NCAT2_REG_LAYOUT)
+	if (pctl->flags & (SUNXI_PINCTRL_NCAT2_REG_LAYOUT |
+			   SUNXI_PINCTRL_NCAT3_REG_LAYOUT))
 		disabled_mux = SUN4I_FUNC_DISABLED_NEW;
 	else
 		disabled_mux = SUN4I_FUNC_DISABLED_OLD;

base-commit: 0caf783ff13f7742f816097f9beab830026a5983
-- 
2.53.0



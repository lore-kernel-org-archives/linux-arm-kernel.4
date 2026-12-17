Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE6CD606A32E
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 09:03:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=B6U+S39f;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q7oACJuL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=SlBfk3Iq4AJaTHiC0DB0x2SagxcG13CtehE+yPPCKhU=; b=B6U+S39fvhbkZmyQG4Jv62XBQK
	8wXXDoqMAA/2MV+7IxemRAsgrvfnAwU6c5fo+554oJsd9IksoRxVm7K4gCHX9V8gxO7cC+AMXMX2w
	9vQKG915L4m7s+nrU3BUkDX2lTfzzE/2gx5HT1/V1tEPDajCbFIYObzBRkQJqINxISo1rZ4D+G9Gr
	JnlO6HnNxux/CcHc7LcTZ8l4Kpi5dI8cKXhCdlJayvZtrpSAdTEDjf8H6sT4ws6ZTl24VfxXstmy3
	wH/4V0irxl84Hvz+isOOnOUaqUuAsF2Xqp/w2rMzhWrbGXEJ5l/SM2c8m0wWptcsQ+9xhxMJakvBe
	IjIIBvcA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe7Oe-0000000G9kb-0LeU;
	Thu, 17 Dec 2026 09:03:32 +0000
Received: from mail-wr1-x42b.google.com ([2a00:1450:4864:20::42b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe7Ob-0000000G9jV-19BA
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 09:03:30 +0000
Received: by mail-wr1-x42b.google.com with SMTP id ffacd0b85a97d-4a9be758734so250551f8f.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 01:03:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797498208; x=1798103008; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=SlBfk3Iq4AJaTHiC0DB0x2SagxcG13CtehE+yPPCKhU=;
        b=q7oACJuLomFgD5HuUlgGmmi9Y6QWMUzinJdoi98VRGwOK3JTP517i5v6+J0vP7Z0Qz
         ygu5FrgBQKgS8NKeVukC+qCKM8FRBVLfPxBmdN6C+yVByscYMp+Z2qDmT4ajTKCm0+Oj
         Xu+VcuYAQfH0yYuzl14XzK3YCXlA/3sfAMFEf/rdpB5FpaLwKpolFpllLj41/kGEYO12
         +IZLsZPPZRhv9+q8hfl0kkAULaMvl195eDBWMr0g/CA3qPKfyJOsyBYzIN/PhkJCesQ0
         rs1K672Bx+aW+Bi1EOsnQzRTcD+QHmLkv7lz9mvmQNGU2fE0kz8RA6hf6wF10owYm1cp
         NcZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797498208; x=1798103008;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SlBfk3Iq4AJaTHiC0DB0x2SagxcG13CtehE+yPPCKhU=;
        b=CgEpAUoqMj+dDTX/t7GC1fRdvXSYzsg7upqa0vXrSO38CuCJgcjgIDETnoksopedTE
         8dibY74fTq84Ank0DzyCp5yGzxGbd+7/OvC7zsZa+RPE/U3XYYmwJz0NNYYku5Y3XWFf
         rYVaPHHxZa/GzA+4hb7fQF9QncIp6YlIqZMFeauKzUY4JdeLMeY7vuxVwN8ALFxN1kpe
         z6zHlA3CDW+D3SWhsVYfOvlBw7PZaL8XP6M5wEatSpYAQ+VvdrOJJiJYgqReJAueHZhH
         8H3xbnzg72mjNJ/W02B05fMW2RYm4O2J8OvHEAaaEaLVPBTLmQWHXNzKTfL/CaIsfi/G
         XejQ==
X-Forwarded-Encrypted: i=1; AL+hErFzjByrZdbojbcsjAj2mc2Uh4MHChRzJNPxRZU3WM15Ls32uf9NRVD2x7RRuAU1ix2jaZi2x7ATqNtUpn+QXlKm@lists.infradead.org
X-Gm-Message-State: AB4q+uEdrge9/sOjtI4mmp1nLxofAKCv3z9N4BjkXDBVzHgnx4s27uZv
	GUDYXaBU37GyrKhFODdl9xqz6rANYu+s9tZRXg2HummeGRvDGjBvr7wE
X-Gm-Gg: AZFdTZfufXmBqjIof7rPUolzcczB146yEGCcnpcgufIJGB5CgY7qZWfPp71IK6RxM98
	Kliwayc6g68+ZfyKbUohTWQ/p4MNlXNIXy7Pwxzd+0FfwEHSVkc2r6J7CrGuPknP4e6Kx8+yYG7
	cUhH21amHHKDeP1qVR6DK6edomjAs3TAB1w0aj6UZwBgOy/Glvw5y1o6jYSc8RWgDbMT/GJaCb5
	ji0Iw3EeBqaJvXblzrF0qvuI8TpBBPz6EWt8Eg6uW5T438MJM4rViVcDeqCfiivrrCR+3yYeD7J
	9pazvQrf7IE2XJczNzG1kARIg/tHDeHIFUUo6xrppRHmZZVhtOcRCJKDZUfGfgYyA/kSRhfmVsh
	RKAIDzpGHhGmw3dz+W+D5sH3GlOSpOvnLm/vQnjqTl+HBxcIrEutaDBQA0aRU5HSovYusiKtE/w
	AXEzbuJzRp4/m5sMfDH2Fk4qL+DwaPjBRRnS32KYbGmbupA2m6bE1ZREQ8N66q4gQKj/e9+0/1G
	kQxS9TY3FuHA7XISp5+Jm7viDd7xUxu3lm9OQXVxC+9k+5grwV5ac3BWlCa0fR0sxG5X+tn9X2w
	/5FtBh7e4SUbPeBawx6oOb0o9dulVuBAfEjkLfB2h/hjIacs9e/fAtsn0mM08ys=
X-Received: by 2002:a05:6000:430d:b0:492:b5e9:4916 with SMTP id ffacd0b85a97d-4ec1de58259mr2141705f8f.24.1797498207459;
        Thu, 17 Dec 2026 01:03:27 -0800 (PST)
Received: from shan-YTG-XXX.. ([64.118.158.203])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eb6d1e21fbsm6809304f8f.47.2026.12.17.01.03.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 01:03:27 -0800 (PST)
From: ShanShanZhang <shanshanzhang711@gmail.com>
To: ulfh@kernel.org
Cc: bigeasy@linutronix.de,
	martin.blumenstingl@googlemail.com,
	linux-mmc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	neil.armstrong@linaro.org,
	khilman@baylibre.com,
	jbrunet@baylibre.com,
	yinxin_1989@aliyun.com,
	clrkwllms@kernel.org,
	rostedt@goodmis.org,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org,
	linux-rt-devel@lists.linux.dev,
	baijiaju1990@gmail.com
Subject: [PATCH v4] mmc: meson-mx-sdhc: Move IRQ handling to threaded handler
Date: Thu, 17 Dec 2026 17:03:18 +0800
Message-ID: <20261217090319.409380-1-shanshanzhang711@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_010329_327438_1E0CAABF 
X-CRM114-Status: GOOD (  17.28  )
X-Spam-Score: 1.5 (+)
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

The primary handler reads ICTL and ISTA through regmap. Since the
driver requests the IRQ with IRQF_ONESHOT, the primary handler still
runs in hard IRQ context on PREEMPT_RT. The MMIO regmap takes a
spinlock_t, which can sleep on PREEMPT_RT.

The IRQ is not shared and the primary handler does not need to mask
the interrupt source. Move the status check and error handling into
the IRQ thread and provide only a threaded handler. Keep IRQF_ONESHOT
so the interrupt line stays masked while the thread runs.

I found this by static analysis and have no runtime trace.

Fixes: e4bf1b0970ef ("mmc: host: meson-mx-sdhc: new driver for the Amlogic Meson SDHC host")
Signed-off-by: ShanShanZhang <shanshanzhang711@gmail.com>
---
Changes in v4:
- Keep the initialization of cmd at the declaration.
- Put the handler on the first line of devm_request_threaded_irq().
- Fix the IRQ context description and shorten the commit message.

Changes in v3:
- Drop the use_raw_spinlock change from v2.

Changes in v2:
- Merge the two handlers and provide only a threaded handler.

Previous version:
https://lore.kernel.org/all/20261216094840.149097-1-shanshanzhang711@gmail.com/

 drivers/mmc/host/meson-mx-sdhc-mmc.c | 23 ++++++-----------------
 1 file changed, 6 insertions(+), 17 deletions(-)

diff --git a/drivers/mmc/host/meson-mx-sdhc-mmc.c b/drivers/mmc/host/meson-mx-sdhc-mmc.c
index fb49ea71289e..424b8e51ca6c 100644
--- a/drivers/mmc/host/meson-mx-sdhc-mmc.c
+++ b/drivers/mmc/host/meson-mx-sdhc-mmc.c
@@ -538,7 +538,7 @@ static irqreturn_t meson_mx_sdhc_irq(int irq, void *data)
 {
 	struct meson_mx_sdhc_host *host = data;
 	struct mmc_command *cmd = host->cmd;
-	u32 ictl, ista;
+	u32 ictl, ista, val;
 
 	regmap_read(host->regmap, MESON_SDHC_ICTL, &ictl);
 	regmap_read(host->regmap, MESON_SDHC_ISTA, &ista);
@@ -546,6 +546,9 @@ static irqreturn_t meson_mx_sdhc_irq(int irq, void *data)
 	if (!(ictl & ista))
 		return IRQ_NONE;
 
+	if (WARN_ON(!cmd))
+		return IRQ_HANDLED;
+
 	if (ista & MESON_SDHC_ISTA_RXFIFO_FULL ||
 	    ista & MESON_SDHC_ISTA_TXFIFO_EMPTY)
 		cmd->error = -EIO;
@@ -565,19 +568,6 @@ static irqreturn_t meson_mx_sdhc_irq(int irq, void *data)
 		dev_dbg(mmc_dev(host->mmc), "CMD%d error, ISTA: 0x%08x\n",
 			cmd->opcode, ista);
 
-	return IRQ_WAKE_THREAD;
-}
-
-static irqreturn_t meson_mx_sdhc_irq_thread(int irq, void *irq_data)
-{
-	struct meson_mx_sdhc_host *host = irq_data;
-	struct mmc_command *cmd;
-	u32 val;
-
-	cmd = host->cmd;
-	if (WARN_ON(!cmd))
-		return IRQ_HANDLED;
-
 	if (cmd->data && !cmd->data->error) {
 		if (!host->platform->hardware_flush_all_cmds &&
 		    cmd->data->flags & MMC_DATA_READ) {
@@ -833,9 +823,8 @@ static int meson_mx_sdhc_probe(struct platform_device *pdev)
 		goto err_disable_pclk;
 	}
 
-	ret = devm_request_threaded_irq(dev, irq, meson_mx_sdhc_irq,
-					meson_mx_sdhc_irq_thread, IRQF_ONESHOT,
-					NULL, host);
+	ret = devm_request_threaded_irq(dev, irq, NULL, meson_mx_sdhc_irq,
+					IRQF_ONESHOT, NULL, host);
 	if (ret)
 		goto err_disable_pclk;
 

base-commit: 7cc687aec9c3ea7a341d9e3f691266c67ac5c2f3
-- 
2.43.0



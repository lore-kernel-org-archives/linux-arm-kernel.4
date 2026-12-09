Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E4CD606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 11:50:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=46gf/fhB;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n+mf5991
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=PtU182Ag5Y7dUvDBWornWS5LTowd3+Ohdeog63poUOw=; b=46gf/fhBU3FLpRpTqJFhxO+M6Z
	wwATOqZebz2QT7tVn7KFXH37qAIFF4Kn1yZaiGHeNG7/7gcDn8V6B8XbTcxFSpCkwI+6BhvuUF0Ai
	i6auqTT2CN+5D/UsivMXBAMnru2r6q8M6rGIC5OZ5to7zPV9mD343lGAJfNq6V+ALZlbTBB797eqO
	CirTfjj8u/0M3XFzUNpOTgVhV6HBnqm+6tbxZO2oopTGF/DjsaejmWoffect+/CWdPUSUbWIjl1ts
	2Mi5Cs7vvHZ0t9Fy9k8Un0cZBe7WA/53M1F8lGsDjhwCymZzNoQFh20H5r0OcTewc/E5gtNlr64Zx
	0RjOIjWw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbGBJ-0000000BuTi-0o61;
	Wed, 09 Dec 2026 11:49:57 +0000
Received: from mail-pf1-x429.google.com ([2607:f8b0:4864:20::429])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbG9Z-0000000BuQG-1j5J
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 11:49:47 +0000
Received: by mail-pf1-x429.google.com with SMTP id d2e1a72fcca58-8e07f81c279so543802b3a.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 03:48:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796816888; x=1797421688; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=PtU182Ag5Y7dUvDBWornWS5LTowd3+Ohdeog63poUOw=;
        b=n+mf5991hnzu5MVcZM8VGY9JyHyUIaGi4BbsP3h2Q8z5+EBRfVPQbxoEJOhOvMdBmb
         etlDA1/Ro443bTf+LAceOfKXDD0LFuX7XYAnBv/SNsYcL0oKeyJ682rfHPolamKfGoeL
         wHQW7lmEuJxDSyxcBAd7y4ewMp6OZYif0mFYbL+tYGmV3hmUA9R3hjJD0bCRLzYDNi5S
         E9rYpUdmpdPsGfosEu1gGMmWSB7t7gtJSfvTBhuV34q2CG+8jhqYc44cpqOvDLWhMBuV
         2X4a0mLlhhXcojoI0hyafKyzRfXMdb7uwHEAwgzeamBVLVsHYxYqcUVoLhMwzMY/czUW
         WUqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796816888; x=1797421688;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PtU182Ag5Y7dUvDBWornWS5LTowd3+Ohdeog63poUOw=;
        b=qVdUuGo4SDljDmqwI2TxlRq7S0P3fek9V4/G2eAAL5wrUkDRmgZ0QEOXnVNmDOyNc0
         u4ZIjnkpZRW27BlkMNy9sexnFoL5qJm3nNevJt4RbYGxvFZaTOWT24ZhzKy5PXK0zBFs
         ZI+SgVrjcQZwIoAZbqfvV4BtxKHZcMmCYMFqJvrnIxOO32gltnIp10IA9Vjaf7Se8YT2
         Gt+CuL8/SVrlq1aImQ2Og25ZrHS70jP0xZ5OxPNP3j2CErB8yZuznCh5luSUMvrA066T
         fy5p+n0rWGFeTQIAEO1drOtgCv9kIBjoSdvvxz8K31oo7/rK+CexJhsy34NlCyLC0nP5
         fZbg==
X-Forwarded-Encrypted: i=1; AL+hErHCBHMkOgO2aQHWf9JCfwvaq0cO7NDl9vspyLhJNpR5+OHVXX9DuLk+UKqJyyFW9haM/l/uYkmVTqUvndBmaXIl@lists.infradead.org
X-Gm-Message-State: AB4q+uEu0sTsO0FmPW/y6cdUa48oJvF7wRFW9NMaBdifkfmk91yVWC5C
	4tRntfcGA0yEKPLzDccD32uTQWkhquMkW+vyJe3jvEDqe7CESRuF5OXH
X-Gm-Gg: AZFdTZdccldb6mdgq6zV0u6GHlXB5ydysdenKlPQcMVWr8lFHl6GGhCx1RJOMsJyXTL
	V7rwyRZEFSzZjYT+sHKC1/aVZ8w8L4waCOE8sUBr+PDMYgZoSEGLZNWY55K1k65CcnFIIf6UPJ3
	FqTRF0PT60aHeMHovUi5IlvgTkumi0SSKFWbUfWAKMxLTs8g9u5kYXGmzZmCj6J1EHh2w/xZeq0
	bm1iQvReOMGd3K4putHdxnDxzNsDi9LK+/vHCvUsGRCIvTesWBLpHcmPtNudUZicKofYj5YDYeZ
	x/eDe7syC2ETBsEFiFWODw/1n27c8Ni4cbkKMtSxZFNMJr7jRN9PSbvxanIsSkFB8DB+TpmSLqM
	zhZZgPrhiXVPlacVATszNN8huyQdnVnbVQ8oq8si9TKNemunXyLYSIDWnQjUzoBZPQOojGhr8Ro
	K0iKkJugqbRHu5zzr/4lKuBtsePr/DclYOgT3aCEhaAmjNufXVgXJHIbJVqucLIzpBq354j6kfn
	0rb0Z37tACg3ilOqt7w6FuBRsuxsTySnhb5zzm69ixxjnWJtG+rflcKnGfH4I9mCN51Fy5Q33U+
	6Vau3yJMdUIhCy0vQoQTqyqryEBs6V6RGRGvj6YsL8xZ61evCPQRS48I4BFg
X-Received: by 2002:a05:6a00:1414:b0:8e0:b06a:bf2e with SMTP id d2e1a72fcca58-8e50059d0b8mr2991642b3a.52.1796816888192;
        Wed, 09 Dec 2026 03:48:08 -0800 (PST)
Received: from shan-YTG-XXX.. ([64.118.131.36])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4fc95fe64sm1565520b3a.51.2026.12.09.03.47.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 03:48:07 -0800 (PST)
From: ShanShanZhang <shanshanzhang711@gmail.com>
To: Lee Jones <lee@kernel.org>,
	mfd@lists.linux.dev
Cc: Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Jonathan Cameron <jic23@kernel.org>,
	Denis Carikli <denis@eukrea.com>,
	Markus Schneider-Pargmann <msp@baylibre.com>,
	Juergen Borleis <jbe@pengutronix.de>,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-rt-devel@lists.linux.dev,
	baijiaju1990@gmail.com
Subject: [PATCH] mfd: fsl-imx25-tsadc: use raw spinlock for regmap
Date: Wed,  9 Dec 2026 19:47:50 +0800
Message-ID: <20261209114750.283399-1-shanshanzhang711@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_034933_592843_BC386E21 
X-CRM114-Status: UNSURE (   9.05  )
X-CRM114-Notice: Please train this message.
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

mx25_tsadc_irq_handler() is installed as a chained interrupt handler
with irq_set_chained_handler_and_data(). Chained handlers run in
hardirq context. The handler reads interrupt status through regmap.

The driver uses MMIO regmap, whose bus is marked fast_io. Regmap
implements fast_io with spinlock_t by default. On PREEMPT_RT,
spinlock_t is sleeping, so regmap_read() can sleep in this atomic
context.

Set .use_raw_spinlock so regmap uses a raw spinlock. The protected
accesses are MMIO register reads and are atomic-safe. Behavior is
unchanged without PREEMPT_RT.

Fixes: e2fccf5c1515 ("mfd: fsl-imx25-tsadc: Register touchscreen ADC driver")
Signed-off-by: ShanShanZhang <shanshanzhang711@gmail.com>
---
 drivers/mfd/fsl-imx25-tsadc.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/mfd/fsl-imx25-tsadc.c b/drivers/mfd/fsl-imx25-tsadc.c
index f2c204cc24fa..8ed17b5cc408 100644
--- a/drivers/mfd/fsl-imx25-tsadc.c
+++ b/drivers/mfd/fsl-imx25-tsadc.c
@@ -18,6 +18,7 @@
 
 static const struct regmap_config mx25_tsadc_regmap_config = {
 	.max_register = 8,
+	.use_raw_spinlock = true,
 	.reg_bits = 32,
 	.val_bits = 32,
 	.reg_stride = 4,
-- 
2.43.0



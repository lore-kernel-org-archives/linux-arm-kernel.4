Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 069A2606A330
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 29 Nov 2026 01:48:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=RnZpgL6e;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LmXRcKnK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Gxmafbuu1HN6FghIzZbRblt9LhXtDkdNPE+G9oqqajs=; b=RnZpgL6elT9f2w
	nB3IjTXFSYmsLIMG0j/SA2zpzCz5peAQSpP/GAgfvG944d+gSHWIyASAAIw7MggY3JL51AxFz6bBy
	SvWwcqcdQS4F7ACP/y6M5VhI52otlXOS5wvEKaE7XmXl1hfgVeRLZgKu6j3iE7b9LpX9m6mtWLl8u
	kfFTg+lsMT46JzkBFpHr5RVyyNkHCZ4T93AR9oYztCSXKemmOkwmBMGwdqxephHDUHcDt4FhoYknk
	p9dDpRNrfpqTPq1OFlqbdepu7JAP7I64T6RtFeVNHnP4NuuHur5nYJpdKG9ImPWT/QuwPDPfZOYF+
	XojyWAOxU1X5v4IJjczw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXU1C-00000001Pkt-28SC;
	Sun, 29 Nov 2026 01:47:54 +0000
Received: from mail-dl1-x122e.google.com ([2607:f8b0:4864:20::122e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXU16-00000001PhL-21n5
	for linux-arm-kernel@lists.infradead.org;
	Sun, 29 Nov 2026 01:47:49 +0000
Received: by mail-dl1-x122e.google.com with SMTP id a92af1059eb24-1b546061d58so1060909c88.1
        for <linux-arm-kernel@lists.infradead.org>; Sat, 28 Nov 2026 17:47:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795916867; x=1796521667; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Gxmafbuu1HN6FghIzZbRblt9LhXtDkdNPE+G9oqqajs=;
        b=LmXRcKnKK/CAyLdoH3CLe6HAJgBSWEDLmmPYsN/MAY0NH31a6U5ESNEicSHRpoBPdU
         OIp+9UZolJjwP8wELyDP03m5yAPmv9mOrd1swNUHnEWJ0qEWKczMikm9ofsbNBZ7yZe7
         Bk6vAfeQtVZIcLRjLo6RD+s7ISWiYmIh5PVV0Oswuv/EU9YAWdZfMC/77QgVSeHD3mKf
         H2bUvx/u2ix1le2LieSjbKqHcinbz2aNl/q38fjP7v1spvianIjEnNibfQVkOWtTaNAI
         KoHZdoE3Cfip8ct8mEaaTtBBdagZK4Da1Nf9Pp7LYQ3pYnEuoFq/7QY3e0toajlcdSup
         PyWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795916867; x=1796521667;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Gxmafbuu1HN6FghIzZbRblt9LhXtDkdNPE+G9oqqajs=;
        b=YuP3jpSlE0yxgJZFZAwbVugGxnoG0yS/monKoKZvFQS5IDAqQmSFzKofUFXODD+HjC
         rhn4Dt7a+tc3f0Vgs98Q+lzNkwDZxbbI4cj93VZnHoNv2h2PUdwBAn+KjSAX/AspxoLf
         acUOQtpsxKPSObFod98T4AR6H6SVZ3qWmrSRQKG26wIsdTYYyE1pVUq8fVdMzRrxut8y
         OavoI+KryrhgJdektrX4zwQgd1tAAhiErVw5XXMDRF+1yW12/yO+baqhttp4OnM1BWMn
         SoMJ3IAgPe0ZeKTwzwdE0w/bh2tNyWHdGQXa95MRhNGEnkCzFwHDzA3vWBVDKjrPnB63
         PX/g==
X-Forwarded-Encrypted: i=1; AL+hErH6QEGAQZQSM5kreYuIypWjmYInV9dR9pArH3owHsaWbqcJq9i3uPU46jQXoERC/xEzBA5vY1zKWGhU6d2G6Tzu@lists.infradead.org
X-Gm-Message-State: APuU4Z/5n+MdzbD5HSHq6bVmVeY6G2vK3GM0dfMSGgBZ/Z5s8kjBFrNU
	/sxg98tDrKg0MHkLNL+uO4esx9CnzAQ+JICbTovZoClKKbnVr1vqt7w5
X-Gm-Gg: AZFdTZcBAx+pXLWF9KrXxBtcGUjFxRU1zgXjI1SDZtD00Ewr9g2jrO/hHNkhVxjojS1
	4wCRbEJHwGfJigySZuo+8OuBIb+sIiyqtrfAjJwKg6t8YZBj047DbjmFgXq1YYOX9V13ZRWx6dL
	uwaswioZS7mUDnF5hcQhcEsd/MR+KhgJsM6kEkVG+BJ3suHIu0ZeDQIsEgAqCMA1Awz364GmfLq
	UM0pvmTCuAWVOiEEJBEWONdZ/zRm93FIhTbYHIeFIhXUnjMSclelUGnDZvycmoz/3Hi987Wbw+W
	8dQWdyiob0ksjbds36+mB3Gt2qRnrwIIn4Ep5FZqK0qhJaI2fWd0aFC1tAYPpO0daasPHjNRZqI
	EdDhkGmVxFZbqg9t0Ga8+HpCGEDdfcaeuEs0gW/nn1Csy/nZSx/+nvCZWtlNfUsjV2SWHWSwQ04
	OGkX0p2wfM/NasKNU/sLi8+0TvwckWsdAOsCWTKxjbLBq4zKwtzzFdPgklHtLpyRP9Mypa9i/oO
	9cmpWxUWIjrtRF+iNrCRW/UmvSuxzQMxdv6VxAzSSOj6SrViMjqLwr5xsS+zjtjXRbw5E2XBqKx
	S+0+FLFKz2gjWr553vLnIzrnt8sK+YM+cawkzvz8Lg==
X-Received: by 2002:a05:7301:418a:b0:381:3b6:6c3d with SMTP id 5a478bee46e88-38571417ca8mr44314073eec.35.1795916867464;
        Sat, 28 Nov 2026 17:47:47 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac1:3b40:a18::2ff:66])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm107620417eec.11.2026.11.28.17.47.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 17:47:47 -0800 (PST)
From: Akari Tsuyukusa <akkun11.open@gmail.com>
To: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Akari Tsuyukusa <akkun11.open@gmail.com>,
	Chen-Yu Tsai <wenst@chromium.org>,
	Miles Chen <miles.chen@mediatek.com>,
	linux-clk@vger.kernel.org (open list:MEDIATEK CLOCK DRIVERS),
	linux-mediatek@lists.infradead.org (moderated list:MEDIATEK CLOCK DRIVERS),
	linux-kernel@vger.kernel.org (open list:ARM/Mediatek SoC support),
	linux-arm-kernel@lists.infradead.org (moderated list:ARM/Mediatek SoC support),
	devicetree@vger.kernel.org (open list:OPEN FIRMWARE AND FLATTENED DEVICE TREE BINDINGS)
Subject: [PATCH linux-next 03/33] clk: mediatek: Drop unused shared_io flag
Date: Sun, 29 Nov 2026 10:47:15 +0900
Message-ID: <20261129014745.3375923-4-akkun11.open@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261129014745.3375923-1-akkun11.open@gmail.com>
References: <20261129014745.3375923-1-akkun11.open@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261128_174748_535629_A54D0D92 
X-CRM114-Status: GOOD (  14.96  )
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

No MediaTek clock driver sets shared_io in struct mtk_clk_desc.
Moreover, the of_iomap() path enabled by this flag lacked a
corresponding iounmap() on driver removal, which would cause a
resource leak if it were ever used.

Just drop this flag and its handling.

Signed-off-by: Akari Tsuyukusa <akkun11.open@gmail.com>
---
 drivers/clk/mediatek/clk-mtk.c | 17 +++++------------
 drivers/clk/mediatek/clk-mtk.h |  1 -
 2 files changed, 5 insertions(+), 13 deletions(-)

diff --git a/drivers/clk/mediatek/clk-mtk.c b/drivers/clk/mediatek/clk-mtk.c
index 5d8bcd09c9b5..ab1adcb0085f 100644
--- a/drivers/clk/mediatek/clk-mtk.c
+++ b/drivers/clk/mediatek/clk-mtk.c
@@ -11,7 +11,6 @@
 #include <linux/mfd/syscon.h>
 #include <linux/module.h>
 #include <linux/of.h>
-#include <linux/of_address.h>
 #include <linux/of_platform.h>
 #include <linux/platform_device.h>
 #include <linux/pm_runtime.h>
@@ -497,27 +496,24 @@ static int __mtk_clk_simple_probe(struct platform_device *pdev,
 
 	/* Composite and divider clocks needs us to pass iomem pointer */
 	if (mcd->composite_clks || mcd->divider_clks) {
-		if (!mcd->shared_io)
-			base = devm_platform_ioremap_resource(pdev, 0);
-		else
-			base = of_iomap(node, 0);
+		base = devm_platform_ioremap_resource(pdev, 0);
 
-		if (IS_ERR_OR_NULL(base))
-			return IS_ERR(base) ? PTR_ERR(base) : -ENOMEM;
+		if (IS_ERR(base))
+			return PTR_ERR(base);
 	}
 
 
 	if (mcd->need_runtime_pm) {
 		r = devm_pm_runtime_enable(&pdev->dev);
 		if (r)
-			goto unmap_io;
+			return r;
 		/*
 		 * Do a pm_runtime_resume_and_get() to workaround a possible
 		 * deadlock between clk_register() and the genpd framework.
 		 */
 		r = pm_runtime_resume_and_get(&pdev->dev);
 		if (r)
-			goto unmap_io;
+			return r;
 	}
 
 	/* Calculate how many clk_hw_onecell_data entries to allocate */
@@ -667,9 +663,6 @@ static int __mtk_clk_simple_probe(struct platform_device *pdev,
 free_base:
 	if (mcd->need_runtime_pm)
 		pm_runtime_put(&pdev->dev);
-unmap_io:
-	if (mcd->shared_io && base)
-		iounmap(base);
 	return r;
 }
 
diff --git a/drivers/clk/mediatek/clk-mtk.h b/drivers/clk/mediatek/clk-mtk.h
index 11939e3e0b38..1628f073eb29 100644
--- a/drivers/clk/mediatek/clk-mtk.h
+++ b/drivers/clk/mediatek/clk-mtk.h
@@ -259,7 +259,6 @@ struct mtk_clk_desc {
 	size_t num_plls;
 	const struct mtk_clk_rst_desc *rst_desc;
 	spinlock_t *clk_lock;
-	bool shared_io;
 
 	int (*clk_notifier_func)(struct device *dev, struct clk *clk);
 	unsigned int mfg_clk_idx;
-- 
2.56.0



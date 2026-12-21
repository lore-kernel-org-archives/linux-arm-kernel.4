Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3554A606A6A3
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 13:44:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=f2yCCi80;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o/YWQHyh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=zHqKYMOuV+ME76BgtNdH0N52ohInoBVZAzhxtS2MCKg=; b=f2yCCi80UCICRS
	W5hTp4KJcMPFZB2xjlQcxzOaRuDk7SmigPL0v0Tfly99Hy4pnLbRiwJWrQPa1StgdNpdZDBCXSntH
	U3pv025D+eb/pUKz6xoitRKVYcB69hMD63IAV1DDDobvcf5bByXml+WN0m5tTl9E9ZvNVCzPxbUSw
	Wq2F9hCX+LRNoIdzgHFTGdAkY1j3V07H93WpQsjLTrSHi9fde7aIjULfVDTBUapatyAl02CIjonca
	6pfODwVub7tC/wFXIiA33NcEXrfiMoGBd/JL0wnL6J6xVCg/dh+tM58OKMC5ROgr2UkOfCYmEYhVK
	gcvf8baJJyarHKmtfxSA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfdgy-00000008Ads-0LkJ;
	Mon, 21 Dec 2026 13:44:44 +0000
Received: from mail-dy1-x1333.google.com ([2607:f8b0:4864:20::1333])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfdgp-00000008AVo-1zIt
	for linux-arm-kernel@lists.infradead.org;
	Mon, 21 Dec 2026 13:44:36 +0000
Received: by mail-dy1-x1333.google.com with SMTP id 5a478bee46e88-387486ad5abso7634419eec.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 21 Dec 2026 05:44:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797860675; x=1798465475; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zHqKYMOuV+ME76BgtNdH0N52ohInoBVZAzhxtS2MCKg=;
        b=o/YWQHyhCLyVWjtC1A9H9+VgGIgWMvEm6mjqqIWtw3eoELFqrrkOo8Sr6KE+dVvGVo
         ybbwrtCQMzAtEnQ51jc0cDNwEj7rVt6prglsSupcidSJWBU7Nk90+2p7PL9OQlYYxKL1
         YestnlSU6FYJwGsM1BBdpdrgsu+9D9Zo8j+62nDtUPxIDOZ4rxqT5RzqVA4ofN0REqI6
         VM0XdOU/pwgqzM2+Vfvggu3wvsYa4nwfZF0+Cxxxm9xZ+JdIUZWcyM6gz3svDFJMn0KX
         22i13V2rqkPepawe6m8HIPkrJEW0cja72nI7FPQDySFUgqOYfgBQxm+HVvBQC5Cpt+0o
         Aazg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797860675; x=1798465475;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zHqKYMOuV+ME76BgtNdH0N52ohInoBVZAzhxtS2MCKg=;
        b=K3oAC4IUtry1UYoCcQu4hHgMGZ7tFv8qzm6W7WMidVzTi73VVZKt2DK2egJFG5jZGg
         GqeNlxsY26TDOC/m9Qx2B5QuscYar7rsC995xOCDhn2XDPlQm/nlDcc3dnPUm8YgfM+b
         I6yo5yiV/I4MN7r+6X9ABV3W/zbko61Na3kbTha6Sc1qlN6PQObc9eVu7uEJgb3MAHw9
         f8A027qzcncdIPxDuhc5aygnGjSUsaA39UZsEnnfksikBfDNsk6EJ4HzeYJkjYLid3gi
         qpqQkfYL5oxaVkEUhyFqUnUJh7CccO9HGzjQNUn/aX+N7bung84TOySa/Q7JTOl5TJae
         9kGg==
X-Forwarded-Encrypted: i=1; AL+hErFCSggu6K/uNPC3DV9Axh3QU/tFZi19RPWmSTqntQfh5qUXFEcpANYGJP7qIJxQgX9vNuGT2jOYKwbgQcB+wuO3@lists.infradead.org
X-Gm-Message-State: AB4q+uGRubtX+sCv15ZHvUIqMpOSojeCFr8MMZ5KSUyyq2TVG7bbwEOM
	Os1S8K2Y11VJurPCUbDu4R8n/ur8C5T97gYUd1lTF1TBXisPA5FBNOZi
X-Gm-Gg: AZFdTZcMcxcM45hWXSOrpdFL2XV12XBtXNxzIKJodpGY0JJ4XVK1bzFrADf8zAKxvMa
	kvfDtFZI0w6x3Q2rxLTrz4bOh9Di7EGGri3AlArf1TrIy0iNhpdMnTtfg0xR++Hpn8G8RQgOtNr
	pQleZTz743AF1K4scQGSkEVaGXiKXawJ3zIn/ZvJH7E3rsplpa4z3ecExrXz1HN8LDSvlABMP89
	zZem3mICfqY/CEIAjBQdD4r+7ys3uc2Zri7I4WXfNQ+v1lyYtiiydvEG3KPHS5I/SIZ+aDlRtUX
	OPRqF/6vIA4AANLPiOVwzrcZAp2pJLXejb798uO5jh7XWH3gyrfTphrCP/0YVS16283e5Hmuhu2
	6o3cm+ej9fNEytrqI2gCvZ1Ba9UPrgthDDvMn3VKoQmLs950iNbDGhiOqlNQcrWpoQQTUks00gU
	jAyHJtzUTfh1p1eXgl/ullNMS9A1+LoKeUoN2yhzzCRPNbsNNvP0rNEK9yUsQYcQRWxrZLgAVBi
	8SY61lJys+Wd7BssEn5TgMwC3jKaJP1IOM4BJIuZMpzWgjDY1zjH0dY8WiQeBzWDvtY9N+YXov+
	zCU+OTJeS6/X/xQMcLm8UTwRvHzxrp2O6ArvnsQiiJvCUVSYLWoQIQ7hoMkQ1QVWONIkemT1aq6
	MrZNDAf6Z
X-Received: by 2002:a05:7300:3b21:b0:386:b494:864e with SMTP id 5a478bee46e88-38a9a3c2e34mr10761006eec.15.1797860674781;
        Mon, 21 Dec 2026 05:44:34 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac1:3b00:a18::2ff:51])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a99fea477sm25041143eec.1.2026.12.21.05.44.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 05:44:34 -0800 (PST)
From: Akari Tsuyukusa <akkun11.open@gmail.com>
To: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Ryan Brue <ryanbrue.dev@gmail.com>,
	Akari Tsuyukusa <akkun11.open@gmail.com>,
	Chen-Yu Tsai <wenst@chromium.org>,
	Daniel Golle <daniel@makrotopia.org>,
	Jianhui Zhao <zhaojh329@gmail.com>,
	Ryder Lee <ryder.lee@kernel.org>,
	Sam Shih <sam.shih@mediatek.com>,
	Miles Chen <miles.chen@mediatek.com>,
	linux-clk@vger.kernel.org (open list:MEDIATEK CLOCK DRIVERS),
	linux-mediatek@lists.infradead.org (moderated list:MEDIATEK CLOCK DRIVERS),
	linux-kernel@vger.kernel.org (open list:ARM/Mediatek SoC support),
	linux-arm-kernel@lists.infradead.org (moderated list:ARM/Mediatek SoC support),
	devicetree@vger.kernel.org (open list:OPEN FIRMWARE AND FLATTENED DEVICE TREE BINDINGS)
Subject: [PATCH v2 03/18] clk: mediatek: Drop unused shared_io flag
Date: Mon, 21 Dec 2026 22:43:47 +0900
Message-ID: <20261221134402.3672780-4-akkun11.open@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221134402.3672780-1-akkun11.open@gmail.com>
References: <20261221134402.3672780-1-akkun11.open@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_054435_522489_0DD78878 
X-CRM114-Status: GOOD (  15.78  )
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
2.56.1



Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72388606A32C
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 03:33:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nrKy08tm;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=gF7ogaLc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Content-Type:Message-ID:Date:Subject:Cc:To:From:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=gKBSCJEiyHXlHoANBiH5tp7dJgre9sxDPrwKzZeiWGo=; b=nrKy08tmiQzzzNmpgB+VK4vnNf
	xYhZ5fekF0R2bMeFiiwyJK7zYM92MjHolHu4UMekez4MrBDkl9fUcVkCoWhdTl2MVpmRw0h6Sq/pc
	Th/5kBN2g5sHr+G7rhiKNGZrj6GDL3YqMtu1blbFRM5WKhooMaWA0RZegIg/ecXVmL6We91OF4G21
	Xms2hERnd8Knut8FYj+EK2phQ5PWOfSshp9UZUZSIEuGy5iCrbKNO8cUBvZdqpvWi26HVlI35HMs8
	pdysjRgAVIAB1PxHKV4YpCM6nG+cXxP83+s0zmUNcz9B/WZnjrPHyn5E2AtrSA6bvFpPuinkjwxXP
	JA17UDaw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYxZv-0000000DO5u-16Kv;
	Thu, 03 Dec 2026 03:33:51 +0000
Received: from m16.mail.163.com ([117.135.210.2])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYxZr-0000000DO5V-1AW2
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 03:33:49 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:Content-Type:
	MIME-Version; bh=gKBSCJEiyHXlHoANBiH5tp7dJgre9sxDPrwKzZeiWGo=;
	b=gF7ogaLcmLgy+mmFmLGBYbMQYZbMaQcNyCV6y139KiSFO1NOx1ZgANcO0WYdx1
	PEje2pnL64/e8+KJuPipg80GIn6p5zxASCrbe5Pn8HMWXTBRbl/Df1fk40nWdokv
	mTU82pbyRw9U9FpBYRSSyGP5FNsdEu6UPednUZFHVfhOQ=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-0 (Coremail) with SMTP id _____wD3HzIR4xBr8ssxMw--.30612S2;
	Thu, 03 Dec 2026 11:33:38 +0800 (CST)
From: Pengpeng Hou <hppiscas@163.com>
To: mchehab@kernel.org
Cc: Pengpeng Hou <hppiscas@163.com>,
	Frank.Li@nxp.com,
	s.hauer@pengutronix.de,
	kernel@pengutronix.de,
	festevam@gmail.com,
	linux-media@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Philipp Zabel <p.zabel@pengutronix.de>
Subject: [PATCH v2] media: imx-pxp: select REGMAP_MMIO
Date: Thu,  3 Dec 2026 11:33:35 +0800
Message-ID: <20261203033335.57833-1-hppiscas@163.com>
X-Mailer: git-send-email 2.50.1
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: _____wD3HzIR4xBr8ssxMw--.30612S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7Aw48Jw1xZryUKFWfGw15urg_yoW8XryxpF
	ZIg347AryxGw4rta18J3WxuFyruwn3JrW7WFySv348uF98Zr12vr18Ka4YqryDArsrAFW2
	qr1Yqw1fCFWjvwUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0JUj4ENUUUUU=
X-CM-SenderInfo: 5kssx2xfdvqiywtou0bp/xtbC7hLbpGsQ4xKZ+AAA3o
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_193347_766016_71B34767 
X-CRM114-Status: UNSURE (   7.24  )
X-CRM114-Notice: Please train this message.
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
	UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The i.MX PXP driver uses devm_regmap_init_mmio() to access its
registers. Select REGMAP_MMIO to provide the required backend when no
other driver selects it.

The issue was found by our static-analysis tool and manually reviewed.

Fixes: 4e5bd3fdbeb3 ("media: imx-pxp: convert to regmap")
Reviewed-by: Philipp Zabel <p.zabel@pengutronix.de>
Signed-off-by: Pengpeng Hou <hppiscas@163.com>
---
Changes since v1:
Rebase on the media fixes branch and collect Philipp's Reviewed-by.
Previous version: https://lore.kernel.org/r/20261130132932.84604-1-hppiscas@163.com

Codex assisted with patch preparation and the changelog.
Current review: Codex (Assisted-by: gpt 5).
Static review only; this revision was not built.

 drivers/media/platform/nxp/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/media/platform/nxp/Kconfig b/drivers/media/platform/nxp/Kconfig
index 5ff263fe7c6f2cc1167b53ee24c4901c25cb2cdc..63685c1159863f186a45829e9485e85a2359126d 100644
--- a/drivers/media/platform/nxp/Kconfig
+++ b/drivers/media/platform/nxp/Kconfig
@@ -65,6 +65,7 @@ config VIDEO_IMX_PXP
 	depends on VIDEO_DEV && (ARCH_MXC || COMPILE_TEST)
 	select VIDEOBUF2_DMA_CONTIG
 	select V4L2_MEM2MEM_DEV
+	select REGMAP_MMIO
 	help
 	  The i.MX Pixel Pipeline is a memory-to-memory engine for scaling,
 	  color space conversion, and rotation.

base-commit: 37760be5a04b538bbd25099000e37d3208c27efe



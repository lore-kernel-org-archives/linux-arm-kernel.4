Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6954A606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 13:30:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=CxN5AORR;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=GzrvHION
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=BSSKPAZKIE0SdyXNVNbbA9LfKalhKrGBKhuqZNaysfc=; b=CxN5AORR6HVbl0WJQ7xEkO9sUP
	QvHv4xuN3U++4jvNvi+4RWCsrEeEk0Li6O9W6bJhlKcq2g8Vh9bLviOsOxkVotXN96rzT5UXwW67P
	8hElP0Sc+bO9dK7x9RtNlBkN+2fmjPNrxrfIwQt15Y/wc4wtAChOxepdU0r330UFDEkHS40PoZH45
	z/PdA1K2U+w7oCjgDQxQl0RLwWshW87zPi7jok6ZMSYgL6vW09pJZwzqwGCVw17Cb9TDkHi1uxL6g
	3rxZb0Djcaz5b0cP4xFXldw+BBkpxGH2txHSJeVvfLBDdqlJPYJuwYfA/70iSzwKx4ZbuFiypOUZs
	qUpDDpMg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY1S8-00000004iNE-1ViW;
	Mon, 30 Nov 2026 13:29:56 +0000
Received: from m16.mail.163.com ([117.135.210.3])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY1S3-00000004iMc-2DgT
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 13:29:54 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=BS
	SKPAZKIE0SdyXNVNbbA9LfKalhKrGBKhuqZNaysfc=; b=GzrvHIONHbNlsxqAoj
	Du/gT9kPdbx0hgM3uNFpikteOPd8TrgQk0tcfDvwCKKwf01Jx7FJe/5VMCU+FeLN
	Fzau50Lr5SP66vMmVb3yVp7abhQJexbAkwSylI/smGKqUaTe+2NC2/vBPdn3WU9R
	bjxjVI8rdAuOo8mdenuRx8hwc=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-1 (Coremail) with SMTP id _____wD3HyQ9eg1r36RsLQ--.55873S2;
	Mon, 30 Nov 2026 21:29:35 +0800 (CST)
From: Pengpeng Hou <hppiscas@163.com>
To: mchehab@kernel.org
Cc: p.zabel@pengutronix.de,
	Frank.Li@nxp.com,
	s.hauer@pengutronix.de,
	kernel@pengutronix.de,
	festevam@gmail.com,
	linux-media@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	hppiscas@163.com
Subject: [PATCH] media: imx-pxp: select REGMAP_MMIO
Date: Mon, 30 Nov 2026 21:29:31 +0800
Message-ID: <20261130132932.84604-1-hppiscas@163.com>
X-Mailer: git-send-email 2.50.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: _____wD3HyQ9eg1r36RsLQ--.55873S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7Cry8Jr4kGF4fCw4rWF18AFb_yoW8JF4fpr
	WxKa4xAr97G3yFya10y3WxuFW5uwn2gFWUGFna93yv9F98ZFsI9w109a1aq34DArs7AFy2
	qry0g3WfAFWjvw7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0JUOyCLUUUUU=
X-CM-SenderInfo: 5kssx2xfdvqiywtou0bp/xtbC7h-LlGsNej8w+AAA3F
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_052952_962426_C78C0D86 
X-CRM114-Status: UNSURE (   8.42  )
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

imx-pxp.c initializes an MMIO regmap using devm_regmap_init_mmio(),
but VIDEO_IMX_PXP does not select REGMAP_MMIO. The driver can
therefore be enabled without the required register-transport
implementation and fail to build.

Select REGMAP_MMIO so the backend is enabled at the linkage level
required by this consumer, rather than relying on another driver to
pull it in.

The issue was found by our static-analysis tool and manually reviewed.

Fixes: 4e5bd3fdbeb3 ("media: imx-pxp: convert to regmap")
Signed-off-by: Pengpeng Hou <hppiscas@163.com>
---
AI assistance: gpt 5 (patch preparation and review).

 drivers/media/platform/nxp/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/media/platform/nxp/Kconfig b/drivers/media/platform/nxp/Kconfig
index 5ff263f..63685c1 100644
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

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244



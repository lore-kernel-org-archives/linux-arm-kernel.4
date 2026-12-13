Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D1FC606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 13 Dec 2026 07:47:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Kq5k1YRl;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=omErpMrI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=FR2hr1tjO4kMuZ77syAqZq+Xhdt/SJvb8gww4qT24xo=; b=Kq5k1YRlBj1b2v7jarmP8W1GIi
	0y8yiehTK3HjbKCLJWDn5cZ1CB3iDKF69lXlBsnO/aNFn3FeyRaE+V3GYSrqWw3YdYINlfcFuIT/U
	f3og5iHzs7+BUabBO5TuZH0y2bAIGaTrP7HttxxKqvHNOUJ7d2oD/BRYAk/GZAtTFBQVxQEtiN0i2
	btrh6Ttq1O6oy+AnC6hxzrkrmOG2E8ymAfTJYPztCTS/v26IIgV07fsHQVT0CXSx3nWTCUcCDKmaf
	x9MZpCrj3S1CcW/XsAiWJaS/DDK6QjMobQd43TO+3SsDhKWEAEbA/1gjTmz4rZ7vpjUOZ/uyZZ7Fa
	PgY9wNVg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xceIh-000000043lR-0Me4;
	Sun, 13 Dec 2026 07:47:19 +0000
Received: from m16.mail.163.com ([220.197.31.2])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xceId-000000043kT-1TYB
	for linux-arm-kernel@lists.infradead.org;
	Sun, 13 Dec 2026 07:47:17 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=FR
	2hr1tjO4kMuZ77syAqZq+Xhdt/SJvb8gww4qT24xo=; b=omErpMrIhpsLDkNACQ
	Q2IUF6bB2cNum2TT6n08cmR31fPtx9XHYOKst6kPiVNJMMy6SXzwgRRueQIWSu40
	ITfh8ylnj+pGRjSpstzuV+LfRiebN3cnG9W1pXV6V3ugKcV5+qLdX9nTgZY9AYGL
	Y1uJiqklpVODMixa9Ky7z+7C8=
Received: from DESKTOP-8BCJEBG.localdomain (unknown [])
	by gzga-smtp-mtada-g0-2 (Coremail) with SMTP id _____wBnRSJ0TR5rdrS3OQ--.11308S2;
	Sun, 13 Dec 2026 15:47:01 +0800 (CST)
From: Yi Lu <cod2643377464@163.com>
To: Ulf Hansson <ulfh@kernel.org>
Cc: Yi Lu <amatri@whu.edu.cn>,
	Jing Chen <chenjing@whu.edu.cn>,
	Cong Wu <cnacwu@whu.edu.cn>,
	Ruichao Liang <ruichao.liang@ntu.edu.sg>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	linux-pm@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] pmdomain: imx8m-blk-ctrl: Fix PM reference leak on power-on failure
Date: Sun, 13 Dec 2026 15:47:01 +0800
Message-ID: <20261213074701.421-1-cod2643377464@163.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: _____wBnRSJ0TR5rdrS3OQ--.11308S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7Cw45ArWxCw18Xr47Wr4xCrg_yoW8ury8pa
	1Dtr92yayxXa1IyFWqkr12vF98G34UAFW8Jw1rK3Wavr1rJFyDK34rWrn29Fs0yr95ZFWj
	vF4fGw13CFnI9FJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jztC7UUUUU=
X-CM-SenderInfo: hfrgjlyuttllquwuqiywtou0bp/xtbC8xXSwGseTXXShQAA3u
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261212_234715_811942_9A84D1A1 
X-CRM114-Status: GOOD (  11.64  )
X-Spam-Score: -1.8 (-)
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
	FREEMAIL_FROM,FROM_LOCAL_HEX,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Yi Lu <amatri@whu.edu.cn>

In imx8m_blk_ctrl_power_on(), after waking the bus domain, the driver
calls pm_runtime_get_sync(domain->power_dev) to power up the upstream
GPC peripheral domain.

Because pm_runtime_get_sync() increments the runtime PM usage counter
even on error, jumping to clk_disable when it fails leaves
domain->power_dev's usage count elevated by one and prevents the
peripheral domain from suspending. Commit 3d4f1d7bbd4b ("pmdomain:
imx8m-blk-ctrl: Use pm_runtime_resume_and_get()") converted the other
three pm_runtime_get_sync() sites in this driver, leaving this call
unconverted because it lacked pm_runtime_put_noidle().

Use pm_runtime_resume_and_get() for domain->power_dev as well so that
the runtime PM usage reference is dropped on failure, matching the rest
of the driver.

Found by static analysis and cross-compile tested for arm64 with
CONFIG_ARCH_MXC=y, CONFIG_SOC_IMX8M=y, CONFIG_IMX_GPCV2_PM_DOMAINS=y,
and CONFIG_IMX8M_BLK_CTRL=y.

Fixes: 2684ac05a8c4 ("soc: imx: add i.MX8M blk-ctrl driver")
Cc: stable@vger.kernel.org
Reported-by: Jing Chen <chenjing@whu.edu.cn>
Reported-by: Cong Wu <cnacwu@whu.edu.cn>
Reported-by: Ruichao Liang <ruichao.liang@ntu.edu.sg>
Signed-off-by: Yi Lu <amatri@whu.edu.cn>
---
 drivers/pmdomain/imx/imx8m-blk-ctrl.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/pmdomain/imx/imx8m-blk-ctrl.c b/drivers/pmdomain/imx/imx8m-blk-ctrl.c
index 7d67357..7d37316 100644
--- a/drivers/pmdomain/imx/imx8m-blk-ctrl.c
+++ b/drivers/pmdomain/imx/imx8m-blk-ctrl.c
@@ -132,7 +132,7 @@ static int imx8m_blk_ctrl_power_on(struct generic_pm_domain *genpd)
 		regmap_set_bits(bc->regmap, BLK_CLK_EN, data->clk_mask);
 
 	/* power up upstream GPC domain */
-	ret = pm_runtime_get_sync(domain->power_dev);
+	ret = pm_runtime_resume_and_get(domain->power_dev);
 	if (ret < 0) {
 		dev_err(bc->dev, "failed to power up peripheral domain\n");
 		goto clk_disable;
-- 
2.43.0



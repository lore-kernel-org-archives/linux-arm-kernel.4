Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7364606A337
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 29 Nov 2026 13:44:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=X41Mr32Y;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=Eye48woA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Date:Subject:Cc:To:From:Message-ID:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=+CyVXCN04ryZx5wWnI72AH5B/0w8MjRG6OOicgHXUPM=; b=X41Mr32YLrLUNhsrC/kOf6WO1E
	ohRfBm/QsFJN1bN3DJODrSByfX3g1EoKm7ouJ0kUUjTkKw7veXRSHvVhWsL4RYlTeJmg9twsCyY6M
	NYNvZ7RRzLjNoJAkv98KKF4grPyZw+H7CyJLHELRQ2QmHrRufI6U9fJBnmaO1p9AA8lIqirtQ9EU4
	6GVJLsRsgRQOtWHV9+vNblDMQwSMg9D5cUDRiiIFmVakiHK+rUPCx85AoEploI96yhgoZQrVu57xn
	69NG2/Z0VpjyDHOYkne9O1xLq0t0hpKnW7XpkwQ+jgI+dvneyEn5iXidCKhXLsgFfvhV9PjKm8Hmd
	WzJ2H7yA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXfC5-0000000241c-3MsK;
	Sun, 29 Nov 2026 13:43:53 +0000
Received: from out162-62-57-87.mail.qq.com ([162.62.57.87])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXfC2-000000023zp-2NMj
	for linux-arm-kernel@lists.infradead.org;
	Sun, 29 Nov 2026 13:43:52 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1795959822; bh=+CyVXCN04ryZx5wWnI72AH5B/0w8MjRG6OOicgHXUPM=;
	h=From:To:Cc:Subject:Date;
	b=Eye48woAwTosaPws5ffuft1Tkbjv6qtEj+5hoO/E9VOHCmPOPmaBNN8PE110dN7iD
	 xESM/RKZgAFtgbPXGZ/+eTuAiB8iYStTQpnqIYEJ7RVOxwVKXhmJUYB9h6Bfuk7mS7
	 e+yDhdolJFgQGy/15MHs22GGjjvFi+ox7nQGG2QA=
Received: from ws006419.mbzu.ae ([5.195.0.150])
	by newxmesmtplogicsvrsza53-0.qq.com (NewEsmtp) with SMTP
	id AE63B8B0; Sun, 29 Nov 2026 21:43:38 +0800
X-QQ-mid: xmsmtpt1795959818tl8n2scr1
Message-ID: <tencent_E83A64A52E8D1310A0E3AF63A564FD441106@qq.com>
X-QQ-XMAILINFO: OPDQNGCUQ3qLoiyE+TQo2PJHSGSykrbGf0nXLsCuhrhulyu4WEDZTuVhdZiVUh
	 wm7/VaK0+TwK4/8XkJxAKwn+NhJLukW6/7h2pLD4OOLVNGBuZt+1h5RiVzwDXi5pcXewOCcJb8Lo
	 GHI9IUbdToFMh6UlzypaNgg6A3r3ypPzgcYIj900PfJ3BfDdzMXeHxMasGSuxzmgTeESBouoeuhP
	 acwAGK+jWeQXEg2kds2MPI+uriEZnhZbjsCGx3FARx2oCVO1tbgfDcfHYHsn1if1gmF+qN/nnSX5
	 xoBXzGyNOv/zb2I4it/+5dXiWUg79BiKTalshUELhsAwcH6j5QAWVcCStjHEfb4o3k4uyRNZVV0w
	 UoiZa3EgZ+V4UJEP/5sT7rfa2QljvgnNwr2M3Yd+q+rR1Q+p2zW5TtW8iGGaiVPkN9vRMQaBvmtM
	 v095o8hwDCorx9Cu6TKdX4JW62lHSygMrHsECkqit48hiJ29lw7Qm41Yrazej6byPPVAstnKNxew
	 leQpJZPuvDAL0lJVRwGvaOrq8U5gXSJrK8ffVc9d7F+nF1dBd71PWlXywiQZpG+o0uFi9x3ywOxH
	 WgHCR6PfL7c/3kBDQMe7koVI2yDEXM6bmj9vPFL388hqlXMK4xfYGBdDMN+2MK3LdFKUROSeJ5Re
	 UP+5+WXp0dM5seHFAU8AMypPMR8jdDAQGh7zavREXOnYgq1HuzG0KmaNx9fJe/xfd20vibKIB9Vr
	 grqKzllILtMndhZhPbwyYlw10HZmq16a12fSXYRaWfAI8yUzE67jTMyMPW+YJC1OPliFleAH7l7k
	 m4hLnUEVY3w4RmGdmuncwq4NERrAlpB9AByMu2wgGOxJ3JevQr41t6XbIMKXiM7XOEcvA/WWGpTt
	 gIx4LDly3/QYYKep8H+PLwSnA2ojzylyVoGRfTAtqyuBDZ16r19IBHkajW/0Q2yvHE6Ksn9nD/rD
	 ixfBc0/4CeYj3Fx7sLsCHEMfy1SQSDGQh4FTaxRL0zmgu7zbGpPmnY/oq7ojltFbUkl3t5z0BU9D
	 mhmGu7/6gyMFSuBd42
X-QQ-XMRINFO: NI4Ajvh11aEjEMj13RCX7UuhPEoou2bs1g==
From: Jiawen Liu <1298662399@qq.com>
To: Olivia Mackall <olivia@selenic.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>
Cc: Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	linux-crypto@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] hwrng: imx-rngc - fix runtime PM setup failure
Date: Sun, 29 Nov 2026 17:43:37 +0400
X-OQ-MSGID: <20261129134337.1503782-1-1298662399@qq.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_054351_158683_D2FB78C9 
X-CRM114-Status: GOOD (  10.88  )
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

devm_pm_runtime_enable() can fail after it has rolled runtime PM back to
the disabled state. imx_rngc_probe() ignored that error and continued to
register an RNG whose init callback requires a successful runtime resume.

Hold a temporary runtime PM reference while setting up managed runtime
PM. On failure, drop the reference and unwind the manually enabled clock
before returning. If hwrng registration fails, use pm_runtime_put() so
the managed PM teardown suspends the device and releases the clock
exactly once. Release the reference after successful registration.

Fixes: 7a96a64e8689 ("hwrng: imx-rngc - add runtime pm")
Signed-off-by: Jiawen Liu <1298662399@qq.com>
---
 drivers/char/hw_random/imx-rngc.c | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/drivers/char/hw_random/imx-rngc.c b/drivers/char/hw_random/imx-rngc.c
index 8dfd7821225c1..948f3ef9e8d69 100644
--- a/drivers/char/hw_random/imx-rngc.c
+++ b/drivers/char/hw_random/imx-rngc.c
@@ -312,13 +312,21 @@ static int __init imx_rngc_probe(struct platform_device *pdev)
 	pm_runtime_set_autosuspend_delay(&pdev->dev, RNGC_PM_TIMEOUT);
 	pm_runtime_use_autosuspend(&pdev->dev);
 	pm_runtime_set_active(&pdev->dev);
-	devm_pm_runtime_enable(&pdev->dev);
+	pm_runtime_get_noresume(&pdev->dev);
+	ret = devm_pm_runtime_enable(&pdev->dev);
+	if (ret) {
+		pm_runtime_put_noidle(&pdev->dev);
+		clk_disable_unprepare(rngc->clk);
+		return dev_err_probe(&pdev->dev, ret,
+				     "Failed to enable runtime PM\n");
+	}
 
 	ret = devm_hwrng_register(&pdev->dev, &rngc->rng);
 	if (ret) {
-		clk_disable_unprepare(rngc->clk);
+		pm_runtime_put(&pdev->dev);
 		return dev_err_probe(&pdev->dev, ret, "hwrng registration failed\n");
 	}
+	pm_runtime_put(&pdev->dev);
 
 	dev_info(&pdev->dev,
 		"Freescale RNG%c registered (HW revision %d.%02d)\n",
-- 
2.34.1



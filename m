Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7ABDF606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 29 Nov 2026 14:16:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nsCUg3im;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=wavAhqHm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Cc:To:Subject:Date:From:Message-ID:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=tpXNrpTKAQ41ms0Se5OiO+wVBdr0dDAtAbfGpnuiImc=; b=nsCUg3imiCai6uh9iYmPfFaMr0
	iF6ThMKQad60762RRQirrlGshCyVs/cfFplipRVbn7jfyo/NYAUnERgbx8wPTHAyqf/RHEA1v7saG
	yiW9uW+nFoDFOtGTEb9gnrgiNMvl0nEISGpexNW1IYMZFtO3FTg+lKNapw1C16j52A+WowOY0o8fp
	Rv3dfw10iOahvFMgj7Ec0iocbpR9jIeW8JMKHhbM8O2N7BL4WO8pMY4JHIaVEROvE6uJDXsT6kqKT
	RzTSEzhyxpBdtaeXsDRE1xvWvIucTkrDCYAo44PP7xgRSTpLDopQa42G/O3qT1aWJoRW7HhxVDET2
	5Bfw+aOA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXfhR-000000026ev-15sY;
	Sun, 29 Nov 2026 14:16:18 +0000
Received: from out162-62-57-64.mail.qq.com ([162.62.57.64])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXfhH-000000026e5-1U2P
	for linux-arm-kernel@lists.infradead.org;
	Sun, 29 Nov 2026 14:16:15 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1795961743; bh=tpXNrpTKAQ41ms0Se5OiO+wVBdr0dDAtAbfGpnuiImc=;
	h=From:Date:Subject:To:Cc;
	b=wavAhqHmerMHLC3wWAXcxZnuXHOKj8K4b2Odqt5nzsWXm1QlPTMbf43GUfgzkb7UN
	 CT4q6J6yDsKSt/d0/eKyQqFp9E+a+TWPXm205yBHD+ZVz7pggCmVppnBve2j9dzG3p
	 L6p2Z8ronFEDCrrOKiwSvM9oy5P4Ob6UzACPqncI=
Received: from [127.0.1.1] ([5.195.0.150])
	by newxmesmtplogicsvrsza53-0.qq.com (NewEsmtp) with SMTP
	id 25D96625; Sun, 29 Nov 2026 22:09:29 +0800
X-QQ-mid: xmsmtpt1795961679t51kolvpk
Message-ID: <tencent_51A172B25EA8A804F25B77CF290D30F43705@qq.com>
X-QQ-XMAILINFO: OATpkVjS499uoQ1BxH5cKKHsVvixLtmpnsOVqHJMBAhS3vlV353j5Ri+ioHICa
	 KCXWbQ58zEhl7O22+6H9d02OMcLGesuHc4x+6+yHv76fCJlYn+3XptS53kpsezbM09Xez+eBo+8J
	 twt/MuHMlwkKZ6kVldkMMlmE4uBDjj/QEUZc5czSRIcvcdGApQQFwEcT/P+4EmO9gmwAwPopdqud
	 ur+yADWk7GJwIA9D9UJat/xQ3+5P3VEdamhsbMx8uWfqWppEHlQbwW9dbT1ikUR7kEKkdIjeWudh
	 WfvjK6gkuCmCEy4CRxPxkAJh+8ROEdHqTm3ZBaUg1g0HgDtZyQ4y6Ecv8DGrsLYySHoPVwpYTGL8
	 L/zaJu1itvoDV8W8arI8IbB2Sw4Pzv5pLLBDDDNxFfxg/sMjRDEMsufaYJk6+ntn8WahLuDzFB+K
	 GYGvox2/y2PAIzKqQ50xvB79eSkj0ROvxRSeWsZeTrJcCzIp8X3CJmllJHDprN7rniPE4WIU2zTZ
	 UXNXOaOT3I25gK14DfXQMVcARiMJux783Cg10mGpBA4fPXTdQBlRgYMN84+jtNLJPdwjE9FfKlHX
	 p5LlKHwWJ5V3IOSP844S/Xu1bdQNo9qEAwXe4vjOCAJogRSOe9BDFKq3qEpdRxwopt7BI2cTyHfg
	 6P3MbnVloevO/B6vAtp6CwwmZt2sBJuNw/kuGX0qWmwkt36kfzcQwuNb7m5WEaqfKuJmcpHSh4tf
	 8BFkEOHGr7soItCqJcec5WZ1yJBmjy3IIcxHVz+uZho27p+7pLPsq7YVF+H5KDKEx5TXyLI/D5B0
	 hxAr7wkU8vyqUH9y/Fer8rlTolF0l9YDqwOO/kP3+A10PtOKxwBuM2xpIyg+NoFrwlIoXWQSmHW7
	 wBgD9YpIvdOfy+iZjng9LVz0ZS4AmDrJYAHR/XGCRWwg0v+7tHoxQeU7+R3Dr0ES8fAqNDesoKiC
	 fpGnvjcsK8j7hvdXBYsMNa5uZ31F3vIAOwFzX8Uqsef69uNLh0EdbEZFYi1LHVRaIn0QN3uInycP
	 6w0vmOwRXbwuJGYwXMvVcbq01xyeNLk3/RvnPrjF3odQNjM7WbOFP/+Rhq+ng/VCvcK9O1wA==
X-QQ-XMRINFO: Mp0Kj//9VHAxzExpfF+O8yhSrljjwrznVg==
From: Jiawen Liu <1298662399@qq.com>
Date: Sun, 29 Nov 2026 16:45:25 +0400
Subject: [PATCH] i2c: s3c2410: remove clients before unpreparing the clock
To: Krzysztof Kozlowski <krzk@kernel.org>,
 Peter Griffin <peter.griffin@linaro.org>, Andi Shyti <andi.shyti@kernel.org>
Cc: Alim Akhtar <alim.akhtar@samsung.com>,
 linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org,
 linux-i2c@vger.kernel.org, linux-kernel@vger.kernel.org
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-OQ-MSGID: <7445ccc38af1b41a0315.1.20261129141439724191@1298662399.qq.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_061614_885735_A7AC65C5 
X-CRM114-Status: UNSURE (   9.91  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

s3c24xx_i2c_remove() unprepares the controller clock before removing the
adapter. Adapter deletion synchronously invokes bound client remove
callbacks, which can issue SMBus transfers through their existing client
handle. For example, ina209 restores its configuration and calibration
during removal.

The transfer path calls clk_enable(), which fails if this was the final
clock preparation. Remove the adapter while its controller resources are
still available, then release runtime PM and the clock preparation.

Fixes: 34e81ad5f0b6 ("i2c: s3c2410: fix ABBA deadlock by keeping clock prepared")
Signed-off-by: Jiawen Liu <1298662399@qq.com>
---
 drivers/i2c/busses/i2c-s3c2410.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/i2c/busses/i2c-s3c2410.c b/drivers/i2c/busses/i2c-s3c2410.c
index 35583d7f34a74..7c6b2649784fd 100644
--- a/drivers/i2c/busses/i2c-s3c2410.c
+++ b/drivers/i2c/busses/i2c-s3c2410.c
@@ -1136,11 +1136,11 @@ static void s3c24xx_i2c_remove(struct platform_device *pdev)
 {
 	struct s3c24xx_i2c *i2c = platform_get_drvdata(pdev);
 
+	i2c_del_adapter(&i2c->adap);
+
 	clk_unprepare(i2c->clk);
 
 	pm_runtime_disable(&pdev->dev);
-
-	i2c_del_adapter(&i2c->adap);
 }
 
 static int s3c24xx_i2c_suspend_noirq(struct device *dev)
-- 
2.34.1



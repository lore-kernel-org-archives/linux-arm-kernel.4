Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32525606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 23:03:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=oIY3qSBj;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dQ9TywNB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=AaeGmzvJSFLmiydkldF8d/6tsoMQB+Gz5gxKrIQKf28=; b=oIY3qSBjpXkXif
	JJ3PVnCv85bWaMbPQl0BTMlvo/E1nvg0IVur9KeeFS2GHCYY5+4Vt+/xrGxxWy+UmMfrN9HRG+R9v
	UcK2z2Tc9hidWNMZ0B2ZFCHTo9CfwO9+au6Y4oAo97xd9+yK3PlvM1/4WaMP6hkWv7/t9LPVLIIGf
	yA6YTtsfD7QUpEjNq0ZNGlGAEnkmGBV5CJo+R4Phvb0fIEWwbHyBiXIs3mf8hveWEgTNWAPj952o4
	ER2Oz4kHPQ+/YfyteRLytCQOnrfDkQ8M9Oy8sr27b/EiGAUg/VZNpxn5Q73IQRGp/hjI1kMlF4P8/
	ijw0apeq0m2ukkZ2leXg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdF4v-000000096dq-0g6Y;
	Mon, 14 Dec 2026 23:03:33 +0000
Received: from mail-pj1-x1036.google.com ([2607:f8b0:4864:20::1036])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdF4p-000000096c6-1mrR
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 23:03:29 +0000
Received: by mail-pj1-x1036.google.com with SMTP id 98e67ed59e1d1-3b4cd193b50so18288a91.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 15:03:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797289406; x=1797894206; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AaeGmzvJSFLmiydkldF8d/6tsoMQB+Gz5gxKrIQKf28=;
        b=dQ9TywNBdYVwuJKdl26ApV65f1sfyGVp1uK4fQfcXNO8D7D54aaqIIDnVUaMDJMauz
         Bz4Yeh1uVBMTbjA57iF4DWkwxe0SqDH9uyMMa0PuYbkCbSogWWDUeQV8icWlVzgl0qVC
         zRX2ofT1pnVekiHW4mYMC42m8/Ei9HPo3LIkTZLvWGYZo5ve/1IOcPCcKmqw4TOeCcIJ
         q1VrRQ31VD42MFt3m1tlWwklR/W1YcbJsN9CUMPAXKmrEu87yjv9LP78WBxdeCmDYFCI
         UpiKtQKuxBJrF1jUvtcqV2DZ4jnJkwfOeWcdkr7xTKmaX0JqqWCvun7flSELzd9jVAP0
         JDuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797289406; x=1797894206;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AaeGmzvJSFLmiydkldF8d/6tsoMQB+Gz5gxKrIQKf28=;
        b=MJYNbU4dWwe2cO/MPNSF9x0DMxWrK2wYZrRBGgTLYqRw6kUwtT7PDPb5DT8+7E4RRX
         nCMSuujyLfPLlmRCXcuXLAK5zLzQd0rvKrwhYBN1Pvt+cd9nLsVkIdwGjzsOXQeOa6GE
         aoiN037nFMGxq+FM/nXZKt6iOEU+R6LF+SErTqrStukGIZPV7yO26NidgTKE7q16dXM5
         jcOF4Yl6swqS8izf9/ZAsNMI4PUq/rZmVS4WOQdptNcDWwun8cV4m/7JrncRMryZG735
         r3PL1NSI0m8jyS/SHsn3GbiP+rSYfnEFq00F9T51AK09zB/Ckw7Of3FS5rLxQtE/poTu
         6CSg==
X-Gm-Message-State: AB4q+uFI36fKAdBenEkkXRxQOobcqxuPpRQp4ZU5o8ya8ekzaVxDRVkB
	mjkflg7vHlewsfirmwylsnUuYKGJdydJ8wxhHr9WoYLqKH6/0rHOutGt
X-Gm-Gg: AZFdTZc6RlucT3IcQip6SXAho/Jt9rBblyyQVNxOMbzHtSWHZfavJaQAVgClwQCM4pl
	g3ILJmP73tWlQAnlCT0IPzXsAbF06JOZkqI3GDnUp6tx22vNx9oKDjXB+tYM9P1BoJybXfIzopt
	eqRdsuhmJ4rVOnJEKHRfXazAwxOZacAxkUyteE0hDerqeb25Fk1bG76j1/ZYl4TLAC8S4wSn/16
	so/6WGny60gGnPp8XcbfM7g+696QdaXMkgEZffjp8WZO7Z9FuTJZ0iBRR3rrirfF+odZENK2AKf
	N+dtNuqnLY2xC2TBaYWnyx2Vff+8huEyaQqzDqx01CQh39zf0Mj7tbvjIUvPLINXItaTblwT0nc
	kLvErJsCuqUihDNnxRQ47L9dXSDmSvIj28c4noaqtIPwZPBX5OCHgeOMGx2rOT3dQdCSybdAdtM
	VYi4pCY5813rIWFGc50bXt0KUsbmZ85qB+hYSvSJlF5z/ejLETwRAeK3LQVJKOykkaahY17Mw+p
	D0xc32RIpDWencHvgXLFTr3C/ENGxBDjDeENWLWXBo37MBUQ40ZtptfI6eRPdxJp7X6lbQL9i7P
	2OjbwtdZtwb5FMj9Q0gfx/npBqtHmLDlXcH9FlutasM4VjrHY4QQZ0r7yGH8jW/tXraT+KvgyT3
	xG8i0+mFpwy7kMPgZPBqdBhT1GZowZEsIJrIJpcHx4buWj4Qs7urwxb1pJb8grquVDA2JSllvM3
	mDpWvBMxjAIa/MuxA4kb6L0wEdWS1HRdbObAcreUrD+SoRyxWmqWkp+d8ZA+I=
X-Received: by 2002:a17:90b:4c84:b0:3b1:83aa:5b53 with SMTP id 98e67ed59e1d1-3b8ea026264mr5823944a91.58.1797289406222;
        Mon, 14 Dec 2026 15:03:26 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b933adc798sm159363a91.2.2026.12.14.15.03.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 15:03:25 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Andrew Lunn <andrew@lunn.ch>,
	Gregory Clement <gregory.clement@bootlin.com>,
	Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>,
	Linus Walleij <linusw@kernel.org>,
	Thomas Petazzoni <thomas.petazzoni@free-electrons.com>
Cc: linux-arm-kernel@lists.infradead.org,
	linux-gpio@vger.kernel.org
Subject: [PATCH 2/2] pinctrl: armada-xp: restore the MPP configuration in the noirq phase
Date: Mon, 14 Dec 2026 15:03:21 -0800
Message-ID: <20261214230321.327865-3-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214230321.327865-1-rosenp@gmail.com>
References: <20261214230321.327865-1-rosenp@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_150327_467087_375CC829 
X-CRM114-Status: GOOD (  15.56  )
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
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The MPP registers are restored by the legacy platform .resume callback,
which runs in dpm_resume().  By then dpm_resume_noirq() has already
called resume_device_irqs(), which unmasks the GPIO interrupts, and the
drivers with noirq callbacks have restored their state, all with the
pins still muxed as the reset or the bootloader left them.

Move the save and restore to noirq callbacks through dev_pm_ops, as
commit f4f1b0746912 ("pinctrl: armada-37xx: change suspend/resume time")
did for Armada 37xx.  The pin controller is added before the GPIO
controllers, so in the noirq phase it resumes before them and suspends
after them.

Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/pinctrl/mvebu/pinctrl-armada-xp.c | 23 ++++++++++++++++-------
 1 file changed, 16 insertions(+), 7 deletions(-)

diff --git a/drivers/pinctrl/mvebu/pinctrl-armada-xp.c b/drivers/pinctrl/mvebu/pinctrl-armada-xp.c
index ee2d8c54ed89..59255ac26da8 100644
--- a/drivers/pinctrl/mvebu/pinctrl-armada-xp.c
+++ b/drivers/pinctrl/mvebu/pinctrl-armada-xp.c
@@ -536,10 +536,9 @@ static struct pinctrl_gpio_range mv98dx3236_mpp_gpio_ranges[] = {
 	MPP_GPIO_RANGE(0, 0, 0, 32),
 };
 
-static int armada_xp_pinctrl_suspend(struct platform_device *pdev,
-				     pm_message_t state)
+static int armada_xp_pinctrl_suspend(struct device *dev)
 {
-	struct mvebu_pinctrl_soc_info *soc = dev_get_platdata(&pdev->dev);
+	struct mvebu_pinctrl_soc_info *soc = dev_get_platdata(dev);
 	int i, nregs;
 
 	nregs = DIV_ROUND_UP(soc->nmodes, MVEBU_MPPS_PER_REG);
@@ -550,9 +549,9 @@ static int armada_xp_pinctrl_suspend(struct platform_device *pdev,
 	return 0;
 }
 
-static int armada_xp_pinctrl_resume(struct platform_device *pdev)
+static int armada_xp_pinctrl_resume(struct device *dev)
 {
-	struct mvebu_pinctrl_soc_info *soc = dev_get_platdata(&pdev->dev);
+	struct mvebu_pinctrl_soc_info *soc = dev_get_platdata(dev);
 	int i, nregs;
 
 	nregs = DIV_ROUND_UP(soc->nmodes, MVEBU_MPPS_PER_REG);
@@ -628,13 +627,23 @@ static int armada_xp_pinctrl_probe(struct platform_device *pdev)
 	return mvebu_pinctrl_simple_mmio_probe(pdev);
 }
 
+/*
+ * Restore the MPP configuration in the noirq phase, before
+ * resume_device_irqs() unmasks the GPIO interrupts and before the GPIO
+ * controllers and other IO drivers restore their state in the noirq
+ * phase.
+ */
+static const struct dev_pm_ops armada_xp_pinctrl_pm_ops = {
+	NOIRQ_SYSTEM_SLEEP_PM_OPS(armada_xp_pinctrl_suspend,
+				  armada_xp_pinctrl_resume)
+};
+
 static struct platform_driver armada_xp_pinctrl_driver = {
 	.driver = {
 		.name = "armada-xp-pinctrl",
 		.of_match_table = armada_xp_pinctrl_of_match,
+		.pm = pm_sleep_ptr(&armada_xp_pinctrl_pm_ops),
 	},
 	.probe = armada_xp_pinctrl_probe,
-	.suspend = armada_xp_pinctrl_suspend,
-	.resume = armada_xp_pinctrl_resume,
 };
 builtin_platform_driver(armada_xp_pinctrl_driver);
-- 
2.56.1



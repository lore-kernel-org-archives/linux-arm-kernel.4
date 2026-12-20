Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C320B606A332
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 20 Dec 2026 14:40:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zwwLy96Q;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=viDEmQ0S
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=og98moQFpQEUJs5+RzZ3YsxC9h3rY3koUf4GjW8GymQ=; b=zwwLy96QO1zJgU
	MmZf8U5Xg0ZVCoTakbo9mVCZqqgZgyiSugYYhhoLgna/baBv1hPrSEbHQ7vL2uKEM0m/NsNkUcmqJ
	7U2edCHcNy9ZXI9Vo8M6dN3Ta0PHedSkmv0f/Eu8C2v1YMob4D3lZXDseYdYTiCHPmvCyuyPnKhCP
	kPuiVw1DBxaHAvy39Hy8+kDOZw/QZRzfiLNQdR7zgbRGSL5RdNGoTxL5KEQnVaIO1tcRIGfijMH9a
	vON8l9v+djTl2YAdKTQ+bAPsIuMrXrURP0qzVl4/NgjYoAOUFdgWaTzIBSZINt6jGxQjqNaqLrJ8h
	0v/JSpxR0a/vNjfQzrrg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfI4z-00000006LMK-2XlC;
	Sun, 20 Dec 2026 14:40:05 +0000
Received: from mail-vk1-xa2c.google.com ([2607:f8b0:4864:20::a2c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfI4n-00000006LHC-0MjW
	for linux-arm-kernel@lists.infradead.org;
	Sun, 20 Dec 2026 14:40:04 +0000
Received: by mail-vk1-xa2c.google.com with SMTP id 71dfb90a1353d-5f0394b923aso2013739e0c.3
        for <linux-arm-kernel@lists.infradead.org>; Sun, 20 Dec 2026 06:39:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797777592; x=1798382392; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=og98moQFpQEUJs5+RzZ3YsxC9h3rY3koUf4GjW8GymQ=;
        b=viDEmQ0Sxs+K/v88FjXcoy9h4ncoEV39o5u5e2uBckb+1VjtDwrt30FOZo27DCVgai
         0bCbT79CquWyb0RbW/zbtitOZpfC6Y0U58lB4POkgGT+KGzhHHS2q6CHn1C4WFSuKIct
         sJ1rDLNxfTQEPv+enyCp0b8JZj/aUbd+wn52c7v9b5vxsll52cGlQlkRhTuyT6Rr7Ef3
         zcLkAC2W2I+orhC/IcrpxQlU8WTg3aHGjFexpXiwCeQ4pVeMECTsF0z7xHXTr90laEB8
         ZWlO3eWiYsHDnQiQp/zU4amAPfW1jUAwGBW89jOukuYnSDrCtcUpVR021lRjbtK0X3A+
         pTlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797777592; x=1798382392;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=og98moQFpQEUJs5+RzZ3YsxC9h3rY3koUf4GjW8GymQ=;
        b=qaqLDZr9XrqPJePoihepl/gxzf2TD5tTmG5uwXf1oHE947iasIKr8qJSg0r/GLOkhV
         tU4T6fhaUM/ral00F14r5/FMc9553IVgTx2pI1wCsa1YFqDtvjznZm+Svk/C88fenOCa
         Gg8B6xvPqLy4bzc4D3/9zjzzI2X2U1F4ZozSIuzDMaGHFAkOqPoDwdWZ/bXt2NzsI4Xf
         x7hAN0oZky52omp2idGJg5MJSkpODbvlfGCH+GRUOCCVrhwptfmRnz5CumEVInkBOgWo
         qtz8BI3FkXZoQtz+4o2Xq7jWnK+S499e1ooZAburdEYXI7YJLFYAmcetrGRiIn4yoavz
         zvBQ==
X-Forwarded-Encrypted: i=1; AL+hErFSmJDjGeGYY+aPqfRCzmShUwZwtGw3lfB82CTvTJg3odQtX13TpruPTZ5g78lVOdO7FDGRObA9k9o5hg9iMExq@lists.infradead.org
X-Gm-Message-State: AB4q+uGiH0GCDlh7fiI2Q0y60xk2LIdHv05qtWMOoAO655m7XmPf9CfX
	CKQLrZ0Ubr2JFzvL0OndRp4KZk/mqzYWuPGRbRYZZ3WosQPiXEH7meEL
X-Gm-Gg: AZFdTZfIXfUdnRa4GqfMzYDc77Q6TGjF/bw2QbMp7frJvyEkyc+rJazPmvRjFcYoM6m
	LZCoyNOrSDms1O+nljOvSTyg+hUuAwbewKyeQgtpznMbApPpl559v4rle+xz0upFIS/SBFzvkPD
	fLB1GcSTAf3WaavCkkqveLCNZz6RdRx1JZzevrQSAIaHvdyJycyg7sNoanZy9H+5rn6lcY57hkg
	RymH3FKqrERfyT1ucLmHgDusGpIjVOf0c/SPO4kYpERreYvNiQa5auUbmDMTJ0/3bY8EZBXFOYV
	bDItG+n/JsKF3WK1NGoMqBiIlvBLke9/xC6Jqx5TCNH5ohGKmC9ZNFoV9Hp+4DRoLPPaXqVblSn
	uHSDu4cLO+ap9EVbbXdTZqDMM4zIZ3FnYQRjNnKD79+AzGcE3KsPZmUBN8U7f0LJ2B27cnpTlK/
	b0D9uB8Bq7krG0dKvOYYchhnkD5WCIgk+50RKNpT596bJ91cwa0VSyZ+jBZbtIhL4Fyyygpmdm0
	ryxwseQxSdcCdZzZE2kHcNfzxdnjSmkygegTKKNT9k34J9R03egdv9klgY3IU4uzT7tD7TPUihF
	eR6HIPWD8ZmGAFCd0ojVuIxfbDWHEXqeYfLHTDZUDMlWxX8+MOxPBgp+kMTBokK8KnTsqv7WP49
	5mXR59RBLH9yi1HpMbDsPP7VHoRnZ/GfFxzN1i/DKzsIcF01dDRDqvpajk/2IiyhIQH9HejCVfb
	8XKkBa2Nl7ojtj+g/Fj7Yg4idPzb7nCMSEkLs4tU99OdzG
X-Received: by 2002:a05:6122:4f9c:b0:5f0:875:15fe with SMTP id 71dfb90a1353d-5f1d9f49dd2mr1357163e0c.18.1797777591731;
        Sun, 20 Dec 2026 06:39:51 -0800 (PST)
Received: from instance-20261220-120427.us-east1-b.c.kerneles-bugger-518311.internal (31.152.196.104.bc.googleusercontent.com. [104.196.152.31])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f1d8f50f86sm1095160e0c.1.2026.12.20.06.39.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 06:39:51 -0800 (PST)
From: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
To: Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>
Cc: Russell King <linux@armlinux.org.uk>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	David Maximiliano Hermitte <davemadmaxxx@gmail.com>
Subject: [PATCH 2/6] ARM: imx: pm-imx5: bail out and clean up if ioremap() fails
Date: Sun, 20 Dec 2026 14:39:22 +0000
Message-ID: <20261220143926.15706-3-davemadmaxxx@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261220143926.15706-1-davemadmaxxx@gmail.com>
References: <20261220143926.15706-1-davemadmaxxx@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_063953_139843_5B45FFC7 
X-CRM114-Status: GOOD (  13.68  )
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

In imx5_pm_common_init(), if any of the ioremap() calls for ccm_base,
cortex_base, or gpc_base fails, WARN_ON() only logs a warning and
execution continues into mx5_cpu_lp_set(), which immediately dereferences
all three pointers via imx_readl(). In addition, arm_pm_idle was already
assigned and gpc_dvfs_clk was left enabled.

Return -ENOMEM if any mapping fails after unmapping any successful
mappings and disabling/putting gpc_dvfs_clk, and defer assigning
arm_pm_idle until after the mappings succeed. Also call clk_put() if
clk_prepare_enable() fails.

Signed-off-by: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
---
 arch/arm/mach-imx/pm-imx5.c | 20 ++++++++++++++++----
 1 file changed, 16 insertions(+), 4 deletions(-)

diff --git a/arch/arm/mach-imx/pm-imx5.c b/arch/arm/mach-imx/pm-imx5.c
index 6f0de45b7..8f4dd82b9 100644
--- a/arch/arm/mach-imx/pm-imx5.c
+++ b/arch/arm/mach-imx/pm-imx5.c
@@ -381,15 +381,27 @@ static int __init imx5_pm_common_init(const struct imx5_pm_data *data)
 		return PTR_ERR(gpc_dvfs_clk);
 
 	ret = clk_prepare_enable(gpc_dvfs_clk);
-	if (ret)
+	if (ret) {
+		clk_put(gpc_dvfs_clk);
 		return ret;
-
-	arm_pm_idle = imx5_pm_idle;
+	}
 
 	ccm_base = ioremap(data->ccm_addr, SZ_16K);
 	cortex_base = ioremap(data->cortex_addr, SZ_16K);
 	gpc_base = ioremap(data->gpc_addr, SZ_16K);
-	WARN_ON(!ccm_base || !cortex_base || !gpc_base);
+	if (WARN_ON(!ccm_base || !cortex_base || !gpc_base)) {
+		iounmap(gpc_base);
+		iounmap(cortex_base);
+		iounmap(ccm_base);
+		gpc_base = NULL;
+		cortex_base = NULL;
+		ccm_base = NULL;
+		clk_disable_unprepare(gpc_dvfs_clk);
+		clk_put(gpc_dvfs_clk);
+		return -ENOMEM;
+	}
+
+	arm_pm_idle = imx5_pm_idle;
 
 	/* Set the registers to the default cpu idle state. */
 	mx5_cpu_lp_set(IMX5_DEFAULT_CPU_IDLE_STATE);
-- 
2.43.0



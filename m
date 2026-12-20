Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB7F7606A332
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 20 Dec 2026 15:03:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nVniRxMP;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Chqj2GTB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=dfSNTW0WZqFo67gN+Q3uk3iSBeQLohRoJ+3YNacZiCs=; b=nVniRxMPjES1kc
	ASA4BS+PBCvYieCNsXkuXYV1QgYSNfxNnfprUdGNDC4Mrof4LbcsL9MkCW/g6RURbhj6A2KMlNgMg
	Gda9L9x5bTDPXfeEhsFC+y0NOCBNDTUqb/+6f/4n7IxVIysnESGhbhEKxFS27CdlsFuVsc15E+crS
	bgOqu45nRYrzqkC5cnbHfKI/rNoMJnRNhT1PqGR5cGHnqm3IHamyI+QNwOxORktThSN1SiEXeHZ21
	L8y3OHEHRyO+ZoUxkLpLB1q6xAwuCzEELnMCJbmAtCU4y5ruetT1MaWRqjA8xhCjP8x6ys1aHcE7W
	YgfqTanFTxvWNojHNPZw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfIRM-00000006PHC-3gyD;
	Sun, 20 Dec 2026 15:03:12 +0000
Received: from mail-vk1-xa2c.google.com ([2607:f8b0:4864:20::a2c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfIRK-00000006PGn-1rA6
	for linux-arm-kernel@lists.infradead.org;
	Sun, 20 Dec 2026 15:03:11 +0000
Received: by mail-vk1-xa2c.google.com with SMTP id 71dfb90a1353d-5f1c79c8644so1501564e0c.1
        for <linux-arm-kernel@lists.infradead.org>; Sun, 20 Dec 2026 07:03:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797778989; x=1798383789; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dfSNTW0WZqFo67gN+Q3uk3iSBeQLohRoJ+3YNacZiCs=;
        b=Chqj2GTBcHFY5KbapBUiofNnJly5y2YMKnCJRttVzlIvTNK2hm77ApI0PXrsXP76+F
         zVhWtOPuGD+45FRRc38hhvgiJGDgRSLY/iNQj2475zfbRfEhKSEzVTS/fVUYk0G+k0cL
         yeZbMJQvjU1oUQjZNAoS/1UNff35TrLS5i5loYK4j0xSQI5cvjgSKJRtEVH27ez7SQI8
         w8NjKLnvuU86yNFR6Tyo4uKkp1I/fel3EfeaRw2UgfOtcORyKfKu0w3hwRx1XFOvaxdy
         mhCjkrG1latkX5bc4cDBB6sJ+jtk6+VzlhWhqC9d+trTMeJPrrzuXYs+4sUSl2EEMEHP
         IhHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797778989; x=1798383789;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dfSNTW0WZqFo67gN+Q3uk3iSBeQLohRoJ+3YNacZiCs=;
        b=df+okzdkcbecvEKFOTHmjhd4bKUIASXC3d7oqE+iXIQeO8m/VqA9/ijpCaM2XWNM5I
         yF2Ca4EpqXnGdZTwOuanQfYEbV2KYoITLri7nyMyBIt0CSqHNFjetOVxPqCMxd3rEseh
         +IgbXOPpw3wVOG33C/TA1EIA3xvO7DISgzNEpPFaMARz3gKeAAzkBOOTknJ99IZ8ZLap
         gdm4fZMGudyuaXKWiOz9GjcfWvQkDwQMi7rwwVFj5F4yY52N2O7q6ZxxPHKaJVm4st+d
         oDQ2MwALDg0IZ+oOLKOouZLy2cejkfv+CA0arU8BcPHsrrkno5AonTp9Os71afCBt8M8
         lZIg==
X-Forwarded-Encrypted: i=1; AL+hErG7TFmZ54P0tHzojvvSwX3PO3yJ+2oiKi6rRNKWdhryWDXyKIwJcC0N71FQ9piqZbl6m8TjUBE+bTE3jL6le2T4@lists.infradead.org
X-Gm-Message-State: AB4q+uGuVTN1etH0oPnXj9fQHOuGrwloMjjLUSMJ1E7R6INdF4Gj7SC4
	c6l7qtbosIMPTMjQfqH4u46RV3KRumSvOrA6VUBcHtWzYF/wl9yrZO8X
X-Gm-Gg: AZFdTZd98RsNbE+WKvd/JEIeAKHRgBGG6zv9ZNnjRHr2dhjwQ9JSLOPR7tKbBtPrRO7
	mTJBO0venNXtHojNXbU6swNp9dMhC44rIhout4asRn2GMD/iPhuoSRUx4xvsNiwo7TgH3ePkrds
	M+8nQyRN4xpNgaIOstSopEHbpOwMyBMZYeR7yuBoTYpRn45Jm46ueEjFXh2764dhxquVTf/LcER
	wpaTQCilpK55LIHxPENENbmKt8RrdnkAYfKpFCNhWatA/D/Etz3eGDXHPaqXc48uDLLlwPH/bvA
	rUsbvX8KiDh/vUMz+3U5MmxAP5iSn29tzlAL/v0ADoQF0kiI3o0/MU9q6Y45gyHlCnGdFEOm7qG
	TDyhBFgb3JBm9H8dGdxa/sWJzxc8rd8atA/5vM5ioY+JDuq76Ime8jPoLWIBFk/Kwcxu4efl100
	AxZDg7CayRyKXCdkfQ9OuOocJDYHcO7AnmMIrw9Ks9Z1vK3bMan1sIGuoQI80N+aPEiYqcdoC67
	1RfnqgPPaA3iGVISPx8hQUzDCSqUeeROHPnK38JyKiCrfNucB6Llx9n86HdrxFj1PClCmtyqcqH
	vIr1+MxBFI1m06RX62N3SetOYdJRLeMUNLkumJp92oqpdhljuQcRRWfyT+rIuSzSuZEXyq5sdWf
	6QDrEsF+dnpqNUZWoCm9Q4Z5DE3g/NWNv8Sk9AUgaEp5GmfXvs4HppkIC4BvQ0E1ZHJ2gaOy+Xg
	xcuCAYtC25QSpffqpkvoEVLRKHCh7CXxfdIOm/AG/MQ0w=
X-Received: by 2002:a05:6122:f1b:b0:5f0:3964:5bf6 with SMTP id 71dfb90a1353d-5f1d8975a75mr1403212e0c.14.1797778988998;
        Sun, 20 Dec 2026 07:03:08 -0800 (PST)
Received: from instance-20261220-120427.us-east1-b.c.kerneles-bugger-518311.internal (31.152.196.104.bc.googleusercontent.com. [104.196.152.31])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a36b2a17c2sm455766241.1.2026.12.20.07.03.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 07:03:08 -0800 (PST)
From: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
To: Frank.Li@nxp.com,
	s.hauer@pengutronix.de
Cc: linux@armlinux.org.uk,
	kernel@pengutronix.de,
	festevam@gmail.com,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	David Maximiliano Hermitte <davemadmaxxx@gmail.com>
Subject: [PATCH v2 2/6] ARM: imx: pm-imx5: bail out and clean up if ioremap() fails
Date: Sun, 20 Dec 2026 15:01:06 +0000
Message-ID: <20261220150110.17055-3-davemadmaxxx@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261220150110.17055-1-davemadmaxxx@gmail.com>
References: <20261220150110.17055-1-davemadmaxxx@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_070310_490972_E6CFF5EB 
X-CRM114-Status: GOOD (  13.33  )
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

Fixes: 36b66c3fc20a ("ARM: imx5: use dynamic mapping for Cortex and GPC block")
Fixes: 565fa91f2365 ("ARM: imx: clean and consolidate imx5 suspend and idle code")
Signed-off-by: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
---
v2:
- Add Fixes: tags.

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


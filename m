Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E078606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 13:03:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FYVe7hus;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Dwwi914n
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=wlBlkIdrd6UrKXG/7DSfUpZ4cnAKVLKr44/m9mfBfZo=; b=FYVe7husUKGieF
	W24Pzm61zHjv9mTLd/pbRTQZkt4gAmyF3m2cjuCuyWTXeLX2gpbs8MhZtTtXHQUGx+xEwV6hfksAD
	B1Ad5D1IWfLda6vZ7eJ27QYIln8VmWLMXH4Adpdb5Gn8/UMqXPv3nug7UPLVi2++9v1pgPerdEMC2
	l2DJPjmMQw+vdqd47e1klHKk/gQlg6+iQZTjuJuiY+hJN2WxUVmvKVJ/+odYoWOS3phBDt/ZDtvxW
	7mxKORXDRtQbQFARR3t2rpGzIjrO250ej31tSJjIlTPU3Q82vxu1rC/mdMtOyE5g+QrA9oY9XNKUl
	64gzo6gOIsRLZf972xsQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd5iA-00000007aFk-1LOq;
	Mon, 14 Dec 2026 13:03:26 +0000
Received: from mail-pl1-x632.google.com ([2607:f8b0:4864:20::632])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd5i2-00000007aB7-4Aj0
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 13:03:22 +0000
Received: by mail-pl1-x632.google.com with SMTP id d9443c01a7336-2f4b1592265so9652685ad.3
        for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 05:03:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797253398; x=1797858198; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wlBlkIdrd6UrKXG/7DSfUpZ4cnAKVLKr44/m9mfBfZo=;
        b=Dwwi914nA2m1iagJdo5dNaWThtXewpzM2aYBcrfqbvBrpeeGn4LD+Gog6t4hAegmkZ
         fx9/s7jqvHuFMtN2RwDd5beZJfFs6mUaGevQBVpo7JBwXCzDGtWDvEn6YwbjcNK60LtH
         PWcN83PHZYeqlCVKWychQjyHaE1F18fsAr+aozAIXsWOuDUDQcacugrBbFOn42Gx00ok
         ayCoisjuDE0uS5NEqxWC+CZQrRssCS8fL8s4w/gGA8T1LQKw3Kkr0YsCg5UBNKxFcI+G
         BPpPGWO9e3WVSIRNkNEe76p55gK7NfdePZWZCbva18hIM9LGxKYbpr7io9TMedu6rEz6
         Gm5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797253398; x=1797858198;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wlBlkIdrd6UrKXG/7DSfUpZ4cnAKVLKr44/m9mfBfZo=;
        b=ySaKipd6R8HAQLoM/Jah5pFclnWZrvLjs0brc5f6xCFarl0wyVQr/tLH4LS05HXw8V
         NoX0XsMjwAylTGXQHJuPIwi5M83J2i6WFqV7t0iO1wec9TOcy17eTyprdBGZ/Kcl/nx0
         EzXQ/Dtlr11TJkUrsNg593mK8Brq01+zhA28QEcDNz2KO4eFWyCfwfUjvr9nSnzohL2U
         HKOr2qUc3vFzFt5bbeaRarcgORjVw6Yhm+PG6cBF8XDf/94OJBsF3Xr1BejbvJnW3fNz
         Yur/VZiJhBh4FPd8fqu9DEqatGzqblYIgNoN/bsPEiyeeTDD2uq6mJVe/A4EtOyhcK0w
         hfiA==
X-Forwarded-Encrypted: i=1; AL+hErFx5EJSqQgLAWVEB88YBLvNv4hDqPpFdGP3XqtNRgItiqWyobX86VMczvHkkutq8SHro+FPw2PnAKkVXS3iUllE@lists.infradead.org
X-Gm-Message-State: AB4q+uHktFbDH78bem9BdScmST4zUTHrYEJ7NaZdZ9G6Hsw3hjw0NlCK
	hCMOyDDKvR7rCEZkdL4+pJwe4aj64rhygh8VI7VP3SfAl4YrzdCcPRRw
X-Gm-Gg: AZFdTZcp33PkB76CLOZMAlxu9quB0xa7WI/3MHyF/HyLr2Wf60KyEvjj91aizcCzm8J
	4nHiXH6yh7MvEEGVvnFJ3Wt6vaCUCaHwRpnZNKQukpUWJUAsBS6iLJTgOgtxmiJhm7FDf33pN2l
	S8Y3bMpILHqvWHOyY0sIuhvDhHY3cAw4LUrv/qd6c/CzHgktc+iT+CZc5EIsOXTLrAY+tYdJLqD
	9qIutmNSwzYwqQoHBJqT+dKL+qrGcPIK+cCedveaZOFMmhkqUmIZGbRfFeB7lzuBdEOAKxJoe68
	WgnVRNIaotayKxuitLyd9Z2352ejvnRoZMEhgNjVhPSlspDchtGhWXHil0ZVitXyMDaL7RJbAaM
	OGnmxYRa7iqPicOK5cgcVTmNjGuQOj6zjK69/GDXcXlWlvaGz7MgFivPiw1EHrq4upXATOuxk72
	9N6GPqp3F7F6kNLlyj4H8LKkKBRoTBgoDhiLLQqAkepEtMi6pihK7vv5tzYJprrtISzFiOqMwCs
	9M2ZkclfkmzNAuTOnZoy4H3PBtLYEFA/JufoXxmbINd1av9p0E3x+MqkYHKn2ZEt4NLvPJYLzCy
	aXdsTasIBhNlS0QlsJsG6p/RU1c=
X-Received: by 2002:a17:903:32c5:b0:2ef:e864:e0fe with SMTP id d9443c01a7336-2f49f528743mr50776435ad.25.1797253397709;
        Mon, 14 Dec 2026 05:03:17 -0800 (PST)
Received: from [127.0.1.1] ([182.220.65.167])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b307863fsm43667745ad.18.2026.12.14.05.03.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 05:03:16 -0800 (PST)
From: Chanho Park <parkch98@gmail.com>
Date: Mon, 14 Dec 2026 22:02:51 +0900
Subject: [PATCH 6/6] scsi: ufs: exynos: Fix Auto v9 PCS lane programming
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-exynosautov9-ufs-host-v1-6-e191348a384b@gmail.com>
References: <20261214-exynosautov9-ufs-host-v1-0-e191348a384b@gmail.com>
In-Reply-To: <20261214-exynosautov9-ufs-host-v1-0-e191348a384b@gmail.com>
To: Alim Akhtar <alim.akhtar@samsung.com>, 
 "Martin K. Petersen" <mkp@kernel.org>, 
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>
Cc: Peter Griffin <peter.griffin@linaro.org>, 
 Krzysztof Kozlowski <krzk@kernel.org>, Bart Van Assche <bvanassche@acm.org>, 
 linux-scsi@vger.kernel.org, linux-samsung-soc@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Chanho Park <parkch98@gmail.com>
X-Mailer: b4 0.16.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_050319_173322_BB043878 
X-CRM114-Status: GOOD (  14.89  )
X-Spam-Score: -1.9 (-)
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

The physical Auto v9 host uses standard M-PHY selectors. With the
broken RX selector quirk set, the RX loop sends local DME_SET
commands with selectors 0 and 1 instead of 4 and 5 on a two-lane
link. Drop the quirk for this host so the existing lane loops select
the appropriate RX and TX lanes.

Round the PCS clock period to the nearest nanosecond, with ties
rounded down. At 166562500 Hz, rounding up programs 7 ns instead of
6 ns. Calculate the line-reset counts using 64-bit arithmetic.

The PCS override is shared by all lanes on the host. Link recovery
can run during resume, so hold the host's PHY lock while the
override is open. On a DME error, stop programming lanes, attempt
to close the override and return the first error.

Fixes: cc52e15397cc ("scsi: ufs: ufs-exynos: Support ExynosAuto v9 UFS")
Signed-off-by: Chanho Park <parkch98@gmail.com>
---
 drivers/ufs/host/ufs-exynos.c | 118 +++++++++++++++++++++++++++++-------------
 1 file changed, 81 insertions(+), 37 deletions(-)

diff --git a/drivers/ufs/host/ufs-exynos.c b/drivers/ufs/host/ufs-exynos.c
index 0424edede80d..030457e6365c 100644
--- a/drivers/ufs/host/ufs-exynos.c
+++ b/drivers/ufs/host/ufs-exynos.c
@@ -295,58 +295,103 @@ static int exynos_ufs_get_available_lanes(struct exynos_ufs *ufs)
 	return 0;
 }
 
-static int exynosauto_ufs_pre_link(struct exynos_ufs *ufs)
+static int exynosauto_ufs_config_pcs(struct exynos_ufs *ufs)
 {
 	struct ufs_hba *hba = ufs->hba;
-	int i, ret;
-	u32 tx_line_reset_period, rx_line_reset_period;
-
-	ret = exynos_ufs_get_available_lanes(ufs);
-	if (ret)
-		return ret;
+	u32 tx_line_reset_period, rx_line_reset_period, period;
+	int i, ret, err;
 
-	rx_line_reset_period = (RX_LINE_RESET_TIME * ufs->mclk_rate) / NSEC_PER_MSEC;
-	tx_line_reset_period = (TX_LINE_RESET_TIME * ufs->mclk_rate) / NSEC_PER_MSEC;
-
-	unipro_writel(ufs, get_mclk_period_unipro_18(ufs), COMP_CLK_PERIOD);
+	/* The V9 PCS period rounds half-nanosecond ties down. */
+	period = (NSEC_PER_SEC + (ufs->mclk_rate - 1) / 2) / ufs->mclk_rate;
+	rx_line_reset_period = div_u64((u64)RX_LINE_RESET_TIME * ufs->mclk_rate, USEC_PER_SEC);
+	tx_line_reset_period = div_u64((u64)TX_LINE_RESET_TIME * ufs->mclk_rate, USEC_PER_SEC);
 
-	ufshcd_dme_set(hba, UIC_ARG_MIB(0x200), 0x40);
+	/* Keep another link startup from closing the override mid-sequence. */
+	guard(mutex)(&ufs->phy_lock);
+	ret = ufshcd_dme_set(hba, UIC_ARG_MIB(0x200), 0x40);
+	if (ret)
+		goto disable_override;
 	for_each_ufs_rx_lane(ufs, i) {
-		ufshcd_dme_set(hba, UIC_ARG_MIB_SEL(VND_RX_CLK_PRD, i),
-			       DIV_ROUND_UP(NSEC_PER_SEC, ufs->mclk_rate));
-		ufshcd_dme_set(hba, UIC_ARG_MIB_SEL(VND_RX_CLK_PRD_EN, i), 0x0);
+		ret = ufshcd_dme_set(hba, UIC_ARG_MIB_SEL(VND_RX_CLK_PRD, i),
+				     period);
+		if (ret)
+			goto disable_override;
+		ret = ufshcd_dme_set(hba, UIC_ARG_MIB_SEL(VND_RX_CLK_PRD_EN, i), 0x0);
+		if (ret)
+			goto disable_override;
 
-		ufshcd_dme_set(hba, UIC_ARG_MIB_SEL(VND_RX_LINERESET_VALUE2, i),
-			       (rx_line_reset_period >> 16) & 0xFF);
-		ufshcd_dme_set(hba, UIC_ARG_MIB_SEL(VND_RX_LINERESET_VALUE1, i),
-			       (rx_line_reset_period >> 8) & 0xFF);
-		ufshcd_dme_set(hba, UIC_ARG_MIB_SEL(VND_RX_LINERESET_VALUE0, i),
-			       (rx_line_reset_period) & 0xFF);
+		ret = ufshcd_dme_set(hba, UIC_ARG_MIB_SEL(VND_RX_LINERESET_VALUE2, i),
+				     (rx_line_reset_period >> 16) & 0xFF);
+		if (ret)
+			goto disable_override;
+		ret = ufshcd_dme_set(hba, UIC_ARG_MIB_SEL(VND_RX_LINERESET_VALUE1, i),
+				     (rx_line_reset_period >> 8) & 0xFF);
+		if (ret)
+			goto disable_override;
+		ret = ufshcd_dme_set(hba, UIC_ARG_MIB_SEL(VND_RX_LINERESET_VALUE0, i),
+				     (rx_line_reset_period) & 0xFF);
+		if (ret)
+			goto disable_override;
 
-		ufshcd_dme_set(hba, UIC_ARG_MIB_SEL(0x2f, i), 0x79);
-		ufshcd_dme_set(hba, UIC_ARG_MIB_SEL(0x84, i), 0x1);
-		ufshcd_dme_set(hba, UIC_ARG_MIB_SEL(0x25, i), 0xf6);
+		ret = ufshcd_dme_set(hba, UIC_ARG_MIB_SEL(0x2f, i), 0x79);
+		if (ret)
+			goto disable_override;
+		ret = ufshcd_dme_set(hba, UIC_ARG_MIB_SEL(0x84, i), 0x1);
+		if (ret)
+			goto disable_override;
+		ret = ufshcd_dme_set(hba, UIC_ARG_MIB_SEL(0x25, i), 0xf6);
+		if (ret)
+			goto disable_override;
 	}
 
 	for_each_ufs_tx_lane(ufs, i) {
-		ufshcd_dme_set(hba, UIC_ARG_MIB_SEL(VND_TX_CLK_PRD, i),
-			       DIV_ROUND_UP(NSEC_PER_SEC, ufs->mclk_rate));
+		ret = ufshcd_dme_set(hba, UIC_ARG_MIB_SEL(VND_TX_CLK_PRD, i),
+				     period);
+		if (ret)
+			goto disable_override;
 		/* Not to affect VND_TX_LINERESET_PVALUE to VND_TX_CLK_PRD */
-		ufshcd_dme_set(hba, UIC_ARG_MIB_SEL(VND_TX_CLK_PRD_EN, i),
-			       0x02);
+		ret = ufshcd_dme_set(hba, UIC_ARG_MIB_SEL(VND_TX_CLK_PRD_EN, i),
+				     0x02);
+		if (ret)
+			goto disable_override;
 
-		ufshcd_dme_set(hba, UIC_ARG_MIB_SEL(VND_TX_LINERESET_PVALUE2, i),
-			       (tx_line_reset_period >> 16) & 0xFF);
-		ufshcd_dme_set(hba, UIC_ARG_MIB_SEL(VND_TX_LINERESET_PVALUE1, i),
-			       (tx_line_reset_period >> 8) & 0xFF);
-		ufshcd_dme_set(hba, UIC_ARG_MIB_SEL(VND_TX_LINERESET_PVALUE0, i),
-			       (tx_line_reset_period) & 0xFF);
+		ret = ufshcd_dme_set(hba, UIC_ARG_MIB_SEL(VND_TX_LINERESET_PVALUE2, i),
+				     (tx_line_reset_period >> 16) & 0xFF);
+		if (ret)
+			goto disable_override;
+		ret = ufshcd_dme_set(hba, UIC_ARG_MIB_SEL(VND_TX_LINERESET_PVALUE1, i),
+				     (tx_line_reset_period >> 8) & 0xFF);
+		if (ret)
+			goto disable_override;
+		ret = ufshcd_dme_set(hba, UIC_ARG_MIB_SEL(VND_TX_LINERESET_PVALUE0, i),
+				     (tx_line_reset_period) & 0xFF);
+		if (ret)
+			goto disable_override;
 
 		/* TX PWM Gear Capability / PWM_G1_ONLY */
-		ufshcd_dme_set(hba, UIC_ARG_MIB_SEL(0x04, i), 0x1);
+		ret = ufshcd_dme_set(hba, UIC_ARG_MIB_SEL(0x04, i), 0x1);
+		if (ret)
+			goto disable_override;
 	}
 
-	ufshcd_dme_set(hba, UIC_ARG_MIB(0x200), 0x0);
+disable_override:
+	err = ufshcd_dme_set(hba, UIC_ARG_MIB(0x200), 0x0);
+	return ret ? ret : err;
+}
+
+static int exynosauto_ufs_pre_link(struct exynos_ufs *ufs)
+{
+	struct ufs_hba *hba = ufs->hba;
+	int ret;
+
+	ret = exynos_ufs_get_available_lanes(ufs);
+	if (ret)
+		return ret;
+
+	unipro_writel(ufs, get_mclk_period_unipro_18(ufs), COMP_CLK_PERIOD);
+	ret = exynosauto_ufs_config_pcs(ufs);
+	if (ret)
+		return ret;
 
 	ufshcd_dme_set(hba, UIC_ARG_MIB(PA_LOCAL_TX_LCC_ENABLE), 0x0);
 
@@ -2261,7 +2306,6 @@ static const struct exynos_ufs_drv_data exynosauto_ufs_drvs = {
 				  UFSHCD_QUIRK_SKIP_DEF_UNIPRO_TIMEOUT_SETTING,
 	.opts			= EXYNOS_UFS_OPT_BROKEN_AUTO_CLK_CTRL |
 				  EXYNOS_UFS_OPT_SKIP_CONFIG_PHY_ATTR |
-				  EXYNOS_UFS_OPT_BROKEN_RX_SEL_IDX |
 				  EXYNOS_UFS_OPT_NO_RX_SYNC_MASK |
 				  EXYNOS_UFS_OPT_HCI_NEEDS_CORE_CLK,
 	.iocc_mask		= UFS_EXYNOSAUTO_SHARABLE,

-- 
2.43.0



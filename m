Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F053606A33E
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 13:03:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=F5BOYL4s;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cnFLg5fk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=6iMbxkY02SrSYru5cKpZWegaumNJrJQwlc/AVS+GMD0=; b=F5BOYL4s6bb1lS
	QLSlj6/i3iA8DgrYdOsjS04AyliNfkqOMYbgtKiz8ag3YPHrE8oS7TG827b4ByQTenzUkaz/i6GY/
	qlAXv0e4yJHURRItvdHs9ciC/Velu1NhGPoihR3A2BOcKLk5KUB9zHVz1gDd2htOqgaBC2Hebc8Zi
	sPAwHbw+jf6OkUip4v5gvkIYmYz25AWPTf7IJ6HKWyPpDYEPA6J7Ud8d0ZA9904iCZxLfI+ZfgNjM
	FJNAZP8nbauOBqCXasJzLuQbgIskFKN1xlVyQxnGJUYCVDZAul9VDzCFFAaVisG8jd4pYqLAGZmdC
	M5VsCkuywrXe0gla3miQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd5hq-00000007a30-1Wsl;
	Mon, 14 Dec 2026 13:03:06 +0000
Received: from mail-pl1-x62c.google.com ([2607:f8b0:4864:20::62c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd5hk-00000007a03-40ty
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 13:03:02 +0000
Received: by mail-pl1-x62c.google.com with SMTP id d9443c01a7336-2f04f61282dso16633375ad.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 05:03:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797253380; x=1797858180; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6iMbxkY02SrSYru5cKpZWegaumNJrJQwlc/AVS+GMD0=;
        b=cnFLg5fkXrjr608w8nvXc5HCkyONZtm94FaI40Ne/aWSwbeE+ukxhsGfY7ZubdshLs
         Fxg/TfsZdxZKD4aAWIvAye0v9tPOrgQVxk57+bwCx6JBY17LVEYYYG2P8Y51WLySyvGj
         8eV1n835Kn32C2qNVkBgVKLSbdQ6afMIqPrUzgs9zBD7liR/l/PxkA/rkbmG8wJSOJCT
         UYYMckMt+v6nVQc3fiiXJ/M5AM2PvGu6rPMTZDwqdMtFC1NW8Gr3Qjx3jzCImiHmhLKh
         NpbBP/k+Vav4534z/MFOrdc0N5NbqslI7H1xD72Wgbeg+jbKkFwvclw8YeCKUa1tswV+
         jp2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797253380; x=1797858180;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6iMbxkY02SrSYru5cKpZWegaumNJrJQwlc/AVS+GMD0=;
        b=H0xy3ewYBnpGnwzH/o95fP6DQ61gJN1hVqP5C2/bK/a/ENjn05uOCggGc6ERtjWVmv
         TLhvo6aMgHE7m6clKnUoD3X/QjbA+buSFDaMJHEAIUSdfB3wWHgN7McRhzF0/6omdflN
         c+HR8M8qPjkeMgbR+0D1eQofM65ABWvJUeyRo3pDmwE6tY/T41D4ru5xg+KsYOqYwvYB
         bPj1vCR1PmGShQftqZ0xZ7NWlVtcrZMKgewwDseSpqzpd0UYJnWtY2wQdY5mBnOAMhVx
         plgiSnxdiQPeheL216Tl4Rgpp75ERtlq+PoQp72AAwsFN0OnLkRExbgfokUUDceDt8fa
         aCow==
X-Forwarded-Encrypted: i=1; AL+hErGNXrmF2eKq+yNK44A6kor5BAA6QEvf0XTy0XN7Y9FmqVKwLFYKytJSVCcaFv3itQJqxgsEIewygY++vPzwhRQk@lists.infradead.org
X-Gm-Message-State: AB4q+uElhi/0qnmyVxot6jjZb7LqWPs3MF0h6Uqp/03nOsEq4CuTxzrV
	XVNvqtem8YIwW2CxUZ1UK5AM8wRTLSvR1ycjxSITR9sFu+K3qlA2heIp
X-Gm-Gg: AZFdTZdlp/2OfKbKn3gZgbG3aZbjex1Tt7vqxscP1jFIsIwUNdDMEilxgQdhnzc9shG
	YsBLxEhhSLnFNXKv09MnCLSqajIpNw681CxyxqUbArQGWNRWhf/ntwJiaCQ8aje9spiYvgngWk6
	zNxn/EraX2DcG4GoEvJgAWLDzyXtkkwOQMAqwTkXKbZ8fCAoI56oDZOKQ+K4TCpUmov4uoHLEZR
	E6hxd7waNGvo/l2eSHrygztETaHMpQl0Ir0jGB4jSE2K9cLgsEH0bRQ2pysJxAusunxU8jZtx6M
	rbw9AT0jj1fejqCLJPEa0a0MTMCThp2VXUjpoaYUsRE1XOODhToDIYCozGrPZfPEAcfJoDJizeK
	f3yd4sii2eCEhTvV4bPql5J/0b8hCZktPC1vczgJExOgkEulkGTlcXYPi4PYzYuH814l4+RsuRe
	rv0F46tmeN6kilYho60HpqNqj1bly/JTOmf21TRqQcyzQmmn8FUk/nB2cU2S8dKXclEESHVn9sr
	gZHC1+5d0Wp+t4e4fj/EJNX+bvC7HyJ4otB+O2YbfyDR/RDlIT19GCLXlPMz1/iTEv9Bh+LIRdC
	g6HHDhOxhoxYnWt1muBkADBEXilu
X-Received: by 2002:a17:902:e803:b0:2ed:c9bf:9570 with SMTP id d9443c01a7336-2f4a92b91a8mr51806015ad.26.1797253379942;
        Mon, 14 Dec 2026 05:02:59 -0800 (PST)
Received: from [127.0.1.1] ([182.220.65.167])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b307863fsm43667745ad.18.2026.12.14.05.02.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 05:02:59 -0800 (PST)
From: Chanho Park <parkch98@gmail.com>
Date: Mon, 14 Dec 2026 22:02:46 +0900
Subject: [PATCH 1/6] scsi: ufs: exynos: Program the Auto v9 UniPro clock
 period via APB
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-exynosautov9-ufs-host-v1-1-e191348a384b@gmail.com>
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
X-CRM114-CacheID: sfid-20261214_050301_024308_D1005796 
X-CRM114-Status: GOOD (  12.24  )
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

Programming PA_DBG_CLK_PERIOD (0x9514) via DME fails during cold
boot on ExynosAuto v9. The v9 UniPro block takes the clock period
at APB offset 0x44 in units of 1/16 ns.

Give v9 its own UIC attributes to suppress the Exynos7 DME write.
Program COMP_CLK_PERIOD before PCS setup and share the period
calculation with GS101.

Fixes: cc52e15397cc ("scsi: ufs: ufs-exynos: Support ExynosAuto v9 UFS")
Signed-off-by: Chanho Park <parkch98@gmail.com>
---
 drivers/ufs/host/ufs-exynos.c | 20 ++++++++++++++------
 1 file changed, 14 insertions(+), 6 deletions(-)

diff --git a/drivers/ufs/host/ufs-exynos.c b/drivers/ufs/host/ufs-exynos.c
index 3bcbc9ebbb28..3c2ed9b67e80 100644
--- a/drivers/ufs/host/ufs-exynos.c
+++ b/drivers/ufs/host/ufs-exynos.c
@@ -262,6 +262,11 @@ static int exynosauto_ufs_post_hce_enable(struct exynos_ufs *ufs)
 	return 0;
 }
 
+static u32 get_mclk_period_unipro_18(struct exynos_ufs *ufs)
+{
+	return div_u64(16ULL * NSEC_PER_SEC, ufs->mclk_rate);
+}
+
 static int exynosauto_ufs_pre_link(struct exynos_ufs *ufs)
 {
 	struct ufs_hba *hba = ufs->hba;
@@ -271,6 +276,8 @@ static int exynosauto_ufs_pre_link(struct exynos_ufs *ufs)
 	rx_line_reset_period = (RX_LINE_RESET_TIME * ufs->mclk_rate) / NSEC_PER_MSEC;
 	tx_line_reset_period = (TX_LINE_RESET_TIME * ufs->mclk_rate) / NSEC_PER_MSEC;
 
+	unipro_writel(ufs, get_mclk_period_unipro_18(ufs), COMP_CLK_PERIOD);
+
 	ufshcd_dme_set(hba, UIC_ARG_MIB(0x200), 0x40);
 	for_each_ufs_rx_lane(ufs, i) {
 		ufshcd_dme_set(hba, UIC_ARG_MIB_SEL(VND_RX_CLK_PRD, i),
@@ -2007,11 +2014,6 @@ static int fsd_ufs_suspend(struct exynos_ufs *ufs)
 	return 0;
 }
 
-static inline u32 get_mclk_period_unipro_18(struct exynos_ufs *ufs)
-{
-	return (16 * 1000 * 1000000UL / ufs->mclk_rate);
-}
-
 static int gs101_ufs_pre_link(struct exynos_ufs *ufs)
 {
 	struct ufs_hba *hba = ufs->hba;
@@ -2176,8 +2178,14 @@ static struct exynos_ufs_uic_attr exynos7_uic_attr = {
 	.pa_dbg_opt_suite1_off		= PA_DBG_OPTION_SUITE,
 };
 
+static struct exynos_ufs_uic_attr exynosauto_uic_attr = {
+	.tx_trailingclks		= 0x10,
+	.pa_dbg_opt_suite1_val		= 0x30103,
+	.pa_dbg_opt_suite1_off		= PA_DBG_OPTION_SUITE,
+};
+
 static const struct exynos_ufs_drv_data exynosauto_ufs_drvs = {
-	.uic_attr		= &exynos7_uic_attr,
+	.uic_attr		= &exynosauto_uic_attr,
 	.quirks			= UFSHCD_QUIRK_PRDT_BYTE_GRAN |
 				  UFSHCI_QUIRK_SKIP_RESET_INTR_AGGR |
 				  UFSHCD_QUIRK_BROKEN_OCS_FATAL_ERROR |

-- 
2.43.0



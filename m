Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3CCC606A33E
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 13:03:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QnpOlwv8;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0uSfW042
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=cWb9oK4O39m2KQ1XZckXG4S3+w3wbKTqAbXja3pSLtM=; b=QnpOlwv87HgErw
	Hpsr0YnxBQiuNOm+qBU4ajjiPMViVRPg23c81pI7kwlO0SA+7EsFFEXLje2Aj6B9jbOFwv3+r6Gwk
	vtG4XSpn2gia3jIRgsqrtIxGYLgprdppAlnFMu+5WFZRAiIR2Xq+fjXae13LEVd1wJ7+mF/ZU8SSH
	lQVe+NyNpdSM0r2NBFC5+ZNYy/Pjd+2/M2GIy7WnyUdX67d6a1Sq0p4UG13N9DjGdHM7OuqIDqIQJ
	yOh0h+D/4qg39Ng7hvmRC0dt2o5DHMtkZ7uNDt9l/OaDsLoFC5nU3C2wV2pqPhNaML1kdQAn2py9r
	G3lRiKJnb1i27Qggz56g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd5hx-00000007a6r-2Scr;
	Mon, 14 Dec 2026 13:03:13 +0000
Received: from mail-pl1-x631.google.com ([2607:f8b0:4864:20::631])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd5hr-00000007a3q-4B5F
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 13:03:09 +0000
Received: by mail-pl1-x631.google.com with SMTP id d9443c01a7336-2f04bea9a93so30219505ad.3
        for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 05:03:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797253387; x=1797858187; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cWb9oK4O39m2KQ1XZckXG4S3+w3wbKTqAbXja3pSLtM=;
        b=0uSfW042ixJSd3PmA7pI4VYHErkAECGUjI536V9U8q03+kQ56k9Nfs3kD+XWkrJ0Ec
         xROzhabx0fxEcKMSIY2v6vvLq6CXGBq2hVSDg8HldgRguuBZsT8S6/WtIngFq59JoIPr
         5Zk2x1qOMqdiSuYch8h4BoVcy7WKD3USwpzNT+Mg6myEifjmeGsuQQbX3VDBIa29V8qC
         ShNwMLxuDb6RYxVfE/xOuHPwz8r+adMytzbKoMHPsU/UzLO9IqOL7ItqMLeR9ZuG+hY8
         lpgBbkG3L0octGhFoPVbhQLCaq7qeJmBrCUGkXbneC0DvTV5boLyEIyc+vgLYIPwyW/F
         yhXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797253387; x=1797858187;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cWb9oK4O39m2KQ1XZckXG4S3+w3wbKTqAbXja3pSLtM=;
        b=kaK0cghIp3A7EmkzxtYLdrILAngfXKrURHdorJ9x4gf+Oys6vw1knFwQuEsej+vBJc
         fdaAPaZrOr1XXcDUI0sOejriXbZ8i95o2lyMDlFYw2YxFI1EDWzlv9I+/GwbrGCFNeQ/
         F//kycRz3e8960H9WITPhhVqrpvAXXL5T7hj5E7uEoaivo7rHn575im+ff/1v8XtLX/K
         vjmxXSouf3pHwiHyHCccHK19x0vnmD2YPEhV6ZKy7i/ZxMEeDgGEeC1lvhv8HciGAW+u
         d5q/WduCvBLQBAJm6W92HRzuolJ/Y7H3QwHz8S0XjJ9Fl8nyYJZ5jKPgRpnQj2CvWJmd
         ky8Q==
X-Forwarded-Encrypted: i=1; AL+hErFyAGY6cKcDJ2u5nj5+uNBCX6wffPxr3vnYqIHCC6yPlL9M5UImEHACOHHoBtrKuXydgrrEjvwcK/cMdaYkKjvd@lists.infradead.org
X-Gm-Message-State: AB4q+uHbu6iPHWMfCDu2B7xNjZfWlzAN698QiwFj/vDJOR4BLCgZSQmq
	Y2vf1dUhrW5nxgAdvqofdtcz4QLBhDzgSKMOQcnNNeF0zGXxIYt8/CaA
X-Gm-Gg: AZFdTZcZl/oCSg2eyET8lB01QsENQA7w2tN0DRJVqLtu96ygrkh4NkoBkXAw/f7+TRc
	ZBh0on+bCAcAQ/3MB5kwt2umjZVhaOa41fsQ41bvRUYcg4aBu22rnPZb/RBiI3HazZgUYe6W60Z
	Xzux2FysRsWRfolGd759mCrKl2PKM1RqBJP6saJr9dqfQTNnsAHk1rb9twFGtQjTnQ9b33LGwp1
	+mCGuyfHTQ6kZgMaZ1Ixaf9qZgl4PPJqz9uw0OmmqN98eDozPkYJLALS4//+s5txeIm8xlvP1cZ
	0+k4ApVHbI7heqN8rvoO525cXaPytO/mYZ92XI7PS/200SjxD6Cm6BpJiwgJ/tyWQbHv/IuAN2c
	SfQyQEjX8197FSc+5x/V4oaFggHa7PIPwK3LKiSeV/Oot5h4bitQHqoEjKv4TkeymjvUhS//3TM
	4C9ki9Pq3auRvMYqMZ1iswkL86NzvdqGiG2f7S74k6WBP2t4j+qiezSVbH9TkihWnR6NNGV+vBC
	jHH6lu3qIjNA0TkURRFoJDlX6BhGfiuk7Ivx/RXCEQIrSRsPC4gglPjSR/8kZYOBTCCt/I0pfPA
	BdmnvM3jcCWawPD3uM+IKV7Op24=
X-Received: by 2002:a17:902:d512:b0:2ed:916:2a98 with SMTP id d9443c01a7336-2f4a973d410mr50934245ad.45.1797253386909;
        Mon, 14 Dec 2026 05:03:06 -0800 (PST)
Received: from [127.0.1.1] ([182.220.65.167])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b307863fsm43667745ad.18.2026.12.14.05.03.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 05:03:06 -0800 (PST)
From: Chanho Park <parkch98@gmail.com>
Date: Mon, 14 Dec 2026 22:02:48 +0900
Subject: [PATCH 3/6] scsi: ufs: exynos: Skip RX sync mask programming on
 Auto v9
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-exynosautov9-ufs-host-v1-3-e191348a384b@gmail.com>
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
X-CRM114-CacheID: sfid-20261214_050308_062363_B7BDC264 
X-CRM114-Status: GOOD (  13.77  )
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

On a two-lane ExynosAuto v9 link, the HS gear change reports four
failed local DME writes, two to PA_DBG_OV_TM (0x9540) and one per
lane to RX_SYNC_MASK_LENGTH (0x0321). The v9 HS calibration
sequence does not use these attributes.

Skip the RX sync mask sequence for the physical v9 host. Keep PHY
calibration on the HS transition.

Fixes: cc52e15397cc ("scsi: ufs: ufs-exynos: Support ExynosAuto v9 UFS")
Signed-off-by: Chanho Park <parkch98@gmail.com>
---
 drivers/ufs/host/ufs-exynos.c | 6 ++++--
 drivers/ufs/host/ufs-exynos.h | 1 +
 2 files changed, 5 insertions(+), 2 deletions(-)

diff --git a/drivers/ufs/host/ufs-exynos.c b/drivers/ufs/host/ufs-exynos.c
index 8883dab17a7a..7aaabc5183c0 100644
--- a/drivers/ufs/host/ufs-exynos.c
+++ b/drivers/ufs/host/ufs-exynos.c
@@ -966,7 +966,8 @@ static int exynos_ufs_pre_pwr_mode(struct ufs_hba *hba,
 		ufs->drv_data->pre_pwr_change(ufs, dev_req_params);
 
 	if (ufshcd_is_hs_mode(dev_req_params)) {
-		exynos_ufs_config_sync_pattern_mask(ufs, dev_req_params);
+		if (!(ufs->opts & EXYNOS_UFS_OPT_NO_RX_SYNC_MASK))
+			exynos_ufs_config_sync_pattern_mask(ufs, dev_req_params);
 
 		switch (dev_req_params->hs_rate) {
 		case PA_HS_MODE_A:
@@ -2218,7 +2219,8 @@ static const struct exynos_ufs_drv_data exynosauto_ufs_drvs = {
 				  UFSHCD_QUIRK_SKIP_DEF_UNIPRO_TIMEOUT_SETTING,
 	.opts			= EXYNOS_UFS_OPT_BROKEN_AUTO_CLK_CTRL |
 				  EXYNOS_UFS_OPT_SKIP_CONFIG_PHY_ATTR |
-				  EXYNOS_UFS_OPT_BROKEN_RX_SEL_IDX,
+				  EXYNOS_UFS_OPT_BROKEN_RX_SEL_IDX |
+				  EXYNOS_UFS_OPT_NO_RX_SYNC_MASK,
 	.iocc_mask		= UFS_EXYNOSAUTO_SHARABLE,
 	.drv_init		= exynosauto_ufs_drv_init,
 	.post_hce_enable	= exynosauto_ufs_post_hce_enable,
diff --git a/drivers/ufs/host/ufs-exynos.h b/drivers/ufs/host/ufs-exynos.h
index abe7e472759e..1c64d702f992 100644
--- a/drivers/ufs/host/ufs-exynos.h
+++ b/drivers/ufs/host/ufs-exynos.h
@@ -245,6 +245,7 @@ struct exynos_ufs {
 #define EXYNOS_UFS_OPT_SKIP_CONFIG_PHY_ATTR	BIT(5)
 #define EXYNOS_UFS_OPT_UFSPR_SECURE		BIT(6)
 #define EXYNOS_UFS_OPT_TIMER_TICK_SELECT	BIT(7)
+#define EXYNOS_UFS_OPT_NO_RX_SYNC_MASK		BIT(8)
 };
 
 #define for_each_ufs_rx_lane(ufs, i) \

-- 
2.43.0



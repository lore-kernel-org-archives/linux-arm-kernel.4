Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7EFE606A33B
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 13:03:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZN4xCM83;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PujBl0sJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=m8oca88Z9NkBI+3hG8HioFNNduzny7KVpwkmb2XyUSk=; b=ZN4xCM83r9gIRB
	M/COty/WZzWuNphSJT/+1/3Uai9MV5xEcO1xnXR0sz6aMTK8shH4thDkrWOg1MqTPIf4PVmLxSHMM
	uzetenfO384ptISdQhq3O+EzxI68oHCcaGH3XRkMiwDhA9r67EUGgjumciqkESC0cRHkTwp5CrWPC
	CbXwRfX7nG7YLiim4VfAyIVkEquQmez/qdFrTEeTJMIWQDttpoKkJ/+4sxp/n4taCDlxSeMQwia2B
	MLllohZ/H+ppsWcL5qdfGh7UvGlrMl6wjMOPenlE3zX/LsM936cLfoAx3EKAQLndBJolgYFO836pW
	+f7aCzJ1OK9/2WNWeBcA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd5hx-00000007a6e-20aO;
	Mon, 14 Dec 2026 13:03:13 +0000
Received: from mail-pj1-x102a.google.com ([2607:f8b0:4864:20::102a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd5ho-00000007a1P-2joh
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 13:03:06 +0000
Received: by mail-pj1-x102a.google.com with SMTP id 98e67ed59e1d1-3b567ae3d54so1824114a91.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 05:03:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797253384; x=1797858184; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=m8oca88Z9NkBI+3hG8HioFNNduzny7KVpwkmb2XyUSk=;
        b=PujBl0sJ+2tw5KeRbIWqix9K9KBL3sVLhGdZsw3KEMmyUY8wLkY4H4ZOjNXdRFDGb1
         wbBgNKO4eoQlaCXleUGmCoi987p6syZJnXM2ggjM0slmdkbND0kHDTNK65ly0ONhf1Lw
         vAhKSMhIsMpbt7+Mo2gfVZHxb2bOtKWFgnrdnXORF72vbpxUIaeX9MEh2WI1pIZGlr0P
         NnWKTFxiRFOVTQkCPepW88k4Tpi/qyXYjlkXo1ikr/5F+tPD4xrjqaZiYDGLLbfbXEk4
         RzUpQScb9OK9HZg5PHM2K9ekHlIHhl/ZF0pFxzc1WoJ15gUqPvpCRVcSFoSQ+Lm53h7o
         sIRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797253384; x=1797858184;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=m8oca88Z9NkBI+3hG8HioFNNduzny7KVpwkmb2XyUSk=;
        b=D+CLJlrBXNbU2KdsJ8zrBGDkpnKkdC57D5wn8wfLjt6HMXgxI5FfxDjCkWXzsAHkJb
         CQO04ymSey2n3BhBtu0WpkEYz3aKZWsfHw8zfSq9jQHbCzzUuuPWdNVLcYBH2BTbZnsX
         DQmo4R5OitE4G7icSa+sfBwEUepaR51ZQaUv2Z7sVj2V0jBJZtzYHsuF4ItG0lKiAHl1
         a4ZJYRSZ9Fo+wcuJWOSLwp/aKdWt0XxBwZTjKJS8yYuIjuBhS/uvJInMnNuZ1ZRSQUcB
         0dLsGdd2WiQn6g0cM8uixsuHrG5kSaEZi1AdHH3zsy+2mv6LTAf2HsZKa/hBZbYstmBw
         X/gg==
X-Forwarded-Encrypted: i=1; AL+hErGrS6aVwMhMGKK++RkQtN2zeMOiGrHkF/dZmX2ok2tEWjbO1T8Egu06tvdyQpTuFhpLYQuYMgAqgaT+fFqVAoRi@lists.infradead.org
X-Gm-Message-State: AB4q+uH98oaVKUiYcqLCjZWDZgPT37+aT3pUrbsO6H3uUKaLxTQd5pwX
	0WiC9DRuoVXnQpZk/8ckuyQr581k7Pi8TqItrA2Tkdy5fw+2JzIvv4CV
X-Gm-Gg: AZFdTZd8V4+pL8AIRkNMe3bESE9NnC+S9llAPfwQWULRCDSzGbCMJ7GT3qjYhjOgy0f
	aDQexoaaV9dYoMBXzUB6Q7b+FreMr+cNBagMsYDLRIUUmR6XrshYWl8cwFs/pn4fvAj2tZSr8sK
	Eo3HFcSKmNAJ19kGqzV/zNqoFVSIsiFYSfI8OOu2hpw+4FgOnJINhX4Nry4nDm/Ny1OH3iqTXlg
	FzWeBz4K245JEonkAONGUO6VAUY1b3MMIEmxn6tbfYBYDHAjYsoanpW4Hlqp+qQ3bzn+mvaVM0M
	yXs2j807PE9TL00SiUhMxw8+b3sMhiqm0+O7UEeRByjXabs9DN56qIKkJuc0sS0rQaZ8wGtXjns
	/Y2B1hJCCvyEDpN0kRHzNRc60d1TiSSym/cYHLgC28lWeOIGSNijqiM0OZHq6iz2dcerL8rH41d
	gd0vrYPks3tzEa0qcXQX2/lIXvgH1J2ZeQ+mHp7ZwLAjRLT4Jdmg4teYMmagE2KI4pgDdkuhcvH
	yQ4hk9inhll0eJeveVmBOL0m/wvPK9hITYLJylFONt/w7ws1nkatWqh4sH1Og1Y3psemG4q2wQ1
	iLyQa1Sgk9D35aJTZKxSEYSWUcg=
X-Received: by 2002:a17:90b:54d0:b0:3b5:5c8a:985e with SMTP id 98e67ed59e1d1-3b8e07529b4mr5561158a91.63.1797253383404;
        Mon, 14 Dec 2026 05:03:03 -0800 (PST)
Received: from [127.0.1.1] ([182.220.65.167])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b307863fsm43667745ad.18.2026.12.14.05.03.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 05:03:02 -0800 (PST)
From: Chanho Park <parkch98@gmail.com>
Date: Mon, 14 Dec 2026 22:02:47 +0900
Subject: [PATCH 2/6] scsi: ufs: exynos: Read lane counts before Auto v9 PCS
 setup
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-exynosautov9-ufs-host-v1-2-e191348a384b@gmail.com>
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
X-CRM114-CacheID: sfid-20261214_050304_743956_2DC771AA 
X-CRM114-Status: GOOD (  13.58  )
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

The v9 pre-link callback now runs before PHY initialization. On the
first link startup both cached lane counts are still zero, so PCS
programming skips every lane.

Read the available RX and TX counts before the v9 lane loops and
reuse them when setting the PHY bus width. Publish both counts only
after both reads succeed and the values fit the UniPro lane range.

Fixes: 3d101165e723 ("scsi: ufs: exynos: Ensure pre_link() executes before exynos_ufs_phy_init()")
Signed-off-by: Chanho Park <parkch98@gmail.com>
---
 drivers/ufs/host/ufs-exynos.c | 48 +++++++++++++++++++++++++++++++++----------
 1 file changed, 37 insertions(+), 11 deletions(-)

diff --git a/drivers/ufs/host/ufs-exynos.c b/drivers/ufs/host/ufs-exynos.c
index 3c2ed9b67e80..8883dab17a7a 100644
--- a/drivers/ufs/host/ufs-exynos.c
+++ b/drivers/ufs/host/ufs-exynos.c
@@ -267,12 +267,44 @@ static u32 get_mclk_period_unipro_18(struct exynos_ufs *ufs)
 	return div_u64(16ULL * NSEC_PER_SEC, ufs->mclk_rate);
 }
 
+static int exynos_ufs_get_available_lanes(struct exynos_ufs *ufs)
+{
+	struct ufs_hba *hba = ufs->hba;
+	u32 rx, tx;
+	int ret;
+
+	if (ufs->avail_ln_rx && ufs->avail_ln_tx)
+		return 0;
+
+	ret = ufshcd_dme_get(hba, UIC_ARG_MIB(PA_AVAILRXDATALANES), &rx);
+	if (ret)
+		return ret;
+
+	ret = ufshcd_dme_get(hba, UIC_ARG_MIB(PA_AVAILTXDATALANES), &tx);
+	if (ret)
+		return ret;
+
+	if (!rx || rx > PA_MAXDATALANES || !tx || tx > PA_MAXDATALANES) {
+		dev_err(hba->dev, "invalid available lanes (rx:%u, tx:%u)\n", rx, tx);
+		return -EINVAL;
+	}
+
+	WARN(rx != tx, "available data lane is not equal(rx:%u, tx:%u)\n", rx, tx);
+	ufs->avail_ln_rx = rx;
+	ufs->avail_ln_tx = tx;
+	return 0;
+}
+
 static int exynosauto_ufs_pre_link(struct exynos_ufs *ufs)
 {
 	struct ufs_hba *hba = ufs->hba;
-	int i;
+	int i, ret;
 	u32 tx_line_reset_period, rx_line_reset_period;
 
+	ret = exynos_ufs_get_available_lanes(ufs);
+	if (ret)
+		return ret;
+
 	rx_line_reset_period = (RX_LINE_RESET_TIME * ufs->mclk_rate) / NSEC_PER_MSEC;
 	tx_line_reset_period = (TX_LINE_RESET_TIME * ufs->mclk_rate) / NSEC_PER_MSEC;
 
@@ -1035,17 +1067,11 @@ static int exynos_ufs_phy_init(struct exynos_ufs *ufs)
 {
 	struct ufs_hba *hba = ufs->hba;
 	struct phy *generic_phy = ufs->phy;
-	int ret = 0;
+	int ret;
 
-	if (ufs->avail_ln_rx == 0 || ufs->avail_ln_tx == 0) {
-		ufshcd_dme_get(hba, UIC_ARG_MIB(PA_AVAILRXDATALANES),
-			&ufs->avail_ln_rx);
-		ufshcd_dme_get(hba, UIC_ARG_MIB(PA_AVAILTXDATALANES),
-			&ufs->avail_ln_tx);
-		WARN(ufs->avail_ln_rx != ufs->avail_ln_tx,
-			"available data lane is not equal(rx:%d, tx:%d)\n",
-			ufs->avail_ln_rx, ufs->avail_ln_tx);
-	}
+	ret = exynos_ufs_get_available_lanes(ufs);
+	if (ret)
+		return ret;
 
 	phy_set_bus_width(generic_phy, ufs->avail_ln_rx);
 

-- 
2.43.0



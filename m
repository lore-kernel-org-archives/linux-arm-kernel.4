Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C625606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 11:28:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=unX2UU7Z;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=NrTPjowc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=/RkEwAmYmFAKQeHXhh3TyJLA8qc7Rt7ARODpshcg+F4=; b=unX2UU7ZqX5BOv
	PSE+R0Ay0koemvyibAs19fC0bkvL8/8W/sGv26LRmL4cC58G0uHCcn9NBVRc/OV014DEOL4nOHMKs
	4Qjglnhvmnz/AEtcxpiEa8krOhtX8z0Uwfg0kcNhU6OVk/cviJSDx7BeW4XslC8uji4jUigAXjnOG
	s/MFBoi4qry73x6fs2oU7HdE8uNIefFXrYesY8wAoQvB+l1LMIvhFkQaEi+pcTz+6mTNbuLtWGgu0
	JEfs970pDUzKKgVC3MO2HMXCb0Mquhno/flpLeE3wxgaZ9FGN9An5Wavr1SEPCHVM/+eL8KZSvEWI
	Pxr/qADWDGYHO/GR8cAA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbFqF-0000000Bojn-2Zth;
	Wed, 09 Dec 2026 11:28:11 +0000
Received: from mail-ed1-x532.google.com ([2a00:1450:4864:20::532])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbFq6-0000000BobC-02XG
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 11:28:04 +0000
Received: by mail-ed1-x532.google.com with SMTP id 4fb4d7f45d1cf-6baa6f27904so1210815a12.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 03:28:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796815679; x=1797420479; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/RkEwAmYmFAKQeHXhh3TyJLA8qc7Rt7ARODpshcg+F4=;
        b=NrTPjowcXm7A72NqFxUMh7t2Id+BbMosOgZNJ8ilsqy1wA2cneeXkhI7ZBZjm8rEQE
         sP+mE4aIf8LEWwdZ4iUl4+O/1NxSnFv5snmdo4FtO5Lk95fSjhebW8zD6w0fBSXLFLMW
         A67ux4WP3BVZkzTlPsxmqwYNniy7EX6WtkJk9jW+EQKcHA5F2Z/w2NFZLn4Rta+IK4ux
         AXoMbkc5DeyhKJG9AUHtxAfcNxpoxKG+8QzoD04nhpEDViDualLlB6tLsKxRo2aitj7t
         YIcCzfFutPg5Xkibxcg6XMXh8dgRaoxcRRi/g1NkqD7x6SgHcPxtp72acy2L8GrY7Pcr
         iHVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796815679; x=1797420479;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/RkEwAmYmFAKQeHXhh3TyJLA8qc7Rt7ARODpshcg+F4=;
        b=PBMKNwwlghC3uJ8FmHrN3VDWb13XHAb1lZL5ABdlxObj5gZ2jce4wdc+ZuwpXrAeM3
         +q3ry8ALvFGKE9AOOSkPkaUYwu7IOO7I6du5oUjqUxvYhLhL5TtC4fQrQyUJYwgUsW20
         varf8C9sb58uMcX5rNdC5H3axXWoaI44rvzSNPaQ4pD5EwcoEA3wyM4FYOfEtYoQ9Tuu
         0IovtmWQLIsSAS6KWhzca/Km6RUY/YXGoxd6NMDo2webg06iLdW9LymitE2DZ3lk4Voc
         cmCJisQQ9Egxuu5xX+i2CDS6QMn1frhJqQslTSjiz5PQmiGycwelV3zC88y9zl+gn9/9
         HzSg==
X-Forwarded-Encrypted: i=1; AL+hErEhDIGq8TZfgp63cbD438295qGDho019dn7Av3NXkfr1OFL4F4ulWseFA5hmcvoncMK1OwzTvbmNCJcDuGNBHR7@lists.infradead.org
X-Gm-Message-State: AB4q+uGKjjqO8q2AKIcgQCptex2Rd7PDqMowIg61GjrWMcjPwQvDcobg
	PElfurMYudCs7ygp2NGXTcDf2eTriB4SEyPEBe9k57kUSVWc3Y9JK3iKww5y44a6GgI=
X-Gm-Gg: AZFdTZditpcq7t3sCa52lySZUxHwvhTP83WMcdNl29flmR9QawZWsyZ8LwTklFKJveY
	Z2+h6lx5HE8xD/E9noy/AvBCtOcN5mfFnHEfTvq1W1pBLSuxK3l+QdymcvFO8sB5yZ+UdDqyu3N
	NsChoRqQmICKd21f6BouT/ePX/kfSM5exw1PtyFgp9ecBL50z/9L1aUubUDlCD0/S0Ipo5HSEu7
	uXDrlYoccGHNqXrLTHYpa5AX7OB7hAie9KWzAwplFFQ5oWMx/b7MJOHwwsmO6vo/S5nNDqzRuVh
	X2LiOfrNYeJsoBM15LNVyq+gAtfNH1SUjUC6gt/tkSYBrZyCSCoHsnpTc5RuzwWauyTxvaPNErn
	Pw4QVQCiuV+H808Ywf4IGHqbtuxRRbxJ1/GzVgNwcNQ1CUbimiYy4hj5XgKN8k4r+BOOdPGZwBd
	zKwIxuJMIIqkQ1wT5cfJ7+M3SjHLUWjdqB1dpM871ANbnRNoBicb0dy6LcieoTjV1fSj0S0Mrj4
	78XoIk/O4UJbG8AgUZtecqNy3t+o/prorAKDparD4xoyJowz63YDJ+zcpXZLgGtOhJqRrz4zQ+t
	crlmcnpYtl8Uam8jN7scWBAhDYcQ3/gpMGIOMBxDexVIouHEX01+ShYZ2chOnxQj3z8X5C4JpqQ
	bGs70rh1mj68mFmd5Rg==
X-Received: by 2002:a05:6402:5188:b0:6bc:a422:faa8 with SMTP id 4fb4d7f45d1cf-6be6660cd7amr1767760a12.43.1796815678718;
        Wed, 09 Dec 2026 03:27:58 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6be69ce4d38sm609876a12.36.2026.12.09.03.27.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 03:27:58 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Wed, 09 Dec 2026 11:27:52 +0000
Subject: [PATCH v2 1/3] phy: samsung: gs101-ufs: terminate pre_pwr_hs
 config
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261209-gs101-ufs-phy-oob-v2-1-ae799b9ac9a5@linaro.org>
References: <20261209-gs101-ufs-phy-oob-v2-0-ae799b9ac9a5@linaro.org>
In-Reply-To: <20261209-gs101-ufs-phy-oob-v2-0-ae799b9ac9a5@linaro.org>
To: Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Krzysztof Kozlowski <krzk@kernel.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>
Cc: Kees Cook <kees@kernel.org>, 
 "Gustavo A. R. Silva" <gustavoars@kernel.org>, 
 Nathan Chancellor <nathan@kernel.org>, 
 Nick Desaulniers <ndesaulniers@google.com>, 
 Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>, 
 Juan Yescas <jyescas@google.com>, kernel-team@android.com, 
 linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org, 
 linux-phy@lists.infradead.org, linux-hardening@vger.kernel.org, 
 llvm@lists.linux.dev, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
 stable@vger.kernel.org
X-Mailer: b4 0.14.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_032802_123469_F7E35268 
X-CRM114-Status: UNSURE (   9.93  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Booting a gs101 platform with KASAN triggers a global-out-of-bounds
read during UFS PHY calibration:

    BUG: KASAN: global-out-of-bounds in
     samsung_ufs_phy_calibrate+0x144/0x530
    Read of size 1 at addr ffff8000825a894d by task (udev-worker)/179
    Call trace:
     kasan_report+0xb0/0x108
     __asan_load1+0x98/0xa0
     samsung_ufs_phy_calibrate+0x144/0x530
     phy_calibrate+0x70/0xc0
     exynos_ufs_pre_pwr_mode+0x280/0x2b0 [ufs_exynos]
     exynos_ufs_pwr_change_notify+0x208/0x2b8 [ufs_exynos]
     ufshcd_change_power_mode+0x58/0xd0
     ufshcd_config_pwr_mode+0xf4/0x1f0
     ufshcd_post_device_init+0x2fc/0x4c8
     ufshcd_init+0x12bc/0x18a0
     ufshcd_pltfrm_init+0x200/0x3d0
     exynos_ufs_probe+0x48/0xa0 [ufs_exynos]
    The buggy address belongs to the variable:
     tensor_gs101_pre_pwr_hs_config+0x2d/0x40

samsung_ufs_phy_calibrate() iterates through each configuration table
with for_each_phy_cfg(), stopping only when cfg->id is 0.
tensor_gs101_pre_pwr_hs_config[] omits the END_UFS_PHY_CFG sentinel,
so the loop reads past the end of the two-element array into adjacent
memory (offset 0x2d is cfg[2].id).

Add the missing END_UFS_PHY_CFG terminator to
tensor_gs101_pre_pwr_hs_config[].

Fixes: c1cf725db106 ("phy: samsung-ufs: ufs: Add support for gs101 UFS phy tuning")
Cc: stable@vger.kernel.org
Reviewed-by: Peter Griffin <peter.griffin@linaro.org>
Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/phy/samsung/phy-gs101-ufs.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/phy/samsung/phy-gs101-ufs.c b/drivers/phy/samsung/phy-gs101-ufs.c
index a15e1f453f7f..d4af94f3fed4 100644
--- a/drivers/phy/samsung/phy-gs101-ufs.c
+++ b/drivers/phy/samsung/phy-gs101-ufs.c
@@ -98,6 +98,7 @@ static const struct samsung_ufs_phy_cfg tensor_gs101_pre_init_cfg[] = {
 static const struct samsung_ufs_phy_cfg tensor_gs101_pre_pwr_hs_config[] = {
 	PHY_TRSV_REG_CFG_GS101(0x369, 0x11, PWR_MODE_ANY),
 	PHY_TRSV_REG_CFG_GS101(0x246, 0x03, PWR_MODE_ANY),
+	END_UFS_PHY_CFG,
 };
 
 /* Calibration for HS mode series A/B */

-- 
2.56.1.987.g2ec0ab4260-goog



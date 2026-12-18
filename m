Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E4C8606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 10:12:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=EjUfHXrp;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=DiI5Ukra
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=NUAR21k4lkHW83ru4SbCLRJeBU9/TjJfsmaMvqPL4v8=; b=EjUfHXrps5WtbK
	lCuEpYnI1s189xjElDl0mpBeJhaWJ3qAZQDovw11x2c1HnOqEyETEhtFJB0ZkA0V8Sei0merp2zc+
	QYSu5V0bkeExmiA0sNc4TnHSy5QRW7i03CO2WiphF9TKsaYPM6ksBJVtqXWJLpSrz5VxjXEu9i6YB
	ipLmyyhprEsAzzOHZ5+Bp1y3c5vJBCIQ7Nphn8Fx22mIb/Pydo/gZhl1RwzfOIhl5xDJ0zFmNKulk
	pBQjQ+VajTenc4+pIDjL2X7LdJQ09ANYfNhojOy4uDnbYI7DiEjd4HiCv+3DdlLXilcTmoUWGMVCK
	eJSLurT/Sz9pi5PIwaeQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeUwT-00000001zb7-3K4a;
	Fri, 18 Dec 2026 10:12:01 +0000
Received: from mail-ed1-x534.google.com ([2a00:1450:4864:20::534])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeUwH-00000001zTe-0MO3
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 10:11:54 +0000
Received: by mail-ed1-x534.google.com with SMTP id 4fb4d7f45d1cf-6b88d143160so1905656a12.1
        for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 02:11:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797588707; x=1798193507; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NUAR21k4lkHW83ru4SbCLRJeBU9/TjJfsmaMvqPL4v8=;
        b=DiI5UkratxwqL7GOoFP0yrR9Bj1uPrtTstnI/LDC6J+asmKDipenTuHP3BA/78smJ6
         zMs5HtxAcOVmFLmx6AfGlsVsA0sP8TORUHj964dd87D262Xzx7IaJE/fIJYtH3Y8E46V
         AiWuvp47i0dq2tlL7pBFp5R8eUTBF08xZKNmYeliTDADmwVKAErTY5NN0JN9XgxBbEoP
         efsDYiEA0QjN6Vei3XsWRvo0CzTE9VRa8vwYpodI2vXP0l/m72XYq0bgQDR4g1ZxtCYM
         Q9D3qbQ3SFsalA284wFD4QiWVbXcvZqUaH0IcfLwvWdrheENWCQGtMeC4JAOPLqlyVQK
         lJNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797588707; x=1798193507;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NUAR21k4lkHW83ru4SbCLRJeBU9/TjJfsmaMvqPL4v8=;
        b=oW3Zflkgr5w4HbmdNwTxutE3RT8u+iN6Y0hHFWxmilrONkgU4KCuruEOF+DUuKaORQ
         9+V3eMU7gK/HgHIomiGAhlc818uL7ROnozkbXM7KUN/uVTgLuQLKKYzk+G8Y/yr6zx1M
         44d7aRUXhAw0vW3L8DT6+UBPHn6OOYIn00KHO4ocW/jNfVc8mwC+jTSIzKBfI+SXanPl
         wmhk7LDZZfOzX6U/OObsbCIG7133gK0Gy/Fq6CLYcvrTu4lUDrJ6xdA72n5mcg6rDfVA
         oCyOmmdQyJBdSTkFhtys+UfjQ3VmNkx3sPJISm/43E5LZEsri2niNvZWi28WkjvgNQJZ
         Cabg==
X-Forwarded-Encrypted: i=1; AL+hErFDRD+gH4BYt74P8ZyXOe7405BHh55mKgVpJBqBLd+xXdnM3wYKQKOyy+C3ODNxQy/yjRPHVuGgKL5+VwkQOovC@lists.infradead.org
X-Gm-Message-State: AB4q+uH9Wob+cPym2O5l0PU1lnlPB2bQJa1quFCRftKeyFRHCOqXpdbi
	+O68/Y9RIlJLwmL+KOxWycJKQ7MflL9VUkkITtM8D3x+bjX5xcX6hFNLbq+q/vck9ao=
X-Gm-Gg: AZFdTZfe3OaMwXswfVIzUrReZTOT0sBoYYu5QWu2rqu3RUCcWuCwRt5VBIGXmkdrogn
	gfArYRQCMXzT/32ADJQpx+oJKBscSywBmXmAIGjSeAaZaIlMKG6vaeToHmChMffQPCwGamuPpG9
	EY+8j05ThVUqHSxKaWj7nJ72+1PFDSGF9jEkWUIRnOZB8Hc1GmCg1czxf2njT7pn/D6/JPo+VZW
	4pO4JVOmL0Dy9uD+xjFqTxJqlpyJtHis0oFU3RQBzqakxzuc1OgMm3CrxiAidCyME3MG5POGnTI
	UgWiahEMwmpKfl5D1awsFvLnk3+gLhULKiRn118UCJbEiFf+3sW9aipNo2YLI0VwMk28Jowdyda
	EnP3p35u+Saa3rN0J+lmjTgZDJqZX9+1F6PTCVuVrV608YVc1jvjsv3+v9Y/y4bpnjXLunG/u2G
	eoMLAKYWgqgqR/0TAXyHlUOSdD9L/I5rGHpyLJI4RhiDKz9lthJ2+4Ft+pe/zXtQqwNNXF4lUSL
	09NQza5jxcHkqpUNXf0JXUHDKS6jVgCESJRtI8kpSdtNdf4zeUefuPXC4TnqWM+23S493uBxkE/
	h6KEsnQVQZF4In1cv4zQY9DS3zgQQdqrFe+htuaT6lOyxuKIT0/Qc31TvMgKoN4QufLOTgmcItX
	B/pMqnGVzB6KxHW1IkTfz4Ng/j9YbQ324xwT1cyw=
X-Received: by 2002:a05:6402:c542:b0:6ba:6ec7:abed with SMTP id 4fb4d7f45d1cf-6cb35483337mr1909889a12.27.1797588707057;
        Fri, 18 Dec 2026 02:11:47 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c805c1d950sm3882837a12.21.2026.12.18.02.11.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:11:46 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Fri, 18 Dec 2026 10:11:38 +0000
Subject: [PATCH RESEND v2 1/3] phy: samsung: gs101-ufs: terminate
 pre_pwr_hs config
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261218-gs101-ufs-phy-oob-v2-1-446067929919@linaro.org>
References: <20261218-gs101-ufs-phy-oob-v2-0-446067929919@linaro.org>
In-Reply-To: <20261218-gs101-ufs-phy-oob-v2-0-446067929919@linaro.org>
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
X-Mailer: b4 0.15.2
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_021150_992517_976181BD 
X-CRM114-Status: UNSURE (   9.73  )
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
X-Spam-Status: No, score=-20.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
2.98.0.rc1.299.g237ac43ce3-goog



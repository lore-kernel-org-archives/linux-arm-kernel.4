Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81B13606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 13 Dec 2026 13:34:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=j2eIFLaW;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dYX6caLU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=Li59MARWt9BF9CJFQ4h8vFacZa07cVtN9bindH01Riw=; b=j2eIFLaWsiXMiwUFLyYJDx6TJQ
	bU/mV0b1l4zE1vTs1hLXbwE+p+mu0v4XiVxTj7gjWZXw2/vAcPQYgreaQtORcD9yCEsW5RGEoxsUC
	WaP4s0my6mz77WIraxH/P61EhflNKfvX/qdjk4iiifsYwlFPA2U75sv9KzfbA0kW4DdxaSu2w52WL
	II8DMBojGT/1xLgTb9EB4SpZvfeRxOVGDztFEkt3w/oW7OtqQv6r2PIaq95jkKV5uEwxMgOM9t0ub
	qa8mTGOAL5dAlDzhN9tGYTkTyMYXc0k2hH9IYEdpDgw7t4uUBzQgFxIYdwrptvinLYflevQxdwcC3
	k2mBxTsg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcjj0-0000000501K-0xJm;
	Sun, 13 Dec 2026 13:34:50 +0000
Received: from mail-pj1-x1029.google.com ([2607:f8b0:4864:20::1029])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcjiw-00000005006-477M
	for linux-arm-kernel@lists.infradead.org;
	Sun, 13 Dec 2026 13:34:48 +0000
Received: by mail-pj1-x1029.google.com with SMTP id 98e67ed59e1d1-3b4021b572dso1573470a91.2
        for <linux-arm-kernel@lists.infradead.org>; Sun, 13 Dec 2026 05:34:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797168885; x=1797773685; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Li59MARWt9BF9CJFQ4h8vFacZa07cVtN9bindH01Riw=;
        b=dYX6caLUYR8pYH3Mhdc288YZqchvegL3zmzAFMDVuS66WVUGyXy/iYru4Bf8VwsHJ8
         i4y33ZsNI6Llnp1P5xU8ZOLJ8r7X+aA54+GCQG8z3APFi26exrliNwrzObr3QyPYevjb
         TPazpci5vhjTovQ8GGeHogndZrbVRqyqta6ez+cqQ92Ujc/AfcF3h0IhXmmK1WXEyOt0
         Ng4D2k+zoi7RVXr5yPG55BISn0sEv1MiBrAWVuFLay+IjbON6paBaw4eSEoh5i3OQJuL
         Bh+qvGBNG/Sg4uRwdGpmWJl3Gb5XHQiCU0YBkX1qK9yDDfXBrN9OH007GC/1SbOl1MGC
         gt9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797168885; x=1797773685;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Li59MARWt9BF9CJFQ4h8vFacZa07cVtN9bindH01Riw=;
        b=s4pw6JbD13AYzEYlwUxQLc+HWO52l6UixxcnlvMXKv9IS5xiv76Iws7r5+ckMOLkKa
         IaglmWGS+7wkDjQ9Asj2DAl4AoSYEk8OSOLsWp+0Wt1tuJFH0zuPKknrL2f+H9qG3KgH
         Yy9ROS6qZYiFpNAONKPXVRAl5EU+fFviUqyNKnMpF5aCdC0sXsC4XS7Y/kKORnVGj1CE
         zodmP948zRv3Byu5bSCWl7bEruyqpgCEOf+kc6Ty8lX91ENqj49WHn8mSvtQQp1GcqVg
         RIt10ysGYnWvwM9t9Kj3Y7s+M0cZBcKKZWBCsfq5dN5Y31iG44g/flVosecpi2/dL3BV
         /G7g==
X-Forwarded-Encrypted: i=1; AL+hErGzNe+qGH1zu+gpmqGGGLjlZoeyyZiUalLs/YeGxv/s1kj0Ac7uViwQMsScDNNQ8rydhAaLcFEOhtKOpKOsxTEt@lists.infradead.org
X-Gm-Message-State: AB4q+uHPvkVuprkMazZjUgRw60Kd4WnAv4IqktXQulSoVQHs4ULCpUvi
	TRQgVc9oAHuA+nPIPj1IWesXJdXd9bjpnV4FbB1rdgVAfyYLdqQzveFs
X-Gm-Gg: AZFdTZd5Q63nAlzTguEmvkkR0CBX3TTBBNNXbu9w0IcLBZU1oI0mWwfwAqcPSI+Ti7k
	IuZ0gFawyjm4MbkX6kSVjS2lnOTNo1YNfiCVDL8Q21yLjKdJF1zNn5T/Ip8sLFwQeDHueKCsLeR
	EUSNB3YM6rIuq/ONZR9KcAKkQfc5Eh1ucRt5+MyOf7IOc/DZW7gNJFtkEy+HN0Vdo+6APbqAikj
	RtJo5lMCrwId+Zpd5epDF51saStAf3jd4k9rkPpNeXgIyrtLkZvKbTKT6eCNmIJr1vsK1N6hgEe
	ZNOvY+6BGfzB3haD4rodyRKuqzvmcWhriRzZKqbMXowWH7y+BASKhmK4nwhwl68YCoIodQx/oTU
	q+wOzhCQzxjrGgmQEBrO6XCZcyHE+0SQeB1ZmSX0sTIVtPHhaVEn1tWucUQXWigC2T+xSGlMI/y
	84g7RGGox71zw49+HiUNwE2iPqI9uyF47gnOLuEgCN4+deZ1n9n6fDgU7LhgeL8gfSUF9cxDUz5
	j26NiOys6gJIFoQ1yi0a9kj1xjCj4kaTT+ZTkFtdAU+SqB5ArYE/jvmznyxj9DXlxmPVyLGV2Is
	Uo+Dlz0hiu5DydubvjrItusq8HwECCJedfzHpXQb6facTsWbVhEWiMbD9m+VV8SY87LNk6Q9WLX
	YIXKd/2J+GVqKiyJ/Oplvuw==
X-Received: by 2002:a17:90b:1d43:b0:3b8:b825:eaa6 with SMTP id 98e67ed59e1d1-3b8e05c199bmr3217113a91.23.1797168885486;
        Sun, 13 Dec 2026 05:34:45 -0800 (PST)
Received: from 192.168.0.11 ([2001:e68:5474:eac4:d039:4f6f:f988:cf5a])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bea50206sm11990117a91.0.2026.12.13.05.34.40
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 13 Dec 2026 05:34:43 -0800 (PST)
From: Dracen W <dracen1111@gmail.com>
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Mattijs Korpershoek <mkorpershoek@baylibre.com>,
	linux-input@vger.kernel.org,
	linux-mediatek@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Dracen W <dracen1111@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] Input: mtk-pmic-keys - fix MT6358 TOP_RST_MISC bit definitions
Date: Sun, 13 Dec 2026 21:34:33 +0800
Message-ID: <20261213133433.19460-1-dracen1111@gmail.com>
X-Mailer: git-send-email 2.54.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_053447_026278_DB8D5397 
X-CRM114-Status: GOOD (  11.89  )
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
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On MT6358, the long-press reset control bits in MT6358_TOP_RST_MISC (0x14c)
differ from MT6397:
  - RG_HOMEKEY_RST_EN is BIT(8)
  - RG_PWRKEY_RST_EN  is BIT(9)
  - RG_PWRKEY_RST_TD  is GENMASK(13, 12)

mt6358_regs mistakenly reused the MT6397 bit definitions (BIT(5), BIT(6),
GENMASK(9, 8)). As a result, programming the default timeout (0) into
GENMASK(9, 8) inadvertently cleared the real RG_PWRKEY_RST_EN (BIT(9))
and RG_HOMEKEY_RST_EN (BIT(8)) bits on every boot, disabling hardware
long-press reset even when mediatek,long-press-mode was enabled.

Define and use the proper MT6358 TOP_RST_MISC bitmasks in mt6358_regs.

Fixes: 994673dc6657 ("Input: mtk-pmic-keys - add support for MT6358")
Cc: stable@vger.kernel.org
Signed-off-by: Dracen W <dracen1111@gmail.com>
---
 drivers/input/keyboard/mtk-pmic-keys.c | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/drivers/input/keyboard/mtk-pmic-keys.c b/drivers/input/keyboard/mtk-pmic-keys.c
index 6f14318f3..422a1f429 100644
--- a/drivers/input/keyboard/mtk-pmic-keys.c
+++ b/drivers/input/keyboard/mtk-pmic-keys.c
@@ -29,6 +29,10 @@
 #define MTK_PMIC_MT6331_PWRKEY_RST	BIT(9)
 #define MTK_PMIC_MT6331_HOMEKEY_RST	BIT(8)
 
+#define MTK_PMIC_MT6358_RST_DU_MASK	GENMASK(13, 12)
+#define MTK_PMIC_MT6358_PWRKEY_RST	BIT(9)
+#define MTK_PMIC_MT6358_HOMEKEY_RST	BIT(8)
+
 #define MTK_PMIC_PWRKEY_INDEX	0
 #define MTK_PMIC_HOMEKEY_INDEX	1
 #define MTK_PMIC_MAX_KEY_COUNT	2
@@ -110,13 +114,13 @@ static const struct mtk_pmic_regs mt6358_regs = {
 	.keys_regs[MTK_PMIC_PWRKEY_INDEX] =
 		MTK_PMIC_KEYS_REGS(MT6358_TOPSTATUS,
 				   0x2, MT6358_PSC_TOP_INT_CON0, 0x5,
-				   MTK_PMIC_PWRKEY_RST),
+				   MTK_PMIC_MT6358_PWRKEY_RST),
 	.keys_regs[MTK_PMIC_HOMEKEY_INDEX] =
 		MTK_PMIC_KEYS_REGS(MT6358_TOPSTATUS,
 				   0x8, MT6358_PSC_TOP_INT_CON0, 0xa,
-				   MTK_PMIC_HOMEKEY_RST),
+				   MTK_PMIC_MT6358_HOMEKEY_RST),
 	.pmic_rst_reg = MT6358_TOP_RST_MISC,
-	.rst_lprst_mask = MTK_PMIC_RST_DU_MASK,
+	.rst_lprst_mask = MTK_PMIC_MT6358_RST_DU_MASK,
 	.key_release_irq = true,
 };
 
-- 
2.56.0




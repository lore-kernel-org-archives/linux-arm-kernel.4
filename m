Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6193606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 29 Nov 2026 19:36:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kmS/uQOd;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XEbVhfbS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=6x0/C9S2y6k79/F7KFlRidVzFkHM6V+ZNeKpAm59pkI=; b=kmS/uQOdCbumcmlZ4clv1lg00e
	OSYrc41FAqdKYrW0CEVme41DNPw0bl0MvBQ+ygdSU6g8wAude3aop5RO+2PnNHLQ/FIY0FnLgQY9J
	whwFzAut3c7t2wMUshEPc4h+eOp3U1qImyo3HrbzuAFVRqBt3chgpjh62D9ns4bAiDaHKZs5XJYlC
	P4e2W4X0pGFVeWHWK1WAAVC16PxKiRHc5G/PJA+Dy1gsLR789EE//rHtHlv3NCbWLsB3+/V/AG4Xk
	7D7S7kUUP77ktyDd5f5cS2aZLrFzf2RSbBjqzFHFcioQDoipqbEl1mQO/8ynYmBIzMyXz8yE2jrWC
	g7aQ+AxA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXkhT-00000002PN4-2dzT;
	Sun, 29 Nov 2026 19:36:39 +0000
Received: from mail-lj1-x229.google.com ([2a00:1450:4864:20::229])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXkhQ-00000002PLv-3BNA
	for linux-arm-kernel@lists.infradead.org;
	Sun, 29 Nov 2026 19:36:38 +0000
Received: by mail-lj1-x229.google.com with SMTP id 38308e7fff4ca-3ae25dcbd81so92866211fa.3
        for <linux-arm-kernel@lists.infradead.org>; Sun, 29 Nov 2026 11:36:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795980995; x=1796585795; darn=lists.infradead.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6x0/C9S2y6k79/F7KFlRidVzFkHM6V+ZNeKpAm59pkI=;
        b=XEbVhfbS0e8fkVNtw+UCFfwZlErWlNw/2S12WT3yyVDLPFdWBmA8J0elcKh8gkRAYk
         pGilNbji2BrMJTLHYpGKzK911Ky/1m9tJe33XvMbdkR3B7kDVi/30cMF1gXNUQ1QcZeg
         RICrYlMapMwfUoy4wUBsGh1s1aqEJUq/kZ3Dp4B2HA6eUlH28bds/fzfjXNBCRhrzwpH
         KpnVOs0WKZYmtTrw0hM0vXfzIg9SBfwounZZ5m5tKhT0ay6cQqAjIb2CVJao1X/EsaSe
         q9IjQxKIMzxI+Fk6PImOgpj5wyt/7HKwZhr4z6eNYK33xMg8oittQrzuwWq2Hml0MS9M
         623w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795980995; x=1796585795;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6x0/C9S2y6k79/F7KFlRidVzFkHM6V+ZNeKpAm59pkI=;
        b=FLBEvTuN/rv5AMYvYnQrKp6zinOV1+s7HxS6czkHtUqQv5xCjISbp0JTUG6LnXB+t3
         Mb+7YA7iefnrK3+lS0sPL0j8x/iF3KNvBPJ6hcpQAYSwBzcQYbGoklUMtwO83ob6+wUx
         NsUbo6722WklzhVf9cZZ2BpgHs/nMtxgXHzpbRcMRYxTn8Tnq9Jd7PkPDq5cBNB8IZ7i
         OL3kx9Z3pcsSVYdnXf9JjpqyWfB1DT3Q3cTuugCVULXQawimucSXM6wF5La+gjkhK/Jl
         BG+MMAs0gSmE6zE8weg7aYxcsFyo41hLKe0L7zDOs2i2xRpwDu1IMI2ABnyzESP+GZPT
         Hy5g==
X-Forwarded-Encrypted: i=1; AL+hErHqG7F5GMmREus8IKwSnTAhcSPZsE6tqSVuXeOJKXeVC0lX0LkfZky3zxdeGDH3qpT9rdOJIGkOZFsqUCjAAcg/@lists.infradead.org
X-Gm-Message-State: APuU4Z86nFJ21XU56w9rCDpQZYNlCBdJygyRALVM7QkCf79/2beHTOBs
	rrmC1DRNbHE91uyIh55bbqyrGMwPtP3vCblBZjNBcVNdnTSIS8Xq7wrq
X-Gm-Gg: AZFdTZfUxUQjoYgo7bi1FqKsNUW1xCBUQd49ZUqOt/hmr0Zg/ETdjYaCMzNVrKK14p5
	EBuS7NQ8V5ul1cVoyvhCKWEenktx6x9kZsDKZD5rlLUfVhNJe0YxfH19ZAahCzQPSukuFHv+119
	Vs0HEcF5I0Yko57N5tdsDXNd9nztINtGXq4hekav95CNdkCMhk/luUkzpldcnUgVAIktgWgCNBC
	LPK/ztJ0pCLeTO1fHz7zanXjrf8FiBHYBjvb6Nr+QRURV6dCjE8BD7SDzwjv0ZInuWqVYRDB3MR
	oj0Tbgs9KfCjYVXsmvA7sFX/eTrvcB4tuHHe2AkxaJJif321w0SrHdh1IvLd2X2MMDksDgNAk3L
	5mPE2wOtfIKsYnhAPyNnd1vcgj+V+jxFz3rO4ObC/VOsBq+0Y0z0Wzrgo/s2ZObjmmxrKe9AXMH
	B7cRLej1JKMiioM/7dXligVF3LqeD4WA831ob79L7Jq6je/D/6LpBe9QijGiOuvErjh4qIQBq1H
	hPNMiIf2NYhmKCXbjaIaajFB8UMwd7HMAR6Al5f3mHDD8UwYG2wbLkPVlde4ogt8z7XW+3D2OX2
	h6wYYLqCz+vP0L2vPv2fmxDCzS0lXswmpu5dwtqrqLqaaksPPX8=
X-Received: by 2002:a05:6512:2304:b0:5c1:ac60:c69 with SMTP id 2adb3069b0e04-5c1bc80a3f1mr9316800e87.34.1795980994518;
        Sun, 29 Nov 2026 11:36:34 -0800 (PST)
Received: from [127.0.1.1] ([5.195.0.150])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c1bd043420sm7561895e87.57.2026.11.29.11.36.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 11:36:34 -0800 (PST)
From: Jiawen Liu <liu1298662399@gmail.com>
To: Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
 Brian Masney <bmasney+clk@redhat.com>,
 Jerome Brunet <jbrunet+clk@baylibre.com>, Frank Li <Frank.Li@nxp.com>,
 Sascha Hauer <s.hauer@pengutronix.de>
Cc: Peng Fan <peng.fan@nxp.com>,
 Pengutronix Kernel Team <kernel@pengutronix.de>,
 Fabio Estevam <festevam@gmail.com>, linux-clk@vger.kernel.org,
 imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org
Subject: [PATCH] clk: imx31: Skip EMI enable if clock registration fails
Date: Sun, 29 Nov 2026 19:25:33 +0000
Message-ID: <179598034123.2.11447790855133926836.pattern-ext-122.19@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_113636_815351_D5F20ACC 
X-CRM114-Status: GOOD (  10.98  )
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
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

EMI gate registration can return an error pointer during early i.MX31
device-tree clock initialization. imx_check_clocks() logs the failure,
then _mx31_clocks_init() passes the error pointer to clk_prepare_enable().
clk_prepare() dereferences the pointer, which can fault before the
clock provider is published.

Check the EMI slot with IS_ERR() before enabling it. Keep the
registration error in the onecell table for provider lookups and retain
the boot-time enable reference when registration succeeds.

Statically traced both registration
paths and built clk-imx31.o with LLVM 19 using ARM imx_v6_v7_defconfig
with SMP disabled and i.MX31 enabled. git diff --check and checkpatch
passed. No runtime or hardware reproduction was performed.

Fixes: 95878cbed895 ("ARM i.MX31: implement clocks using common clock framework")
Signed-off-by: Jiawen Liu <liu1298662399@gmail.com>
---
 drivers/clk/imx/clk-imx31.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/clk/imx/clk-imx31.c b/drivers/clk/imx/clk-imx31.c
index 962eccac63cea..4511abc2bf7d8 100644
--- a/drivers/clk/imx/clk-imx31.c
+++ b/drivers/clk/imx/clk-imx31.c
@@ -115,7 +115,8 @@ static void __init _mx31_clocks_init(void __iomem *base, unsigned long fref)
 	imx_check_clocks(clk, ARRAY_SIZE(clk));
 
 	clk_set_parent(clk[csi], clk[upll]);
-	clk_prepare_enable(clk[emi_gate]);
+	if (!IS_ERR(clk[emi_gate]))
+		clk_prepare_enable(clk[emi_gate]);
 	clk_prepare_enable(clk[iim_gate]);
 	mx31_revision();
 	clk_disable_unprepare(clk[iim_gate]);
-- 
2.34.1


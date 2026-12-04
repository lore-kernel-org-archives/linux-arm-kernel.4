Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF5CE606A682
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 17:20:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Ees8/91C;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=g5hf1C2Q
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:In-Reply-To:References:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=3OuBKJJLnv7kGjXXLm+Cz2nK7nCE+EfplO0oRWFRmr0=; b=Ees8/91Cb0x7usH+gw0k9qR4zU
	Og+HB2MIv4kuBAC3YVtE2AYuKjo53dGJe03N18vZN89uX3/BE+SdEDj0XHRLRqj676MPs/3inDDB3
	1dPlzahlXnhX/K2p2EDohAYCA72lbSP9SCjL6gQaXZA+ynHrB2TwhtsJu8YWPmL3DWraicPZL3tFj
	shIBaJq2xsyZmYJq61uE2Y4egNTOhmEMqPbbaPxN5IdTFrlkJoe02SsXt53gRfx+B5TxilYrotD/F
	0Ql1KLwwj9xODLNNoTPVNtjQOEbUghYA6bFFxPtqAsGnTYF8Fiax1QS76i9BdKadyjunLELvruzZa
	NnUngUBw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZWxG-000000012zm-2Av5;
	Fri, 04 Dec 2026 17:20:18 +0000
Received: from mail-ed1-x531.google.com ([2a00:1450:4864:20::531])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZWx2-000000012we-1970
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 17:20:16 +0000
Received: by mail-ed1-x531.google.com with SMTP id 4fb4d7f45d1cf-6ba1e22ff4dso1492497a12.2
        for <linux-arm-kernel@lists.infradead.org>; Fri, 04 Dec 2026 09:20:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796404802; cv=none;
        d=google.com; s=arc-20260327;
        b=dogq7WpaJgF9XHSUntjA5ZEubQWY4h2BiQrFwODr2QRDx67ymMFqu/vYWBbRym6QKo
         3oTcTZLF94xXGAgemvGaLGPfl+dZ20VAnaK4bWsCreSjIiwjFWJBMsXsAlZ5Tz4G4TX/
         GWXhf4hDMMCguMvtnsWO5gk24WVODtDkFTSCx5BmcAAxb5KkTfWmZmq7xo2t2qstStpW
         eTv5m0EMJYvjmOhgNhBNlRe/zZ3834JtDeVCvgYR5vz100kn/d4yP/T5u9aDBrk0MtPg
         EfEoj3LwOb+oCuenZjD3Rog/c2T871qD50ZsFSinQdsL7yf+1tX4jvSvYwVceJF8ucCa
         CN1w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=3OuBKJJLnv7kGjXXLm+Cz2nK7nCE+EfplO0oRWFRmr0=;
        fh=+Sivv5ySoOcTnf7bHJWq7/Hg14775x8PCGa7Bnr4EF0=;
        b=d1tBbzbyagMmacp/SijEpd1mjBaqlKnKSs828EvI6neKh7dAl5AVPVITpa9wbQiW0a
         NK62GldxybkCvXyzluO5V5WQqpn9J+6HAPVyzb4qFisZvcJ2JUGbQ9cNmpUJyg7VEdV2
         VkgdwRwV0XEnxG1D8wUY+7j3ij1IRn02/EVwzNRcnY6dzSDTV4pcPpVnjhO2o6xI8Evt
         J6Tv/aIAIYfHvtlbMg6W4ladCAFD9ZKXh+yPU9GmWQUAino04BcRZ5Kkjnj0IOnN5fgZ
         lv7rPnrIteqEZOEEokqy6KAbace9nMVrn+VdTtO0SKEHVgb3mAqCkrGmY+3ZY2ehAjzk
         TMlA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796404802; x=1797009602; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3OuBKJJLnv7kGjXXLm+Cz2nK7nCE+EfplO0oRWFRmr0=;
        b=g5hf1C2QHblsHzV/b850n73R5BRDLFIiXyIAvJj0wkCTXnp0jSG7KniPXuD9ZBWIJP
         vJUyZnhqEFcwebN4LC6OnCVHLu1ZF5QwCVi4NNxsxZZq5oLdJ/bJ/nFqJVKCCASpOm9u
         PRMIx1EqnpKUzTwi5dYel/KOVvETZvEaK7bc8/3GwVl8/VySkD44592CzxuzK/2ZmTjP
         3AJOWxOi2DSZnqHeksQI/1Nr/ljczF9WkGC7Jb+2l8u3byn5KcTGtScNFf7EzzWOZGfp
         CMcv3zwpBzHGBOe0lALToDvoJ2umfpPjPW36a7JDfNEBOMiGeCcn9O9JnDKsbi1uFphC
         ZAMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796404802; x=1797009602;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=3OuBKJJLnv7kGjXXLm+Cz2nK7nCE+EfplO0oRWFRmr0=;
        b=Ub+vau87nMn3RAZBMDfGDIZKXScH/VjRLOqWr7cEYfQCBcIFYCvxIV+o1kyADx8PZO
         aCYHlv2QLPFW0Tc1ul5im7/cysGl61Hx7UcAXGbPg727xY5pB5f2L1srjHp1zOEhMf9b
         gUYXgWHhG2wWfF44+PGXb3/az0msIMbGI2rHbPmtIVtUvThTasoNEoUBLJHxc+pv+p4b
         ZdGgCi+SRS/L61Up6Su6a/zoYAHd5ls2yv352ihBChVRsueqrOjowkvzjI5hQHPy5bVT
         y9J/kV62Zl5UH4uQNboDFoHAfw9UKlRGCn1nllm+iE3RZ+DHEUZ0Kh1ix96+RnXlACUl
         WIBA==
X-Forwarded-Encrypted: i=1; AL+hErEkZaFqaaZiHnd+zbFsFhdnz+a+dkCSFFdXF4xvGAzryDnSsGxk0IjwqkgDhocnTLYefFTXJzuSSkdAH3xp+xVN@lists.infradead.org
X-Gm-Message-State: APuU4Z8+udNEmb+BjyOKNcBb0IaWZ6GJ6D+tTevgvVQE/scKwhS8gBzI
	6fX80cHAcIpoxpiBcMmxElDWdz5d30B/J8QcwvPTYdGtYFO9ixJv3po8e7HUPCcVzzsh1LpNspK
	/FxCCK7A6Ay8YyZtgNKkk41QqSED4sHRtgxVvbw541A==
X-Gm-Gg: AZFdTZdiIGs1qa5bUJivtc32RlqhmicriQF+mOTw9vR2YBf3MbWvJ/ezre0vEMtnnfi
	BefVrdNCC9bnYhQ5MyMsdiZgLeVJA1An5Szx8F2M3rlhMJKeXdNsbirWi0iys6clPsm9mKU5unA
	o9+bQSScy/dPf0lcTUx+JFJGGSlOJWi2cWrR506V08AOI4PxDrexi53W809Mkcp6Mm+adnQgCQp
	g6aytVi3wy17zEcKTwFLs5Uyh05xW7ZLtXLeGAMNA8PXXAWble4hTQCpTED+mJOOqXO9AZOoXvK
	TwzBnABFApspuBeyS2vzAVNdk3rOQtzxmjc0+nUaJ7IiQjD61oz23fzvYTVj2yPwn0YrPT9wC/W
	vKw9vW7cp4QGlISkyLVskuj9z0QjkMFR3ISN6IJwkCvRyY/Vqc1pPIHoo5y9k3NUDmfBRj4cW
X-Received: by 2002:a05:6402:5d2:b0:6bb:db98:d963 with SMTP id
 4fb4d7f45d1cf-6bcc135670emr1763122a12.7.1796404801861; Fri, 04 Dec 2026
 09:20:01 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <CGME20261203145336epcas5p15df887955fa75c8fa2d41fc0790703e2@epcas5p1.samsung.com>
 <20261203151046.1562399-1-raghav.s@samsung.com> <20261203151046.1562399-10-raghav.s@samsung.com>
In-Reply-To: <20261203151046.1562399-10-raghav.s@samsung.com>
From: Peter Griffin <peter.griffin@linaro.org>
Date: Fri, 4 Dec 2026 17:19:49 +0000
X-Gm-Features: Aa3M54qIf3opMFUC4rRDRHP3-Ml8ORH5OAmPCN9xbzyzS2Cg7yE2FM6VlA-Qf4I
Message-ID: <CADrjBPpt+LngE_8VKbHHeGuDi9wQB7tBBfVc7bbUHos=j8fh1w@mail.gmail.com>
Subject: Re: [PATCH v4 09/14] clk: samsung: exynos8855: add block hsi clock support
To: Raghav Sharma <raghav.s@samsung.com>
Cc: krzk@kernel.org, s.nawrocki@samsung.com, cw00.choi@samsung.com, 
	alim.akhtar@samsung.com, sboyd@kernel.org, bmasney+clk@redhat.com, 
	jbrunet+clk@baylibre.com, robh@kernel.org, conor+dt@kernel.org, 
	linux-samsung-soc@vger.kernel.org, linux-clk@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org, is.gandhi@samsung.com, ts.amit@samsung.com, 
	pokala.reddy@samsung.com
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_092011_533043_6A3E573D 
X-CRM114-Status: GOOD (  15.06  )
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
X-Spam-Status: No, score=-16.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Raghav,

On Thu, 3 Dec 2026 at 15:12, Raghav Sharma <raghav.s@samsung.com> wrote:
>
> Register compatible and cmu_info data to support clocks.
> CMU_HSI, this provides clocks for HSI
>
> Co-developed-by: Alim Akhtar <alim.akhtar@samsung.com>
> Signed-off-by: Alim Akhtar <alim.akhtar@samsung.com>
> Signed-off-by: Raghav Sharma <raghav.s@samsung.com>
> ---
[..]

> +static const struct samsung_gate_clock hsi_gate_clks[] __initconst = {
> +       GATE(CLK_GOUT_HSI_CMU_HSI_PCLK, "gout_hsi_cmu_hsi_pclk",
> +            "mout_clkcmu_hsi_noc_user",
> +            CLK_CON_GAT_BLK_HSI_UID_CMU_HSI_IPCLKPORT_PCLK,
> +            21, 0, 0),

This patch doesn't seem to follow consistent name mangling. The above
gate looks consistent with gs101,  in that "ipclkport" was dropped
from CLK_GOUT_HSI_CMU_HSI_PCLK and gout_hsi_cmu_hsi_pclk.

> +       GATE(CLK_GOUT_HSI_SYSREG_HSI_PCLK, "gout_hsi_sysreg_hsi_pclk",
> +            "mout_clkcmu_hsi_noc_user",
> +            CLK_CON_GAT_BLK_HSI_UID_SYSREG_HSI_IPCLKPORT_PCLK,
> +            21, 0, 0),
> +       GATE(CLK_GOUT_HSI_UFS_EMBD_ACLK_HSI, "gout_ufs_embd_aclk_hsi",
> +            "mout_clkcmu_hsi_noc_user",
> +            CLK_CON_GAT_BLK_HSI_UID_UFS_EMBD_IPCLKPORT_I_ACLK,
> +            21, 0, 0),
> +       GATE(CLK_GOUT_HSI_D_TZPC_HSI_IPCLKPORT_PCLK,
> +            "gout_hsi_d_tzpc_hsi_ipclkport_pclk",
> +            "mout_clkcmu_hsi_noc_user",
> +            CLK_CON_GAT_BLK_HSI_UID_D_TZPC_HSI_IPCLKPORT_PCLK,
> +            21, 0, 0),

However, "ipclkport" is present here and in many of the other gates.
Can you please make the name mangling consistent throughout the
driver?

I prefer following gs101 and drop ipclkport part (leaving it only for
the register offset macro).

Thanks,

Peter.

> +       GATE(CLK_GOUT_HSI_ECU_HSI_IPCLKPORT_PCLK, "gout_hsi_ecu_hsi_ipclkport_pclk",
> +            "mout_clkcmu_hsi_noc_user",
> +            CLK_CON_GAT_BLK_HSI_UID_ECU_HSI_IPCLKPORT_PCLK,
> +            21, 0, 0),
> +       GATE(CLK_GOUT_HSI_GPIO_HSI_UFS_IPCLKPORT_PCLK,
> +            "gout_hsi_gpio_hsi_ufs_ipclkport_pclk",
> +            "mout_clkcmu_hsi_noc_user",
> +            CLK_CON_GAT_BLK_HSI_UID_GPIO_HSI_UFS_IPCLKPORT_PCLK,
> +            21, 0, 0),
> +       GATE(CLK_GOUT_HSI_PPMU_D_HSI_IPCLKPORT_ACLK,
> +            "gout_hsi_ppmu_d_hsi_ipclkport_aclk",
> +            "mout_clkcmu_hsi_noc_user",
> +            CLK_CON_GAT_BLK_HSI_UID_PPMU_D_HSI_IPCLKPORT_ACLK,
> +            21, 0, 0),
> +       GATE(CLK_GOUT_HSI_PPMU_D_HSI_IPCLKPORT_PCLK,
> +            "gout_hsi_ppmu_d_hsi_ipclkport_pclk",
> +            "mout_clkcmu_hsi_noc_user",
> +            CLK_CON_GAT_BLK_HSI_UID_PPMU_D_HSI_IPCLKPORT_PCLK,
> +            21, 0, 0),
> +       GATE(CLK_GOUT_HSI_S2MPU_S0_HSI_IPCLKPORT_CLK,
> +            "gout_hsi_s2mpu_s0_hsi_ipclkport_clk",
> +            "mout_clkcmu_hsi_noc_user",
> +            CLK_CON_GAT_BLK_HSI_UID_S2MPU_S0_HSI_IPCLKPORT_CLK,
> +            21, 0, 0),
> +       GATE(CLK_GOUT_HSI_S2MPU_S0_PMMU0_HSI_IPCLKPORT_CLK,
> +            "gout_hsi_s2mpu_s0_pmmu0_hsi_ipclkport_clk",
> +            "mout_clkcmu_hsi_noc_user",
> +            CLK_CON_GAT_BLK_HSI_UID_S2MPU_S0_PMMU0_HSI_IPCLKPORT_CLK,
> +            21, 0, 0),
> +       GATE(CLK_GOUT_HSI_S2PC_HSI_IPCLKPORT_PCLK, "gout_hsi_s2pc_hsi_ipclkport_pclk",
> +            "mout_clkcmu_hsi_noc_user",
> +            CLK_CON_GAT_BLK_HSI_UID_S2PC_HSI_IPCLKPORT_PCLK,
> +            21, 0, 0),
> +       GATE(CLK_GOUT_HSI_SPC_HSI_IPCLKPORT_PCLK, "gout_hsi_spc_hsi_ipclkport_pclk",
> +            "mout_clkcmu_hsi_noc_user",
> +            CLK_CON_GAT_BLK_HSI_UID_SPC_HSI_IPCLKPORT_PCLK,
> +            21, 0, 0),
> +       GATE(CLK_GOUT_HSI_UFS_EMBD_IPCLKPORT_I_FMP_CLK,
> +            "gout_hsi_ufs_embd_ipclkport_i_fmp_clk",
> +            "mout_clkcmu_hsi_noc_user",
> +            CLK_CON_GAT_BLK_HSI_UID_UFS_EMBD_IPCLKPORT_I_FMP_CLK,
> +            21, 0, 0),
> +       GATE(CLK_GOUT_HSI_UFS_EMBD_UNIPRO_HSI, "gout_ufs_embd_unipro_hsi",
> +            "mout_clkcmu_hsi_ufs_embd_user",
> +            CLK_CON_GAT_BLK_HSI_UID_UFS_EMBD_IPCLKPORT_I_CLK_UNIPRO,
> +            21, 0, 0),
> +};
> +
> +static const struct samsung_cmu_info hsi_cmu_info __initconst = {
> +       .mux_clks               = hsi_mux_clks,
> +       .nr_mux_clks            = ARRAY_SIZE(hsi_mux_clks),
> +       .gate_clks              = hsi_gate_clks,
> +       .nr_gate_clks           = ARRAY_SIZE(hsi_gate_clks),
> +       .nr_clk_ids             = CLKS_NR_HSI,
> +       .clk_regs               = hsi_clk_regs,
> +       .nr_clk_regs            = ARRAY_SIZE(hsi_clk_regs),
> +       .sysreg_clk_regs        = dcrg_memclk_sysreg,
> +       .nr_sysreg_clk_regs     = ARRAY_SIZE(dcrg_memclk_sysreg),
> +       .clk_name               = "bus",
> +       .auto_clock_gate        = true,
> +       .gate_dbg_offset        = EXYNOS8855_HSI_GATE_DBG_OFFSET,
> +       .option_offset          = CMU_HSI_CONTROLLER_OPTION0_CMU_CTRL,
> +       .drcg_offset            = EXYNOS8855_DRCG_EN_OFFSET,
> +       .memclk_offset          = EXYNOS8855_MEMCLK_OFFSET,
> +};
> +
>  static int __init exynos8855_cmu_probe(struct platform_device *pdev)
>  {
>         const struct samsung_cmu_info *info;
> @@ -2344,6 +2516,9 @@ static int __init exynos8855_cmu_probe(struct platform_device *pdev)
>
>  static const struct of_device_id exynos8855_cmu_of_match[] = {
>         {
> +               .compatible = "samsung,exynos8855-cmu-hsi",
> +               .data = &hsi_cmu_info,
> +       }, {
>                 .compatible = "samsung,exynos8855-cmu-peric",
>                 .data = &peric_cmu_info
>         }, {
> --
> 2.34.1
>


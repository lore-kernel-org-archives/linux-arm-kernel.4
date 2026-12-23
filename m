Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3961C606A336
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 10:19:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2yXRKJpU;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LFZG3sCU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:Message-ID:
	Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=B+lmamW/Tckl0Fel9uf2L28ZlXTEw/MHqeVY7T9luPk=; b=2yXRKJpUQT7wBXEwxBuMM4T7ap
	/P4nvUMWLgusNQgK3Wtn7NB3a5RsE8nQYqJXJb4mFttVUfbKVdFrnhNx5mVqhxUDhPjVjBdmMwNgX
	tK99iVJ1Rwvv2K9zhERnpCGH7gnsruKsa51/F306sfec+ZlLfozogWBO+EM3EmMDp5p6cBKQwDWZd
	heS9zt4keHx61LiHUuFIqEtWmhfwy9zIf0Yp/DJiohgN3MYPs4kJ9mgY+q0aVyP834nM5vXAn+uDw
	zPgjTnp6RR3i+hVU/S5iSQwrxoYSzvdCKToBxUnUTDG2ssUeaLL/xwXtx6L1FhhZImYFMfPJttAkM
	tFEF9MYQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgJQz-0000000Cxga-1JKx;
	Wed, 23 Dec 2026 10:19:01 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgJQx-0000000Cxfs-3KMW;
	Wed, 23 Dec 2026 10:19:00 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 276F7605DD;
	Wed, 23 Dec 2026 10:18:59 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 82EC51F000DE;
	Wed, 23 Dec 2026 10:18:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798021138;
	bh=B+lmamW/Tckl0Fel9uf2L28ZlXTEw/MHqeVY7T9luPk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=LFZG3sCUh0nrYYHsRpnrG0NpCW/Sf7O+W8jfUE+uupILt70JjCm/qX4ubLpdipQdh
	 Bv54QwVkcWbvbXBT1QkICgQPcjIHGehB2A3U55wlGOSR6MPUEAfi99Zpo9+Xafrc/h
	 Tq6QudQxfYl4U/VLzmcoae6/dYGXvlgasQGACEbotEYDouE4BI4WmOPQjzozrw8MQB
	 tSgCgJTiAcEBFD+XrUzbQbLB2xgseKKU6RnRdoUaAORN1BNbj++hf1gnMWRCM4oIkX
	 E79jaFmg9H/3m4c9nGDKSbeAdmxbzW7UFxQAa6w5o6zWvcnLOR+MFzJe4Vtc4e4slX
	 +PDSxRGltmpOw==
Date: Wed, 23 Dec 2026 15:48:47 +0530
From: Manivannan Sadhasivam <mani@kernel.org>
To: David Virag <virag.david003@gmail.com>
Cc: Vinod Koul <vkoul@kernel.org>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Marek Szyprowski <m.szyprowski@samsung.com>, Sylwester Nawrocki <s.nawrocki@samsung.com>, 
	Peter Griffin <peter.griffin@linaro.org>, Alim Akhtar <alim.akhtar@samsung.com>, 
	Krzysztof Kozlowski <krzk@kernel.org>, Umer Uddin <umer.uddin@mentallysanemainliners.org>, 
	linux-phy@lists.infradead.org, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org, phone-devel@vger.kernel.org, 
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, Paul Menzel <pmenzel@molgen.mpg.de>
Subject: Re: [PATCH v4 2/2] phy: exynos5-usbdrd: support Exynos7885 USB PHY
Message-ID: <ayueoyAUjCIiJjFq@debian>
References: <20261217-linux-phy-next-7885_usb_phy-v4-0-ffd69bd78024@gmail.com>
 <20261217-linux-phy-next-7885_usb_phy-v4-2-ffd69bd78024@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261217-linux-phy-next-7885_usb_phy-v4-2-ffd69bd78024@gmail.com>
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
X-Spam-Status: No, score=-17.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 17, 2026 at 02:30:33AM +0100, David Virag wrote:
> The Exynos7885 SoC has an Exynos USB PHY that theoretically supports
> USB3 SuperSpeed, but all known devices using it only have USB2 and the
> vendor driver has USB3 function stubbed out, so we'll only support USB2.
> 
> Apart from this mysterious USB3 capability, it's the closest to Exynos850
> out of those supported. Unlike other SoCs though, this one doesn't set
> the reference clock by default, so we have to set it manually.
> For this, create a set_ref_clk_rate property in drvdata that can be set
> to a predefined value to set the clockrate to.
> 

Reword the commit message in imperative tone, please.

> Co-developed-by: Umer Uddin <umer.uddin@mentallysanemainliners.org>
> Signed-off-by: Umer Uddin <umer.uddin@mentallysanemainliners.org>
> Signed-off-by: David Virag <virag.david003@gmail.com>
> Tested-by: Umer Uddin <umer.uddin@mentallysanemainliners.org>
> Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
> Tested-by: Paul Menzel <pmenzel@molgen.mpg.de>
> ---
> Changes in v2:
>  - Use unsigned long for set_ref_clk_rate
>  - (from Umer Uddin:) Error-check clk_set_rate, and fail if returns an
>    error.
>  - Add Umer Uddin's Co-developed-by: tag for his improvement.
> 
> Changes in v3:
>  - Add Tested-by and Acked-by tags
> 
> Changes in v4:
>  - Rebase on, and fix compatibility with current linux-phy next tree,
>    and fix typo in commit message as suggested by Paul Menzel
>  - Add Tested-by tag
> ---
>  drivers/phy/samsung/phy-exynos5-usbdrd.c    | 27 +++++++++++++++++++++++++++
>  include/linux/soc/samsung/exynos-regs-pmu.h |  3 +++
>  2 files changed, 30 insertions(+)
> 
> diff --git a/drivers/phy/samsung/phy-exynos5-usbdrd.c b/drivers/phy/samsung/phy-exynos5-usbdrd.c
> index 8718e8f01e46..1b6c3e4cac0e 100644
> --- a/drivers/phy/samsung/phy-exynos5-usbdrd.c
> +++ b/drivers/phy/samsung/phy-exynos5-usbdrd.c
> @@ -484,6 +484,7 @@ struct exynos5_usbdrd_phy_drvdata {
>  	int n_clks;
>  	const char * const *core_clk_names;
>  	int n_core_clks;
> +	unsigned long set_ref_clk_rate;

This should be reworded to 'ref_clk_rate'.

With these changes incorporated,

Reviewed-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>

- Mani

-- 
மணிவண்ணன் சதாசிவம்


Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94006606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 13:56:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=TA+7malb;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E7BRsQKa
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=3VzO8Un3SZGsdrYQnhnZW2Nk4ExUIYRq7Q06hh6q+co=; b=TA+7malb2XuY++
	zg0MUeJDx9R81sXcmQFGMyVmHvgBYZ67y4CMN20sSaXZuCGavStNM8Jns7GIfsrGym1cjtd6DHWAC
	zKcl60I5Eg874yoJ2TAqyidgglILCCC1JSIcfin8tegoAKrY2834tyE/rkQph66Oe6/luzc3yGSB/
	cDhZoKJglNz4vU2KVmzwjN6SIDmkqQZ2aIRCQB+8ibPAzLzt2ngY/ptQPg3ABdPxtnuXE6ImnUCG8
	DjXr5AZMX663Ce843+5TJ7H3vWdnWPpS3iNlgSTng18Aiql5IwmKFwFdRKRy9fiRj20BMzFtk5BpG
	48keHZKtgiRygU9sblNA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYOL7-00000008Kii-0TmH;
	Tue, 01 Dec 2026 13:56:13 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYOL2-00000008Khs-1shB
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 13:56:08 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D2582440A1;
	Tue,  1 Dec 2026 13:56:07 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 400571F0092C;
	Tue,  1 Dec 2026 13:56:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796133367;
	bh=3VzO8Un3SZGsdrYQnhnZW2Nk4ExUIYRq7Q06hh6q+co=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=E7BRsQKaK5ii2nj0Q1QpwU/4zEw600P5XrVvzMZ2IPYv2Eg7zPBlk2/njGmOozP+l
	 j9AG/XmvNoW/Wyn6OthNs6CKjwrSJMQhCGNddYfbtMcqO/OkvtoBsRoQQ8KkITyuHP
	 PoeK02eme8CX2FU8L4u/Qkpbsg9AtzGPwRNGUwW7xPL592qnhrbsfi5mKFtpAHjSfn
	 /Mkkkt0UHFcc/4VV7sjqVnAnM/4E+i+deWcHdphhzAja6/jG4BHfxuK2yUeQmGnb9y
	 4ad2UhG7CszM1QttMy67YsjE6T+CAxXwv0/fs6SmFm3QfDcvbpEhpCgELmcDaY+ho1
	 3oW0xvJ56H9GA==
Message-ID: <38c28f74-9653-46b1-944f-6ae5dfb6f51e@kernel.org>
Date: Tue, 1 Dec 2026 13:56:05 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] nvmem: imx-ocotp: Propagate clock setup errors from probe
To: Jiawen Liu <liu1298662399@gmail.com>,
 Srinivas Kandagatla <srini@kernel.org>, Frank Li <Frank.Li@nxp.com>,
 Sascha Hauer <s.hauer@pengutronix.de>
Cc: Pengutronix Kernel Team <kernel@pengutronix.de>,
 Fabio Estevam <festevam@gmail.com>, imx@lists.linux.dev,
 linux-arm-kernel@lists.infradead.org
References: <179598034049.2.7027133837868788777.pattern-ext-112.17@gmail.com>
From: Srinivas Kandagatla <srini@kernel.org>
Content-Language: en-US
In-Reply-To: <179598034049.2.7027133837868788777.pattern-ext-112.17@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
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
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 11/29/26 7:25 PM, Jiawen Liu wrote:
> imx_ocotp_probe() ignores the return value of clk_prepare_enable().
> On i.MX6SL, preparing the OCOTP clock can propagate a PLL2 lock timeout
> if PLL2 is selected and the shared clock chain is unprepared. The clock
> provider can still publish the OCOTP gate if registration of the critical
> MMDC IPG gate fails to prepare that chain.
> 
> Probe then accesses the OCOTP registers without acquiring the clock,
> attempts an unmatched clk_disable_unprepare(), and can report success
> if NVMEM registration succeeds.
> 
> Return the original clock error before clearing the OCOTP status or
> registering NVMEM. On success, release the clock after clearing the
> status, before registering NVMEM.
> 
> Verified the probe and devres paths
> by source inspection, ran git diff --check and checkpatch.pl, and built
> imx-ocotp.o with Clang 19 using the ARM imx_v6_v7_defconfig.
> Runtime and hardware reproduction were not performed.
> 
> Fixes: c33c585f1b3a ("nvmem: imx-ocotp: reset error status on probe")
CC stable missing.

--srini
> Signed-off-by: Jiawen Liu <liu1298662399@gmail.com>
> ---
>  drivers/nvmem/imx-ocotp.c | 6 +++++-
>  1 file changed, 5 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/nvmem/imx-ocotp.c b/drivers/nvmem/imx-ocotp.c
> index 55e07fd919a21..ecc085bb39e31 100644
> --- a/drivers/nvmem/imx-ocotp.c
> +++ b/drivers/nvmem/imx-ocotp.c
> @@ -598,6 +598,7 @@ static int imx_ocotp_probe(struct platform_device *pdev)
>  	struct device *dev = &pdev->dev;
>  	struct ocotp_priv *priv;
>  	struct nvmem_device *nvmem;
> +	int ret;
>  
>  	priv = devm_kzalloc_obj(dev, *priv);
>  	if (!priv)
> @@ -622,7 +623,10 @@ static int imx_ocotp_probe(struct platform_device *pdev)
>  
>  	priv->config = &imx_ocotp_nvmem_config;
>  
> -	clk_prepare_enable(priv->clk);
> +	ret = clk_prepare_enable(priv->clk);
> +	if (ret)
> +		return ret;
> +
>  	imx_ocotp_clr_err_if_set(priv);
>  	clk_disable_unprepare(priv->clk);
>  



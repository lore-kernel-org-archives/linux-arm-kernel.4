Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71448606A322
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 18:56:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ATIMuLT3;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=O0JN+IIW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=7nFi4UpQARg7EDR+zoF8ssuBn4GgQXDmhLMOjfwazBI=; b=ATIMuLT3NkSIZV
	V9g84gMKLsn1BHMSPzJs4eaYb/q4AsdLOxaBhOqNTwUmqvZrky/V6sF6VZNule0ONaDwPpbOw5awW
	i9tMPATX8mqqRchPUF4i3el47x5a4ceIaznIO9zypA7YDih1jB+F53vsqxV7beKQ5atQ5bM/4B8Nu
	COl79+F/gNBUJ+Nv1M+OYOihUsmsAJFPMsUXajWhgobXLllSdc749RUrYR7LBIhIBn6t6mQh/R4TX
	3XzdLFV6YZHfI5WdKMaIqKU2b+s+PMzA40ebFQorIHHC7wOiscamnGHUMjSMXyRX4BRhw7gZBE7EA
	WFDdYEJRoCal9wbPcjGQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYpVQ-0000000CacV-1q33;
	Wed, 02 Dec 2026 18:56:40 +0000
Received: from smtpout-02.galae.net ([185.246.84.56])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYpVO-0000000Cabj-1mI3
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 18:56:39 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id B7E7D1A18EB;
	Wed,  2 Dec 2026 18:56:35 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 848B86075F;
	Wed,  2 Dec 2026 18:56:35 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id E0FBC11EA1D65;
	Wed, 02 Dec 2026 19:56:23 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796237790; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=7nFi4UpQARg7EDR+zoF8ssuBn4GgQXDmhLMOjfwazBI=;
	b=O0JN+IIW/YaomHn8cn3lut74WILm95hSOGrj4CijMNKKndV4qUcBD+rMIPB4ljqXKApPdK
	IDplleWg+06C31fXHR+6oUbmlRS8CrXkdtwGcYcEwZYJNK9SzHUmBV9oP6oeRkBN6Z52M+
	UAsB0J80KPpT6QpIDQluXtcRp5HYUHOFYwl1Kjp7FSJPEsEFJDSEInUMOsokWZm40LB79T
	DSvuTqm7uh994HWGkxzNDn6kiee4H3JQiXzLU1CZ2+LZmli+LqsOvbh+1cEzSADbRAcJmf
	4/1MuCYj3R6YDT5i/3MSgrctjziAZENN8utO/jr+PHU8upJKfB3DyQsm8Sxf8A==
Message-ID: <51b51d0f-ecc2-4364-b071-99d61f4ece97@bootlin.com>
Date: Wed, 2 Dec 2026 19:56:22 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net] net: stmmac: rk: Fix clock reference leak on probe
 failure
To: Wanhui Fu <fuwh1120@163.com>, heiko@sntech.de, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, mcoquelin.stm32@gmail.com, alexandre.torgue@foss.st.com,
 david.wu@rock-chips.com
Cc: linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org,
 netdev@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com
References: <20261201082932.3199297-1-fuwh1120@163.com>
From: Maxime Chevallier <maxime.chevallier@bootlin.com>
Content-Language: en-US
In-Reply-To: <20261201082932.3199297-1-fuwh1120@163.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_105638_601439_D2530630 
X-CRM114-Status: GOOD (  16.72  )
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
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

On 12/1/26 09:29, Wanhui Fu wrote:
> rk_gmac_clk_init() acquires a clock reference using of_clk_get().
> If the subsequent platform init callback fails, stmmac_dvr_probe()
> returns without calling rk_gmac_exit(), leaking the clock reference.
> 
> Fix this by using devm_get_clk_from_child() and removing the
> explicit clk_put() from rk_gmac_exit().
> 
> Found it by self-developed static analysis tool and compile-test
> passed.
> 
> Fixes: fecd4d7eef8b ("net: stmmac: dwmac-rk: Add integrated PHY support")
> Signed-off-by: Wanhui Fu <fuwh1120@163.com>

This should go to net-next, it's not a regression and only happens in
the failure path, likely not easy to hit in real life.

Please repost,

Maxime

pw-bot: cr

> ---
>  drivers/net/ethernet/stmicro/stmmac/dwmac-rk.c | 7 ++-----
>  1 file changed, 2 insertions(+), 5 deletions(-)
> 
> diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-rk.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-rk.c
> index a37df5767d84..82aed5df1eb5 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/dwmac-rk.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-rk.c
> @@ -1168,7 +1168,8 @@ static int rk_gmac_clk_init(struct plat_stmmacenet_data *plat)
>  	}
>  
>  	if (plat->phy_node && bsp_priv->integrated_phy) {
> -		bsp_priv->clk_phy = of_clk_get(plat->phy_node, 0);
> +		bsp_priv->clk_phy = devm_get_clk_from_child(dev,
> +							    plat->phy_node, NULL);
>  		ret = PTR_ERR_OR_ZERO(bsp_priv->clk_phy);
>  		if (ret)
>  			return dev_err_probe(dev, ret, "Cannot get PHY clock\n");
> @@ -1637,14 +1638,10 @@ static int rk_gmac_init(struct device *dev, void *bsp_priv)
>  
>  static void rk_gmac_exit(struct device *dev, void *bsp_priv_)
>  {
> -	struct stmmac_priv *priv = netdev_priv(dev_get_drvdata(dev));
>  	struct rk_priv_data *bsp_priv = bsp_priv_;
>  
>  	rk_gmac_powerdown(bsp_priv);
>  
> -	if (priv->plat->phy_node && bsp_priv->integrated_phy)
> -		clk_put(bsp_priv->clk_phy);
> -
>  	reset_control_put(bsp_priv->phy_reset);
>  }
>  



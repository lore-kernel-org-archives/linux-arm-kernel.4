Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0CF2606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 11:04:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=BZvmCR3a;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=CQLlX8lt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=3X0c9QPFhVxyUIDQYgP/p9HAXzxeZgp6qWnVfpQvvmM=; b=BZvmCR3aLThqws
	XreYvV/97SgYTv+3MQlQBY/fNSfil4F47epP2O9gzslARvoWo63ID6qhfgrzihqlJ+ZDiQZUPyaJq
	25HoN+5ogOWUqY1rp2ufHxtLhzGpwaQBDvPS1Wwehl0NBaLveUdo+g3i4skhXOK3gQtZKEeHZjiPj
	fl4Kvb1YHZMacuJZucG6cTs8yaEZz7sv4VK04WUlw21m0Bl/niNUWhTsd6M8FY7DvnS0GzWVo/89n
	CCxk79KBJJq/U5jSkkPaX0BS2WP+PMGkiIDkTDSRyV/YG+1zffl+qmqZoK989B+Kdy/kuHGblktrA
	UOAQT+ZywnLMKP7YYl1Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbyPn-00000000WLW-1xj4;
	Fri, 11 Dec 2026 11:03:51 +0000
Received: from smtpout-04.galae.net ([185.171.202.116])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbyPl-00000000WKh-1R7q
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 11:03:51 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id E5B55C2AC79;
	Fri, 11 Dec 2026 11:04:01 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 00C4160223;
	Fri, 11 Dec 2026 11:03:47 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 1648111ED1046;
	Fri, 11 Dec 2026 12:03:36 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796987021; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=3X0c9QPFhVxyUIDQYgP/p9HAXzxeZgp6qWnVfpQvvmM=;
	b=CQLlX8ltedC01k275oNllSb8TMofudnBEWLC8BAk3uUSFGqamCs22dw8FQVKpecdsimK6z
	4i5SShMGbNtlsdvAgjZjdbRA+Vr0+Gt8gmhkcDv9mtRp+yc/uCrrh1Zl3fpZvqtkRAnFMg
	Cgg87VRKUCPvVZW4yCQ4u9R0twIOIhm+q/dskRZcEUN/LiIRRUSgr74gw+j9Ssa01qbhRY
	2XFNxsEckwB/L1zanKUA0cFuCUah/SsBCKfDoMOe2vQWywFYL7IwUKa3Zb6wBOnfrNmV73
	+/u9onj03t23RBXOkaY3jNwYAL/YSF38cPoJajks1DmZOV/Nu5um2auzRq1WWA==
Message-ID: <03a1d1e8-374b-4ba1-97e8-29c01f9024c7@bootlin.com>
Date: Fri, 11 Dec 2026 12:03:36 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net] net: stmmac: dwmac-tegra: Disable clocks if reset
 deassert fails in resume
To: shyckless@gmail.com, edumazet@kernel.org, andrew+netdev@lunn.ch,
 p.zabel@pengutronix.de, pabeni@redhat.com, mcoquelin.stm32@gmail.com,
 kuba@kernel.org, jonathanh@nvidia.com, thierry.reding@kernel.org,
 davem@davemloft.net, alexandre.torgue@foss.st.com
Cc: linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
 linux-tegra@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com,
 james.hilliard1@gmail.com, netdev@vger.kernel.org
References: <20261210-dwmac-tegra-v1-1-59cafddab58b@gmail.com>
From: Maxime Chevallier <maxime.chevallier@bootlin.com>
Content-Language: en-US
In-Reply-To: <20261210-dwmac-tegra-v1-1-59cafddab58b@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_030349_527832_19279382 
X-CRM114-Status: GOOD (  21.98  )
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
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

On 12/10/26 15:14, Suyuan Wang via B4 Relay wrote:
> From: Suyuan Wang <stevewong@hust.edu.cn>
> 
> tegra_mgbe_resume() enables the MGBE clocks first and then deasserts
> the MAC reset. If reset_control_deassert() fails, the function returns
> without disabling the clocks again:
> 
> 	err = reset_control_deassert(mgbe->rst_mac);
> 	if (err < 0)
> 		return err;
> 
> The later error paths in the same function (the TX lane timeout and a
> failed stmmac_resume()) already call clk_bulk_disable_unprepare(), so
> the clocks stay enabled only on this one path.
> 
> Disable the clocks on this error path too.
> 
> Found with a static analysis tool and checked by hand.
> 
> Fixes: d8ca113724e7 ("net: stmmac: tegra: Add MGBE support")
> Cc: stable@vger.kernel.org
> Co-developed-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
> Signed-off-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
> Signed-off-by: Suyuan Wang <stevewong@hust.edu.cn>
> ---
> The same reset-deassert cleanup is part of a larger change in James
> Hilliard's stmmac series, which is deferred in net-next:
> https://lore.kernel.org/all/20260927-submit-stmmac-reset-fixes-v1-v5-13-feec6c14dd06@gmail.com/
> 
> This patch sends just this cleanup separately for net.
> 
> Compile tested on arm64 (W=1). I don't have the hardware.

Thanks for the patch

This isn't a bug that's been seen, reproduced or reported, this needs
to go to net-next then.

Thanks,

Maxime

> ---
>  drivers/net/ethernet/stmicro/stmmac/dwmac-tegra.c | 4 +++-
>  1 file changed, 3 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-tegra.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-tegra.c
> index f786b6ce4480..102faa960d0c 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/dwmac-tegra.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-tegra.c
> @@ -79,8 +79,10 @@ static int __maybe_unused tegra_mgbe_resume(struct device *dev)
>  		return err;
>  
>  	err = reset_control_deassert(mgbe->rst_mac);
> -	if (err < 0)
> +	if (err < 0) {
> +		clk_bulk_disable_unprepare(ARRAY_SIZE(mgbe_clks), mgbe->clks);
>  		return err;
> +	}
>  
>  	/* Enable common interrupt at wrapper level */
>  	writel(MAC_SBD_INTR, mgbe->regs + MGBE_WRAP_COMMON_INTR_ENABLE);



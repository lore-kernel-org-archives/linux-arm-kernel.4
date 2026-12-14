Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49EBB606A32E
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 14:36:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=39eQCjoN;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dwb2r2zJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Message-ID:Date
	:Cc:To:From:Subject:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=yU7RMYdTkxdj6vxQC6md1ZZrV7FJjmNC5jXM5sWkcAU=; b=39eQCjoNsPEas2Its+SDnq6ewG
	xF2t+e5xQAqG2xrktmPpEwAxEzVKOv67jRqcWqK7A/jagcbiCFrb/J6btRA9ncqbS5zRYOoBG+rzj
	Nv6bErZ3Jl7NSlGr3g7ey83GvI2Rsrc5Lq+0IvNOOEl1K/k8fMtP31rQ5Vbxd2XH2NkFKGVM6qs8q
	HLlMuIIiNACsrAbsfXsvN5F2aTcd5S2UZIXp+rh12mQj8PEKJ/dqSCBZWzAyb4aB8h12+GPldbEYt
	XSfhpIQKapuFBOUzQdonfd5MixPqoj+RJ9tc47LRhYvxmi0lFtFfsL1sQ0b0klOIVEfpHx4c7PYlK
	ei6Z9OSw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd7A2-00000007qX1-1bVA;
	Mon, 14 Dec 2026 14:36:18 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd7A0-00000007qW7-2BvW
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 14:36:16 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id F175E621B2;
	Mon, 14 Dec 2026 14:36:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B4FA31F00936;
	Mon, 14 Dec 2026 14:36:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797258975;
	bh=yU7RMYdTkxdj6vxQC6md1ZZrV7FJjmNC5jXM5sWkcAU=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=dwb2r2zJ5U5anvF4YXjOGuzYEm90DxC4t8GKNZpOlZ3p0U4JUo6bgg4P/+Eipblm6
	 SAaHhMYkLKbhxOyVNp4JdDG5m0gLTyeC1U6IAJX8CW2xksQjeo+B8gxyI7Azxw1IqI
	 4B7YKx4FBo1cFY4dAkAG4JZiR68uQtsuI1DIFY/tPdY5vI7ayAOtNxapaS/WJzw2FK
	 chqyG8rIq116OZAHnS0rEMZskGstavyH98XhO4LtCUysRtCF8pLOpPCcKRXVf6+PxW
	 XbO92qwDtcS8Q4aEkhq/j0pWrWecz0sQa+SVtXPKqAUv+oCZrN5U+qln8jRlGePie5
	 FSmeh1QxEaOWQ==
Subject: Re: [PATCH net] net: stmmac: dwmac-tegra: Disable clocks if reset
 deassert fails in resume
From: netdev-bot+sashiko@kernel.org
To: shyckless@gmail.com
Cc: maxime.chevallier@bootlin.com, edumazet@kernel.org, andrew+netdev@lunn.ch,
 p.zabel@pengutronix.de, pabeni@redhat.com, mcoquelin.stm32@gmail.com,
 kuba@kernel.org, jonathanh@nvidia.com, thierry.reding@kernel.org,
 davem@davemloft.net, alexandre.torgue@foss.st.com,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
 linux-tegra@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com,
 james.hilliard1@gmail.com, netdev@vger.kernel.org
Date: Mon, 14 Dec 2026 14:36:14 +0000
Message-ID: <179725897422.3136.14641696732595368036@kernel.org>
In-Reply-To: <20261210-dwmac-tegra-v1-1-59cafddab58b@gmail.com>
References: <20261210-dwmac-tegra-v1-1-59cafddab58b@gmail.com>
X-sashiko-severity: Medium
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The patch adds clk_bulk_disable_unprepare() to the
  reset_control_deassert() failure path of tegra_mgbe_resume()…

--

net: stmmac: dwmac-tegra: Disable clocks if reset deassert fails in resume

This patch adds a clk_bulk_disable_unprepare() call to the error path in
tegra_mgbe_resume() that runs when reset_control_deassert() fails. It
follows the cleanup already done on the TX lane timeout and
stmmac_resume() failure paths.

> diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-tegra.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-tegra.c
> index f786b6ce4480a..102faa960d0ca 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/dwmac-tegra.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-tegra.c
> @@ -79,8 +79,10 @@ static int __maybe_unused tegra_mgbe_resume(struct device *dev)
>  		return err;
>  
>  	err = reset_control_deassert(mgbe->rst_mac);
> -	if (err < 0)
> +	if (err < 0) {
> +		clk_bulk_disable_unprepare(ARRAY_SIZE(mgbe_clks), mgbe->clks);

[Severity: Medium]
Can this cause the MGBE clocks to be disabled twice?

If the resume callback fails, device_resume() in drivers/base/power/main.c
has already cleared dev->power.is_suspended. It logs the error, and the
device stays bound and is treated as resumed. Nothing in the driver
records that the clocks are now off.

On the next system suspend, tegra_mgbe_suspend() disables the clocks
again without checking their state:

tegra_mgbe_suspend() {
	err = stmmac_suspend(dev);
	if (err)
		return err;

	clk_bulk_disable_unprepare(ARRAY_SIZE(mgbe_clks), mgbe->clks);
	...
}

tegra_mgbe_remove() does the same on unbind:

tegra_mgbe_remove() {
	clk_bulk_disable_unprepare(ARRAY_SIZE(mgbe_clks), mgbe->clks);

	stmmac_pltfr_remove(pdev);
}

Before this patch, a failed deassert left the enable and prepare counts
at 1. The next suspend or remove() brought them back to 0, so the counts
stayed balanced.

With this patch, the error path already drops the counts to 0. The later
suspend or remove() would then hit these warnings in drivers/clk/clk.c
for every entry in mgbe_clks:

clk_core_disable():
	if (WARN(core->enable_count == 0, "%s already disabled\n", core->name))
		return;

clk_core_unprepare():
	if (WARN(core->prepare_count == 0, "%s already unprepared\n", core->name))
		return;

netif_running() is also still true at that point. So the next
tegra_mgbe_suspend()->stmmac_suspend() would access MAC and DMA registers
(stmmac_stop_all_dma(), stmmac_mac_set() or stmmac_pmt()) while the clocks
are gated.

The commit message says:

    The later error paths in the same function (the TX lane timeout and a
    failed stmmac_resume()) already call clk_bulk_disable_unprepare(), so
    the clocks stay enabled only on this one path.

Don't those two paths have the same problem with tegra_mgbe_suspend() and
tegra_mgbe_remove()? If so, this patch copies that pattern and adds a
third path into it.

Would it make sense to track whether the clocks are enabled? Another
option would be for suspend() and remove() to skip the disable after a
failed resume.

>  		return err;
> +	}
>  
>  	/* Enable common interrupt at wrapper level */
>  	writel(MAC_SBD_INTR, mgbe->regs + MGBE_WRAP_COMMON_INTR_ENABLE);

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261210-dwmac-tegra-v1-1-59cafddab58b%40gmail.com


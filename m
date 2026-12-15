Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B01A8606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 14:01:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=SzysAh7u;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OwsG497m
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Message-ID:Date
	:Cc:To:From:Subject:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=QTYxGTfci94eTk7Nzfmqn1Ab0zpD6kYZDH2xJPY6exI=; b=SzysAh7uBRVfutpJ+uWiP81TRm
	68JxBtIRPfMN7lx3S7A1/ClAHQroyPLbNUte6ECAdTC9L9nplrl8ympF8VBp0B/m0eGpT4z+e8IS2
	baU4lSgZTGvoyahsB15rO/gwQ3JIdKuZf0TTUE4kWOrciaEl62HfV+ZpUIrrzqeyR+7QPmBki+wIm
	jP9jR9NEm2ibvJisrpW5J9ZmNM4QSJyDXbeOkt/4ZH//1EiVUAQ8k5CMwd1Twpe9zIeIu1fZ+1RIT
	xIWjXu0xK/SN2f6O8JaM/EuQUyp9RWPgk8YWwBnxaTMu35SO7aDKdoBajP26syxaN2VjWW7CU0Ijf
	Y/+0cB1A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdT67-0000000AlZi-3TZA;
	Tue, 15 Dec 2026 14:01:43 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdT65-0000000AlZB-3SxO
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 14:01:41 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id F0DED61DA6;
	Tue, 15 Dec 2026 14:01:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ABB2E1F00936;
	Tue, 15 Dec 2026 14:01:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797343300;
	bh=QTYxGTfci94eTk7Nzfmqn1Ab0zpD6kYZDH2xJPY6exI=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=OwsG497m/SW0mdTvuyCLw7M9s7tFRVyEGYbEDXkxNtgYeSih8zao0inYu57CzcAPC
	 uAhLONRqybAoU0fZVkuQbs+c/VpdvV491RS1xQJ09qlCiYIrZe2WV3RgaKg0neZFJu
	 kTZcizvXohs2b4ntlGfhOfSZ+3K264RacEfJ9FVioVdKHj7c12VtBaF3Piz5GZvzj9
	 RxmU5b9EgKuv/xWx2vjQSoSJFtF+FXh5GtPbDYOl2dVEUUgOdVuziUxZzMR91kp/8f
	 1sCZzWoUT3aYROVQ38RNObF3CPUNaTIg2fyLf3uMobePXCfkASegYiee5u49iSdzM1
	 bbCQTZ/p/N+FQ==
Subject: Re: [PATCH net-next v2] net: stmmac: dwmac-tegra: Disable clocks if
 reset deassert fails in resume
From: netdev-bot+sashiko@kernel.org
To: shyckless@gmail.com
Cc: jonathanh@nvidia.com, davem@davemloft.net, kuba@kernel.org,
 p.zabel@pengutronix.de, maxime.chevallier@bootlin.com, pabeni@redhat.com,
 edumazet@kernel.org, mcoquelin.stm32@gmail.com, thierry.reding@kernel.org,
 alexandre.torgue@foss.st.com, andrew+netdev@lunn.ch,
 linux-arm-kernel@lists.infradead.org, james.hilliard1@gmail.com,
 linux-stm32@st-md-mailman.stormreply.com, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-tegra@vger.kernel.org
Date: Tue, 15 Dec 2026 14:01:39 +0000
Message-ID: <179734329921.3136.12880463428402238800@kernel.org>
In-Reply-To: <20261211-dwmac-tegra-v2-1-ae1957265cf6@gmail.com>
References: <20261211-dwmac-tegra-v2-1-ae1957265cf6@gmail.com>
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
X-Spam-Status: No, score=-12.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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

- [Medium] The new error path in tegra_mgbe_resume()
  (drivers/net/ethernet/stmicro/stmmac/dwmac-tegra.c, lines 81-85) leads…

--

net: stmmac: dwmac-tegra: Disable clocks if reset deassert fails in resume

This patch adds a clk_bulk_disable_unprepare() call to tegra_mgbe_resume()
for the case where reset_control_deassert() fails. That path now matches
the TX lane timeout and stmmac_resume() failure paths, which already
disable the MGBE clocks before returning.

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
>  		return err;
> +	}

[Severity: Medium]
Can this lead to the MGBE clocks being disabled twice later on?

When a resume callback fails, device_resume() in drivers/base/power/main.c
only records and logs the error:

    if (error) {
        WRITE_ONCE(async_error, error);
        dpm_save_failed_dev(dev_name(dev));
        pm_dev_err(dev, state, async ? " async" : "", error);
    }

dev->power.is_suspended has already been cleared at that point. Nothing
retries the resume and nothing unbinds the driver, so the device stays
bound and the PM core treats it as resumed. The driver doesn't record
anywhere that its clocks are now off.

On the next system suspend, freeze or poweroff, tegra_mgbe_suspend() runs:

    err = stmmac_suspend(dev);
    if (err)
        return err;

    clk_bulk_disable_unprepare(ARRAY_SIZE(mgbe_clks), mgbe->clks);

If the interface is running, stmmac_suspend() accesses MAC and DMA
registers through stmmac_stop_all_dma() and related calls while the clocks
are gated. The clocks are then disabled a second time.

On unbind, tegra_mgbe_remove() also disables the clocks without any check:

    clk_bulk_disable_unprepare(ARRAY_SIZE(mgbe_clks), mgbe->clks);

In both cases, would clk_core_disable() hit this check for each MGBE clock?

    if (WARN(core->enable_count == 0, "%s already disabled\n", core->name))
        return;

clk_core_unprepare() would hit the matching "already unprepared" warning.
If another consumer also holds an enable or prepare count on one of these
clocks, the extra disable would drop that consumer's reference.

Before this patch, this path was balanced. The clocks left enabled after
the failed deassert were turned off by the next suspend or by remove. The
TX lane timeout and stmmac_resume() failure paths already have this
imbalance, and this patch extends the same pattern to one more path. The
commit message doesn't mention this.

Would it be better to track whether the clocks are enabled, or to make the
clock disable in tegra_mgbe_suspend() and tegra_mgbe_remove() conditional,
so that all three resume error paths stay balanced?

>  
>  	/* Enable common interrupt at wrapper level */
>  	writel(MAC_SBD_INTR, mgbe->regs + MGBE_WRAP_COMMON_INTR_ENABLE);

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261211-dwmac-tegra-v2-1-ae1957265cf6%40gmail.com


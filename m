Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C787C606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 08:03:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QPPlaQ0q;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BOArZNh2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Message-ID:Date
	:Cc:To:From:Subject:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=MK0aaXYPmvWNNUxNDVg1yPCLbaHLFA+a3cPnicmIa4Y=; b=QPPlaQ0qmpDv803tBP1R7x8wcf
	+sqDKyQJXhXZARg2cxqFNIpHoLrzt1ThF+kWBLpn5nZNReM8QIzOCZs93UYR4kejO32MUIk54Kgb3
	qgMl1hqfjUpRVOCSUGX0udJVa2Ffxxyu/KhlD2hprZeiU3B23unYZvl5VcswZMOlwVpcTOVjPzGFX
	/tiacL0uJ5YHHzd/zQzzZvQXGLEOaoYVqH8C1wxe4tWAYAY9oWxvCSbCNhgMr4HbXtf+L037Axo10
	Yd0Kt77rwv9xAq4GRNYbcnkVEg7Wof9I1yOOEWmJABIFrf7HSmrbDWqRDEaeFcEuvfGLSVfW6xrik
	Gm3TC+0w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbCdq-0000000BA6i-1sZZ;
	Wed, 09 Dec 2026 08:03:10 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbCcd-0000000BA1z-2Eb3
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 08:02:17 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 02665446E9;
	Wed,  9 Dec 2026 08:01:55 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2828E1F00A11;
	Wed,  9 Dec 2026 08:01:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796803314;
	bh=MK0aaXYPmvWNNUxNDVg1yPCLbaHLFA+a3cPnicmIa4Y=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=BOArZNh2NdQPgW2xmZZW0g4sU53Hx0kDp1J9CoriavOjFi73DigcIxGxcD5D5nY6N
	 5bHi+06KErU4W1x/bW4X81QmXHwIqjbFY3TQbEBR+/DzRptfvamUQRtTsnd2RZyNrO
	 QpL4WpY+yMI2dY5oMlJ9SxRC7uskJcayTzrtiSdvkBc50/qtk94G8FrAde67I/DDTT
	 iwy345NlEuQQGT7Y2E0fOyJPpEGgJgSYEk93eitenRlXtvGxftPwYfVDeLbzyWg47G
	 QDMlGhB80+4IWTD2vPbyl7IIEh7uRGU3ui6O4LWZLYIGNCBnRzgCRe7z/99h298CRd
	 Wjcst0n37GyZA==
Subject: Re: [PATCH net-next] net: stmmac: enable the XGMAC CSR parity checker
From: netdev-bot+sashiko@kernel.org
To: zxyan0222@gmail.com
Cc: maxime.chevallier@bootlin.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 mcoquelin.stm32@gmail.com, alexandre.torgue@foss.st.com,
 netdev@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com,
 linux-arm-kernel@lists.infradead.org
Date: Wed, 09 Dec 2026 08:01:53 +0000
Message-ID: <179680331364.3148.9003989757012024433@kernel.org>
In-Reply-To: <20261207080058.1529334-1-zxyan0222@gmail.com>
References: <20261207080058.1529334-1-zxyan0222@gmail.com>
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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

- [Medium] The patch sets CPEN (bit 0) of MAC_SCSR_Control at MAC offset
  0x164 in dwxgmac3_safety_feat_config()…

--

net: stmmac: enable the XGMAC CSR parity checker

This patch enables the XGMAC CSR parity checker in
dwxgmac3_safety_feat_config(). It does this by setting CPEN in
MAC_SCSR_Control at offset 0x164 for every ASP configuration other than
the EASP-only one. The commit message says it was tested on XGMAC 3.10
and 3.40 cores.

> diff --git a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
> index d5bcbd6dfadf0..3aa61e37a9f29 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
> @@ -889,7 +889,12 @@ dwxgmac3_safety_feat_config(void __iomem *ioaddr, unsigned int asp,
>  		writel(value, ioaddr + XGMAC_MAC_FSM_ACT_TIMER);
>  	}
>  
> -	/* 5. Enable Data Path Parity Protection */
> +	/* 5. Enable CSR Parity Protection */
> +	value = readl(ioaddr + XGMAC_MAC_SCSR_CONTROL);
> +	value |= XGMAC_CPEN; /* CSR Parity Feature */
> +	writel(value, ioaddr + XGMAC_MAC_SCSR_CONTROL);

[Severity: Medium]
Does every core that reaches this code have MAC_SCSR_Control.CPEN at
0x164?

dwxgmac3_safety_feat_config() is used by both dwxgmac210_ops and
dwxlgmac2_ops. In hwif.c those ops are bound to every XGMAC core from
DWXGMAC_CORE_2_10 onward and to every XLGMAC core from
DWXLGMAC_CORE_2_00 onward.

The only gate on this write is the ASP capability. There is no
synopsys_id check, and the testing covered only 3.10 and 3.40.

On a 2.x XGMAC or an XLGMAC core, 0x164 could be reserved, in which case
the write does nothing. If it holds some other register, bit 0 of that
register would change silently.

If the CSR parity block does exist on those cores but expects a
different programming order, could the periodic safety read raise CPI?
Here CPEN is set after stmmac_core_init() has already written the other
CSRs.

CPI reported through MCSIS is always handled as uncorrectable:

dwxgmac3_safety_feat_irq_status() {
    ...
	err = (mtl & XGMAC_MCSIS) || (dma & XGMAC_MCSIS);
	corr = false;
	if (err) {
		dwxgmac3_handle_mac_err(ndev, ioaddr, corr, stats);
		ret |= !corr;
	}
    ...
}

stmmac_safety_feat_interrupt() then calls stmmac_global_err(). The
restart path is:

stmmac_hw_setup()->stmmac_safety_feat_configuration()->
    dwxgmac3_safety_feat_config()

That path sets CPEN again. Would this cause repeated interface resets
on such cores?

The CPI bit has been listed in dwxgmac3_mac_errors since commit
56e58d6c8a56. The neighbouring safety registers at 0x150, 0x158 and
0x15C are also programmed on all of these cores without a version
check. Both suggest that the 2.x register model includes CSR parity.
Still, nothing in the tree confirms the 0x164/CPEN layout for 2.x XGMAC
or XLGMAC.

Could this be gated on a minimum synopsys_id (and the XLGMAC
equivalent)? Alternatively, could the commit message cite databook
evidence that this register exists on every core that uses these ops?

> +
> +	/* 6. Enable Data Path Parity Protection */
>  	value = readl(ioaddr + XGMAC_MTL_DPP_CONTROL);
>  	/* already enabled by default, explicit enable it again */
>  	value &= ~XGMAC_DPP_DISABLE;

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261207080058.1529334-1-zxyan0222%40gmail.com


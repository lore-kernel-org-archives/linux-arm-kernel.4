Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69B3E606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 30 Dec 2026 02:08:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=tQuPF1qH;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i0qwKplv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Message-ID:Date
	:Cc:To:From:Subject:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=X4xSxGvx29M7fzPrgOjcTiVsFaPsHVUuJahwJx0RvfQ=; b=tQuPF1qHBJWaG3OXlzhLCETseZ
	5Lw85XY1sFG8OMwbCSTd7JmNjr79ng5KfF7aZH2UkRNYZWzKwN09ZCkIl97mObB1enOCCWvfZZyFW
	u2+TBOlInuaLiNJTcswk9BC5acjzrG6ZXNhW4zC+mgv+W7AG5yT7b/YmPivtyHgiTDiEqwYCRWezW
	tSzasnFj1EhW5VTX0hAP20V71TSm8W3QysL0jcC9WMpbqihcNgp0y4+UnhAPmOjCIGBkQioSKohwA
	p2QcmluahwkGDTihtMjI/K8d+zL/0bpUKkbEEBTlXpVoY05irASl2Velrd1HakzCU5z7KBeqqv6c7
	4Skp/UkQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xij75-00000004uRO-18kl;
	Wed, 30 Dec 2026 02:08:27 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xij6x-00000004uNg-0FIn;
	Wed, 30 Dec 2026 02:08:19 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 700F760622;
	Wed, 30 Dec 2026 02:08:17 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 83A711F000DB;
	Wed, 30 Dec 2026 02:08:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798596497;
	bh=X4xSxGvx29M7fzPrgOjcTiVsFaPsHVUuJahwJx0RvfQ=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=i0qwKplvQ52NfTo2Gv5lQmXutV0iFbr1C8/0zr5bObV6hOpf9TGXfd2zjV1bId+T5
	 qomBwXmtO60sRptDollGrd6z6I178yl9+IfGM2C7/Tp3DiG6ZDGSjQi+vlTU4ZFrnQ
	 U90qLAg1gioot/F4ej7zekqEvUu3mEPlEp1i1zj0wtRQqxJPS0segPMkQpRVlpCZhx
	 qNsUQh/qLS/iT4sMBpvySBw56fyoiEv60om5cNBzS6Gu4j4CwBbb8AAQ/8NjEuMQ3f
	 6N+TACS8a6SEz+XrncOG4IbDrTm49WGzGkcTXhditmv2dz4aAX6sk1lEo3TZtkX3dT
	 EOQ29r/mQUVAA==
Subject: Re: [PATCH net 3/3] net: pcs: xpcs: rockchip: keep CSR clock always on
From: netdev-bot+sashiko@kernel.org
To: coiaprant@gmail.com
Cc: netdev@vger.kernel.org, andrew@lunn.ch, hkallweit1@gmail.com,
 linux@armlinux.org.uk, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, heiko@sntech.de,
 linux-rockchip@lists.infradead.org, linux-arm-kernel@lists.infradead.org,
 florian.bezdeka@siemens.com
Date: Wed, 30 Dec 2026 02:08:16 +0000
Message-ID: <179859649612.2435140.9274158379922275927@kernel.org>
In-Reply-To: <20261226015110.3693417-3-coiaprant@gmail.com>
References: <20261226015110.3693417-3-coiaprant@gmail.com>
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 4 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 3

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The commit message justifies keeping PCLK_XPCS always on by
  stating "On RK3568 the CRU exposes a single clock for the XPCS, which…
- [Low] The "While here, fix one thing" paragraph presents the ptrdiff_t
  to u32 change in xpcs_rk_addr_format() as a fix, but several of its…
- [Low] Around half of the changelog, from "This bug has now cost three
  rounds of debugging" to the Fixes: tag, is personal narrative, a poem,…
- [Low] The rewritten comment in xpcs_rk_serdes_phy_poweron() says that a
  register access with the power domain off "triggers a synchronous…

--

net: pcs: xpcs: rockchip: keep CSR clock always on

This commit keeps the RK3568 XPCS CSR clock (PCLK_XPCS) enabled for as long
as the driver is bound, and removes the runtime PM callbacks that gated it
when idle. The stated reason is that gating the clock stops in-band AN, so
link down is reported after a 100M <-> 1000M switch. It also changes the
return type of xpcs_rk_addr_format() from ptrdiff_t to u32.

> Despite its name, PCLK_XPCS is not merely an APB register-interface
> clock.  On RK3568 the CRU exposes a single clock for the XPCS, which
> feeds both the CSR interface and the core logic -- the AN state machine
> lives in this domain.

[Severity: Medium]
Is the "single clock" statement accurate? The RK3568 CRU driver registers two
XPCS clocks, each with its own gate:

drivers/clk/rockchip/clk-rk3568.c:
	COMPOSITE_NODIV(CLK_XPCS_EEE, "clk_xpcs_eee", gpll200_cpll125_p, 0,
			RK3568_CLKSEL_CON(29), 13, 1, MFLAGS,
			RK3568_CLKGATE_CON(10), 4, GFLAGS),
	GATE(PCLK_XPCS, "pclk_xpcs", "pclk_pipe", 0,
			RK3568_CLKGATE_CON(13), 6, GFLAGS),

xpcs_rk_init_clk() in drivers/net/pcs/pcs-xpcs-rk.c also gets and enables both
of them in this same patch:

	csr_clk = devm_clk_get_enabled(dev, "csr");
	...
	eee_clk = devm_clk_get_enabled(dev, "eee");

The binding in rockchip,rk3568-xpcs.yaml lists the two clocks separately, and
describes csr only as a bus interface clock:

  - description: APB3 bus interface clock (clk_csr_i), required for register access
  - description: EEE clock (clk_eee_i), required for Energy Efficient Ethernet operation

The AN state machine may still run from PCLK_XPCS, but is there a TRM
reference or a measurement that shows this? The new comment in
xpcs_rk_init_clk() turns it into a standing rule:

	 * Matches the Rockchip OEM driver, which keeps PCLK_XPCS on
	 * unconditionally.  Do not switch this back to runtime PM.

Could the commit message mention the separate EEE clock, and either cite
evidence for the AN clock domain or say that it was inferred from testing and
from the OEM driver behaviour?

> While here, fix one thing in the same file:
> 
>  - xpcs_rk_addr_format() returns a 20-bit address encoding, but is
>    typed as ptrdiff_t.  That is semantically wrong (it is not a pointer
>    difference), wastes half the width on 64-bit builds, and turns the
>    subsequent `csr << 2` into a signed left shift.  Use u32: FIELD_PREP()
>    already returns u32 and readl()/writel() take unsigned offsets, so
>    the type chain now aligns end to end.

[Severity: Low]
This isn't a runtime bug, but are these reasons for the
xpcs_rk_addr_format() change in drivers/net/pcs/pcs-xpcs-rk.c correct?

FIELD_PREP() doesn't always return u32. Its result has the type of the mask,
which is int for the literals 0x70000 and 0xffff:

include/linux/bitfield.h:__FIELD_PREP()
	((typeof(mask))(val) << __bf_shf(mask)) & (mask);

The encoding is 19 bits wide (maximum 0x7ffff) rather than 20.

The largest value of csr << 2 is 0x1ffffc, so the signed shift could not
overflow or go negative.

readl() and writel() take a void __iomem pointer, not an unsigned offset.

The computed MMIO address is the same before and after the patch. Since this
commit carries a Fixes: tag, could the type change be split out, or described
as cosmetic?

The text also says "one thing", but the patch makes other changes that aren't
mentioned:

  - the EEE clock is converted to devm_clk_get_enabled()
  - xpcs_rk_write_reg() now returns void
  - the linux/iopoll.h and linux/property.h includes are dropped

Could the EEE clock conversion at least be described in the commit message?

> This bug has now cost three rounds of debugging.  First, the stmmac XPCS
> lifetime refactoring, which took a whole night of chasing call traces
> before the pcs_init/pcs_exit split even made sense.  Then the "PCLK_"
> prefix, a historical misnomer from the CRU naming scheme -- a week of
> bring-up when this driver was integrated, chasing this state machine,
> and a guard lost in the immortalwrt refresh of the OOT patch, which let
> the MAC clock be updated in-band on non-1000Mbps speeds and broke
> in-band AN (out-band is not supported here); nobody runs a full
> 10/100/1000Mbps matrix on snapshots, so it slipped through.

[ ... ]

> And this is why AI will not replace hardware engineers -- this one was
> debugged with AI assistance.

[Severity: Low]
This isn't a bug, but could the changelog from "This bug has now cost three
rounds of debugging" down to the Fixes: tag be dropped, or moved below the
'---' line? It is mostly narrative, a poem and jokes.

The lost guard in the immortalwrt patch also looks like a separate defect from
the PCLK_XPCS gating. Mainline already has that guard:

drivers/net/ethernet/stmicro/stmmac/dwmac-rk.c:
	if (plat_dat->phy_interface == PHY_INTERFACE_MODE_SGMII) {
		/* SGMII clock always runs at 125 MHz */
		plat_dat->set_clk_tx_rate = NULL;

If the paragraph stays, could it say that mainline is not affected by that
problem?

The message says this was "debugged with AI assistance". Could it name the
tool and what it contributed, as Documentation/process/generated-content.rst
asks?

Which board and which speed transitions were tested with this change?

> diff --git a/drivers/net/pcs/pcs-xpcs-rk.c b/drivers/net/pcs/pcs-xpcs-rk.c
> index fe6aee5b63824..aa58d25994a68 100644
> --- a/drivers/net/pcs/pcs-xpcs-rk.c
> +++ b/drivers/net/pcs/pcs-xpcs-rk.c

[ ... ]

> @@ -265,9 +242,10 @@ static int xpcs_rk_serdes_phy_poweron(struct dw_xpcs_rk *pxpcs)
>  	int ret;
>  
>  	/*
> -	 * The power domain is required and must be enabled, which allows us to
> -	 * dynamically turn the CSR clock on/off using PM while keeping the PCS
> -	 * powered on.
> +	 * The XPCS lives in the PD_PIPE power domain. The domain must be
> +	 * kept powered on while the driver is bound, otherwise any
> +	 * register access triggers a synchronous external abort (SError)
> +	 * on the SoC.  Mark it always-on for the lifetime of the device.

[Severity: Low]
This isn't a runtime bug, but which exception does this comment in
xpcs_rk_serdes_phy_poweron() mean? On arm64, a synchronous external abort and
an SError are two different exceptions:

  synchronous external abort -> do_sea() in arch/arm64/mm/fault.c
  SError                     -> do_serror() in arch/arm64/kernel/traps.c,
                                reported as "Asynchronous SError Interrupt"

Could the comment name only the one actually observed on RK3568 when a
register is accessed with the power domain off?

The existing comment in xpcs_rk_probe() has the same wording. Could it be
corrected at the same time?

	 * powered on before any register access, otherwise the SoC will
	 * trigger a synchronous external abort (SError).

>  	 */
>  	ret = dev_pm_genpd_rpm_always_on(dev, true);
>  	if (ret) {

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261226015110.3693417-1-coiaprant%40gmail.com


Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 938A1606A324
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 12:20:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=IYJifKOZ;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CuU4ocyc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Message-ID:Date
	:Cc:To:From:Subject:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=2Kak5SSlrrMTREkDnsWQZBzrJAIBWe+30WhUd4hGU1Y=; b=IYJifKOZsMUElfW/jZqSnQzxC9
	LGeDV+uFgqVw6s4/6WbcV3lKYR5trZPbwxZE1JKGSLgHe29iTogiMnGYK0I+0Z8rUU5t5kJ9nU44l
	J7ROC4mrmjacLMch5eKNM0eYX06Gb3GFX7F8+SmESvYQRkfMyfoQj+HiDYhQKcbhP/ZQhMtqgNr9N
	bAYhb/iW55IFYYCse38BVDcX8Jtx5U4JVDY5kk64NGIC1OGvT6wzAwBpjkLyFiePY9nTJKqVC61bt
	JdMXARjLng4bRD5pR/eyMSrbyEMzVEEoTu2Hrtz4E537XkIKTqvubMDRbYgYF8Z41ze37Ln6cFX39
	YgFv7qTw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdnzI-0000000DhFk-3zl2;
	Wed, 16 Dec 2026 12:20:05 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdnzH-0000000DhFE-23Wl
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 12:20:03 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id D4CEC62799;
	Wed, 16 Dec 2026 12:20:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 910991F00936;
	Wed, 16 Dec 2026 12:20:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797423602;
	bh=2Kak5SSlrrMTREkDnsWQZBzrJAIBWe+30WhUd4hGU1Y=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=CuU4ocycumC7UHnM+bkB3WJedZxbYCDbwA7l9YxXgIZWSNZ/BBIIe3StJ9iuULE+P
	 8BhNzVGybUsJTsmPOmN7BB/tIXJuS/Mu4Qj9eTn/hsUcl63HoSP0k0eenkdVo/Uvd/
	 +d3fdb8UUsBwcGWLkx6RVbLEThHLACZGMY9a9ve9KOZjzMKRjNIALpXqQIKUY3dZ2B
	 RTtdg/B8Wg6t/FiYErrlBiTjwCQjvkKKf34cjZ+g5K3iLqHavzPKq/MlzDHIZh23Kw
	 Mv4ZMX3A2SscyeRBPlJD3l7BXA1o+nIMiuBzK2PHUipbZgMyAcRbMekXMAMxrpYF6t
	 /rZ8wZ9JqiAOw==
Subject: Re: [PATCH net-next] net: stmmac: dwmac-socfpga: fix FPGA PTP clock
 select on Arria 10 and later
From: netdev-bot+sashiko@kernel.org
To: jjc@jclark.com
Cc: maxime.chevallier@bootlin.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 mcoquelin.stm32@gmail.com, alexandre.torgue@foss.st.com,
 richardcochran@gmail.com, dinguyen@kernel.org, netdev@vger.kernel.org,
 linux-stm32@st-md-mailman.stormreply.com,
 linux-arm-kernel@lists.infradead.org,
 muhammad.nazim.amirul.nazle.asmade@altera.com, matthew.gerlach@altera.com
Date: Wed, 16 Dec 2026 12:20:01 +0000
Message-ID: <179742360103.3136.12560598498853229820@kernel.org>
In-Reply-To: <20261213131847.1084001-1-jjc@jclark.com>
References: <20261213131847.1084001-1-jjc@jclark.com>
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
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] In socfpga_gen10_set_phy_mode()
  (drivers/net/ethernet/stmicro/stmmac/dwmac-socfpga.c:470-473), each…
- [Low] The DT binding
  (Documentation/devicetree/bindings/net/altr,socfpga-stmmac.yaml)…

--

net: stmmac: dwmac-socfpga: fix FPGA PTP clock select on Arria 10 and later

On Arria 10 and later SoCs, altr,f2h_ptp_ref_clk now sets ptp_clk_sel
(bit 0) of the shared emac_global/tsn_global System Manager register.
Before, it set bit 8 of the per-EMAC control register. Bit 8 is renamed
to ptp_ref_sel and is only set for MII/GMII/SGMII, ptp_clk_sel is never
cleared, and a refused write is reported with dev_err().

Link: https://review.trustedfirmware.org/c/TF-A/trusted-firmware-a/+/57900

> diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-socfpga.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-socfpga.c
> index bd0886058fc11..29092b8ca824b 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/dwmac-socfpga.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-socfpga.c

[ ... ]

> @@ -464,22 +467,31 @@ static int socfpga_gen10_set_phy_mode(struct socfpga_dwmac *dwmac,
>  	reset_control_assert(dwmac->stmmac_ocp_rst);
>  	reset_control_assert(dwmac->stmmac_rst);
>  
> +	if (dwmac->f2h_ptp_ref_clk &&
> +	    regmap_set_bits(sys_mgr_base_addr, SYSMGR_GEN10_EMAC_GLOBAL_REG,
> +			    SYSMGR_GEN10_EMAC_GLOBAL_PTP_CLK_SEL))
> +		dev_err(dev, "cannot select the FPGA PTP reference clock\n");

[Severity: Medium]
ptp_clk_sel switches the PTP reference clock for all three EMACs. What
happens when only some of the enabled EMACs have altr,f2h_ptp_ref_clk in
the DT?

In socfpga_gen10_set_phy_mode(), the write depends only on this EMAC's
property, and the bit is never cleared. So an EMAC without the property
still gets moved to the FPGA clock.

That EMAC still programs its sub-second increment and addend from its own
ptp_ref rate. Its PHC would then run at the wrong rate, like the 1/8 rate
the commit message reports for a 50 MHz FPGA clock with a 400 MHz ptp_ref.

Also, only this EMAC is held in reset when the shared bit is changed:

	reset_control_assert(dwmac->stmmac_ocp_rst);
	reset_control_assert(dwmac->stmmac_rst);

socfpga_dwmac_init()->ops->set_phy_mode() runs for each EMAC at probe and
again on resume. Probe order depends on deferred and async probe.

Could a sibling EMAC that has already probed, with its timestamp counter
running, have its reference clock switched with no reset and no
re-programming?

The rule that "the property belongs on every enabled EMAC" is only in the
commit message. The binding doesn't state it. The driver doesn't check it
or warn when EMACs on the same System Manager disagree.

Would it make sense to check this, or at least warn when the instances
don't match?

[Severity: Low]
The binding in
Documentation/devicetree/bindings/net/altr,socfpga-stmmac.yaml describes
this property as a phandle to the clock:

  altr,f2h_ptp_ref_clk:
    $ref: /schemas/types.yaml#/definitions/phandle
    description:
      Phandle to Precision Time Protocol reference clock. This clock is
      common to gmac instances and defaults to osc1.

However, socfpga_dwmac_parse_data() reads it only as a boolean and
ignores the clock it points to:

	dwmac->f2h_ptp_ref_clk = of_property_read_bool(np, "altr,f2h_ptp_ref_clk");

The phandle versus boolean mismatch, and taking the rate from ptp_ref,
already exist on Cyclone V. With this patch the property now really
switches the shared clock on Arria 10, Stratix 10, Agilex 7 and Agilex 5.

That relies on two rules that only the commit message states:

  - the PHC rate still comes from the per-EMAC ptp_ref clock, not from
    the phandle target
  - the property must be present on every enabled EMAC

A DT that follows the binding text could point the phandle at the FPGA
clock and leave the SoC dtsi's ptp_ref unchanged. Wouldn't that give a
PHC running at the wrong rate?

Should the binding be updated to describe how the driver uses this
property?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261213131847.1084001-1-jjc%40jclark.com


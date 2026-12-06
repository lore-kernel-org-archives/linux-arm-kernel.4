Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EE9F606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Sun,  6 Dec 2026 07:27:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=yKht9owc;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=T/gtC8Dg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ipWcZd4HnyyLbQcEyiMmtjBYNcsB5mXb3OlBMHyRmRo=; b=yKht9owcXuqOQT
	d5a3HDx+eIrVBXIh+foFIy3+SLSlugKtY/SYlq+FECYHo/aeJ1of1OeN0V+0DZYXoNzdWQdEfe+46
	GMV++0UgZ2H3gBSr5S31gQIwLoT7FAPhHO9/IJ9zKHyQvIphiM1y3MXO+0VBc5wzv2pVu9CWPcT58
	Vmtvk8CFO6kXCTL5XSXFUdM4Wm9JtSLye/PtSlUXdUiTNQc159HaXr6+nwp7/VMVvJhXPoL2AEmwJ
	p+68LeJbizsB2+yjexd7fFecbP+NClI45qtfIUMdY9b5DoFA5WykmTeMEGcJnjUspvDTZX00P4fKf
	0nRHrKmRMixKRrxmZnJA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xa6es-00000003NVL-1skc;
	Sun, 06 Dec 2026 07:27:42 +0000
Received: from smtpout-03.galae.net ([185.246.85.4])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xa6ep-00000003NUj-04ah
	for linux-arm-kernel@lists.infradead.org;
	Sun, 06 Dec 2026 07:27:41 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 7E4AF4E418D7;
	Sun,  6 Dec 2026 07:27:36 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 330B4604C0;
	Sun,  6 Dec 2026 07:27:36 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 0248411EA179C;
	Sun, 06 Dec 2026 08:27:29 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796542055; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=ipWcZd4HnyyLbQcEyiMmtjBYNcsB5mXb3OlBMHyRmRo=;
	b=T/gtC8Dg2EThk1Txqo0QfDgsRP73T/GG3QezDMc7dfwYlBcUoP7zky1DjvBbsxkYp/vM+R
	79NlOiYA+BXLFOCz8R8wYbW6XrctFUlNTNwHfcQ226n/hbb6+XNxmPd+zL2mb3HOQ9aBDO
	ePDBz8aEmAP//LpnoK3OFAsr+oBBVf7v6ynNhGgT+p1Q4OVJ0g1/LkVJLIbY6usU1XwDSN
	A12sDzcngMwQMugrCB9us7rHk2aLIPAk06UboQyXzdbxDYgnbdjIsClTEsDJjrHxIITo5O
	nwrgzn+ZTel7l8lR//IFY05e59/j9p/DRJVLwq2kMw/ptPsnEr0F+sQDT4SyMA==
Message-ID: <35a6a1f4-bb6c-4d7d-baf2-874a1ec43fa5@bootlin.com>
Date: Sun, 6 Dec 2026 08:27:28 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net-next v2 2/2] net: stmmac: dwmac-socfpga: route the
 auxiliary snapshot trigger from the FPGA
To: James Clark <jjc@jclark.com>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Maxime Coquelin <mcoquelin.stm32@gmail.com>,
 Alexandre Torgue <alexandre.torgue@foss.st.com>,
 Richard Cochran <richardcochran@gmail.com>
Cc: netdev@vger.kernel.org, devicetree@vger.kernel.org,
 linux-stm32@st-md-mailman.stormreply.com,
 linux-arm-kernel@lists.infradead.org
References: <cover.1796460469.git.jjc@jclark.com>
 <367360b84b5f2ab80a55da37c9f59428e680a019.1796460469.git.jjc@jclark.com>
Content-Language: en-US
From: Maxime Chevallier <maxime.chevallier@bootlin.com>
In-Reply-To: <367360b84b5f2ab80a55da37c9f59428e680a019.1796460469.git.jjc@jclark.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261205_232739_198895_173133E0 
X-CRM114-Status: GOOD (  24.60  )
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
X-Spam-Status: No, score=-17.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi James,

On 12/5/26 09:50, James Clark wrote:
> On Agilex 5, an external timestamp trigger driven by the FPGA design
> never reaches the EMAC.
> 
> The EMAC's trigger input takes its signal from an HPS pin unless the
> ppstrig_sel bit (bit 4) of the EMAC's tsn register in the System
> Manager selects the FPGA fabric. Nothing in the kernel sets that bit.
> 
> Add a set_phy_mode() for Agilex 5 that sets ppstrig_sel when the device
> tree has altr,f2h-ptp-aux-trig, clears it otherwise, and then calls the
> gen10 set_phy_mode().
> 
> Tested on a Terasic DE25-Nano, with a separate series that makes
> external timestamps work on XGMAC: with the property, external
> timestamp channel 1 reports one event per pulse from a header pin.
> The EMAC's FPGA interface (fpgaintf_en_3) was disabled during the test.
> 
> Signed-off-by: James Clark <jjc@jclark.com>

Reviewed-by: Maxime Chevallier <maxime.chevallier@bootlin.com>

Thanks,

Maxime

> ---
>  .../ethernet/stmicro/stmmac/dwmac-socfpga.c   | 21 ++++++++++++++++++-
>  1 file changed, 20 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-socfpga.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-socfpga.c
> index 76922cbc4526..921ba831edfd 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/dwmac-socfpga.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-socfpga.c
> @@ -28,6 +28,7 @@
>  #define SYSMGR_EMACGRP_CTRL_PHYSEL_MASK 0x00000003
>  #define SYSMGR_EMACGRP_CTRL_PTP_REF_CLK_MASK 0x00000010
>  #define SYSMGR_GEN10_EMACGRP_CTRL_PTP_REF_CLK_MASK 0x00000100
> +#define SYSMGR_AGILEX5_TSN_PPSTRIG_SEL BIT(4)
>  
>  #define SYSMGR_FPGAGRP_MODULE_REG  0x00000028
>  #define SYSMGR_FPGAGRP_MODULE_EMAC 0x00000004
> @@ -69,6 +70,7 @@ struct socfpga_dwmac {
>  	void __iomem *tse_pcs_base;
>  	void __iomem *sgmii_adapter_base;
>  	bool f2h_ptp_ref_clk;
> +	bool f2h_ptp_aux_trig;
>  	const struct socfpga_dwmac_ops *ops;
>  };
>  
> @@ -154,6 +156,8 @@ static int socfpga_dwmac_parse_data(struct socfpga_dwmac *dwmac, struct device *
>  	}
>  
>  	dwmac->f2h_ptp_ref_clk = of_property_read_bool(np, "altr,f2h_ptp_ref_clk");
> +	dwmac->f2h_ptp_aux_trig =
> +		of_property_read_bool(np, "altr,f2h-ptp-aux-trig");
>  
>  	np_splitter = of_parse_phandle(np, "altr,emac-splitter", 0);
>  	if (np_splitter) {
> @@ -493,6 +497,21 @@ static int socfpga_gen10_set_phy_mode(struct socfpga_dwmac *dwmac,
>  	return 0;
>  }
>  
> +static int socfpga_agilex5_set_phy_mode(struct socfpga_dwmac *dwmac,
> +					struct device *dev)
> +{
> +	/* Take the trigger of auxiliary snapshot 1 from the FPGA fabric, or
> +	 * from the HPS I/O pin multiplexer. This must be set before the EMAC
> +	 * leaves reset, which socfpga_gen10_set_phy_mode() does last.
> +	 */
> +	regmap_update_bits(dwmac->sys_mgr_base_addr, dwmac->reg_offset,
> +			   SYSMGR_AGILEX5_TSN_PPSTRIG_SEL,
> +			   dwmac->f2h_ptp_aux_trig ?
> +			   SYSMGR_AGILEX5_TSN_PPSTRIG_SEL : 0);
> +
> +	return socfpga_gen10_set_phy_mode(dwmac, dev);
> +}
> +
>  static int socfpga_dwmac_pcs_init(struct stmmac_priv *priv)
>  {
>  	struct socfpga_dwmac *dwmac = priv->plat->bsp_priv;
> @@ -703,7 +722,7 @@ static const struct socfpga_dwmac_ops socfpga_gen10_ops = {
>  };
>  
>  static const struct socfpga_dwmac_ops socfpga_agilex5_ops = {
> -	.set_phy_mode = socfpga_gen10_set_phy_mode,
> +	.set_phy_mode = socfpga_agilex5_set_phy_mode,
>  	.setup_plat_dat = socfpga_agilex5_setup_plat_dat,
>  };
>  



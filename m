Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BD01606A322
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 12:54:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hjQHbitg;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=YkSNIjCs
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Rd7yx3lK07QFJgypMHz0q06cdkYGFC56cpZOWAEwdiU=; b=hjQHbitgHMbLUMZFVaIELew5Og
	Ej2hhYd748d5oef+2yyzrTVF3gmDq6KPTnVrpC9pNSn6PzqzVo3gcnO2wI9VJuEf/HhKwNGXqSRrz
	2iZ9H+hq0UbRxD6C7HgSQD4itc1xcmvombZvIrj0NVnBVykmMXF59pBMGOFtsFhX0mswRH76Hg1Cv
	2F8hVRCZfGWKdlJddqtbPKIwz8VOcOk+MSPmKy6tv01kWrVeNSHADga0n35FsCrhWxmH5xPoMaSBR
	KoSE6R+KJOTmNsMyWpaupvU0USQgpwdP+ksa6FWQLnwdqzie8FgVh6+3u9a0n0jc0Tj3fSJfe4CNk
	Sc66HaMw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ6KV-0000000Edp2-3MmL;
	Thu, 03 Dec 2026 12:54:31 +0000
Received: from vps0.lunn.ch ([156.67.10.101])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ6KS-0000000EdoF-1DE1
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 12:54:29 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=Rd7yx3lK07QFJgypMHz0q06cdkYGFC56cpZOWAEwdiU=; b=YkSNIjCsrm6rCMQb2RXsCaQZBp
	EsP+jltxjzeMVYvGeOtvHKuRAgURWOUfQlLwkSjLkCmQXFo/tIBZa0nb74YqKlSqAnAYPYXl2POgF
	iEjyc9MSwA1d2XbMb8LdnooGuDflWP9+IshHfolUuE2+qhKB3h/tvSza+8ZaugGPXhFI=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xZ6KE-0031cS-7q; Thu, 03 Dec 2026 13:54:14 +0100
Date: Thu, 3 Dec 2026 13:54:14 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: muhammad.nazim.amirul.nazle.asmade@altera.com
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@google.com>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Maxime Chevallier <maxime.chevallier@bootlin.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Dinh Nguyen <dinguyen@kernel.org>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	netdev@vger.kernel.org, devicetree@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net-next v3 2/2] net: stmmac: dwmac-socfpga: Add support
 for Agilex5 TSN GMAC with FPGA converter
Message-ID: <00ad16f9-7460-4473-8073-3bd09fb4ee03@lunn.ch>
References: <20261203050900.32211-1-muhammad.nazim.amirul.nazle.asmade@altera.com>
 <20261203050900.32211-3-muhammad.nazim.amirul.nazle.asmade@altera.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261203050900.32211-3-muhammad.nazim.amirul.nazle.asmade@altera.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_045428_349783_4C73489A 
X-CRM114-Status: GOOD (  10.97  )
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
X-Spam-Status: No, score=-3.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> +static void socfpga_agilex5_tsn_gmac_setup_plat_dat(struct socfpga_dwmac *dwmac)
> +{
> +	struct plat_stmmacenet_data *plat_dat = dwmac->plat_dat;
> +
> +	socfpga_agilex5_setup_plat_dat(dwmac);
> +
> +	/* The FPGA GMII-to-RGMII converter is only in the RGMII path. It
> +	 * presents GMII to the MAC and adds both RGMII delays, so only
> +	 * phy-mode "rgmii-id" describes the board correctly.
> +	 */
> +	if (!phy_interface_mode_is_rgmii(plat_dat->phy_interface))
> +		return;

Maybe add another check here. If it is one of the four rgmii but not
RGMII_ID, you know it will not work, so can return EINVAL.

	Andrew


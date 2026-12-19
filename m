Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7F38606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 19 Dec 2026 17:48:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=d5Aa/IIO;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=M9wjI14t
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=yFi2T8KQ1fhGHvDGrzbMHQYGLVktuDSjLCSVPs94LL4=; b=d5Aa/IIOQvugYxRYF02AkIhVN8
	LcjPFYeKmaM7JTuvsw52Usq7GuXZj+B68fh0cFpnqPR3CnD84J6LYJ4XUuGq9u63RMujxh9EWcSG3
	F2T19yotL55EnEJT9VSB49eOlBL6dPXtj8R118SryCRGC0LN7EDp/+BWTksqoHhJWP+DOBIJD076h
	y+/+OefPOB0thv59pNQlZ9pJuN4C2L1tRL2/s+TanaT/+Fe2ujvousjniHyPFN5r9mhT7bE3aeyo1
	7IfyDRFmf26TIql5A5dmy6O4xNjmq0S0ARiiDNJZH3EP4JYMp5q6B7UfbPZ1JFC/r23hT3RvDqFpt
	ox9NVgTA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeyXo-00000005CZ3-2j0T;
	Sat, 19 Dec 2026 17:48:32 +0000
Received: from vps0.lunn.ch ([156.67.10.101])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeyXm-00000005CYf-0zlT;
	Sat, 19 Dec 2026 17:48:31 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=yFi2T8KQ1fhGHvDGrzbMHQYGLVktuDSjLCSVPs94LL4=; b=M9wjI14tJmoCeOmbVAUIXDkaEE
	yGw/Pk3cXLaKnJZ3mdLHOOOdtUas/isWp1HxgqJrlKBiwNbVaXI2TDx3QdZKu+j2I2wEujrA3QxYk
	DPa3+w8TnfjTheeXMQTdqej6glpzhRDgjihxLWTfEabaVdNwrF0JWO0Vk8CBxapyUcZY=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xeyXj-0066aj-2L; Sat, 19 Dec 2026 18:48:27 +0100
Date: Sat, 19 Dec 2026 18:48:27 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: Jun Yan <jerrysteve1101@gmail.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>, devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v5 3/3] arm64: dts: rockchip: rk3328: Add Meibeike
 BeikeYun P1
Message-ID: <960cf106-46b5-46a0-9be2-92dbdaff4bcf@lunn.ch>
References: <20261212082629.81478-1-jerrysteve1101@gmail.com>
 <20261212082629.81478-4-jerrysteve1101@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261212082629.81478-4-jerrysteve1101@gmail.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261219_094830_358689_DB291FD2 
X-CRM114-Status: UNSURE (   6.45  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-5.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> +&gmac2io {
> +	assigned-clocks = <&cru SCLK_MAC2IO>, <&cru SCLK_MAC2IO_EXT>;
> +	assigned-clock-parents = <&gmac_clkin>, <&gmac_clkin>;
> +	clock_in_out = "input";
> +	phy-handle = <&rtl8211f>;
> +	phy-supply = <&vccio_3v3>;
> +	/* TX and RX delays are applied by the MAC, see tx_delay/rx_delay. */
> +	phy-mode = "rgmii";

https://elixir.bootlin.com/linux/v6.15/source/Documentation/devicetree/bindings/net/ethernet-controller.yaml#L287


> +	pinctrl-names = "default";
> +	pinctrl-0 = <&rgmiim1_pins>;
> +	tx_delay = <0x26>;
> +	rx_delay = <0x11>;

Try removing these two properties and use rgmii-id.

	Andrew


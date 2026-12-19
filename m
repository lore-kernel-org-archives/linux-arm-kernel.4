Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66A1C606A338
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 19 Dec 2026 17:44:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=S6JGpmaF;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=Ag1fihgq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=R55EVXyTjPh4Qp3UxCejYr1s7PYB0tDAI9V7s7PChj4=; b=S6JGpmaF6KLFsHADJISOzS8OPH
	GTfJZYaiwsHB1LhzMxYrs7RADXL0zco9dtDC6VyL24qnTSpij9+VRHrM4r/PO6nsB+DDpbufh0Bmy
	fyhwCRbfDU5Lah3hl8w+h/u3TaRv2OZsgRj3mcpqE1yuxIBDMTI6dLeWrFrIcpLeb0xU/kkJb5Bg4
	FctqpMIySwEpXa2BOPzroY8T7hF0Eh3W9PQEbrVTSuZcPnkCNKVRL16HTceL10yZsUJqNbXY3LK30
	4viZ0tUWEL4BYNC7yq3ZGuVUpws6oyQ6oDm+z97I/xrm3XVBTCqukl6NAVZY2hVbjkaL1SFj4R3k+
	bU+KkRSg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeyU3-00000005CP6-0opS;
	Sat, 19 Dec 2026 17:44:39 +0000
Received: from vps0.lunn.ch ([156.67.10.101])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeyTz-00000005COk-1cQ1
	for linux-arm-kernel@lists.infradead.org;
	Sat, 19 Dec 2026 17:44:37 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=R55EVXyTjPh4Qp3UxCejYr1s7PYB0tDAI9V7s7PChj4=; b=Ag1fihgqbmV85Q+BLcMw242AhZ
	5JItJBWqqZAUMp4+Uzw1QvCrJiggE5FM0K7ySSfELedn4t2FX4bOpJ9WnW1hEu3xhuXh+ErfqWEFB
	/Qc8erlnU6i/w/G59SmbL8s63jmdfFrTL8ZHtnwjFco/c0WFR0pbV3RNTOP+jh+ztR2E=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xeyTY-0066ZK-GR; Sat, 19 Dec 2026 18:44:08 +0100
Date: Sat, 19 Dec 2026 18:44:08 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: Peter Yin <peteryin.openbmc@gmail.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>, Kees Cook <kees@kernel.org>,
	Tony Luck <tony.luck@intel.com>,
	"Guilherme G. Piccoli" <gpiccoli@igalia.com>,
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-aspeed@lists.ozlabs.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/2] ARM: dts: aspeed: baliisland: add Facebook
 Baliisland BMC
Message-ID: <546834d9-25dc-4ed6-a0ae-2d679e5fa050@lunn.ch>
References: <20261211102821.1874867-1-peteryin.openbmc@gmail.com>
 <20261211102821.1874867-3-peteryin.openbmc@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261211102821.1874867-3-peteryin.openbmc@gmail.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261219_094435_678936_60257082 
X-CRM114-Status: UNSURE (   7.33  )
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

> +&mac0 {
> +	status = "okay";
> +	pinctrl-names = "default";
> +	/* TX delay is handled by MAC/PCB; RX delay is enabled on RTL8211F PHY */

Could you expand on that:

https://elixir.bootlin.com/linux/v6.15/source/Documentation/devicetree/bindings/net/ethernet-controller.yaml#L287

> +	phy-mode = "rgmii-rxid";
> +	max-speed = <1000>;

RGMII is limited to 1000, so while correct, it is pointless.

> +	phy-handle = <&ethphy0>;
> +	pinctrl-0 = <&pinctrl_rgmii1_default>;
> +};

  Andrew


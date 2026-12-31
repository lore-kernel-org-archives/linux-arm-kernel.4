Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 778CE606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 31 Dec 2026 15:45:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GdbpPuEk;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=CzuX6nBc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ZwCiSqgqlxptiCFXbTR2sPsvQzBPH5BIWJIpANlSnxg=; b=GdbpPuEkpgAFO4qUAr/UbRpRER
	+DLE4ruuEQM9TA8rLwt7TkpseS0rvqS+tZIFxlEfh5rtyMd1F3s/RvoWFipXZt6Qm/fIAp6gZkOOP
	KYqwuRC01w+UBxr8DfCl5DUnk2mLdNT4UXntCBfJ0vqVJBY6PIT7fiRbNQAa9+GCpy4LUZc2zWHJI
	CPwvucIXso9PwAtnoitCSwBUHn6id2ZsNXPqxhRpLGIaw0jmRyKzoMD94hndqnNmMlGUFSbwr27OP
	YU/FjOx/vq6hq5VgfklXb/k2OBN+7wkTmUb2Y4butGefCIzDOkHGY7wydvSVfDRDw/f3jKLxjGSAq
	xi2pG/rg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjILO-00000000GHU-3wUE;
	Thu, 31 Dec 2026 15:45:34 +0000
Received: from vps0.lunn.ch ([156.67.10.101])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjILL-00000000GH8-30tY
	for linux-arm-kernel@lists.infradead.org;
	Thu, 31 Dec 2026 15:45:33 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=ZwCiSqgqlxptiCFXbTR2sPsvQzBPH5BIWJIpANlSnxg=; b=CzuX6nBcw2I5YSDPbfzOPqUqin
	NmJMAsG3W/xsWiDe3HtqnTZrZqDZhDJMPa0SiAp4Gj1PwVl0lKzH8vGBweSbuVNIHxf6HChV3YMCu
	TG3rLCyuxesBttuzplUydKmjs2QM9Kog1BOYMNbR4axmvVH5zYxLmhczfuEXllM67cyU=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xjIKu-007k1B-Pf; Thu, 31 Dec 2026 16:45:04 +0100
Date: Thu, 31 Dec 2026 16:45:04 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: Peter Yin <peteryin.openbmc@gmail.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	Tan Siewert <tan.siewert@9elements.com>,
	Kees Cook <kees@kernel.org>, Tony Luck <tony.luck@intel.com>,
	"Guilherme G. Piccoli" <gpiccoli@igalia.com>,
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-aspeed@lists.ozlabs.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 2/2] ARM: dts: aspeed: baliisland: add Facebook
 Baliisland BMC
Message-ID: <c650bef6-7eb7-452e-bf89-4ddcc40de6b5@lunn.ch>
References: <20261231141254.3381544-1-peteryin.openbmc@gmail.com>
 <20261231141254.3381544-3-peteryin.openbmc@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261231141254.3381544-3-peteryin.openbmc@gmail.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261231_074532_009517_22A6FAF3 
X-CRM114-Status: UNSURE (   9.36  )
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
X-Spam-Status: No, score=-4.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 31, 2026 at 10:12:54PM +0800, Peter Yin wrote:
> Add initial device tree for Meta (Facebook) Baliisland BMC based on
> ASPEED AST2600, including I2C topology, GPIO expanders, IPMI SSIF,
> MCTP over I2C, fan board, PDB, and linking board devices.
> 
> mac0 uses phy-mode = "rgmii-rxid" because U-Boot configures the
> AST2600 MAC1 TX clock delay in SCU340 and ftgmac100 does not override
> it, so only the RX internal delay is enabled on the RTL8211F PHY to
> avoid double TX delay.

It does not matter what the bootloader does. DT describes
hardware. Does the PCB have delays?

https://elixir.bootlin.com/linux/v6.15/source/Documentation/devicetree/bindings/net/ethernet-controller.yaml#L287

From what i understand, OpenBMC have sorted out this mess if you use
their version of uboot.

	Andrew


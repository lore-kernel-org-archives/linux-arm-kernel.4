Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 058AA606A6A5
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 18:47:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=VvR+VyPO;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rjfk6/bW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=qa+DakcUNAXznFbNDIfHwEgRnmsoOdwC9at2A38P9BY=; b=VvR+VyPOuZBsYEVcmRRGDNWiXL
	sFYefUWnI46Um+l/Va731SlWJKfXnxttMQVMdCENHSLc5S0q2a0O/aSNwZWaKeqRdAQiTaI9c5djE
	vE23p8SkQ+frHyVs5UB/YgW3D39Kvy/XHWElmGWPoTRSQQuKn2VCxmeTovzWWwyNy1y/F/BMUajCb
	KV8AQKviTlWf2VoOxfyK9Ztm9bIY4Au0VPVn6C3wFHJ1DVJqozhBLR1B6Ct0Dx9JqAIrPxbhvlf3n
	m/udKAtEtnxSO0UnlHY+VIKfrcgqs/poMVA5kWFt3V92Bd4XM/GXRTWXMS6MPgpgZ9Tvu6kXeDMIx
	eDiGS4CA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZBpj-0000000FceD-0HxU;
	Thu, 03 Dec 2026 18:47:07 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZBpg-0000000FccX-1qlV;
	Thu, 03 Dec 2026 18:47:06 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id C7BF06239C;
	Thu,  3 Dec 2026 18:47:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 594DE1F00929;
	Thu,  3 Dec 2026 18:47:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796323623;
	bh=qa+DakcUNAXznFbNDIfHwEgRnmsoOdwC9at2A38P9BY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Rjfk6/bW8rdboUOJ0NoZ7CJjV4gLHGPgfBv0IiKEZF6DJCS0U/YeAcBnJpKHlHhn7
	 //aVaWtgx4fbUye6+tguSBIoeXKqXYlo1APoU1/+BFU6cok1YEwkOpaeU3vSqQ+Uwt
	 xZoPecZrbVuKMHCWYbMnxHNVCIugzPKD9MhZFtMvSGWCudsvfa0nBVgKNDpC5rBeX4
	 /tn7ZYzU7fomCNQtXn8PmgvGqzSfTv2fXjxrblBH/9uE9VjAFlsko2ewIizdyZ8ip9
	 QTZWZ8pW0rvNvnOoAykL+l9KWvCOAR+FNFaz0qbMvwmI6VfEKkllyvD4DNqVJHBVXE
	 TfRMj1t02X76Q==
Date: Thu, 3 Dec 2026 12:47:02 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Alexey Charkov <alchark@flipper.net>
Cc: Conor Dooley <conor+dt@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
	"David S. Miller" <davem@davemloft.net>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	Simon Horman <horms@kernel.org>, Eric Dumazet <edumazet@kernel.org>,
	netdev@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	=?utf-8?B?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>,
	Heiner Kallweit <hkallweit1@gmail.com>, devicetree@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	Ryan Leung <untilscour@protonmail.com>,
	Ricardo Pardini <ricardo@pardini.net>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	linux-kernel@vger.kernel.org,
	Srinivas Kandagatla <srini@kernel.org>,
	Andrew Lunn <andrew@lunn.ch>, Willem de Bruijn <willemb@google.com>,
	Paolo Abeni <pabeni@redhat.com>, Heiko Stuebner <heiko@sntech.de>,
	Russell King <linux@armlinux.org.uk>
Subject: Re: [PATCH v5 1/5] dt-bindings: nvmem: fixed-cell: Add Rockchip CPU
 ID
Message-ID: <179632362157.159438.2225855040962405763.robh@kernel.org>
References: <20261125-rk3576-otp-cpuid-mac-v5-0-b3125c9a5fc8@flipper.net>
 <20261125-rk3576-otp-cpuid-mac-v5-1-b3125c9a5fc8@flipper.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261125-rk3576-otp-cpuid-mac-v5-1-b3125c9a5fc8@flipper.net>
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Wed, 25 Nov 2026 23:36:38 +0400, Alexey Charkov wrote:
> Rockchip SoCs ship with a unique CPU ID programmed into their OTP memory,
> and compatible bootloaders derive Ethernet MAC addresses from it, so that
> boards with no dedicated storage for one still get a stable address.
> Whether a board ends up with those addresses then depends on the
> bootloader patching them into the device tree.
> 
> Describe the CPU ID cell with a compatible which also defines that
> derivation for Ethernet controllers referencing the cell as their unique
> ID, so that the addresses are available to anything which reads the
> device tree, whatever the boot flow. Index the addresses by the
> controller's "ethernetN" alias, which is how the bootloaders assign
> them. Keep the compatible vendor-wide, as only the location of the CPU
> ID differs between SoCs, and that is given by the reg property already.
> 
> Plain "mac-base" does not fit: the CPU ID is not a MAC address in either
> of the formats it allows, and may require different processing vs. adding
> an offset to the base.
> 
> Signed-off-by: Alexey Charkov <alchark@flipper.net>
> ---
>  .../bindings/nvmem/layouts/fixed-cell.yaml         | 24 ++++++++++++++++++++++
>  .../bindings/nvmem/layouts/fixed-layout.yaml       |  5 +++++
>  2 files changed, 29 insertions(+)
> 

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>



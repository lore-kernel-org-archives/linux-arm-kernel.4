Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C1C3606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 21:18:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=SHTRpaIk;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Afg5pz1/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=MYNDa//+BFUeAzjMKVd66vAeCMQ7GJNZOhEhwfV+t+g=; b=SHTRpaIkhWpRaYyRCWTtIUSgox
	uzyqndkeUeCp+IzQ6LZCiuIwWkz9bJv1kTpQcIj/42I+grV0uRPAr4AHHr7N28GUMR+DJ1fYBZ2bh
	/v429Yv5RA0x4xJvQrm0GA4ZZBVgFmPTSfvNSBl5lAN/SD0sPLHAu9jZQEDLzLoInmxFfOgnL/xWe
	Arj0ds8eH2r2Qqv9YhbDEDjrgXdqplBqsdopAMzx0zksLXjl2STuy3O2J0KTu7ZseLH1ppOhp/IOE
	lpTmrRVfs13loJS0EWMFU97IqWG4LSVO2SS2Kndkk22OEaM+47beuAP84znRS/5I8ow6dD0I8wRZI
	0wPNhJ5A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xag6l-00000007P8j-2w7U;
	Mon, 07 Dec 2026 21:18:51 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xag6j-00000007P8W-2HfL;
	Mon, 07 Dec 2026 21:18:49 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id B23E761518;
	Mon,  7 Dec 2026 21:18:48 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 143741F0093B;
	Mon,  7 Dec 2026 21:18:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796678328;
	bh=MYNDa//+BFUeAzjMKVd66vAeCMQ7GJNZOhEhwfV+t+g=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Afg5pz1/2UOluO0Jta7piWvJfBtsa0MsYvbEf3/ANSRrpdvHiBfoyUMfVBJzGXsjf
	 HBhJYI+gcpcbW/4UMfcb5Hb19SHg1FW7HQfCnLGTrZJTAv2U0QKD6QdH9f6nomba0x
	 tnAGp6wHWsgdg4hY7KDgVRAxMO7bhIEtP+6tD9tLla5fkxjO7v58p//XDYaO9iAhQt
	 MMlBSC4RBuzywLRyMYjot3MHK86TxlC13sNTf+d/aUOLgfpCwUO4hxcV+jcADrYNA6
	 wqSAnU2Jeg2vJrnlAoEwJWYEeUPRbNBRD+7OxxM5UsX76wtUiY9Va8m7/dQIOhdazv
	 57ceQtoaDceaA==
Date: Mon, 7 Dec 2026 15:18:45 -0600
From: Rob Herring <robh@kernel.org>
To: Alastair D'Silva <alastair@d-silva.org>
Cc: Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	Krzysztof =?utf-8?Q?Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>, Vinod Koul <vkoul@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>, Lee Jones <lee@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Enzo Adriano <enzo.adriano.code@gmail.com>,
	devicetree@vger.kernel.org, linux-pci@vger.kernel.org,
	linux-phy@lists.infradead.org, linux-sunxi@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org, mfd@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 1/9] dt-bindings: phy: allwinner,sun60i-a733-combophy:
 Add binding
Message-ID: <20261207211845.GA3342070-robh@kernel.org>
References: <20261130052450.177136-1-alastair@d-silva.org>
 <20261130052450.177136-2-alastair@d-silva.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261130052450.177136-2-alastair@d-silva.org>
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 30, 2026 at 04:24:42PM +1100, Alastair D'Silva wrote:
> Add Devicetree binding for the Allwinner A733 (sun60i) Cadence Combo PHY
> and register the SerDes subsystem syscon compatible in syscon.yaml.
> 
> Signed-off-by: Alastair D'Silva <alastair@d-silva.org>
> ---
>  .../devicetree/bindings/mfd/syscon.yaml       |  1 +
>  .../phy/allwinner,sun60i-a733-combophy.yaml   | 84 +++++++++++++++++++
>  2 files changed, 85 insertions(+)
>  create mode 100644 Documentation/devicetree/bindings/phy/allwinner,sun60i-a733-combophy.yaml
> 
> diff --git a/Documentation/devicetree/bindings/mfd/syscon.yaml b/Documentation/devicetree/bindings/mfd/syscon.yaml
> index 23141dd450bc..172bbba857a2 100644
> --- a/Documentation/devicetree/bindings/mfd/syscon.yaml
> +++ b/Documentation/devicetree/bindings/mfd/syscon.yaml
> @@ -31,6 +31,7 @@ properties:
>                - allwinner,sun8i-h3-system-controller
>                - allwinner,sun8i-v3s-system-controller
>                - allwinner,sun50i-a64-system-controller
> +              - allwinner,sun60i-a733-serdes-syscon

If this is just serdes, then do you need a syscon node? Could the 
address range just be part of the phy node? Another option that's been 
used is make the serdes node a phy provider. Then the combophy is also a 
phy consumer. I don't really love that either, but a syscon phandle 
should really be the last resort.

>                - altr,l3regs
>                - altr,sdr-ctl
>                - ambarella,cv75-sec-scratchpad
> diff --git a/Documentation/devicetree/bindings/phy/allwinner,sun60i-a733-combophy.yaml b/Documentation/devicetree/bindings/phy/allwinner,sun60i-a733-combophy.yaml
> new file mode 100644
> index 000000000000..5e6727acb832
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/phy/allwinner,sun60i-a733-combophy.yaml
> @@ -0,0 +1,84 @@
> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> +%YAML 1.2
> +---
> +$id: http://devicetree.org/schemas/phy/allwinner,sun60i-a733-combophy.yaml#
> +$schema: http://devicetree.org/meta-schemas/core.yaml#
> +
> +title: Allwinner A733 (sun60i) Cadence Combo PHY
> +
> +maintainers:
> +  - Alastair D'Silva <alastair@d-silva.org>
> +  - Chen-Yu Tsai <wens@kernel.org>
> +  - Jernej Skrabec <jernej.skrabec@gmail.com>
> +
> +description: |

Don't need '|' here.

> +  The Allwinner A733 (sun60i) SoC integrates a Cadence Combo PHY within its
> +  SerDes subsystem, supporting PCIe Gen3 (up to 8.0 GT/s).



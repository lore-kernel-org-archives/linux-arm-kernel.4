Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22C61606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 20:40:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Eh72DdbP;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K8Gfk2OR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:References:
	List-Unsubscribe-Post:List-Owner;
	bh=QsZsg8IQ1S6oJ14hMiIFTifRGjrjYSeKIMeb+v0jAgw=; b=Eh72DdbPw4RTOtqEvTdevnDRk7
	XZgZGh/j48vLvPyjQSJNkYyAGtkINmGgjmRp4CuQwg7KLkOsMFiGRUNb4/PVtjqKZi8CTlQq1rPa0
	EZD5a+ivgQj1jGIONlClinOLI7nl49qB7+aFJEIVcdtxsHoBaZ6aHVJ6mXPV02/pGmX6biqcE63fA
	/omFITeQybCdE5cuXMSxcEyu2NE5GzUOrrPOrYtCT7urlezqvvsJ5oha40B80g2jjqqS3jNbqKxO4
	wYPuM8J/AQAmSWKmZhNa9deE0BryeVieNBtPF5p3rljug/1bAg+D9ep2PZsAqMvIa8tnYogihJP0b
	KsTCh8dA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY7pQ-00000005nId-3ACw;
	Mon, 30 Nov 2026 20:18:24 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY7pK-00000005nIH-3u8y;
	Mon, 30 Nov 2026 20:18:20 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 724D74247B;
	Mon, 30 Nov 2026 20:18:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B9DB51F0089A;
	Mon, 30 Nov 2026 20:18:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796069897;
	bh=QsZsg8IQ1S6oJ14hMiIFTifRGjrjYSeKIMeb+v0jAgw=;
	h=Date:From:To:Cc:Subject:In-Reply-To;
	b=K8Gfk2ORpgxBO7vjzoMkhKU92I9DDd0NG7FZ1U9QjqQYKzg80pUg0UAxl633MzOZx
	 J2NcydLPidqVxW7U2MTusQ1XDWdsUWVIsiPuf68/21/2xjWJVsH2zEC23tA80PFJSh
	 qiKDazkjKv2C+1FGSBmJf1F00qnJ0VqhMMx9S6Q5ILI30HCil2hr7c9pkrO0z1Gcq9
	 6pBE0f7z5JgxgjS3D+iXk/rn9Omksv4I2Boaef1zKTs3cdjehMNi3BPwOTuxsTWcf5
	 HJiIYn7zIkuk3eDDv40QzxQ7u5WuJmFBTC45bKUMxMsPq/PftqhWbYU8m7Vjvnz+Te
	 98EeW1qdJpBJg==
Date: Mon, 30 Nov 2026 14:18:16 -0600
From: Bjorn Helgaas <helgaas@kernel.org>
To: Alastair D'Silva <alastair@d-silva.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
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
Subject: Re: [PATCH v2 3/9] dt-bindings: PCI: allwinner,sun60i-a733-pcie: Add
 binding
Message-ID: <20261130201816.GA347006@bhelgaas>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261130052450.177136-4-alastair@d-silva.org>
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
X-Spam-Status: No, score=-5.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 30, 2026 at 04:24:44PM +1100, Alastair D'Silva wrote:
> Add Devicetree binding for the Allwinner A733 (sun60i) DesignWare PCIe
> Root Complex controller.

Please structure in a way that allows multiple Root Ports per
controller.  Even if no current devices will have multiple RPs, future
ones might, and it's helpful to use a similar structure across
drivers.  See
https://lore.kernel.org/linux-pci/20250625221653.GA1590146@bhelgaas/
for examples.


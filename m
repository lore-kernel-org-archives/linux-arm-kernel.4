Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BD05606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 21:28:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=t+XQg7QI;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ri8cpwYd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=i5xtZX29XNfmANOMuDKjRc/kAPu1jARkZ1zoAolzUaQ=; b=t+XQg7QI1h1bSwuRl7e4xsOmAT
	K0sKk55+sZtm628OK1ceI/dfgUdAUcYjWrYDz2SktmKqkStf4uW/IgClHhF4JGxXKNe4VdfhLGuor
	ueWCE7mx5FNz8W+3qGXmzcxXCqkXGUqgJSgbqYmS21pRw7R64cAcCbFKip4ghSDJIoAfJWy1Yxh7Y
	8S679FfsosF6uW8jl55lc92YY9WXTHrsJYbeFVk5+NwRmk2uyrMTRj6OVf6c62Tb61UuKcKuZTWNf
	bb6Ji23yIQ24zTuVJ5ibJQAvfhdbyAu4mQEoQhvN7b38H1pRvbUE5Ojxlnyv8fKOCx+afa0sbWa6R
	naogakSg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xagG1-00000007RKi-31Pn;
	Mon, 07 Dec 2026 21:28:25 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xagFz-00000007RJg-4B7E;
	Mon, 07 Dec 2026 21:28:24 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id BBF8B43BC1;
	Mon,  7 Dec 2026 21:28:22 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5ED741F00936;
	Mon,  7 Dec 2026 21:28:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796678902;
	bh=i5xtZX29XNfmANOMuDKjRc/kAPu1jARkZ1zoAolzUaQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Ri8cpwYdu2jsJFxxQd3Ls4fnOzgzjfXH8cvxwzjxry4LuVUvVZwYHLa44a9JGl5wt
	 GLdykyJbr1CQFajLaN9FJCmGOhjZyMOoW/TdcylgCdOmg74hJ2G7YuuDOBhXHh+jJQ
	 AEe68zF8q9f2T8rLQQDcAbTH16fuwKRhTXxY0A8nVZgKwYRV5F49cWHkkNMT1v6Nx/
	 WmjGRACxpkAuxSXZuwV5qdOYSgRR8RJf/LvpfQ2l9bYGdf5McpW93itKaIalccY3zc
	 SpUrAwu77VM7N6k8cnXSsEHc+ggD1TQDWSAKMec2rV5GqpH2ZbyZqpTaER8TjxQcNJ
	 EIeskHOx05rZQ==
Date: Mon, 7 Dec 2026 15:28:20 -0600
From: Rob Herring <robh@kernel.org>
To: Bjorn Helgaas <helgaas@kernel.org>
Cc: Alastair D'Silva <alastair@d-silva.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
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
Message-ID: <20261207212820.GA3369152-robh@kernel.org>
References: <20261130052450.177136-4-alastair@d-silva.org>
 <20261130201816.GA347006@bhelgaas>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261130201816.GA347006@bhelgaas>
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 30, 2026 at 02:18:16PM -0600, Bjorn Helgaas wrote:
> On Mon, Nov 30, 2026 at 04:24:44PM +1100, Alastair D'Silva wrote:
> > Add Devicetree binding for the Allwinner A733 (sun60i) DesignWare PCIe
> > Root Complex controller.
> 
> Please structure in a way that allows multiple Root Ports per
> controller.  Even if no current devices will have multiple RPs, future
> ones might, and it's helpful to use a similar structure across
> drivers.  See
> https://lore.kernel.org/linux-pci/20250625221653.GA1590146@bhelgaas/
> for examples.

I agree, but the only thing I see in this that should be moved is 
'vpcie3v3-supply' being a somewhat standard PCI slot signal. 'phys' 
might be, but really we don't know for controller specific things 
what could be per RP until we have more than one RP. If there is more 
than 1 in the future, then that's going to be a new compatible and 
binding anyways.

Rob


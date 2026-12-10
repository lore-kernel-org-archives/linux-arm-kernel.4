Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7336606A688
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 14:58:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=X/Tqz7fr;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OwE+BdYP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Wis8kvuML9RgJmq1rMiokRZp38/ILTSGZy9WnVH+aZ4=; b=X/Tqz7frHfC6QHCUMijkEByaY8
	JtOhj/Hrc4Ownxnww9XMu+JnsZ9ZVNi/b5XvcHgqGxiMTNI91lsy0zmMq4ma8/6s3TYP/W8YwMEZe
	epqs95yqoYk+3UlAakGRkEE/g5U50HSiZASeGrgkwBt8O5WAQ5P3PCd6dY0LfkXPUlmP0zHTf54pS
	zRuW7yD+Y1WJwlGcxl4c6fIheURF6+X3q78a7oJFIWqhDsVKrLnqxamHFhtcAIo3DabZ/jMT8aEc2
	94FEuBDRABI11r+pC+bed2tCwMo/Oikvpsa9vnzEW/x/JJ8PRe4AijPXdgD7hHSxt9OH+MVOFKNjw
	wQ9vOQaw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbfbF-0000000FcrK-3efW;
	Thu, 10 Dec 2026 14:58:25 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbfbA-0000000Fcll-238G;
	Thu, 10 Dec 2026 14:58:20 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 279DD435F4;
	Thu, 10 Dec 2026 14:58:20 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0B7A31F00A20;
	Thu, 10 Dec 2026 14:58:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796914700;
	bh=Wis8kvuML9RgJmq1rMiokRZp38/ILTSGZy9WnVH+aZ4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=OwE+BdYPFHFGuysXQqAk+4j29BZwZMM6Q2soIVxG//1Bl8EI9Y9Cij8aaWLqPpUyr
	 IyNTpB8HxZz8NxwLXFnf8tPXUb05ECioIxut8e0Lzkbbjzjeq77il3VlBF7E6u7z9p
	 frVQ8HuynW40zUO2EfN/hOK40XImPhELmVVEIQNfwj3hMx8D9ym29qDL2JAecSkfsy
	 uXS+jwKff9tY8MBEhPqyYKtt3cG85S2tJ4in5u3X8U3Mr9iyzeLfyVnmIw6F+9aU2x
	 1YYdWy0qW06G2InuDJVd08TpsuhUGl1emeCowg6iSHjp3EEp3dXsTW2OPV9c9x62rC
	 xEtIBnqiK+o9A==
Date: Thu, 10 Dec 2026 15:58:14 +0100
From: Niklas Cassel <cassel@kernel.org>
To: Bjorn Helgaas <helgaas@kernel.org>
Cc: Lorenzo Pieralisi <lpieralisi@kernel.org>,
	Krzysztof =?utf-8?Q?Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Rob Herring <robh@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>,
	Heiko Stuebner <heiko@sntech.de>,
	Wilfred Mallawa <wilfred.mallawa@wdc.com>,
	Sebastian Reichel <sebastian.reichel@collabora.com>,
	Shawn Lin <shawn.lin@rock-chips.com>,
	James Le Cuirot <chewi@gentoo.org>, stable@vger.kernel.org,
	Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>,
	linux-pci@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Subject: Re: [PATCH] PCI: dw-rockchip: Clear stale link down interrupt before
 unmasking it
Message-ID: <axq-Bmjwd61Qsbfw@ryzen>
References: <20261123121217.1107902-2-cassel@kernel.org>
 <20261209172221.GA1661827@bhelgaas>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261209172221.GA1661827@bhelgaas>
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

Hello Bjorn,

On Wed, Dec 09, 2026 at 11:22:21AM -0600, Bjorn Helgaas wrote:
> On Mon, Nov 23, 2026 at 01:12:17PM +0100, Niklas Cassel wrote:

(snip)

> Applied to pci/for-linus for v7.4, thank you!
> 
> b376b3ff9cb0 appeared in v7.3-rc1 on August 30.  I guess there's not
> much testing of this platform.

The problem was reported:
https://lore.kernel.org/linux-pci/08cc96c5171fc969b074371692e6d95d46eba60b.camel@gentoo.org/

on a Quartz64 Model B, which uses the RK3566 SoC with a PCIe 2.0 x1 PHY.

This is different from e.g. the popular ROCK 5B board which uses the
RK3588 SoC with a PCIe 3.0 x4 PHY.

For some reason, the problem was only seen on the Quartz64 Model B.


Kind regards,
Niklas


Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A83A606A321
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 19:30:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xEd6G9hH;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n573zPLs
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=A7uA35qgcX/AlmKnHn1kepZ+WYsIzAN2Jgkexv6kURA=; b=xEd6G9hHS32nMx8aGf3n9NawCZ
	l9Fj4kXPLc011hdaN7aiA2j1Ew1/KF5M/zAFXXd7+7wlzkaJKwRXfowW9I7LL61JuQaxipMgBCV4T
	wnPz94aHw0XT7Uv0E6bFaMPaC+mnJxDnUl5n5IYowcfHbge2lp0Mf3WPZEbTUMgWQ7/sgYDTOUUnC
	f/OZ8JL9h5R1znrFhhKfvbWI66f/KYl7KlSxbDZu5UsxLOfRONzqAc+1x23YfR6TgDesLDzMuNPmm
	fHcbwfHrqKn9C5dYI1D+hex70rO+93h98csPZ3E57cx/988ZqD8bj1ulnZV5lPGKJdtNu/PS1Nnlq
	IGqVQboQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdYEA-0000000BTD7-0acQ;
	Tue, 15 Dec 2026 19:30:22 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdYE8-0000000BTCn-3W2W
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 19:30:20 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 96E8643BBB;
	Tue, 15 Dec 2026 19:30:20 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 23DD11F00936;
	Tue, 15 Dec 2026 19:30:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797363020;
	bh=A7uA35qgcX/AlmKnHn1kepZ+WYsIzAN2Jgkexv6kURA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=n573zPLsxLd90yOtjup5tT4Q8fgmFwuz19bV08sJvvQMhCSTWDAkbo7ayQF2Ke72g
	 SAcEdWXsEjEEIhevGho4fJYOVoPEB+iy+b4fr18Q49zfN6E0DVwxWrhjIfL8TmRRe4
	 Vu4uA0g2WSJx1zAQRW2HAb39S2xrLE2crNKF0w5LDtJLB9PTcgyFmt1o7lTg12Kuv9
	 EJuCfD3C7d6Y2gWvaY0VCt8ZQQE3ye/AIODy+b3Nj2dNuv1t5l+XR5cB3425JSU5Cl
	 vL7MS7PQHpw2AI5Lj6jZ8t7nfz9pJGUAixrQzftjoTEUTc4GgS7zl3OFY4yf+FSX4V
	 CEgDxjP6Ssu6Q==
Date: Tue, 15 Dec 2026 13:30:18 -0600
From: Rob Herring <robh@kernel.org>
To: Mikko Perttunen <mperttunen@nvidia.com>
Cc: Will Deacon <will@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	Krzysztof =?utf-8?Q?Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, linux-pci@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org
Subject: Re: [PATCH] dt-bindings: PCI: host-generic-pci: Drop ats-supported
 definition
Message-ID: <20261215193018.GA112499-robh@kernel.org>
References: <20261204-b4-pci-ats-schema-cleanup-v1-1-027430617314@nvidia.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261204-b4-pci-ats-schema-cleanup-v1-1-027430617314@nvidia.com>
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 04, 2026 at 12:11:46PM +0900, Mikko Perttunen wrote:
> The ats-supported property is now defined in pci-host-bridge.yaml in
> dt-schema. Drop the duplicate definition.
> 
> Signed-off-by: Mikko Perttunen <mperttunen@nvidia.com>
> ---
>  Documentation/devicetree/bindings/pci/host-generic-pci.yaml | 6 ------
>  1 file changed, 6 deletions(-)

This needs to wait at least for a release. Unfortunately I just tagged a 
release without it, but I do another one soon.

Rob


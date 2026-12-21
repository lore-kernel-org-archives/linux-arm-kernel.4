Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21F4F606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 10:57:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=o+tkkS50;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YWXnwv/b
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=jGwxv5lf4bDvzdoajIgdZyXDjWlDgai+DiP+XCgp4WU=; b=o+tkkS50cLj5uo0o8LXy2l2SIa
	TtN0aSnwav7Re96R2NOikb/BRfPzC1YaZhE+EKn4ukJeYXPw3awgF3QGalBzelyVrXO5W02zs2uMy
	x54o3hXiaXnDvPAwnld1ERYAoUSVTNyO0b0bomb41JFZd5U+YTFhD5Dau/LeN6QTlKWUNwyqpetEz
	ZM3OaMJAG+swtL6rY7yfHNAsPrQ6bb39PjxrKluD5lAIljtlh/rMl32CNSOKXE41fxpRx5QjWSO9H
	sGqcFShXiUozrVB3KkVNFLdR/Dek/lOV7SM2uzikvNntgGZZY/FHRA74N3InOIZEasugQz56dL5k4
	50d2aCMg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfb4g-00000007moM-42yO;
	Mon, 21 Dec 2026 10:57:02 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfb4g-00000007moG-0mu0
	for linux-arm-kernel@lists.infradead.org;
	Mon, 21 Dec 2026 10:57:02 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 92A9E42F0B;
	Mon, 21 Dec 2026 10:57:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BD44E1F000DA;
	Mon, 21 Dec 2026 10:57:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797850621;
	bh=jGwxv5lf4bDvzdoajIgdZyXDjWlDgai+DiP+XCgp4WU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=YWXnwv/bUQv58/KvNHxJxPS7mGrZ8yFI/WSonq5UC49wDZvBDCs8EVORoFKhqKWGe
	 Mubha3WeNdx7Wm/2oksAkeIJR5XN1Z2MF9AOy2J4U/aOpgdciOGu8M7AEu7aPENbsv
	 faJjNA5hjcAfePjl+jONTx3Q5bq+TWzvF09rIYSoRSZd1jG4cKB4JhGduYozd+6QOb
	 A6H/9wiNeINY4lrC7NSedd81TaZ8UdC84B2T6AT7B19lUNI1gXguyjiKnakTiLzYBy
	 8SQkf59bKqtWw9KtjGVIM8XJFM/VrlAiervyU6DFWtW7Gw3yDWB967RegoSyd2cl0R
	 XNvIv2wH6heqg==
Date: Mon, 21 Dec 2026 11:56:58 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Shailesh Rokade <srokade@marvell.com>
Cc: linux-pci@vger.kernel.org, dingwei@marvell.com, salee@marvell.com, 
	Thomas Petazzoni <thomas.petazzoni@bootlin.com>, Lorenzo Pieralisi <lpieralisi@kernel.org>, 
	Krzysztof =?utf-8?Q?Wilczy=C5=84ski?= <kwilczynski@kernel.org>, Manivannan Sadhasivam <mani@kernel.org>, 
	Rob Herring <robh@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org
Subject: Re: [PATCH 1/6] dt-bindings: PCI: marvell,armada8k-pcie: Add
 marvell,system-controller
Message-ID: <20261221-macho-sociable-velociraptor-1ad5a0@quoll>
References: <20261211060925.1324058-1-srokade@marvell.com>
 <20261211060925.1324058-2-srokade@marvell.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261211060925.1324058-2-srokade@marvell.com>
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
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 11, 2026 at 06:09:18AM +0000, Shailesh Rokade wrote:
> Document the optional "marvell,system-controller" phandle. The
> pcie-armada8k driver uses it to reset the PCIe MAC through the system
> controller's soft reset register.

Does that mean that "system controller" is a reset provider?

Best regards,
Krzysztof



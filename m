Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8C6D606A322
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 16:29:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=sYYEi2Xo;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WJPi8sMe
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=NK5kGz0mTLWHxRH3A1HkFmPtXZ9/l8STCRe27DUse4g=; b=sYYEi2XoxK3qbgAsTsqmSGivYj
	N0Uszjxz3p0V51BbgE9C+r6VLVGtvfnkwGiXvWiF6IVcwEkSl9u3ToKjYV+jG+h3alewuc9RuBusp
	cyFQxXWx3mik5TohRoMF4JLRdve4L2ZkTCglc6ByUqzrD/dsV9WQ8pb4b3u6iKRPtkGAT7dn0Nn0B
	JD6X69Xq4+toTlzgZLVClU2fMChTYEPKiaYM+Fk11gPI2OwtmQbtkZo0bbjKRg0WnnqndMM8crUrv
	wEFCwdoq8wjuzR45kFmsUdn6TpaV8fDODsdR2YbzbKLvD7FWQ9SXNXXRtI1UW5zoo7lviajxmHf/S
	Er+SOHIw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ9g0-0000000FHY0-38Qa;
	Thu, 03 Dec 2026 16:28:56 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ9fz-0000000FHXD-3jkC
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 16:28:55 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id E8C3A4020E;
	Thu,  3 Dec 2026 16:28:53 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8EBF91F00896;
	Thu,  3 Dec 2026 16:28:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796315333;
	bh=NK5kGz0mTLWHxRH3A1HkFmPtXZ9/l8STCRe27DUse4g=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=WJPi8sMeDPiXfHVysc9IZqgo7bWTkJNU/em92hjd7o3sPZKxf4H79gQZs0eLshzfH
	 OITXUW67/jnI5JKfsxJwJXzeJmfhb/J4fGp+GzRYJ7Q6H98sm+Zrrhq30fqU/k7hZr
	 nRvnHxFO00S7mCsTf/OXH1vinwLJdVvlRrV5lFLtPoCtPX4vnTv70swTtjD2INFO4q
	 JjGCkzP01QJM90jTxVMPucxWm8ldHJsncNLPKRMujcXI7l2t7bQCksTbn7vLYusySf
	 rtNSEDY7D/Yaf4oFV0DGzjTAUQcIO3FnHY6QchxEfvLHGTkVorlD6XwIad3j3hUYeP
	 q4akvpNGa/c9w==
Date: Thu, 3 Dec 2026 10:28:51 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Fil Dunsky <filipp.dunsky@gmail.com>
Cc: Philipp Zabel <p.zabel@pengutronix.de>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Hans Ulli Kroll <ulli.kroll@googlemail.com>,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
	"David S. Miller" <davem@davemloft.net>,
	Russell King <linux@armlinux.org.uk>,
	Linus Walleij <linusw@kernel.org>,
	Eric Dumazet <edumazet@kernel.org>, netdev@vger.kernel.org,
	Jakub Kicinski <kuba@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	Paolo Abeni <pabeni@redhat.com>
Subject: Re: [PATCH net-next v7 1/3] dt-bindings: net: Add Cortina CS7542
 network engine
Message-ID: <179631533038.3298179.5428639229760093522.robh@kernel.org>
References: <20261203-b4-cs7542-ethernet-v7-0-5d9a6ff7bc96@gmail.com>
 <20261203-b4-cs7542-ethernet-v7-1-5d9a6ff7bc96@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261203-b4-cs7542-ethernet-v7-1-5d9a6ff7bc96@gmail.com>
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


On Thu, 03 Dec 2026 02:55:53 +0300, Fil Dunsky wrote:
> Describe the CS7542 network engine register windows, interrupts, GMACs
> and reserved queue-manager memory. Require exclusive ownership of the
> seven NI/FE/TM/SCH/QM/DMA/NI-XRAM reset controls from the global provider.
> The shared DMA line includes both LSO and SSP. Use rgmii-id for the
> example switch peer which inserts RX and TX clock delays.
> 
> Signed-off-by: Fil Dunsky <filipp.dunsky@gmail.com>
> ---
>  .../bindings/net/cortina,cs7542-ethernet.yaml      | 162 +++++++++++++++++++++
>  1 file changed, 162 insertions(+)
> 

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>



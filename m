Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 853BE606A322
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 15:18:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FroH2ENk;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zovh5l1a
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=0pelI8RzYn7DAZZJRPLo2wv7DYdkYijIjAkI5FlFlrI=; b=FroH2ENk9D1POS4PUat4b3yRsM
	AGHTGCUFqoEszY/6iXe0XDpiKH8MCPSStaqRr3bB0dMOgAh3nLzHfV8/EyN8NqUmZnumepxFWVXEk
	Id+tgq8usmoiqY+Bek4y43arBUu0ZPsE1BSydFuEha+CmGohWoqQ2Kla+v6AJFYaVfxvbofM4eeeH
	EUDNKv8/iAmU5tA6FdlInFAaqwjS6aJ7hqNYjYe+13sREHtPr4DJyYu1F4whfjvYjiD/xP+KkJ+4F
	WbyJHKdZgGpeAhpsGnPyPp1UsbG9yBnqxCCntoFuo/VClK7NemgaS3hs+5wrRUX5dAI3NbQyANw+d
	BTyhkZsg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZV2y-00000000jZF-0iCJ;
	Fri, 04 Dec 2026 15:18:04 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZV2L-00000000jQY-0Vyq
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 15:17:36 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id C2EA4423BE;
	Fri,  4 Dec 2026 15:17:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5BBB41F000C2;
	Fri,  4 Dec 2026 15:17:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796397444;
	bh=0pelI8RzYn7DAZZJRPLo2wv7DYdkYijIjAkI5FlFlrI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Zovh5l1aD+ivajbMlg3lkEfNbM7ZsUNwP40uKrLGWWg+h4g4amKQBtI27SGb3Z87q
	 mBu9I72MLeLmoNavQZstaYGU1k7ZcHXX49xfSpOADjukNZuTkcgNJoC0T2DvbQnCof
	 vSmXGGATw3VyJ1iz190Vnw1o1MK68qjsMtyBkdLdqYSGjbQbJbdVBCfAU38dhfa+L8
	 2OAtLjdKAe96IALepJ6uOeyNR9+innJdw61HkRlLkgTYJ8PlWU1TXF1y+y+RQxzLKA
	 eJ9cZicAKqS5xqCIFgQc4q1wAJb1Z7Qf4u2pD75JFeCyQRWiiINYFk6aXoOUJGmLR8
	 U/7rB78lDulSw==
Date: Fri, 4 Dec 2026 09:17:22 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Enzo Adriano <enzo.adriano.code@gmail.com>
Cc: Cristian Filipescu <filipescu.cristian@gmail.com>,
	Jerome Brunet <jbrunet@baylibre.com>, linux-kernel@vger.kernel.org,
	Lukas Schmid <lukas.schmid@netcube.li>, samuel@sholland.org,
	wens@kernel.org, Daniel Golle <daniel@makrotopia.org>,
	Alexander Sverdlin <alex@sverdlin.org>, linux-sunxi@lists.linux.dev,
	Norman Herms <dockseed@proton.me>,
	Junhui Liu <junhui.liu@pigmoral.tech>,
	linux-arm-kernel@lists.infradead.org, andre.przywara@arm.com,
	Maxime Ripard <mripard@kernel.org>,
	Jun Yan <jerrysteve1101@gmail.com>, conor+dt@kernel.org,
	devicetree@vger.kernel.org, Alastair D'Silva <alastair@d-silva.org>,
	jernej.skrabec@gmail.com, Pablo Mazzini <pmazzini@gmail.com>,
	Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>,
	krzk+dt@kernel.org
Subject: Re: [PATCH v7 1/5] dt-bindings: arm: sunxi: document Radxa Cubie
 A7A, A7S and A7Z
Message-ID: <179639744236.3263934.1743619792647968431.robh@kernel.org>
References: <20261203-a733-cubie-a7s-dt-v7-0@gmail.com>
 <20261203-a733-cubie-a7s-dt-v7-1@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261203-a733-cubie-a7s-dt-v7-1@gmail.com>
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
X-Spam-Status: No, score=-16.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Thu, 03 Dec 2026 11:24:58 -0500, Enzo Adriano wrote:
> The Radxa Cubie A7A, A7S and A7Z are single board computers based on
> the Allwinner A733 SoC.
> 
> Add their board compatibles to the Allwinner platform binding.
> 
> Link: https://lore.kernel.org/r/20261111134919.90264-2-vinicius.eduardo.pedrosa@gmail.com
> Co-developed-by: Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>
> Signed-off-by: Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>
> Reviewed-by: Andre Przywara <andre.przywara@arm.com>
> Signed-off-by: Enzo Adriano <enzo.adriano.code@gmail.com>
> ---
> Changes in v7:
> - Use one items list with an enum for the three boards, as requested.
> - Rewrite the commit message without the vendor link and add Andre's
>   Reviewed-by, which was conditional on that.
> 
>  Documentation/devicetree/bindings/arm/sunxi.yaml | 8 ++++++++
>  1 file changed, 8 insertions(+)
> 

Acked-by: Rob Herring (Arm) <robh@kernel.org>



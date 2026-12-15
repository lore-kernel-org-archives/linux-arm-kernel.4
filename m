Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3B0D606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 05:16:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3+tk0nGL;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KYkkefdW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=O1UVzPjL0HHWXokMphsE7xHrkGEsKpQZe5vPJm6fk9A=; b=3+tk0nGLh3/GWxvF0sMhN6FTCp
	iuTzYs76F1mX+Rgqrv3/oilYvshPZjljZk1Ca8R/pkHM++0DzmW92EM0mOa1RqE7hdeccsyNmsLhE
	7VQskEaXeIx8dBoEqjz78Rke7XsYrH3ohkSWEpvuRiIL1XK6XGHfzbuTKatu3UiHHbgn7uDxkWauE
	Y9G4nSZrbUFD9tB6ZnmmwWxlVocpJA3n5/52Q9BMD9njJE/uPGQ/5ibb0ogoCpn/AeB+mf8LxqWWq
	GExuo+O+ULmbwY48C8r5kapomrtb9WSEYXbAI8eCCUEq8z9MPb2lDYZct7GYuXow74AfBeX1N/FtJ
	KFdeu+MA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdKtY-00000009dx8-1Sx2;
	Tue, 15 Dec 2026 05:16:12 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdKtX-00000009dww-34vo
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 05:16:11 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id A4C276183E;
	Tue, 15 Dec 2026 05:16:10 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9222B1F00936;
	Tue, 15 Dec 2026 05:16:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797311770;
	bh=O1UVzPjL0HHWXokMphsE7xHrkGEsKpQZe5vPJm6fk9A=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=KYkkefdWr9lwpuc8brXJQyXtE5U6XAgQFKHrysPm/5wGcA67MelFiII9JT1NITzXL
	 waeEbYSoCHgmm7iR4Kq3ypfhgkGldCiYwvkkbAAVia4ofFrVsZB6DyrZIRP7GmMMaV
	 rjTy0h4+ik893rvZAo751ZjWTL8wiVb4XdcgMmO/a8IhAfU7+CwYEP4cpHGKytPv7S
	 aHP7nzXgJaRUwfpKiz+BuRFlwBIulw1vYKKYjIBrjMY51EhtH+JLDWMzVjBIth0uXv
	 Lnhyem8rHvxRxSRDLngKR1jQREIDZhM2CESoNGte198PhtF40q5RlkRx7HvImB5CZM
	 lCjZCl68j4Kkg==
Date: Tue, 15 Dec 2026 06:16:07 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Angelo Compagnucci <angelo.compagnucci@gmail.com>
Cc: Russell King <linux@armlinux.org.uk>, Rob Herring <robh@kernel.org>, 
	Romain Perier <romain.perier@gmail.com>, Conor Dooley <conor+dt@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, devicetree@vger.kernel.org, linux-clk@vger.kernel.org, 
	Stephen Boyd <sboyd@kernel.org>, Jerome Brunet <jbrunet+clk@baylibre.com>, 
	linux-kernel@vger.kernel.org, Brian Masney <bmasney+clk@redhat.com>, 
	Daniel Palmer <daniel@thingy.jp>, Daniel Palmer <daniel@0x0f.com>, 
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v3 9/9] ARM: multi_v7_defconfig: Enable MStar/SigmaStar
 Armv7 SoCs
Message-ID: <20261215-rousing-gleaming-saluki-69c5b0@quoll>
References: <20261211135837.1216279-1-angelo.compagnucci@gmail.com>
 <20261211135837.1216279-10-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261211135837.1216279-10-angelo.compagnucci@gmail.com>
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


On Fri, 11 Dec 2026 14:58:37 +0100, Angelo Compagnucci wrote:
> Enable the MStar/SigmaStar Armv7 SoCs, like the SSD202D. Mainline
> supports several boards with them, like the BreadBee, the M5Stack
> UnitV2, the Miyoo Mini and the Wireless Tag IDO-SBC2D06-V1B.
> 
> ARCH_MSTARV7 selects the interrupt controller and the MPLL clock
> drivers, and the CPU PLL, GPIO and RTC drivers default to it. Also
> enable the watchdog driver, which has no default.
> 
> Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
> ---
>  arch/arm/configs/multi_v7_defconfig | 2 ++
>  1 file changed, 2 insertions(+)
> 

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof






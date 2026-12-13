Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9566606A689
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 13 Dec 2026 09:33:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jYr0SV6H;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pu0ZP+SR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=UwbgLvrwUd9fLt27cIgj8XRLb4nuQud45BfxlAbdu+c=; b=jYr0SV6HsLJHRM
	zX/MYgiUaYUKK8rXuEtnEZ7XkEV0t76UHifNfyDsl8P5XEtKaZx8yxZlgSEGNUaFZ8DD1ML/RDYba
	8NVikKy4TBWkDVkTixsJMl5fyf7at9ZyEv2EwG4fHzs4fzPFV1iR8mpjDM1ePzpZPwPPB5hnx71ho
	V8FW0wNFh+/ma51dscD+ZZKflh46SON4BPk1wDB9UkaIoI5zRq2O1hdRYHFZz8T/8T7qhlDTXYCSz
	bFprcjT870cj17C4O6Y5+b0yurQLmEvmn/c7J/OSXv9HHAr9kwdqOy3HEEVmc2uUGqZ3+2sucDcK7
	59xLojPkgqPOaU7SCOvA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcfwz-00000004R8c-33ZO;
	Sun, 13 Dec 2026 09:33:01 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcfwy-00000004R8C-115o
	for linux-arm-kernel@lists.infradead.org;
	Sun, 13 Dec 2026 09:33:00 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id BCA16407C0;
	Sun, 13 Dec 2026 09:32:59 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 579861F01562;
	Sun, 13 Dec 2026 09:32:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797154379;
	bh=UwbgLvrwUd9fLt27cIgj8XRLb4nuQud45BfxlAbdu+c=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=Pu0ZP+SRdrRyDuJDDykUQ4Y0bsvR8AHX8gt2jlTwnmKGyr/upNhz4X+R47gk1bhIj
	 FiHK8tiOCofbZ4dLHFbsy2aPf9yM1r7JtxnjJp7BNgWBJGRlP0Ow9DhF/DSi5m7kOX
	 O2e6lPAKqAtW1UGNZC9Y6cIhMH09uMoKdWAej+9sbEnXuuHzkYOirPgHs6MjPJltv2
	 rv071hylrgBodz9NEuPnh2CRRWUcDF5HwpExi8K0rNmlQt1wKgMmtrREjytqbomugB
	 UmutdMsKSYGsyycEKANiWK81e3ZeGZWxXCxbuA5Bf6hqScgrpZ4tlB5AcCdiWV47Mt
	 2nhv+Ul0eqBJw==
From: Chen-Yu Tsai <wens@kernel.org>
To: andre.przywara@arm.com, robh@kernel.org, krzk+dt@kernel.org, 
 conor+dt@kernel.org, jernej.skrabec@gmail.com, samuel@sholland.org, 
 Enzo Adriano <enzo.adriano.code@gmail.com>
Cc: Maxime Ripard <mripard@kernel.org>, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev, 
 linux-kernel@vger.kernel.org, Junhui Liu <junhui.liu@pigmoral.tech>, 
 Jerome Brunet <jbrunet@baylibre.com>, Pablo Mazzini <pmazzini@gmail.com>, 
 Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>, 
 Alexander Sverdlin <alex@sverdlin.org>, Jun Yan <jerrysteve1101@gmail.com>, 
 Lukas Schmid <lukas.schmid@netcube.li>
In-Reply-To: <cover.1795034153.git.enzo.adriano.code@gmail.com>
References: <cover.1795034153.git.enzo.adriano.code@gmail.com>
Subject: Re: [PATCH v4 0/3] arm64: dts: allwinner: add A733/Cubie A7S
 support
Message-Id: <179715437611.448095.17599463821507333509.b4-ty@kernel.org>
Date: Sun, 13 Dec 2026 17:32:56 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.14.2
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
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 19 Nov 2026 13:09:12 -0500, Enzo Adriano wrote:
> This series adds the initial Allwinner A733 and Radxa Cubie A7S device
> trees for UART0, the AXP318W PMIC and 3.3 V microSD.
> 
> Base: sunxi/for-next (03b3355ed7a39b4416f0d0a39061479b1aa13196).
> Previous posting (v3):
> https://lore.kernel.org/r/cover.1794227241.git.enzo.adriano.code@gmail.com
> 
> [...]

Applied to sunxi/dt-for-7.5 in sunxi, thanks!

[1/3] dt-bindings: arm: sunxi: document Radxa Cubie A7S
      (no commit info)
[2/3] arm64: dts: allwinner: add A733 SoC description
      https://git.kernel.org/sunxi/linux/c/87267954416b
[3/3] arm64: dts: allwinner: add Radxa Cubie A7S board
      https://git.kernel.org/sunxi/linux/c/fcb1d7216142

Best regards,
-- 
Chen-Yu Tsai <wens@kernel.org>



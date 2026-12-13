Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 024CD606A69F
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 13 Dec 2026 09:33:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Q+JhTovL;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XDcNfwBN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=yJF6VPhF+d8I8bJW4DETvNoRCnq495UgCqU2PIos6mU=; b=Q+JhTovLksSOkH
	vISmVjTHY3MGeIsvWeXNTzdvwTbVwxTKYwqsrmnceD+Q3UNoMNNb2MosfgF3pu/AgmLmCPONqSlBB
	V/Dd70yFWTLFhLQTvHWlXvj7mDSqFGssgnqwRpP+wIeUvTtCejpo6/rLLyxIK3IYWM/k8QSrtZ/0I
	0GKWznW4UZoqasrLanP+azKAzLTeJHxcHe+/C51a1Ar06EW9Sv/XfDxll6vh4HHjrSaGSO5e7f43S
	9XaZat3JCBGxpBzgyo0Th5Wrc98RUEcaD1kI3beZlNCrA78KPMGCqrX57JWNJf6Gd8nPL51LuCPtX
	7m2SST6Ye6y8F0JVN7og==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcfx6-00000004RCt-0Erj;
	Sun, 13 Dec 2026 09:33:08 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcfx2-00000004RAP-1xZg
	for linux-arm-kernel@lists.infradead.org;
	Sun, 13 Dec 2026 09:33:04 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 91C5361925;
	Sun, 13 Dec 2026 09:33:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 15F7C1F01562;
	Sun, 13 Dec 2026 09:32:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797154383;
	bh=yJF6VPhF+d8I8bJW4DETvNoRCnq495UgCqU2PIos6mU=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=XDcNfwBNGCT6q40tSsc1Nbm+FJeRdgr7hBWGLpothcOl+l4DVr17eiti7TtsBQVXt
	 MlCz1h3EcDDZHs3uIebsQqHzdYn+HgOZs6+ZG/gi2HVoQKif3gf6DXDqgIXNCxduK6
	 FhFlGWHTTRl7rfMSVc8CnxVYrZt1TL2Nqi4XZ5gN1sjlqLFaKEs2MnWv81IjeVqIdT
	 qvIa3IVycrYpfcTHE2etRO8MvFcT9LZiwkkVOSvrXwpki7JWalww8wCJLjyOkQ+x15
	 0gAf0JL7RkDeIk9lKfuUMnokEq6OUUOJf+gF5LNXlzzifWP/2quoRFZbxNSC9VKaKa
	 M6vkCyNDYVirA==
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
In-Reply-To: <20261121-a733-cubie-a7s-dt-v5-0@gmail.com>
References: <20261121-a733-cubie-a7s-dt-v5-0@gmail.com>
Subject: Re: [PATCH v5 0/3] arm64: dts: allwinner: add A733/Cubie A7S
 support
Message-Id: <179715437983.448095.3395221402258328986.b4-ty@kernel.org>
Date: Sun, 13 Dec 2026 17:32:59 +0800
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

On Mon, 23 Nov 2026 12:42:18 -0500, Enzo Adriano wrote:
> Add initial Allwinner A733 and Radxa Cubie A7S device trees for the
> console, PMIC, microSD, LEDs and EEPROM. The Cubie A7A compatible is
> for Andre Przywara's forthcoming DTS:
> https://lore.kernel.org/r/20261122004008.0ee8e16d@ryzen.lan
> 
> Base: sunxi/for-next (2ba07dfcd45bb6ec414e68213620490548fd5aec).
> Previous version:
> https://lore.kernel.org/r/cover.1795034153.git.enzo.adriano.code@gmail.com
> 
> [...]

Applied to sunxi/dt-for-7.5 in sunxi, thanks!

[1/3] dt-bindings: arm: sunxi: document Radxa Cubie A7A and A7S
      (no commit info)
[2/3] arm64: dts: allwinner: add A733 SoC description
      https://git.kernel.org/sunxi/linux/c/87267954416b
[3/3] arm64: dts: allwinner: add Radxa Cubie A7S board
      https://git.kernel.org/sunxi/linux/c/fcb1d7216142

Best regards,
-- 
Chen-Yu Tsai <wens@kernel.org>



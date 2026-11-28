Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37959606A323
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 28 Nov 2026 20:01:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FDvaGjKk;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=N7S6bnPT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Subject:Cc:From:
	To:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=heqydbLAjtfgYMTdmuePunuCRoFt9wn/qJUJqvCxjnE=; b=FDvaGjKkYrhzKF
	6VGZIM8ApXTic5BwGV1xKENKS6htZXkflsLNobrtKQtGBNn40uY4UdxLdJPDkfp3tNwzndgYydwo1
	KBWHLmS5q5Ruie2ojauZ06W3AtWQlW+vI12Jn3YQCaBT10IXs1cTOWtyZMQuqPtZZYS09liSH/OoD
	YKKa1JIq9HrstcdqwJTF4KcWaHNkXQOoc8W6QC/Ikdyrn4hpAKm+ndZNP1XCZp1yM49gwKi1IaO+x
	27XXVlF/3b9eZircn+nLyVtBe51dilw64CeTZXPHkRi5SlHGrtiP9y3K9ge9ymyUSj4N/tGlLs7rY
	TaVL8Ez0vD3u/pvPYmzw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXObv-00000001A3D-0Cks;
	Sat, 28 Nov 2026 20:01:27 +0000
Received: from mail-244123.protonmail.ch ([109.224.244.123])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXObs-00000001A2s-1BVf
	for linux-arm-kernel@lists.infradead.org;
	Sat, 28 Nov 2026 20:01:26 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1795896080; x=1796155280;
	bh=heqydbLAjtfgYMTdmuePunuCRoFt9wn/qJUJqvCxjnE=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=N7S6bnPT05lTwARux/vumDAsTtNHYgkBfovrQ8HLAr9anCPI3NrdAoORDhlnAAGTE
	 coXjFepxDYNIg87gb9IhhOA6DkM6wBE6jh9Orl/jP5IT6Wb+/kvgYgCECiXnXt5cbR
	 Q7sD3Y/8gWVk73M70tsExCgh3nlv3lTD3neNuGuCXRQnpImLWLAKm8ZrIlFltNvNQd
	 DCEARf253zrBibC6frNx5dMXNY+paGwRn5Ua8Z5t89B1T3C9DyELWGnHgaN/b0F537
	 cmcvos+8BVLEYvbResXOfe2JQMKecbH/EHUf20OrM6zU5C4FI8fTkcMDZ8ui1D3XaA
	 uTZkhOraxIE8Q==
Date: Sat, 28 Nov 2026 20:01:12 +0000
To: Daniel Golle <daniel@makrotopia.org>
From: Norman Herms <dockseed@proton.me>
Cc: Enzo Adriano <enzo.adriano.code@gmail.com>, andre.przywara@arm.com, jernej.skrabec@gmail.com, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, wens@kernel.org, samuel@sholland.org, Maxime Ripard <mripard@kernel.org>, devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org, Junhui Liu <junhui.liu@pigmoral.tech>, Jerome Brunet <jbrunet@baylibre.com>, Pablo Mazzini <pmazzini@gmail.com>, Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>, Alexander Sverdlin <alex@sverdlin.org>, Jun Yan <jerrysteve1101@gmail.com>, Lukas Schmid <lukas.schmid@netcube.li>, Cristian Filipescu <filipescu.cristian@gmail.com>, Alastair D'Silva <alastair@d-silva.org>
Subject: Re: [PATCH v6 2/5] arm64: dts: allwinner: add A733 SoC description
Message-ID: <jnkvkeEaQj2vKU7QG1lBqq8HVnuERMCGLEfvfOF6jNJ5nil9PzhfwQGgJNSGcFBl8UUyGG0J0e8vFYEiweZ0PMeLXRg7lSX-6uPWoq11114=@proton.me>
In-Reply-To: <awrsYdpvQe15l8KX@makrotopia.org>
References: <20261126-a733-cubie-a7s-dt-v6-0@gmail.com> <20261126-a733-cubie-a7s-dt-v6-2@gmail.com> <p3YaXlLJTguQBGnWyMpb1w@gmail.com> <9ab5f851-1b56-49ed-bfdd-46abdbdda1c0@arm.com> <20261127-a733-dt-v6-01-reply@gmail.com> <awrsYdpvQe15l8KX@makrotopia.org>
Feedback-ID: 144388465:user:proton
X-Pm-Message-ID: 34c8e3b19402ab00dc13079e18c2b9658c047d53
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261128_120124_995394_28DE02F7 
X-CRM114-Status: GOOD (  13.05  )
X-Spam-Score: -2.8 (--)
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

On Sat, Nov 28, 2026 at 02:59:45PM +0000, Daniel Golle wrote:
> While at it, the mmc2 pin group misses two signals the eMMC socket
> uses: the data strobe on PC0 and the reset output on PC1, both
> function 3 like the other MMC2 pins:
>
> =09mmc2_pins: mmc2-pins {
> =09=09pins =3D "PC0", "PC1", "PC5", "PC6", "PC8", "PC9",
> =09=09       "PC10", "PC11", "PC13", "PC14", "PC15", "PC16";
> =09=09function =3D "mmc2";
> =09=09...
> =09};

On the Radxa Cubie A7S the eMMC uses these two pins as well: its
schematic (v1.10, page 7) connects EMMC_DS to PC0 and EMMC_RST to PC1,
and the A733 User Manual (PC_CFG0) lists SDC2-DS and SDC2-RST as
function 3 on these pins. The A7S has an eMMC footprint on SMHC2, so
it would use mmc2 as well.

We tested this group in our A7S device tree, on the eMMC of one of
our boards: one group with the twelve pins above, drive-strength 30
and bias-pull-up as in v6, and max-frequency =3D <200000000>. The card
came up in HS400 with enhanced strobe, and in the same boot we also
switched it to HS200; both ran at 200 MHz, 8 bit, 1.8 V. In each
mode, 1 GiB of random data written to a fresh area read back
identical three times, with no mmc errors. Our own A7S device tree
keeps PC0 in a group of its own with bias-pull-down, a value we read
back from the vendor image on this board; with PC0 switched to
pull-up by register on that tree, HS400ES gave the same result.

This ran on our 6.18 based kernel with about 30 out-of-tree
sunxi-mmc patches for the A733, among them HS400 with enhanced
strobe, sample and strobe delay tuning and module clock changes,
bound through an A733 eMMC compatible with the D1 fallback. The
sunxi-mmc in linux-next masks HS400 and has no tuning, so this shows
the pin group working, not v6 on linux-next. It was one board and one
card (DV4032), at room temperature and without a long run. We have
not tested whether the hardware reset on PC1 works, nor the group
without PC0 and PC1.

Enzo, the mmc2 node in v6 has no max-frequency. sunxi-mmc sets f_max
to 52 MHz before mmc_of_parse(), in linux-next as in our tree. On our
kernel, with the same group but without max-frequency, the eMMC ran
at a 50 MHz card clock in HS400ES and HS200, with the same data
result; with max-frequency =3D <200000000> it ran at 200 MHz.

Not every A7S comes with the eMMC fitted; one of ours has it, so we
can test the mmc2 node of the next version on it.

Measured and written up by AI agents (Claude) on my board.

Norman



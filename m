Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9162E606A6A9
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 10:04:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OuglRY9u;
	dkim=pass (2048-bit key) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=veRFasGq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=nN+UzmcIuGJFT+sSyAEragyoqbUaS0RSZ3u4Bk6GanI=; b=OuglRY9usP9mVJb/RZ5f8l0BZA
	54N12q31x1oSBf8y45urUB8VoExSRf6IyuArtE7nhHd4KpZCGA+mNrbgHtCCSp2JeJlGXOY1pvPiT
	bFbyLf4CqziWLMof6OPOQMSsFjd4Wl68YZe2hwanedlatF5r76W+ro4gsnhnJwNM7NId2GYT4qZPv
	wMu4yzv4VFzkxp6YIb2Tq1G0JuXFyCvY6nrqPwCQhClEJhqnavVHMPstcCNHC2qfniWVEjVzS+qUZ
	DWCDqFfH0l70v4BXEti7XI5/VhkSmLLcIaaYztWvb7JElbjRQoP3QrfLdPLmjCtRC4Yb9iP+LNbDX
	rFJ9beLA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbxU3-00000000LtP-0cwF;
	Fri, 11 Dec 2026 10:04:11 +0000
Received: from gloria.sntech.de ([185.11.138.130])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbxTV-00000000L9X-3t6R;
	Fri, 11 Dec 2026 10:03:39 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Type:Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To;
	bh=nN+UzmcIuGJFT+sSyAEragyoqbUaS0RSZ3u4Bk6GanI=; b=veRFasGqiYPSED+qbpOtDJNepn
	pId3qTedc0o5mgssxrGlXpUFK3BRFqaSHcy4BayfuWpAdcHk8RB4QKAr3kJnFjdKipoCBapA6CPxk
	kbfeLBWvQuiyuxrXuWZN1V1aqtOpDfKaua88LqhkgXkta+s87Os+cL5ztbZ2UGEnl+o1U3PIe6mSR
	7Ce5+csQoNQc5PGwam5D7q/uYQ8y3Z552M9B1tkhZVl8QcKK1/pIeDJpotHhwSWeEw0VHpE7vWy03
	0z2tjO7qL/qwUQzeVvsDvjLftlaGDCUpKoNZNoDLXgGytX6e1K4WSM0TEaSNBPoz6bv+OdiQgDl0+
	5yn7FRiA==;
From: Heiko =?UTF-8?B?U3TDvGJuZXI=?= <heiko@sntech.de>
To: devicetree@vger.kernel.org, Aethersailor <me@asailor.org>
Cc: robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 3/3] arm64: dts: rockchip: Add NLnet XiGuaPi V3
Date: Fri, 11 Dec 2026 11:03:30 +0100
Message-ID: <PfgBS3E0SBGJN_FiGOv9zA@sntech.de>
In-Reply-To: <010001a2639d6d46-765a31b9-8895-488c-af05-1222e187d9e3-000000@email.amazonses.com>
References: <010001a2639c7236-3ae4d8cc-1534-4f3f-b19d-a0ef3c4232f1-000000@email.amazonses.com>
 <010001a2639d6d46-765a31b9-8895-488c-af05-1222e187d9e3-000000@email.amazonses.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_020337_999794_93C59508 
X-CRM114-Status: UNSURE (   8.73  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Am Freitag, 11. Dezember 2026, 06:39:51 Mitteleurop=C3=A4ische Normalzeit s=
chrieb Aethersailor:
> From: KCrO <2209352301@qq.com>
>=20
> Describe the RK3568-based XiGuaPi V3 carrier with onboard eMMC, a
> microSD slot, two RTL8211F Gigabit Ethernet PHYs, HDMI, USB, a PWM
> fan and PCIe expansion slots.
>=20
> Use the common RK3568 device tree. Keep the eMMC and microSD aliases
> stable and use the SoC's CPU cooling map alongside the board's four
> fan cooling maps.
>=20
> GPIO0_D4 controls the PCIe reference-clock, Wi-Fi and WWAN supplies.
> Model their shared enable and the separate supply inputs as shown
> in the V3 carrier schematic.
>=20
> Link: https://github.com/immortalwrt/immortalwrt/commit/edf9154f6d2436da3=
af2d66606044c3ed8401639
> Signed-off-by: KCrO <2209352301@qq.com>
> Signed-off-by: Tianling Shen <cnsztl@immortalwrt.org>
> Signed-off-by: Aethersailor <me@asailor.org>

we generally expect real names here please.






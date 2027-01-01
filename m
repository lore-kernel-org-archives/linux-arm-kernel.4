Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB1D0606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  1 Jan 2027 10:41:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1dVn+uMt;
	dkim=pass (2048-bit key) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=koAg5Cfj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Subject:Cc:From:
	To:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=5aoJK/hkoCbHgUUeXAdplYGFj9oD/s0x55miETKRhu4=; b=1dVn+uMt/kTpt/
	xI4qHAccH01BpXwAE7eruz20gXldcvWMZmP5oyy1Z6CEqKcM0tpuLd9zPT641yssiNgo+87P3mBO5
	q81yvW5EFMte1Wmkk/pubR3uQFrKWtbCL8z1NKkDe5dht0NllULtslM/QcKCZm7OKBC3VG6zIFLYJ
	1DQFVEZ947SW7N8RVuO3tWVfEbk/Q6MhKNu/MPxVyDaBVPEr+DJzzAi4iobc5+aI/mnJ0o7ddtb9m
	KywLzBhHWegG75OxczwoUydOJyBIivs8lLNS0uhk3DZqfkq7O/sIpaPcnuo//vg1dyrLUyEibRJUf
	dqJiaaol2weRb4t1D7pA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xja4P-0000000164L-123R;
	Fri, 01 Jan 2027 10:41:13 +0000
Received: from mail-244123.protonmail.ch ([109.224.244.123])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xja4N-0000000163j-25uU
	for linux-arm-kernel@lists.infradead.org;
	Fri, 01 Jan 2027 10:41:12 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1798800068; x=1799059268;
	bh=5aoJK/hkoCbHgUUeXAdplYGFj9oD/s0x55miETKRhu4=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=koAg5CfjM/S9i2AA9fINvjJD9nYI2Ddu9pq+HNZYMwPprKMej/zPFMjfssRJzeX0s
	 IE0gkIWNPSI1lsg9RbC5qz1z9yOAcyeRBHFcTJ9sTaf+vb4t8UsXppsoqod6KsXxKj
	 Lg5zaNmCLMLYrADGH58elxx4Am01UrP35Jk9Wp+XxxifznWqQ3idYnawYMqz6LnWgR
	 bAwcx4NxzuVbIWAph/vrHNQlIFz4qhuyO2fobhw0kNdJnyVwEJJpFrLGcljtwGqlxu
	 StI2FUaFTQNEkrgT/gHIOwB3HivESm1JdccKi+RgWM6uQV0rniQ25llsu2iIVworrk
	 MAdoToUdDHTKQ==
Date: Fri, 01 Jan 2027 10:41:05 +0000
To: Erik Inkinen <erik.inkinen@erikinkinen.fi>
From: Roman Vivchar <rva333@protonmail.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Matthias Brugger <matthias.bgg@gmail.com>, devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, linux-mediatek@lists.infradead.org
Subject: Re: [PATCH 08/10] arm64: dts: mediatek: Add initial MT6763 support
Message-ID: <TsuUkYD15lGDv-oYWyWDI7qrPWImPQuuX6TmPakZUd5bRwvZkqKg9Z_OHTcIYoH36UEcfC1v51tUAE7ZQLN0hrIk1JMFmVaknM8uxJedh-8=@protonmail.com>
In-Reply-To: <20261231-mt6763-initial-v1-8-5511d03af302@erikinkinen.fi>
References: <20261231-mt6763-initial-v1-0-5511d03af302@erikinkinen.fi> <20261231-mt6763-initial-v1-8-5511d03af302@erikinkinen.fi>
Feedback-ID: 173184497:user:proton
X-Pm-Message-ID: 9c3bb0abe0104574ed9f1921d0e33628d796e8a6
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20270101_024111_700515_ECA414B3 
X-CRM114-Status: GOOD (  12.67  )
X-Spam-Score: -2.5 (--)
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
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Friday, January 1st, 2027 at 1:47 AM, Erik Inkinen <erik.inkinen@erikink=
inen.fi> wrote:

> MediaTek's MT6763 family spans five CPU speed bins. The faster
> Cortex-A53 cluster runs at up to 2002 MHz on MT6763, 2340 MHz on
> MT6763T and 2496 MHz on MT6763TT. The memory controller supports
> LPDDR3, LPDDR4 and LPDDR4X. Both Volla phones pair the MT6763V with
> 4 GiB of RAM. The Volla Phone uses dual-channel LPDDR4X, while the
> Volla Phone X uses single-channel LPDDR3.
>
> Describe the two clusters of four Cortex-A53 CPUs, PSCI, GICv3 and the
> two SYSIRQ polarity banks. Add the architected timer, system timer,
> watchdog and both application UARTs. Leave the UARTs disabled for boards
> to select.
>=20
> Describe the private 32 KiB instruction and data caches and the 512 KiB
> unified L2 shared by the four cores in each cluster. The sizes, line
> lengths and set counts come from CCSIDR_EL1 on the Volla Phone. Both
> clusters use PPI 7 for the Cortex-A53 performance monitors.
>=20
> The MT6763 UPower tables scale capacity in proportion to clock frequency
> on both clusters. Use the same capacity per MHz for all eight cores and
> let CPUFreq account for the different maximum frequencies. Fit the
> per-core dynamic power entries to P =3D C * f * V^2, excluding leakage
> and cluster power. This gives coefficients of 79 and 95 for the first
> and second clusters respectively across all five speed bins.

Nit: maybe say 'vendor/downstream UPower tables' because there's also
userspace program called UPower.

> Signed-off-by: Erik Inkinen <erik.inkinen@erikinkinen.fi>
> ---

...

> +
> +=09=09cpu-map {
> +=09=09=09cluster0 {
> +=09=09=09=09core0 {
> +=09=09=09=09=09cpu =3D <&cpu0>;
> +=09=09=09=09};
> +
> +=09=09=09=09core1 {
> +=09=09=09=09=09cpu =3D <&cpu1>;
> +=09=09=09=09};
> +
> +=09=09=09=09core2 {
> +=09=09=09=09=09cpu =3D <&cpu2>;
> +=09=09=09=09};
> +
> +=09=09=09=09core3 {
> +=09=09=09=09=09cpu =3D <&cpu3>;
> +=09=09=09=09};
> +=09=09=09};
> +
> +=09=09=09cluster1_map: cluster1 {

Why is there a label here?

Best regards,
Roman


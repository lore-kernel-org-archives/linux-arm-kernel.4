Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E84FD606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 23:53:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ap3hLpkx;
	dkim=pass (2048-bit key) header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=aUevHAQH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Date:Cc:To:From
	:Subject:Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=TLqNAaYyHpqf4trz03C2pDehMk7tOl11U49oxpniJKU=; b=ap3hLpkxPxHjwHXFS6i4Hson8U
	sMahXxvRTsuWzhrHMm3xSyZg9AwANN8JEG4EbZh1tzQbfOZSq7tKM2jVl8jPA+aECKQolsH8ifDcT
	Ca7nyhP+fGFd/KPYp6DcuIlAJoxuM+Hn+wKJYOmG0YsZlQD141DTBS+VWDQBJjN/g/+hUWbeEweUr
	IvmsLVAvkAScZPA9rXA8sXD4v5RlJ1qCTmm4SC0/3S3z/fHTYhFUfB5PuDetDyssU2AIXUtp7MSfL
	8Vx5CbK0zaGSE2hgs7Dt6DHQ0ri+AgWonXgXnVALEi08eGMpfxl3ZzOuSmPGaX2jSBqJAsEAgt3RP
	dgp+MhDg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbRTE-0000000DSul-1zCr;
	Wed, 09 Dec 2026 23:53:12 +0000
Received: from pi.codeconstruct.com.au ([203.29.241.158] helo=codeconstruct.com.au)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbRTB-0000000DSto-3OLW
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 23:53:11 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=codeconstruct.com.au; s=2022a; t=1796860387;
	bh=TLqNAaYyHpqf4trz03C2pDehMk7tOl11U49oxpniJKU=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=aUevHAQHprNbf3u7DjmE/i/BPGu/lTVFcvvfnh4Z7lu21qG56QlNl9CLh4BeYnqDY
	 FocQ11fot6C8kZLGlu0OWEEempShIUv0a1z0PeOaHuwKiK0DAwGneXuk2Wi26bj7cS
	 doNVGhvaOx2Yn3pU5S1Cx25VXUt9wvUEjCGJ8/lHFVTPg9QM4Beco8RSgXSpYZQvIM
	 wrs09rNVfv5Gsy1JNLeY3g9jDxtxmpPPcBLemBTGq6FNVZDN7jOfBckvnYyc2CBlGw
	 6ziCdQpO8aba7gtJ2QHdGhJ72MQfWIo38Ly5FQakBCghEsGmxGadKGbw+P+sFXi7tr
	 9ejfxtTjP0GCA==
Received: from [192.168.68.117] (unknown [180.150.112.139])
	by mail.codeconstruct.com.au (Postfix) with ESMTPSA id 162C16017F;
	Thu, 10 Dec 2026 07:53:07 +0800 (AWST)
Message-ID: <ca14fd8f6d98f609f61e155aaf4b9fb944bdf3db.camel@codeconstruct.com.au>
Subject: Re: [PATCH v2] ARM: dts: aspeed: msx4: describe the I2C5 mux tree
From: Andrew Jeffery <andrew@codeconstruct.com.au>
To: Ender Hsieh <andhsieh@nvidia.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski
	 <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Joel Stanley
	 <joel@jms.id.au>
Cc: Ryan Chen <ryan_chen@aspeedtech.com>, Billy Tsai
 <billy_tsai@aspeedtech.com>,  Marc Olberding <molberding@nvidia.com>,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-aspeed@lists.ozlabs.org, linux-kernel@vger.kernel.org
Date: Thu, 10 Dec 2026 10:23:06 +1030
In-Reply-To: <20260904093412.2188620-1-andhsieh@nvidia.com>
References: <20260904093412.2188620-1-andhsieh@nvidia.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-0+deb13u1 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_155310_049870_450C4C78 
X-CRM114-Status: GOOD (  14.59  )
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 2026-09-04 at 18:34 +0900, Ender Hsieh wrote:
> The MSX4 carries four PCA9548 8-channel muxes on I2C5, and a PCA9546
> 4-channel mux behind channels 1 and 5 of the mux at 0x70 and channels 3
> and 7 of the mux at 0x73. None of that is described here, so the muxes
> are created from userspace and their channels are numbered in the order
> userspace happens to create them.
>=20
> That makes a channel's bus number a function of discovery order rather
> than of where the channel sits in the topology, so anything that wants
> to identify a device by its position has nothing stable to key on.
>=20
> Describe the tree and give every channel an alias so the numbering comes
> from the description instead. The aliases reproduce the numbers the
> current userspace instantiation produces, so existing configuration
> keeps working.

What happened to that being unstable?

>=20
> The four PCA9546 all answer at 0x72, and two of them sit behind
> different PCA9548 on the same parent bus, so both can be exposed at once
> if their parents are left selected. i2c-mux-idle-disconnect prevents
> that.
>=20
> I2C5 is shared with the host, which configures the voltage regulators
> on it during POST, and a mux inside the CPLD decides which side reaches
> the segment. The BMC is handed the bus once POST completes, so the muxes
> described here do not necessarily answer when the kernel first probes
> them, and the platform binds them once the CPLD reports the buses ready.

This should rather be done with new_device. See the related concerns
around drier binding:

https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/commit/?=
id=3Dfcbfaffee51a452cc8efcbaa3b88ec4595678424

That has been reverted for now, but I expect the concerns to stand:

https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/commit/?=
id=3Da287f97d4256b5f5527f5b5a54f8ada55e1482c7

Andrew


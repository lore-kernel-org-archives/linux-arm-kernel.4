Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B10E6606A333
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 13:53:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=pj7Gv45x;
	dkim=pass (2048-bit key) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=C/VknczX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=LLfM8Pg6QxKAxurpUoy5XzC+iW0BqNcCjdfxk6D/p9U=; b=pj7Gv45xcJCkAsRmkmwnZ0XmN6
	rW052rD6dvXeJv5B9OCkKBxDqcNluhX1LJEXHbGddcBs7M388OpzNqQMENd1TpthelpCrsjj7z2pv
	VAcum6IRAH4oM/XL1JV939VZeBylHvS7QR+IvgESlXg1p09D/bEr09PuHAvpIr0Ud7VHZEYu3LUg2
	T9fsoqPOKCalZwC7KYgSDwZM6B7sv7ppqvs4dQey1YrXeI9aiE2LNBiM3Nri7+EF6ZCGXKoR2GGjo
	yzTaFOUFmbJzYQhjaaQHh40go1m7oBZLUE1Q7dRbjBIo/H3RnjYHRDJaPEIB9Jtuavn2tE2PqObLb
	czNGORQg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg0JJ-0000000AovA-1cLF;
	Tue, 22 Dec 2026 13:53:49 +0000
Received: from gloria.sntech.de ([185.11.138.130])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg0JG-0000000AouO-32Ai;
	Tue, 22 Dec 2026 13:53:48 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Type:Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To;
	bh=LLfM8Pg6QxKAxurpUoy5XzC+iW0BqNcCjdfxk6D/p9U=; b=C/VknczXRaQgByE8YvQqZS5tML
	xhD1GsCaFisyXCpvYKsYIIBqf1jylqg9oWVALYRLQ6xFZLD+8eVStWOTBCHkLk5VuBeBVpwLmEbCn
	LkEQhpl2h0CJ0LvCBPoPhG+MsJPrTEHys2Uz4KTECs9p5ahU0NM+g29tEa8FWKpuAejL+ex7Lmz7O
	L1i+4+OhNC4v1wC7oMLTOioz7+oRaRbHef6eUFU/+OL/EMZ4SO1dK/PuBt/2fQMuKTZAO7+2d9UVW
	BN6p+zaI4L8xhg2xEQWc/N+uRR+LpV6PNNY6ygiFIJCqCeNglPssoiYdAiOgZDf7wNuyDBqIQq8dO
	eS8wD3bQ==;
From: Heiko =?UTF-8?B?U3TDvGJuZXI=?= <heiko@sntech.de>
To: linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org,
 Midgy BALON <midgy971@gmail.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Chaoyi Chen <chaoyi.chen@rock-chips.com>,
 Jonas Karlman <jonas@kwiboo.se>, Midgy BALON <midgy971@gmail.com>
Subject: Re: [PATCH v13 00/05] RK3568 NPU device tree support (DT series)
Date: Tue, 22 Dec 2026 14:53:46 +0100
Message-ID: <Br6xKgiWRiy0Fm36han7vw@sntech.de>
In-Reply-To: <20261222134443.120120-1-midgy971@gmail.com>
References: <20261222134443.120120-1-midgy971@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_055346_785134_906585E8 
X-CRM114-Status: UNSURE (   8.92  )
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
X-Spam-Status: No, score=-7.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Am Dienstag, 22. Dezember 2026, 14:44:38 Mitteleurop=C3=A4ische Normalzeit =
schrieb Midgy BALON:
> Device-tree side of the RK3568 NPU support for the mainline rocket
> accelerator, split out of the combined series per Krzysztof
> Kozlowski's review: the driver series ("[PATCH v13 00/08] RK3568 NPU
> support for the rocket accelerator (driver series)", sent separately
> to dri-devel) does not depend on these patches.

I think it was said before, but please don't send multiple iterations
per day. Also please not directly the next day.

Please let actual humans take a look at the changes.


Heiko







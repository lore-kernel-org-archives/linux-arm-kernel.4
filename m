Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DCBD606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 25 Dec 2026 23:52:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=yPP+pfd4;
	dkim=pass (2048-bit key) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=O1kfX/cd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=p7tMMPNzMlMoPS1UFcW1dp2Jr9BVoe6mXBxYHYJY9Xo=; b=yPP+pfd4ynpcJ059Mjb2v6WRgJ
	N4MFxX5yHpmuISbmTJzjwSQIWALptPnW03j2DDsHsiNRFHxuzGRctBpLG6g7lBbWSR2XdgQVvnetl
	Cpn6BmGqJQs9fcXGeLiAHSl8S4HIlTFqEYG02LqcKgSSTbhS2VCyUDn7sW/FfRd6M18z1Rxdg018B
	Z071n0DfPVE1KgMTTp3VFPNDYg7nIlz0lRQxXTGDv/GvS5CczpxFiURGLTGM9Y68berlH6/hJJO6C
	VdfDEhGANis42wAgoaUOeSiU2hqs0fegu1Or0PoUTMXczYTTtsmYuqqu1qqrzg9zOehJysKWCDA9x
	+qvs3T4A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhF5A-0000000Gp1J-3tEi;
	Fri, 25 Dec 2026 23:52:20 +0000
Received: from gloria.sntech.de ([185.11.138.130])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhF58-0000000Gp05-0PMt;
	Fri, 25 Dec 2026 23:52:19 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Type:Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To;
	bh=p7tMMPNzMlMoPS1UFcW1dp2Jr9BVoe6mXBxYHYJY9Xo=; b=O1kfX/cdfHiUfOSwaIw5ojsWlu
	urSK90QbZ5QoHtkCJnCNclOYkH4GPxHDaF4peePx8xHxp8YKuDclCamjIJ4Klgy2AbTSpllMmMbt7
	vsNP9hYJkANzFGdJr34NglACWKJ6h8UnaJQRZsh0lydSmauaLjqEcm/iNO0gIrY0KjrdSANUQEqy8
	o0DqXVI90cIzxLJo/yxcO3lxmSSm5IQauxx0t8q/pozIr+LfcUGJIzc1dyXIZVKyO68mBee9mJ85V
	9NdsyW0x+Xec/i52Va/es5P8oE0ntWeDE61zkDl+WzzixpiShHkGr/IuKccG+ORj+X46/fFWxG++L
	2E8trZmQ==;
From: Heiko Stuebner <heiko@sntech.de>
To: Coia Prant <coiaprant@gmail.com>
Cc: andrew@lunn.ch, bigfoot@classfun.cn, coiaprant@gmail.com,
 conor+dt@kernel.org, devicetree@vger.kernel.org, frank-w@public-files.de,
 krzk+dt@kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org, linux-rockchip@lists.infradead.org,
 pgwipeout@gmail.com, robh@kernel.org
Subject: Re: (subset) [PATCH v3 0/6] arm64: dts: rockchip: fix GMAC clocks and USB OTG
 power on RK3568 boards
Date: Sat, 26 Dec 2026 00:52:08 +0100
Message-ID: <Pc6WhaPjRKStqq7HIjogjw@sntech.de>
In-Reply-To: <20261225145649.3883587-2-coiaprant@gmail.com>
References: <179538782477.3150822.9311810146574826911.b4-ty@b4>
 <20261225145649.3883587-2-coiaprant@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261225_155218_194204_909DB51B 
X-CRM114-Status: UNSURE (   9.58  )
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
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

Am Freitag, 25. Dezember 2026, 15:56:50 Mitteleurop=C3=A4ische Normalzeit s=
chrieb Coia Prant:
> Thanks for applying the series.
>=20
> I noticed that patch 5 ("arm64: dts: rockchip: fix USB OTG power on Photo=
nicat in battery mode") was not included in the applied subset.
>=20
> Could you share your thoughts on that patch? If there are any concerns or=
 changes you'd like to see, I'd be happy to update it accordingly.

the discussion in patch 5 [0] with the remark about non-controlled
regulators was not concluded.


Heiko


[0] https://lore.kernel.org/linux-rockchip/20261113115050.362683-1-amadeus@=
jmu.edu.cn/




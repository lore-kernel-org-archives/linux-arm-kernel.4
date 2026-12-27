Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 078D1606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 27 Dec 2026 14:11:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wOLcvRDC;
	dkim=pass (2048-bit key) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=w3reV6tx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=fLEgqUdBIbE6apXhN4VqEkFS8VStDyMuQeMUC/4mkBI=; b=wOLcvRDCJR5G1YE52LbeRGZEzO
	CiYdjWlDY0TLXGuFMrCk9HBKFBrDbT1uUYkdYorL5ysPOYM2SRJ58ij4Ll/DEpofkLVVF+DGpGSdO
	MmBYjYEtobg7OUq73ZyqrIuhRxQIhr+DS1T/BP2uE/ptWeL0QDcHvBgfmv5JeDUhif0N+3t+fggth
	vFaIOq+R0bbhoNptr0Jvi+f4YJ+7gJF85hOP6sBujFEZdkXyGn/4wCn9EXrvcKEb+ozd0VD7SiAX+
	qwimNjyCR/q84c+v40Q9MQleVtZY7PIAwOrlf/9mSHGNT4gFdHGODG6BfrL0eiBUCKTAwtS1mGRHI
	/WCEtB1Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhoy9-00000000kdO-34dH;
	Sun, 27 Dec 2026 14:11:29 +0000
Received: from gloria.sntech.de ([185.11.138.130])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhoy7-00000000kct-0J53;
	Sun, 27 Dec 2026 14:11:28 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Type:Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To;
	bh=fLEgqUdBIbE6apXhN4VqEkFS8VStDyMuQeMUC/4mkBI=; b=w3reV6txK5jMQIG5qf+LtZ0mhs
	C8UEOXirooaoX4+0y1yDHOnzkUwi/WB1R+D7oqV0silhQs/1O3KOERv5TFGr+tkQzRkP3WnAGblPZ
	51X/Mm9IDtMg8F3sYzNta7+X9KtcPI/C0eV+EZIDDQOpjFSJSPkmwSSf4cr9JoQhNUC9pWUlbOMln
	wCWwoF8RTvZP358TgDiU8nQQf6ZrkSBNBdTfcQeJxpUscovNiKP+rdC1j0m86hvzcpmT1TLyyFAR9
	OUeFFDPClGDHNFUg+VT0a+4wBopuJFbBheBNXQmR6H473A0Gt/LROFzjQ5z5E9Q1ystyQySQYLh3Z
	bdxLAQJQ==;
From: Heiko Stuebner <heiko@sntech.de>
To: Daniel Lezcano <daniel.lezcano@kernel.org>,
 Thomas Gleixner <tglx@kernel.org>, Yuho Choi <oss.patchbox@gmail.com>
Cc: Patrice Chotard <patrice.chotard@foss.st.com>,
 Krzysztof Kozlowski <krzk@kernel.org>,
 Peter Griffin <peter.griffin@linaro.org>,
 Alim Akhtar <alim.akhtar@samsung.com>, Frank Li <Frank.Li@nxp.com>,
 Sascha Hauer <s.hauer@pengutronix.de>,
 Pengutronix Kernel Team <kernel@pengutronix.de>,
 Fabio Estevam <festevam@gmail.com>, Linus Walleij <linusw@kernel.org>,
 Alexander Kochetkov <al.kochet@gmail.com>,
 Srinivas Kandagatla <srini@kernel.org>, Vineet Gupta <vgupta@kernel.org>,
 linux-snps-arc@lists.infradead.org, linux-arm-kernel@lists.infradead.org,
 linux-samsung-soc@vger.kernel.org, imx@lists.linux.dev,
 linux-arm-msm@vger.kernel.org, linux-rockchip@lists.infradead.org,
 linux-kernel@vger.kernel.org, Yuho Choi <oss.patchbox@gmail.com>
Subject: Re: [PATCH 08/12] clocksource/drivers/rockchip: Put the clocks on init errors
Date: Sun, 27 Dec 2026 15:11:14 +0100
Message-ID: <1S74tKlRRVijnVZfIPHHLQ@sntech.de>
In-Reply-To: <20261224013057.3518964-22-oss.patchbox@gmail.com>
References: <20261224013057.3518964-14-oss.patchbox@gmail.com>
 <20261224013057.3518964-22-oss.patchbox@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261227_061127_318601_BDF26683 
X-CRM114-Status: UNSURE (   8.34  )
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
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Am Donnerstag, 24. Dezember 2026, 02:30:24 Mitteleurop=C3=A4ische Normalzei=
t schrieb Yuho Choi:
> The error path of rk_timer_probe() and rk_timer_cleanup() disable the two
> clocks of the timer but do not put them.
>=20
> Put them as well.
>=20
> Fixes: 468b8c4cf396 ("clockevents: rockchip: Add rockchip timer for rk328=
8")
> Fixes: 5e0a39d0f727 ("clocksource/drivers/rockchip_timer: Implement clock=
source timer")
> Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>

Reviewed-by: Heiko Stuebner <heiko@sntech.de>

Though I guess in a real world scenario, this won't matter much.

If the clocksource does not come up because the clock controller failed,
the system will have way huger problems and not do anything at all.


Heiko




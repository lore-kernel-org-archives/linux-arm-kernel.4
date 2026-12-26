Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B304C606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 26 Dec 2026 23:33:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Hm+8oEp5;
	dkim=pass (2048-bit key) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=weIQdx+J
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=oL7Ed7QXpv6LLBAZVW62yNL3RcBEJCogW+Z5hp0x4hw=; b=Hm+8oEp5egcI2L70kg1wh/8e6S
	Qyb7eLOi5k7zdyP4G4snuhY8ojKMkHbpZazE8BxfEwcBCxBmI3aU+q58E1t55ssiwWUk/LgSEjxai
	mQhIjoFISb+QEVJ4mj5FyUXdYTOqdGAcnwib3EdqUs+L75sGxWaE0pjJISuuWS/q8JYrfIlMXtdfC
	yctab820GFalD2GKULZQUfDed+wv+SOPIrlktspYqlInkPW9mWqS1MJSvYbWzVVTm7vmtqLtut0ji
	XCVmcKVz946jglzc5Ph1KiIsIv+1rnZJ82oChdiWL8P9pkWonpJilVoc9ybdSw10n9xtasGn2fxEL
	29JYKfiQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhbGA-00000000KHZ-1k9S;
	Sat, 26 Dec 2026 23:33:10 +0000
Received: from gloria.sntech.de ([185.11.138.130])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhbG7-00000000KGL-27fB;
	Sat, 26 Dec 2026 23:33:08 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Type:Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To;
	bh=oL7Ed7QXpv6LLBAZVW62yNL3RcBEJCogW+Z5hp0x4hw=; b=weIQdx+J6AGAXuRTul62gw7+Mp
	SXkEWU+/hgwStWV1Orhdv3DPsKyS8AcyDXerDJUMqFrVV4UwKV5v6p2CuXSpLQr4OIhvqkXO/6rN1
	BWXoaKQGOvutGwx5sC2sree+vmDnWAa+oOUghgBaypNDLJhm99uPV+DDVnK3QUYt1mjzxUXXofrsP
	D9kS30P75b7dA9usvdjd8uANab3N5c89gy9LH2V/dcth+Y+B53jMSdps8KWHXWyIKUff+Y1yCqsqT
	IUsQuKWhkTOQUM2GLmolmovJph1iQ71/ivw0sdcTLDjcZ72UYbL2cIMhdHvjcCAX7u0Kn1AdsloOA
	kwV/646A==;
From: Heiko Stuebner <heiko@sntech.de>
To: Andi Shyti <andi.shyti@kernel.org>, Li Ruijian <li.richking@gmail.com>
Cc: Wolfram Sang <wsa@kernel.org>, Max Schwarz <max.schwarz@online.de>,
 linux-i2c@vger.kernel.org, linux-rockchip@lists.infradead.org,
 linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH] i2c: rk3x: Only combine messages to the same address
Date: Sun, 27 Dec 2026 00:33:00 +0100
Message-ID: <0iFyiRsBSpGHYcVG45eh0g@sntech.de>
In-Reply-To: <20261225102556.1689374-1-li.richking@gmail.com>
References: <20261225102556.1689374-1-li.richking@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261226_153307_748367_85E65E28 
X-CRM114-Status: GOOD (  18.22  )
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
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Am Freitag, 25. Dezember 2026, 11:25:56 Mitteleurop=C3=A4ische Normalzeit s=
chrieb Li Ruijian:
> rk3x_i2c_setup() combines a write of up to three bytes and a read
> into a register read. This mode uses the address in MRXADDR for
> both messages.
>=20
> On RK3588, writing a register number to an RTC at 0x68 and reading
> from the unused address 0x69 returned RTC data without error.
>=20
> Only combine messages with matching addresses. Otherwise process
> them one at a time so the read uses its own address.
>=20
> Fixes: c41aa3ce938b ("i2c: rk3x: add driver for Rockchip RK3xxx SoC I2C a=
dapter")
> Cc: stable@vger.kernel.org
> Signed-off-by: Li Ruijian <li.richking@gmail.com>
> ---
> Tested on RK3588 (TL3588-EVM).

While that is true, how much of this is a constructed problem?
I.e. where does this actually happen in the kernel?

Both i2c_smbus_transfer as well as i2c_transfer lock the bus before
adding a block of messages to get processed, so a driver would need
to willingly misrepresent the addresses in this 2 messages.

Nevertheless, I guess

Acked-by: Heiko Stuebner <heiko@sntech.de>

>=20
>  drivers/i2c/busses/i2c-rk3x.c | 1 +
>  1 file changed, 1 insertion(+)
>=20
> diff --git a/drivers/i2c/busses/i2c-rk3x.c b/drivers/i2c/busses/i2c-rk3x.c
> index 773cbab8c85e..6eeab2aa2fb8 100644
> --- a/drivers/i2c/busses/i2c-rk3x.c
> +++ b/drivers/i2c/busses/i2c-rk3x.c
> @@ -982,6 +982,7 @@ static int rk3x_i2c_setup(struct rk3x_i2c *i2c, struc=
t i2c_msg *msgs, int num)
>  	 */
> =20
>  	if (num >=3D 2 && msgs[0].len < 4 &&
> +	    msgs[0].addr =3D=3D msgs[1].addr &&
>  	    !(msgs[0].flags & I2C_M_RD) && (msgs[1].flags & I2C_M_RD)) {
>  		u32 reg_addr =3D 0;
>  		int i;
>=20






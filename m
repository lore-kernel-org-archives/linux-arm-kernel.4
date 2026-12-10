Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9E7C606A33B
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 20:27:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1dslINAO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=cfWm/noBKkZZyAPFhVrret3gqe3JrH46EG1N0bhj0a0=; b=1dslINAOl893K9V6Mv/ZFMqkKJ
	z/gdQWU3tNx+FOkhn0YCkg9SSOtE0RdMAvzSKjITwRNfA3znDRUaBu2fre3jG1JqIw/Ojhhl52icg
	4O6v1tIIXdfTiXmVvOriq5Wlb65r9RJXl7c0xIsRU2P5bZQ0otiJV5GLgWC0yWPSoV95P7myOfLBE
	NoXis03mPOCVr6U2AscFkHQtvkiBC9jNkNbKXuFK9F9wF/slxMOT7l5K0YMuyQo0EXdIC1v9SzPCd
	ez7u8OPpbaJqO5KA+D+zWh3Py5YO3a3YjuD4XCaQpp7JGvfjvL1JIY8Bw/9rfVKJzu3DCVc9pjQwb
	s+2nHhGQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbkjI-0000000GX49-29LV;
	Thu, 10 Dec 2026 20:27:04 +0000
Received: from leonov.paulk.fr ([185.233.101.22])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbkjF-0000000GX3W-3lnq
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 20:27:03 +0000
Received: from laika.paulk.fr (12.234.24.109.rev.sfr.net [109.24.234.12])
	by leonov.paulk.fr (Postfix) with ESMTPS id D8A4B3700F71
	for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 20:26:56 +0000 (UTC)
Received: by laika.paulk.fr (Postfix, from userid 65534)
	id 7D1F0B8AE12; Thu, 10 Dec 2026 20:26:55 +0000 (UTC)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
Received: from shepard (unknown [192.168.1.1])
	by laika.paulk.fr (Postfix) with ESMTPSA id 83484B8ADD6;
	Thu, 10 Dec 2026 20:26:54 +0000 (UTC)
Date: Thu, 10 Dec 2026 21:26:52 +0100
From: Paul Kocialkowski <paulk@sys-base.io>
To: Lee Jones <lee@kernel.org>
Cc: Jassi Brar <jassisinghbrar@gmail.com>, Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev, stable@vger.kernel.org
Subject: Re: [PATCH v2 7/9] mailbox: sun6i-msgbox: Synchronise IRQ during
 channel shutdown
Message-ID: <axsLDCcI4i5oijLs@shepard>
References: <20261210142101.2525555-1-lee@kernel.org>
 <20261210142101.2525555-8-lee@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="oX4dUAHHlpVTGZpQ"
Content-Disposition: inline
In-Reply-To: <20261210142101.2525555-8-lee@kernel.org>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_122702_262467_A643B6B3 
X-CRM114-Status: GOOD (  24.80  )
X-Spam-Score: -1.9 (-)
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

--oX4dUAHHlpVTGZpQ
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi Lee,

On Thu 10 Dec 26, 14:20, Lee Jones wrote:
> sun6i_msgbox_shutdown() disables the channel receive interrupt and
> immediately flushes the receive FIFO and returns to mbox_free_channel()
> without waiting for an already-executing sun6i_msgbox_irq() on another
> CPU.  Both contexts can concurrently read MSG_DATA_REG(n) and underflow
> the FIFO, and the ISR can invoke mbox_chan_received_data() after the
> client is torn down.
>=20
> Read back LOCAL_IRQ_EN_REG to flush the posted write and call
> synchronize_irq(mbox->irq) after disabling the channel receive
> interrupt and before flushing the FIFO.
>=20
> Fixes: 25831c44b0b7 ("mailbox: sun6i-msgbox: Add a new mailbox driver")
> Closes: https://sashiko.dev/#/bug/linux-bdac10dc-aab3-41b2-a13a-eb012e1fd=
2f9
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>
> ---
>=20
> v1 =3D> v2:
>  - Read back LOCAL_IRQ_EN_REG after masking interrupts to flush the posted
>    MMIO write before calling synchronize_irq()

Maybe this would deserve a quick comment in the code, the corner case of
synchronize_irq being called before the write is flushed due to
reordering seems legit but not particularly obvious.

All the best,

Paul

>  - Drop Chen-Yu Tsai's v1 Reviewed-by tag following the code change
>  drivers/mailbox/sun6i-msgbox.c | 4 ++++
>  1 file changed, 4 insertions(+)
>=20
> diff --git a/drivers/mailbox/sun6i-msgbox.c b/drivers/mailbox/sun6i-msgbo=
x.c
> index 4c5669035420..3d88b779d59f 100644
> --- a/drivers/mailbox/sun6i-msgbox.c
> +++ b/drivers/mailbox/sun6i-msgbox.c
> @@ -146,8 +146,12 @@ static void sun6i_msgbox_shutdown(struct mbox_chan *=
chan)
>  		spin_lock(&mbox->lock);
>  		writel(readl(mbox->regs + LOCAL_IRQ_EN_REG) & ~RX_IRQ(n),
>  		       mbox->regs + LOCAL_IRQ_EN_REG);
> +		readl(mbox->regs + LOCAL_IRQ_EN_REG);
>  		spin_unlock(&mbox->lock);
> =20
> +		/* Wait for any in-flight ISR to finish before flushing. */
> +		synchronize_irq(mbox->irq);
> +
>  		/* Attempt to flush the FIFO until the IRQ is cleared. */
>  		do {
>  			while (sun6i_msgbox_peek_data(chan))
> --=20
> 2.56.1.987.g2ec0ab4260-goog
>=20
>=20

--=20
Paul Kocialkowski,

Independent contractor - sys-base - https://www.sys-base.io/
Free software developer - https://www.paulk.fr/

Expert in multimedia, graphics and embedded hardware support with Linux.

--oX4dUAHHlpVTGZpQ
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iQIzBAEBCgAdFiEEAbcMXZQMtj1fphLChP3B6o/ulQwFAmsbCwwACgkQhP3B6o/u
lQxq+A/+IvhwWx1EXBEkfmWMewx3vvqqkethAich4Qk+7rzlmzveUEFvNZtX8s0B
waCzQ6z6TzgOCXiaGO4VOEki3+EnKqiM0XKTLf4iyLH5AyseZfcZ9SCxvtgNWCMu
PP7GLJbWxUuBetNLAa/v+PSWsloMKLnGNbXafiuVByXctPQoTVidSZVoaFWhgUOo
X/6OxqKvjl5AvrT5vVz/Oymxxv4upi9E3dG6ZeqWtVtDQBA88chHSeiX6xHVw+WG
8C6o09a8nCM55GuRpip9kfl5PxglnOHuVe+5XLJP9NXUy8jE1VAp0QSnSFjHH+tF
LtlT1pH9gjp7jU+tTRSUJEzM3rOtRLGd3lvyS92HqusRi4QRLPDZpBS+B/Gtbmn9
aymdgTnZ4tlltwg7Wgla32au+gqwWZhfz+n3GXYPLyNO2PTwn3gzW/upXNsie6eU
2T3mPImmDHyaOQa/RgwuX6KCbMDIb8JWs+mvtCIYNzm5KTbZjoKnXcCTFzH1YjcC
l8azrWvTy5XiLv6edozARAScocifnDO/oaeo+hJpe4aKiq9K5IZ3vGEpv+m4udKg
H7tLMp5wDjukrpOKPp7kAWS5gvU6XuP4IsFeqmwujsQXPYqO6GcjWZG+x3SLEOSW
WgzLP09MvMnD2JtIQKNellQEttfTT8OORslbX4OVBWt4FVEh3WI=
=68It
-----END PGP SIGNATURE-----

--oX4dUAHHlpVTGZpQ--


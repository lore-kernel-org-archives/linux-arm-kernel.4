Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACA74606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 12 Dec 2026 17:39:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=KCcu1zJ3;
	dkim=pass (2048-bit key, unprotected) header.d=cknow-tech.com header.i=@cknow-tech.com header.a=rsa-sha256 header.s=key1 header.b=Z61EwFbH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:References:To:
	From:Subject:Cc:Message-Id:Date:Content-Type:Content-Transfer-Encoding:
	Mime-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=WzAQfZQeM/wGRYrexqwePRNyQY/3W0kstM2qpP26h1E=; b=KCcu1zJ3Cu5H5U
	Bn7P2Sv49xL9koGt1zDYhThPYmE2zFSXCEQrCjwpkwtLjzpZey2fvxo19+YXyRZRcbohcqbVQ3EOs
	UL+y3/lUhA0hriFN1EULRLtsI8hFHQWy1IsM7A8Jm8hayOEjzABL7Pxt91OrCMELmabHGqjDO7cFO
	h1cUqq00MfZWNFl64qFV4pJrelu6w1MBhA+5J2lhahfhuZZQ+LazfeR4QnwEfCzsFK1GH/1e0+twE
	erEy1QGWBAxg24kmK6GqaXfr/3Vs51xsikpVyyu2vOcROCugHAkn7RqWYIkVOuxX03U6LlKYTnkTd
	tCOIU/AkQrDG5OOYR58A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcR4C-00000003N2L-1Co4;
	Sat, 12 Dec 2026 17:39:28 +0000
Received: from out-169.mta0.migadu.com ([2001:41d0:1004:224b::a9] helo=mta0.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcR49-00000003N1c-2TUO
	for linux-arm-kernel@lists.infradead.org;
	Sat, 12 Dec 2026 17:39:26 +0000
X-Envelope-To: linux-arm-kernel@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=ebDlV1WMLQ3IXJpqSz34w2+HknPGlI6cM+Ccy79TgPM=;
 c=simple/simple; d=cknow-tech.com;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797097163; v=1; x=1797701963;
 b=Z61EwFbHQGQzhMsWtl4DDotjhjf2+YB7KnFPJ4qVD62ZOn+fO41dbLqfz3kxYci/do5SBC2C
 PYv3obvaWKxA0l54vgsFcsdjhRIWimqKrr0uGggpJJnwNHNAzp4PKw3sEqae9W2Ij1AYRZnj53U
 +zKRg5bIw7qnXfafmJtzkEjKV8Y7r+xS4SEHOJaTjKmOtk1OBcB24llh4hw++Mb5r5RK669KxWA
 lL+R2Aeq9pXzil7jYkGXREhCxhQLJ4t/vF+Uq+2QuZTW86b8ydrAOeULtehRQAEhYdo6toi+bkx
 R8pcOTfXim4hDTfXNhl9XlgNv9iYK1O5G7KCE/fv8yjuw==
X-Envelope-To: linux-arm-kernel@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id 8cd0ee8095d7d528;
	Sat, 12 Dec 2026 17:39:23 +0000
X-Mizu-Trace-ID: 8cd0ee8095d7d528
X-Migadu-Flow: FLOW_OUT
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Sat, 12 Dec 2026 18:39:10 +0100
Message-Id: <DNIXRTR4BDSR.344V9OALZJE4H@cknow-tech.com>
Cc: <linux-arm-kernel@lists.infradead.org>,
 <linux-rockchip@lists.infradead.org>, <linux-i2c@vger.kernel.org>,
 <kernel@collabora.com>, <stable@vger.kernel.org>
Subject: Re: [PATCH] i2c: rk3x: Do not sleep in atomic polling transfers
From: "Diederik de Haas" <diederik@cknow-tech.com>
To: "Sebastian Reichel" <sebastian.reichel@collabora.com>, "Heiko Stuebner"
 <heiko@sntech.de>, "Andi Shyti" <andi.shyti@kernel.org>, "Wolfram Sang"
 <wsa@kernel.org>, "Jensen Huang" <jensenhuang@friendlyarm.com>
X-Mailer: aerc 0.22.1-1-g4d019fac5ade
References: <20261127-rk3x-atomic-transfer-fix-v1-1-076c94c07241@collabora.com>
In-Reply-To: <20261127-rk3x-atomic-transfer-fix-v1-1-076c94c07241@collabora.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261212_093925_763232_B91592EB 
X-CRM114-Status: GOOD (  18.02  )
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

On Fri Nov 27, 2026 at 1:33 PM CET, Sebastian Reichel wrote:
> On the RK3576 Sige5 during shutdown the following trace appears on
> kernels with multi-core support and lockdep enabled:
>
> [  167.961946] WARNING: kernel/irq_work.c:296 at irq_work_sync
> ...
> [  167.963902] Hardware name: ArmSoM Sige5 (DT)
> ...
> [  167.972228] Call trace:
> [  167.972445]  irq_work_sync+0xe8/0xf8 (P)
> [  167.972796]  disable_irq+0x44/0x60
> [  167.973101]  rk3x_i2c_xfer_common.isra.0+0x254/0x708
> [  167.973544]  rk3x_i2c_xfer_polling+0x20/0xa0
> [  167.973925]  __i2c_transfer+0x180/0x9d8
> [  167.974269]  i2c_transfer+0xc4/0x180
> [  167.974589]  regmap_i2c_read+0x64/0xc0
> [  167.974924]  _regmap_raw_read+0x120/0x468
> [  167.975283]  _regmap_bus_read+0x4c/0xa8
> [  167.975626]  _regmap_read+0x6c/0x260
> [  167.975945]  _regmap_update_bits+0x104/0x160
> [  167.976325]  regmap_update_bits_base+0x5c/0x90
> [  167.976720]  rk808_power_off+0x70/0x110
> ...
>
> Avoid waiting for a handler from another CPU to finish to fix the
> problem. At shutdown time this won't happen as the other CPUs are
> already stopped. Apart from that disable_irq_nosync() still prevents new
> invocations of the handler, which is what avoids the spinlock recursion.
> A handler already running on another CPU is serialized against the poll
> loop via i2c->lock.
>
> Cc: stable@vger.kernel.org
> Fixes: 19cde9c92b8d ("i2c: rk3x: fix potential spinlock recursion on poll=
")
> Signed-off-by: Sebastian Reichel <sebastian.reichel@collabora.com>

In an entirely different context (I think) I tested this patch:
https://lore.kernel.org/linux-rockchip/DNIX5J7TLMLW.26H2DY7MLVKW7@cknow-tec=
h.com/

So this patch seems to fix a poweroff issue I had on 7.4 on my NanoPi-R5S,
so feel free to include:

Tested-by: Diederik de Haas <diederik@cknow-tech.com>  # NanoPi-R5S

Cheers,
  Diederik

> ---
>  drivers/i2c/busses/i2c-rk3x.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/drivers/i2c/busses/i2c-rk3x.c b/drivers/i2c/busses/i2c-rk3x.=
c
> index 9ec3beced9f9..a07c60ab07b4 100644
> --- a/drivers/i2c/busses/i2c-rk3x.c
> +++ b/drivers/i2c/busses/i2c-rk3x.c
> @@ -1096,7 +1096,7 @@ static int rk3x_i2c_xfer_common(struct i2c_adapter =
*adap,
>  			time_left =3D wait_event_timeout(i2c->wait, !i2c->busy,
>  						       msecs_to_jiffies(WAIT_TIMEOUT));
>  		} else {
> -			disable_irq(i2c->irq);
> +			disable_irq_nosync(i2c->irq);
>  			rk3x_i2c_start(i2c);
> =20
>  			time_left =3D rk3x_i2c_wait_xfer_poll(i2c);
>
> ---
> base-commit: eeb63983deb23d68ddc47e5d1944a7d64acdaf22
> change-id: 20261127-rk3x-atomic-transfer-fix-23f2d43c38b6
>
> Best regards,
> -- =20
> Sebastian Reichel <sebastian.reichel@collabora.com>


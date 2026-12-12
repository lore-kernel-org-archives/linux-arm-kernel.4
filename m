Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 823F6606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 12 Dec 2026 14:04:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Jq8GDtRU;
	dkim=pass (2048-bit key) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=ZyMJ+Ycv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=yMcZOz4dDSWevj5pX32VbFuqaKl4jEMA5p65C5Izqnk=; b=Jq8GDtRU1lnU0FCBYGB5vOPJsT
	xWMFzp8LlJv2iC0Btc1mqcJt9F1G4ROARcU+W+BSDJ9jCEG6SiVn5iEYGnbztl3BMJEHbauq1CrRX
	jg2+ZAHpCTR0cxK1orjLoV3bIEUXLyYRqehn7hVyzxDFmG+Ceq60i+mIHwviaXAREiGB7aiX5w2mE
	qmYgaba0Vcr1vbs86qssPqpGiSke+giKBryv+7DkeMPAx4Jro85/a5rZ23Q6bgPCV7YvkzYho9cTW
	+0HRZ0Yr4XJGPO0zd9/y0CySeu9sd21CaaN+77EEHeA1fPc6uyqDq31OzykuereNq9dMdEeTc+sXO
	y0z0dr6g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcNht-000000039QU-1ctR;
	Sat, 12 Dec 2026 14:04:13 +0000
Received: from gloria.sntech.de ([185.11.138.130])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcNho-000000039Q3-3qDL;
	Sat, 12 Dec 2026 14:04:10 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Type:Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To;
	bh=yMcZOz4dDSWevj5pX32VbFuqaKl4jEMA5p65C5Izqnk=; b=ZyMJ+YcvyDi5ugvdJ/NxvQDl44
	VD5VSpkcttCDoy7rP68Jzj2zurs7jW9d/bKt2APIJmbLpF8lVG5v9Js7EB/91rqUYeEmUutYF21+s
	mFtHZ742M9XiyIVWhihFFwndPgdgIon0CQjOIlwlcc3vdMmXRilGObh56B8Y6Q+GyeXU6wpVQyIQ0
	mFyfPCOnPmWVJYcrqHk1JROYqPPHsSRAAxihTewLprPwLVzxyFBWX07LKKD+OTOVzAuCrWa/AxEhq
	+W1hEUFpU6gp6eJYHNNhrFELFOwRFnkMm5v4/9Xs6d/2v25Y52As2UVn+oKkOeh/zY73f8jnYDrAq
	v88MmLMA==;
From: Heiko =?UTF-8?B?U3TDvGJuZXI=?= <heiko@sntech.de>
To: Andi Shyti <andi.shyti@kernel.org>, Wolfram Sang <wsa@kernel.org>,
 Jensen Huang <jensenhuang@friendlyarm.com>,
 Sebastian Reichel <sebastian.reichel@collabora.com>
Cc: linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org,
 linux-i2c@vger.kernel.org, kernel@collabora.com, stable@vger.kernel.org,
 Sebastian Reichel <sebastian.reichel@collabora.com>
Subject: Re: [PATCH] i2c: rk3x: Do not sleep in atomic polling transfers
Date: Sat, 12 Dec 2026 15:04:03 +0100
Message-ID: <aZYiAefEQvKtD_JOlM14bQ@sntech.de>
In-Reply-To: <20261127-rk3x-atomic-transfer-fix-v1-1-076c94c07241@collabora.com>
References: <20261127-rk3x-atomic-transfer-fix-v1-1-076c94c07241@collabora.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261212_060409_066922_FF1221E7 
X-CRM114-Status: GOOD (  11.52  )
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
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi i2c maintainers,

Am Freitag, 27. November 2026, 13:33:05 Mitteleurop=C3=A4ische Normalzeit s=
chrieb Sebastian Reichel:
> On the RK3576 Sige5 during shutdown the following trace appears on
> kernels with multi-core support and lockdep enabled:
>=20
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
>=20
> Avoid waiting for a handler from another CPU to finish to fix the
> problem. At shutdown time this won't happen as the other CPUs are
> already stopped. Apart from that disable_irq_nosync() still prevents new
> invocations of the handler, which is what avoids the spinlock recursion.
> A handler already running on another CPU is serialized against the poll
> loop via i2c->lock.
>=20
> Cc: stable@vger.kernel.org
> Fixes: 19cde9c92b8d ("i2c: rk3x: fix potential spinlock recursion on poll=
")
> Signed-off-by: Sebastian Reichel <sebastian.reichel@collabora.com>

could we get this merged, please as it fixes a somewhat serious issue?
Especially as such a sleep might actually affect shuting down a device?


Thanks a lot
Heiko




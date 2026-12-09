Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54895606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 23:18:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=S1EOAjVf;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=UjVtUe05
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:From:Subject:Message-ID:References:Mime-Version:
	In-Reply-To:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=3/7SU64olSSvFGCuGF4OORClGcyaJ1axJt3kr6+Fo1U=; b=S1EOAjVfwKqezrG1Ulu0+SWX17
	oqi0Aml17WFVNELYRWb5+ns6BgKKnC5EHqP92AjXMNG3xylk1eiYxBUHVLNpJREVa0L8Wlkc9wvhv
	WkQYnVfjLIxlB1LYKgMkrfxoQLUgCSVYkTZVk3YSix7QvyYwq6kOvje7Kx8X747M+TLeulCvP04BX
	CYjbiNqWG3b3vuW3Ncd+0w+AEi3uydddRvdzJxUKvBFjp5OhKz2y8gZtbnm6+DtRjcw3ieiEoJckf
	a5P0xVjQMEMX7btdD5eJUqFk5hdBM5B19YYor3WSuNVvqG+e1eyQAftqtv/vKJfpM2+V0i2n5VGXt
	kAAveK+A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbQv3-0000000DR8T-2H5M;
	Wed, 09 Dec 2026 23:17:53 +0000
Received: from mail-qv1-xf48.google.com ([2607:f8b0:4864:20::f48])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbQuz-0000000DR7u-35br
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 23:17:51 +0000
Received: by mail-qv1-xf48.google.com with SMTP id 6a1803df08f44-923d292bcb1so6862466d6.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 15:17:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796858268; x=1797463068; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=3/7SU64olSSvFGCuGF4OORClGcyaJ1axJt3kr6+Fo1U=;
        b=UjVtUe05v6NnZhxRpl2Gelveogdix0yPZPDOmDJ4ourOhqTujWZogyTQhYZhSi405L
         h11tG4yQRIl8IHBKae4vR5O/sGYItL2HYAYodpJma1FdF2PQ7zAYkwK6xpDYf24Kz4v7
         Tl8etj6np7C7r/BWFikfacPHDTA8fhpdR8EjQgTvXBtBcolm+uC4JpL9Mg+QQTf0w9vs
         /zMewQymKpDmByPnknFDxy94v0jUf0i15XtH9eouCTSHx7vLYhaZm+WQoMpLww3ASsCf
         CcbX/0sYtP0WFKO2UYjJ2pW8MKvt8eAAflrgEAc1DiSzx3LNu7QYmmBii+9lrJ/a7On0
         wDlg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796858268; x=1797463068;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3/7SU64olSSvFGCuGF4OORClGcyaJ1axJt3kr6+Fo1U=;
        b=2JsPkLEm5t4rejFcopayJB7SsUbUiAelYuT9skEl+QZkOm/viFUgtsC2ZXafxm198z
         wX3lkUcmgm5T5CJBHpmhkIdiKNubfcZJTJB9TUffJib6wQqUbsrXeYpHe1ff40ZrbqNM
         nUwY/ch8hK+eqSBREGSK+1Qpa6JYU5Jn5JDt0nEnuvobdX2t3iCKYMUnKvtYxhFcQ87v
         9WDTPSx9k9tHn6R8hepXaGorkA9okg+m+Eyu+HL5Ae0EBiGOWrDa1ZHoguNuc2aG/sR4
         33uNA8jgq7W08oaLFHyUbAakDT5Kdf/NnlygBMeFXS/Rox/WSPnXg9JXJ6REKfpM08IC
         pUnQ==
X-Forwarded-Encrypted: i=1; AL+hErF1cW5mq0d5VHarQ17cUJPCONOSP6bWhcZTmazlEhREqBoVpNxh1cd6VHpChcAKinCcusCqNpF6TA2907MJMC73@lists.infradead.org
X-Gm-Message-State: AB4q+uHCJqjqNJaO/656GYa4U+vBuWxIfB9cqDrK96QS/07eVY1MjbkV
	Lwpp0zgDFA7qG30DHufYR2lVM0E0bvZ1r9laE7EIERcHWXEPH/vRdkt5q9E/9mZA0YfFWNKNU1T
	1wk8XqHHJIw==
X-Received: from qvoi3.prod.google.com ([2002:a0c:f943:0:b0:921:375e:249b])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6214:5bca:b0:921:37ed:5c6
 with SMTP id 6a1803df08f44-923d26b951dmr18525956d6.22.1796858267490; Wed, 09
 Dec 2026 15:17:47 -0800 (PST)
Date: Wed, 09 Dec 2026 18:17:46 -0500
In-Reply-To: <20261201-s2p-lpr-net-v1-0-6d9279b0f3f1@mbzuai.ac.ae>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261201-s2p-lpr-net-v1-0-6d9279b0f3f1@mbzuai.ac.ae>
Message-ID: <willemb.2963c41dc0d14@google.com>
Subject: Re: [PATCH net 0/5] net: free per-open allocations and interrupts
From: Willem de Bruijn <willemb@google.com>
To: Arina Kharlamova via B4 Relay <devnull+arina.kharlamova.mbzuai.ac.ae@kernel.org>, 
	Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Michal Simek <michal.simek@amd.com>, Esben Haabendal <esben@geanix.com>, 
	David Heidelberg <david@ixit.cz>, Jialu Xu <xujialu@vimux.org>, Linus Walleij <linusw@kernel.org>, 
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>, Byungho An <bh74.an@samsung.com>, 
	"=?UTF-8?B?TmlrbGFzIFPDtmRlcmx1bmQ=?=" <niklas.soderlund@ragnatech.se>
Cc: "=?UTF-8?B?TmlrbGFzIFPDtmRlcmx1bmQ=?=" <niklas.soderlund+renesas@ragnatech.se>, Andrew Lunn <andrew@lunn.ch>, 
	netdev@vger.kernel.org, linux-renesas-soc@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, oe-linux-nfc@lists.linux.dev, 
	Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_151749_792416_3D75B4F7 
X-CRM114-Status: GOOD (  20.75  )
X-Spam-Score: -9.5 (---------)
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
X-Spam-Status: No, score=-19.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Arina Kharlamova via B4 Relay wrote:
> These drivers allocate memory or request interrupts with devm in
> ndo_open or in the line discipline open, so every open leaves them
> behind until the device is unbound. In sxgbe every open after the
> first one then fails with -EBUSY.
>=20
> I found this with spec2patch. I model-checked the probe and remove paths
> of the driver with CBMC against formal specifications of the kernel APIs
> it calls. The specifications are checked against the kernel source, and
> some of them are proved in Rocq against a transcription of the kernel
> code. I also checked lock usage separately. With the help of an AI
> coding assistant (Claude); I reviewed the analysis and the fix.
> Compile-tested only, not tested on hardware.
>=20
> The other 2014 sxgbe authors' addresses are no longer valid, so they are
> not in Cc.
>=20
> To: Niklas S=C3=B6derlund <niklas.soderlund@ragnatech.se>
>=20
> ---
> Arina Kharlamova (5):
>       net: rtsn: fix irq name leak in rtsn_request_irq()
>       net: sxgbe: free the interrupts in sxgbe_release()
>       net: sxgbe: free the TX ring arrays in free_tx_ring()
>       net: ll_temac: fix rx_skb leak in temac_dma_bd_init()
>       nfc: nfcmrvl: do not use devres for the reset GPIO
>=20
>  drivers/net/ethernet/renesas/rtsn.c             | 13 +++---
>  drivers/net/ethernet/samsung/sxgbe/sxgbe_main.c | 60 +++++++++++++++++--=
------
>  drivers/net/ethernet/xilinx/ll_temac_main.c     |  8 ++--
>  drivers/nfc/nfcmrvl/main.c                      |  9 +++-
>  drivers/nfc/nfcmrvl/uart.c                      | 15 +++----
>  5 files changed, 67 insertions(+), 38 deletions(-)
> ---
> base-commit: c712df600d056cc35ef7621e43c8e12513bae886
> change-id: 20261201-s2p-lpr-net-fffd7804d1b3
>=20
> Best regards,
> -- =20
> Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
>=20
>=20

Please address the unanswered Sashiko finding on patch 2/5 (mask DMA
channel interrupts via disable_dma_irq() before stop_tx()/stop_rx() in
sxgbe_release() and clear pending status so TPS does not restart TX DMA
during teardown or on reopen). Because this series bundles four unrelated
drivers across Ethernet and NFC (which has its own subsystem tree) and
targets net past -rc4 with compile-tested-only fixes for non-v7.4 bugs,
please split it by driver/subsystem (rtsn, sxgbe 2+3, ll_temac, and
nfcmrvl to NFC) and repost the networking ones for net-next (adding Cc:
stable+noautosel@kernel.org # untested static-analysis fix where
appropriate, and noting NCIUARTSETDRIVER in patch 5/5's commit message).

pw-bot: cr



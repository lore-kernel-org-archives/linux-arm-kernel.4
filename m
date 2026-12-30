Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE662606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 30 Dec 2026 15:19:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=o+MHiFcB;
	dkim=pass (1024-bit key) header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=midY30Sf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Message-ID:Date:To:Cc:From:
	Subject:References:In-Reply-To:Content-Transfer-Encoding:MIME-Version:
	Content-Type:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=D5gxmxv78LMqoDHF5Tes18rIAJkO7vvn9AtU9yHoeWI=; b=o+MHiFcBraLutt
	4TAFkcZ/6p8GxHmdnL+zBNfRc49g/QUKWFilJLd3UMNpIqXN3RG97rZ9MbCVc8TXfJGveUbNn4+Js
	OVaYS1Q59tgFZw7yiilvipzBROLgQZVcpJNnEhPjkvZ8H2KGY/uYvU0YILEs6tElc9UXbu84wE0La
	2HhvXNQE9GVVBKF+/cX7bQVa/vW2WDuf9sa61wUb4MxbPDYNhrptPq007ueceqWpJ4Mz09aMAiUl0
	bUypSH9OPo3K5BK3LVRzuch2rdIgUBzyoZi2HJGJ+1bYylgAQxBUdZ6jvsYhqDF3tOY+UmJY2J6Ob
	r5hskLdh3sYvR/rCUACQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xivSu-00000005xVQ-3OBW;
	Wed, 30 Dec 2026 15:19:48 +0000
Received: from [213.167.242.64] (helo=perceval.ideasonboard.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xivSt-00000005xSi-0mmM;
	Wed, 30 Dec 2026 15:19:48 +0000
Received: from monstersaurus.ideasonboard.com (cpc89244-aztw30-2-0-cust6594.18-1.cable.virginm.net [86.31.185.195])
	by perceval.ideasonboard.com (Postfix) with ESMTPSA id 8714BC0F;
	Wed, 30 Dec 2026 16:16:35 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=ideasonboard.com;
	s=mail; t=1798643795;
	bh=BicLxW1HYURkBe4yUT3VLJPRQzTMZFBebUQTjeAsjvA=;
	h=In-Reply-To:References:Subject:From:Cc:To:Date:From;
	b=midY30Sf0PHsjnfVD5sVYnYDx2SdLnFTCxtQjecEbRRfKoM/Qcsu+mzGe7aUS/SJe
	 TsQLLTbghCuFpbljhtQHzdEg4lVoWPKfBirJBlXzv8qaJVuIdafTPY9zXMJcG+Jgh2
	 GSPApSCwY4n20QQJG289gOoGQvBstyUsNh+XwjSs=
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
In-Reply-To: <azT-F0J711lSrwJt@stanley.mountain>
References: <azT-F0J711lSrwJt@stanley.mountain>
Subject: Re: [PATCH] platform/raspberrypi: vc-sm-cma: fix error pointer dereferences in error path
From: Kieran Bingham <kieran.bingham@ideasonboard.com>
Cc: Raspberry Pi Kernel Maintenance <kernel-list@raspberrypi.com>, Florian Fainelli <florian.fainelli@broadcom.com>, Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, Alexander Winkowski <dereference23@outlook.com>, Juerg Haefliger <juerg.haefliger@canonical.com>, Phil Elwell <phil@raspberrypi.com>, Jai Luthra <jai.luthra@ideasonboard.com>, linux-kernel@vger.kernel.org, linux-rpi-kernel@lists.infradead.org, linux-arm-kernel@lists.infradead.org, Dom Cobley <popcornmix@gmail.com>
To: Dan Carpenter <dan@pereq.eu>, Dave Stevenson <dave.stevenson@raspberrypi.com>
Date: Wed, 30 Dec 2026 15:19:32 +0000
Message-ID: <179864397207.2788969.9900817273668076980@ping.linuxembedded.co.uk>
User-Agent: alot/0.9.1
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_071947_372034_D99B0123 
X-CRM114-Status: GOOD (  10.80  )
X-Spam-Score: -1.3 (-)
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Quoting Dan Carpenter (2026-12-30 12:50:31)
> If dma_buf_attach() or dma_buf_map_sgt_unlocked() fail, then the error
> handling checks "attach" and "sgt" for NULL and passes the error
> pointers to dma_buf_detach() and dma_buf_unmap_sgt_unlocked().  Set
> them to NULL before the goto.


Aha yes I see that now. I was confused at first, but indeed.

>=20
> Fixes: b67867ec7ed5 ("platform/raspberrypi: Add VideoCore shared memory s=
upport")
> Signed-off-by: Dan Carpenter <dan@pereq.eu>
> ---
>  drivers/platform/raspberrypi/vc-sm-cma/vc_sm.c | 2 ++
>  1 file changed, 2 insertions(+)
>=20
> diff --git a/drivers/platform/raspberrypi/vc-sm-cma/vc_sm.c b/drivers/pla=
tform/raspberrypi/vc-sm-cma/vc_sm.c
> index 7ba6e1f2aa6aa..d9535b88f936e 100644
> --- a/drivers/platform/raspberrypi/vc-sm-cma/vc_sm.c
> +++ b/drivers/platform/raspberrypi/vc-sm-cma/vc_sm.c
> @@ -431,12 +431,14 @@ vc_sm_cma_import_dmabuf_internal(struct dma_buf *dm=
a_buf,
>         attach =3D dma_buf_attach(dma_buf, &sm_state->device->dev);
>         if (IS_ERR(attach)) {
>                 ret =3D PTR_ERR(attach);
> +               attach =3D NULL;
>                 goto error;
>         }
> =20
>         sgt =3D dma_buf_map_sgt_unlocked(attach, DMA_BIDIRECTIONAL);
>         if (IS_ERR(sgt)) {
>                 ret =3D PTR_ERR(sgt);
> +               sgt =3D NULL;

Agreed on both.

Reviewed-by: Kieran Bingham <kieran.bingham@ideasonboard.com>

>                 goto error;
>         }
> =20
> --=20
> 2.55.0
>


Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BD9D606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 13 Dec 2026 06:28:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Z20eNpb3;
	dkim=pass (1024-bit key) header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=mk2C8zxu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Date:Subject:Cc
	:To:From:Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=KYFK4gcgIooUrPTvD2j+AhoGY+zDBFGe5Yrqnkrmfx4=; b=Z20eNpb3ODTgh3yEq/ZP1BmYrj
	SnOaAoPc2/uLff0LrjdpzWSlhqAzcN3f03ge00dHSDPee+hxjB/fu1iLfJ53hGWu2Y1e+3THB7cKA
	95UpKJjBatELH0po7Dy350T92rI8Z4xhw2MOqqUVJuVKwzW3FamV/HVzNdhbVsnt3Bju+k7s56osi
	yR5ScjIj4RYWJQCfA+7YN5gnGsd3z6m/SSySRKu87TxfZgHSJZczUkoY2tucdNeYvef0UmcElhR4X
	+Qm/TvrhdgiMwmV8/647zVV4olmWwsbvHXuAZiYj3e19sp8+XbJ+/NE1om1bfUOqrKMOdYngrEPmI
	EEQAqihA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcd45-00000004133-3Osg;
	Sun, 13 Dec 2026 06:28:09 +0000
Received: from perceval.ideasonboard.com ([213.167.242.64])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcd43-0000000412i-1RJg
	for linux-arm-kernel@lists.infradead.org;
	Sun, 13 Dec 2026 06:28:08 +0000
Received: from killaraus.ideasonboard.com (p7838222-ipoefx.ipoe.ocn.ne.jp [123.225.39.221])
	by perceval.ideasonboard.com (Postfix) with ESMTPSA id E1EA0229;
	Sun, 13 Dec 2026 07:25:17 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=ideasonboard.com;
	s=mail; t=1797143118;
	bh=Z64Eu4CU0GKj+fFrC8iXauZxrfJg2+QejKRY5FmhLbw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=mk2C8zxuaZqrIluFJwEjqGg3/QwpA50gen5S3z8PRybainBoqWwwIV1w6eRNMf9pi
	 nzxTBhu6lbtnUtu5DjNWLqhRqEgak8RO/TS76gmkwX6OyaFsikB/gnLtOReezTVIJE
	 Shzwb+qzaV1xYqVUMVUMtJIPKwqIV5PqwD/6EkLI=
Message-ID: <750ec25f3882ac13cad7fd7129851abc@killaraus.ideasonboard.com>
From: laurent.pinchart@ideasonboard.com
To: Wanhui Fu <fuwh1120@163.com>
Cc: Frank.Li@nxp.com, martink@posteo.de, rmfrfs@gmail.com, kernel@puri.sm,
 bod@kernel.org, mchehab@kernel.org, s.hauer@pengutronix.de,
 kernel@pengutronix.de, festevam@gmail.com, imx@lists.linux.dev,
 linux-media@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 Wanhui Fu <fuwh1120@163.com>
Subject: Re: [PATCH] media: imx7-media-csi: Fix video device leak on
 registration failure
Date: Sun, 13 Dec 2026 15:27:56 +0900
In-Reply-To: <20261213055104.940957-1-fuwh1120@163.com>
References: <20261213055104.940957-1-fuwh1120@163.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261212_222807_610014_0B81F9BF 
X-CRM114-Status: GOOD (  18.35  )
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

Hello,

This is an automated reply.

You have sent a patch or bug report that appears to have been generated
by an LLM. The commit message, code and/or problem description show
little to no real understanding of the issue and changes being proposed,
and lacks adequate testing on real hardware.

Such patches or reports require a large amount of work to handle. They
rely on maintainers to propose - and often even implement - a proper
design. The probability that the author will learn from the experience
to improve their future contributions is close to zero.

As a result, to make good use of maintainer time and keep the kernel
development process sustainable, your contribution has been rejected.

If you believe the change you proposed is important, take time to study
the problem, learn, and develop a solution without AI assistance.
Answering this e-mail or generating a new version of a patch by feeding
this reply to an LLM will only result in your e-mails being ignored.

Please note that if your patch attempted to address an important
problem, maintainers or other contributors can submit and merge a
similar or entirely different fix without crediting you.

Your contributions to the Linux kernel will be welcome if you genuinely
desire to invest your time and learn. If you however persist wasting
maintainer and reviewer time, your e-mail address will be added to my
block list.

Thank you,

Laurent's mail bot

On Sun, 13 Dec 2026 13:51:04 +0800, Wanhui Fu <fuwh1120@163.com> wrote:
> If video_register_device() fails, the release callback is not called
> and the video device allocated in imx7_csi_video_init() is leaked.
>=20
> Call video_device_release() only if video_register_device() fails.
> If media_create_pad_link() fails, imx7_csi_video_register() already
> calls video_unregister_device().
>=20
> Found it by a self-developed static analysis tool and compile-test passed.
>=20
> Fixes: 05f634040c0d ("media: staging/imx7: add imx7 CSI subdev driver")
> Signed-off-by: Wanhui Fu <fuwh1120@163.com>
> ---
>  drivers/media/platform/nxp/imx7-media-csi.c | 1 +
>  1 file changed, 1 insertion(+)
>=20
> diff --git a/drivers/media/platform/nxp/imx7-media-csi.c b/drivers/media/pl=
atform/nxp/imx7-media-csi.c
> index c6eb4cd5b0b5..3e084f2ffff3 100644
> --- a/drivers/media/platform/nxp/imx7-media-csi.c
> +++ b/drivers/media/platform/nxp/imx7-media-csi.c
> @@ -1615,6 +1615,7 @@ static int imx7_csi_video_register(struct imx7_csi *c=
si)
>  	ret =3D video_register_device(vdev, VFL_TYPE_VIDEO, -1);
>  	if (ret) {
>  		dev_err(csi->dev, "Failed to register video device\n");
> +		video_device_release(vdev);
>  		return ret;
>  	}
> =20


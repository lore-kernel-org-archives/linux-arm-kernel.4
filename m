Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C66AE606A68A
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 16:28:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=oMmjnu7+;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aBmGf55/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=IEv9FdQSlPWFPC7Y0LJClVZtaZvryfJ7nnUiOKpQqnk=; b=oMmjnu7++U9FyVjUex0lb3QIhu
	bHxojYO48b6JpwBXKO6n4UGayvk7jGk+RFNMcVkggw4KdIzkqKl1uuz55mTdfqHBJaaftZV5Wx8Pj
	/9BlgM5+WFyMj6iFbijAW/ANeujymRVPL5TzWF2cvJ+8aoQDrMKgwmGpbhdYAn/Zb5d24GKWHpu4S
	YR6rrTzWqBWgo8uYH6/tPOBRFlOHLGoRXYg1BQO7kWfgFEW/JB1CFUyv0IwMzdMPO4PPphel+mzOR
	8YBmOrV1lyPPVkPAEBzb/ofPGwQcjpeExFp1i3TnHMbHutcnunTvnQEPF/4ypBk14Pb1OQ0PQ3bCC
	sOoBNojw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc3Tl-00000001Jtn-34ZI;
	Fri, 11 Dec 2026 16:28:17 +0000
Received: from mail-wm1-x32a.google.com ([2a00:1450:4864:20::32a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc3Tj-00000001JsX-0MTz
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 16:28:16 +0000
Received: by mail-wm1-x32a.google.com with SMTP id 5b1f17b1804b1-4bc2e1bbb7dso5722005e9.0
        for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 08:28:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797006493; x=1797611293; darn=lists.infradead.org;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IEv9FdQSlPWFPC7Y0LJClVZtaZvryfJ7nnUiOKpQqnk=;
        b=aBmGf55/W9FydL5PyiBTIHEIuDDkyfqPSBuO4X8ZajvPwMtEtLHW0RdGx+JUPpzf6w
         qSZ9/i+/E83+NjJfIrnLTtkB5AR8FhfHbjITyvhYCwnw0kKfFtv2B0/po4grnTtt1DW2
         MEM/1A8BQlP6j9C/RJbOduJvSEWWaT1VKVw9HS+Xg5LV9gf1Z9C+gfdEV3Zvqpa/HmY8
         +/4Ib764uRonPAzi0NVOBr8p4RA7Mcqqq8nFNhlYLkv7h1TDLq7kCBQ3OZyyyjEn8Xna
         ZNSoJ/RHAfphj85vBftNTMmpW3HhdlnTZxt8TRdCwztMn4WbtUrc3rISoHqaIwoPLcu7
         0PCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797006493; x=1797611293;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IEv9FdQSlPWFPC7Y0LJClVZtaZvryfJ7nnUiOKpQqnk=;
        b=O0k9oo2300b78ifhaWR3lckK5l1GRx8eEBo2RlmCezRbDWlALd+U3Tg3AVDshGtu+a
         jvIvtR1IWP9rnjaCWUX0qkcWup5FSyowQHpFQ4dAS+k9x+mQ8Z4FwjPjLbT4PiHMhg0K
         P3fMgtK/fXlIytdQUzPz8pVdx8kI2aEPZ0GVzG5A2OInSNRLpnOAtAkRRwnet1ROuh//
         gAvx5566PRASE2NAcBFQbLMSZmklb8cj3+MWJO9X6O6bk14NouraZRZyswd6e3K+AJ4M
         cRYq0z6n/UrKM+Vr2moQ9fJULxoA8JAZ+apze70ej0HXKPPBRqTF0LWSlXJQBBzsrT2s
         ZOLA==
X-Forwarded-Encrypted: i=1; AL+hErHxtBHP79+llSE6USpaB0t+Be+Hpfn/3bvUHSxycXZdQWz11B8YjrMeqeUJ28P4JAHd3JI8UQ62UVs+QYJX5T9w@lists.infradead.org
X-Gm-Message-State: APuU4Z80HC6ob2UvrFbgWf5wBhRXosTf4Kh3oYm9M7vcyCRCQg2vUosr
	yVoi0kV1xMnIUHytqcPb53z3ciHLpb9yXBCe7LbF495fPoQNwnW/kP7I
X-Gm-Gg: AZFdTZeVtHbjGTojU22yOFz7Rw4W9TMeu238RQibpUxMBfr4CKS/fE+p62Zl9Plp7ap
	/aJvVqTdhihiJMqLO7/0amqLU4bDpYNeokOoXUW08cHnzBMARfaP3e5G0MO0XGd7IbNMr61oEsE
	guchI8ImwtIbD3vmHzfAuYYdI5fGXlV2wEiEGvcqnOvAd+9Bwtu9ouc16XsfkpTOVddpKBVimNn
	hL7GPrtsuru2JC9zk2jQ7Q2Ywbd+KCpZkTz/OVFnrfqBadd8hClXWV+XiBgMSaMPw6NKyHXiKWE
	WQ3yu+zlcCnvbuVp7Hnl9Yl1z8IxSJ1ER7ZUBgi5leLSlI6JUOaKX+3oWYB0/4k5ZPqa1P+3oxL
	Zy9RIxIhkdf1+c4I/PVuIik/T9OufWtCutOHci0e4km4jeZJvaOy0rAOv76ATO5UAkm2PyipwvH
	KKb3YK6FX9vuJ1fMa4vigyFld9/oWZ6FtvTRyLMatYdLaDOOQkC3h4SfqUrctAYi3ba86JymLe/
	yDPPhbjOrp2zpUjv5cKfOlENvWqDDQyqBmCFj/GQQQbipwZrHBxxVhWhOoB/a0OIeGzOXfm1HKU
	X4bPOR/G4SiTsmQfkTAVGaA2U/67yYkVP30gLnUogWsOvuf42Pz5WNeDoGNNlBWh6vo6Nuogg8c
	aFjlE/8qxWTAAHCCJZ2ozMeW1PC6WuWNsZEFPwUFoy55KTzh9WTBgT5KZERNRuwgURqkPjQ3XNE
	MBMUFxc7XYwn2FaoPzCQQOFj81sOyIkthNy40DMOtc2rC5dKr97IyjmYmnmfZuLDWuVclRM9xY0
	cEfQ5A1nIlRkF6CiZ+e4W9WDW+taJp5dSbUsYwCzwsuvb7lzMQQzqoRnUOZ4sEG2cE=
X-Received: by 2002:a05:600c:c087:b0:4a3:5aee:2c25 with SMTP id 5b1f17b1804b1-4bc27a34044mr52678315e9.31.1797006492902;
        Fri, 11 Dec 2026 08:28:12 -0800 (PST)
Received: from jernej-laptop.localnet (213-161-4-90.dynamic.telemach.net. [213.161.4.90])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc29f65e3bsm59064245e9.0.2026.12.11.08.28.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:28:12 -0800 (PST)
From: Jernej =?UTF-8?B?xaBrcmFiZWM=?= <jernej.skrabec@gmail.com>
To: linux-media@vger.kernel.org, linux-sunxi@lists.linux.dev,
 Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>,
 Chen-Yu Tsai <wens@kernel.org>, Samuel Holland <samuel@sholland.org>,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
Subject: Re: [PATCH] media: sun8i-di: init m2m device before video_register_device
Date: Fri, 11 Dec 2026 17:28:11 +0100
Message-ID: <ZzWL7WF8R2iWpJ2Wo_r_Aw@gmail.com>
In-Reply-To: <20261211093503.607056-1-yuanfuxie@stu.pku.edu.cn>
References: <20261211093503.607056-1-yuanfuxie@stu.pku.edu.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_082815_161367_9336A8F3 
X-CRM114-Status: GOOD (  26.01  )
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
X-Spam-Status: No, score=-13.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Dne petek, 11. december 2026 ob 10:34:58 Srednjeevropski standardni =C4=8Da=
s je Yuanfu Xie napisal(a):
> deinterlace_probe() registers the video device with
> video_register_device() before calling v4l2_m2m_init().  The character
> device is created inside video_register_device(), so /dev/videoN is
> openable while dev->m2m_dev is still NULL.
>=20
> deinterlace_open() stores that NULL pointer in the m2m context, and the
> matching close() goes through v4l2_m2m_ctx_release() into
> v4l2_m2m_cancel_job(), which takes m2m_dev->job_spinlock without a NULL
> check.  A plain open() and close() issued while the probe is between
> the two calls therefore dereferences the NULL m2m device.
>=20
> Move v4l2_m2m_init() ahead of video_register_device() and release the
> m2m device if the video device registration fails.
>=20
> The crash seen when the device is opened and closed during the window:
>=20
>  Oops: general protection fault, probably for non-canonical address
>  0xdffffc0000000046: 0000 [#1] SMP KASAN NOPTI
>  KASAN: null-ptr-deref in range [0x0000000000000230-0x0000000000000237]
>  RIP: 0010:kasan_byte_accessible+0x15/0x30
>  Call Trace:
>   <TASK>
>   v4l2_m2m_cancel_job+0x9c/0x320 [v4l2_mem2mem]
>   v4l2_m2m_ctx_release+0x12/0x30 [v4l2_mem2mem]
>   deinterlace_release+0x78/0xa0 [sun8i_di]
>   v4l2_release+0x130/0x1b0
>   __fput+0x1f6/0x4b0
>   __x64_sys_close+0x55/0x90
>   </TASK>
>=20
> Fixes: a4260ea49547 ("media: sun4i: Add H3 deinterlace driver")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>

Acked-by: Jernej Skrabec <jernej.skrabec@gmail.com>

Best regards,
Jernej

> ---
>  .../media/platform/sunxi/sun8i-di/sun8i-di.c  | 21 +++++++++----------
>  1 file changed, 10 insertions(+), 11 deletions(-)
>=20
> Tested on the 7.4.0-rc6 kernel 292ac9b693fa (KASAN, lockdep) with QEMU and
> the unmodified driver built from the same tree.  A kprobe widened the
> return of __video_register_device() by one second, and a plain open()
> and close() of the appearing /dev/video0 was issued from the other CPU.
> Before the patch, 3/3 runs hit a general protection fault / KASAN
> null-ptr-deref in v4l2_m2m_cancel_job, reached from
> deinterlace_release(); with the patch, the same open() and close()
> succeeded and no splat was reported (1/1).  The patch applies to
> v7.4-rc6 (292ac9b693fa) and checkpatch --strict is clean; W=3D1 and
> default builds add no new warnings.
>=20
> diff --git a/drivers/media/platform/sunxi/sun8i-di/sun8i-di.c b/drivers/m=
edia/platform/sunxi/sun8i-di/sun8i-di.c
> index e00be61ba324..b4e09f1d71a8 100644
> --- a/drivers/media/platform/sunxi/sun8i-di/sun8i-di.c
> +++ b/drivers/media/platform/sunxi/sun8i-di/sun8i-di.c
> @@ -868,9 +868,19 @@ static int deinterlace_probe(struct platform_device =
*pdev)
>  		 deinterlace_video_device.name);
>  	video_set_drvdata(vfd, dev);
> =20
> +	dev->m2m_dev =3D v4l2_m2m_init(&deinterlace_m2m_ops);
> +	if (IS_ERR(dev->m2m_dev)) {
> +		v4l2_err(&dev->v4l2_dev,
> +			 "Failed to initialize V4L2 M2M device\n");
> +		ret =3D PTR_ERR(dev->m2m_dev);
> +
> +		goto err_v4l2;
> +	}
> +
>  	ret =3D video_register_device(vfd, VFL_TYPE_VIDEO, 0);
>  	if (ret) {
>  		v4l2_err(&dev->v4l2_dev, "Failed to register video device\n");
> +		v4l2_m2m_release(dev->m2m_dev);
> =20
>  		goto err_v4l2;
>  	}
> @@ -878,23 +888,12 @@ static int deinterlace_probe(struct platform_device=
 *pdev)
>  	v4l2_info(&dev->v4l2_dev,
>  		  "Device registered as /dev/video%d\n", vfd->num);
> =20
> -	dev->m2m_dev =3D v4l2_m2m_init(&deinterlace_m2m_ops);
> -	if (IS_ERR(dev->m2m_dev)) {
> -		v4l2_err(&dev->v4l2_dev,
> -			 "Failed to initialize V4L2 M2M device\n");
> -		ret =3D PTR_ERR(dev->m2m_dev);
> -
> -		goto err_video;
> -	}
> -
>  	platform_set_drvdata(pdev, dev);
> =20
>  	pm_runtime_enable(dev->dev);
> =20
>  	return 0;
> =20
> -err_video:
> -	video_unregister_device(&dev->vfd);
>  err_v4l2:
>  	v4l2_device_unregister(&dev->v4l2_dev);
> =20
>=20






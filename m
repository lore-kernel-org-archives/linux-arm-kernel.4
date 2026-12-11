Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39DB6606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 16:28:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1zny5lfD;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nk8LdYb5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=wHe38BGNPAikO49Q6TBher9FlnzMTzsS+3AjsG/oV+U=; b=1zny5lfDbxeGYhvYgoVIigLFpv
	uGkNZdqEUnVEUEz6E/Z61kM4mePhy52ubc7qamaI3Rrn6YpCXY64TZ5TLOr0/b0NleJ5FHiuR4yln
	ChWkGD1Qnj/IdB5udc7A6bs1glh0oXX7fds4VQk8UDrl4qiL3uRSdArazzCK1gh73M45ya4fZqVcr
	AEbt3/7oJsI6d9uXZ1rckSxkKWDBPGQojzqFYPTyhkm48LtYEOQ9BjQG/XJAUn79ZjUgQ3Llcs2w1
	Ew6iNmJWp3JGWhhnGlpQBeh9Oj6nqVexQvpb46pZqjqYcIKc9eybzr7DsoWGoZbcAwmQiuxShQsR2
	z80dIbFg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc3U6-00000001K1C-0eim;
	Fri, 11 Dec 2026 16:28:38 +0000
Received: from mail-wm1-x335.google.com ([2a00:1450:4864:20::335])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc3U4-00000001K04-00OI
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 16:28:37 +0000
Received: by mail-wm1-x335.google.com with SMTP id 5b1f17b1804b1-4bc1ec9e134so6804655e9.3
        for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 08:28:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797006514; x=1797611314; darn=lists.infradead.org;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wHe38BGNPAikO49Q6TBher9FlnzMTzsS+3AjsG/oV+U=;
        b=nk8LdYb5mNS7iswqMT+X+RgIs2jdrWJWSbRW2B5wLbWBOMheJM2PyqgA2pjMXeQoON
         fgf7twa1AqXhCiMVdwcDvRJYryRSnXkStNVh2LZsKrLl8OgUzvLtcELfp8O3Ad9zYZc7
         1ehGtXluTOzmMf1FBuFXY0de59hqGlxncKtWzhIVsf73T0zFwnYFZDppbc10HYJY4JiY
         yaIbRdgvP00A9PWJ7ZZiAe1XEs2APFk357ybKaYn85Ujnlha8vgPmXh7ltLnAgaRBGaO
         cp9cr3lN3FyhOxsh/8HPkX162N2fMV2Z6N7XVZfSFAx2VoaLVpmUPjzmZUFrl7lqp/jG
         smvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797006514; x=1797611314;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wHe38BGNPAikO49Q6TBher9FlnzMTzsS+3AjsG/oV+U=;
        b=PGC1eob6XFjAA602aeSoQZVSRVi0K58c+5Tuxp5RK2eE4JXiNcGJhyLX2Y2ddxtY3C
         X7QdV0uRGB6Ye1RYAAoIU7w/6ue/KvxTT2Xo2lo2CaDRwXFdgz6BbLA+lfMWYLff+GfT
         Wikf9zrn170os3AlAbDZjN0JewVg4znep9UaYOq1+o031SnPzJWDs56MS+OV1L4cpa+V
         H6o3upvtTDgQKymxPR8jTQtunwwQwkKtF6QwpPk2dEkGwODH15AhIekDTOD5OpAJ/MT9
         6mQSl8xmwGjqOUsQWhNcYGcXGVTmngqQG5aHkrWeVYy+n/S08rFPYctYuaKmwHiNOHCB
         ylpA==
X-Forwarded-Encrypted: i=1; AL+hErG6PGvstlEGh+KddGBn84HqNcQn89WxWYa02mk2J/ZLoKhP9SQOaVF01TEe8XxWgpXWduNK+kSXNPmVXix/TaAZ@lists.infradead.org
X-Gm-Message-State: APuU4Z8N7Lu0bfhwbV9Zw+jeeiYz8FQK8BTA6Yqqbkj7TBLJdKXoulPQ
	V6WOlA5Qsb8B8wXefmz3TSi4AevpfTEByGdb7NP1iduEGKGIv7rz7PsK
X-Gm-Gg: AZFdTZcWuZZcMzt1sLfVQqcQ9qTCd/FqSNfPrWDGZcXBPmHfpceVWi2Pi3D0NDN9wUd
	7Q7wY4YUCawAWrsa/IA9Rxt84uNLrmDN7xgQPty9KHRUCQgSVNBxyz8E1rh+aPMbcrqmBensMFn
	tP0N8FWKdaM9hOMhMKhjkEMPORXNNZkXMWJo4+vinOsUOevwMEQPoggkIchkrxr8zogBjolTcas
	tWILS7D1B3epmLRrQHhTrrKmI9Ql7VNsz78OXznAFO54EDVanyaFZ9oZi8/Fy/Wtgn2Hh7ITGFz
	XA+8i1sQBEzcRsbTS6mcdWmG+pPfbd7OXzoFiT5yOWOd0D8lpDhr98eLltmYPq1e35EoSS7ZD5K
	mus0d6hRJDS7xQwUkCiHcfp7tgH6nYDKKvkQWmZrqI7Rk9bScbC5DyXc586dXO2U14HHrFlMKsV
	EI/YlbvAicPsceinMi+UMkdf+9lX+wM6MggoLuY0S9xH79Kr/h1E92LF5k5mG7hePBZL1wgEZyS
	Brqc3G6f8oGsqCYa6abdXJMzh0T4+NMSVry3d8xMoi6ecS2KMG9KCi36l52A0UQYGkYQZwktSin
	yxPwF3608yKMgTuPtw3kjHFVfZhiBWqoI1EaB+RIBX2zZWzgZNGtlTI0B2ue+ZbnyMQ92cT3bUG
	1JEd3YKx0b5ht7eJ4xTz5XB1uKE9lZA5gD6pXpWoHVf4A6r/7XzIc7tvRUzyBtHCtsqkMFVDW+w
	Dua7rTrQIHU6hO8bb+SReIPiXIhVI+BRysNz5ViESQ10EjiHVbplXFG/RGRrJIQy1joLGnqAtpX
	ujPtq/T2/MeLIkQwttihucTJQB23aGtf6r9e1utEVImHzzwgBJFXj6L+9YDTvk9Ww==
X-Received: by 2002:a05:600c:6995:b0:4bc:ae4:81f3 with SMTP id 5b1f17b1804b1-4bc27bec241mr62948625e9.32.1797006513967;
        Fri, 11 Dec 2026 08:28:33 -0800 (PST)
Received: from jernej-laptop.localnet (213-161-4-90.dynamic.telemach.net. [213.161.4.90])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a469bf6sm57775245e9.3.2026.12.11.08.28.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:28:33 -0800 (PST)
From: Jernej =?UTF-8?B?xaBrcmFiZWM=?= <jernej.skrabec@gmail.com>
To: linux-media@vger.kernel.org, linux-sunxi@lists.linux.dev,
 Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>,
 Chen-Yu Tsai <wens@kernel.org>, Samuel Holland <samuel@sholland.org>,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
Subject: Re: [PATCH] media: sun8i-rotate: init m2m before video_register_device
Date: Fri, 11 Dec 2026 17:28:32 +0100
Message-ID: <j2GqY6YFRPGC0DZ8WSAPZQ@gmail.com>
In-Reply-To: <20261211093532.608514-1-yuanfuxie@stu.pku.edu.cn>
References: <20261211093532.608514-1-yuanfuxie@stu.pku.edu.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_082836_069683_2FCE0884 
X-CRM114-Status: GOOD (  26.10  )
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

Dne petek, 11. december 2026 ob 10:35:31 Srednjeevropski standardni =C4=8Da=
s je Yuanfu Xie napisal(a):
> rotate_probe() registers the video device with video_register_device()
> before calling v4l2_m2m_init().  The character device is created inside
> video_register_device(), so /dev/videoN is openable while
> dev->m2m_dev is still NULL.
>=20
> rotate_open() stores that NULL pointer in the m2m context, and the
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
>   rotate_release+0x83/0xa0 [sun8i_rotate]
>   v4l2_release+0x130/0x1b0
>   __fput+0x1f6/0x4b0
>   __x64_sys_close+0x55/0x90
>   </TASK>
>=20
> Fixes: d77182ada3d4 ("media: sun8i: Add Allwinner A83T Rotate driver")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>

Acked-by: Jernej Skrabec <jernej.skrabec@gmail.com>

Best regards,
Jernej

> ---
>  .../sunxi/sun8i-rotate/sun8i_rotate.c         | 21 +++++++++----------
>  1 file changed, 10 insertions(+), 11 deletions(-)
>=20
> Tested on the 7.4.0-rc6 kernel 292ac9b693fa (KASAN, lockdep) with QEMU and
> the unmodified driver built from the same tree.  A kprobe widened the
> return of __video_register_device() by one second, and a plain open()
> and close() of the appearing /dev/video0 was issued from the other CPU.
> Before the patch, 3/3 runs hit a general protection fault / KASAN
> null-ptr-deref in v4l2_m2m_cancel_job, reached from rotate_release();
> with the patch, the same open() and close() succeeded and no splat was
> reported (1/1).  The patch applies to v7.4-rc6 (292ac9b693fa) and
> checkpatch --strict is clean; W=3D1 and default builds add no new
> warnings.
>=20
> diff --git a/drivers/media/platform/sunxi/sun8i-rotate/sun8i_rotate.c b/d=
rivers/media/platform/sunxi/sun8i-rotate/sun8i_rotate.c
> index b603f70dc6cf..077d4e3a234e 100644
> --- a/drivers/media/platform/sunxi/sun8i-rotate/sun8i_rotate.c
> +++ b/drivers/media/platform/sunxi/sun8i-rotate/sun8i_rotate.c
> @@ -795,9 +795,19 @@ static int rotate_probe(struct platform_device *pdev)
>  		 rotate_video_device.name);
>  	video_set_drvdata(vfd, dev);
> =20
> +	dev->m2m_dev =3D v4l2_m2m_init(&rotate_m2m_ops);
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
> @@ -805,23 +815,12 @@ static int rotate_probe(struct platform_device *pde=
v)
>  	v4l2_info(&dev->v4l2_dev,
>  		  "Device registered as /dev/video%d\n", vfd->num);
> =20
> -	dev->m2m_dev =3D v4l2_m2m_init(&rotate_m2m_ops);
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






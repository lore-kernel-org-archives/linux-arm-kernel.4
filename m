Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4D62606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 28 Nov 2026 18:31:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NW7fx8r2;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lPNAmfen
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=AyiKezli0RYx9Mvjbqu7vMXhiT3k6KCySiVoTo3XEic=; b=NW7fx8r2KcluHcz8v59cBPSRkN
	w418WJeIP2Yc41Ov6xtQwF8J5gop9Vur1NO8LVXqAAxSpuEburI5FU/Cw6yA7847gIhDT3BeGp4gV
	j4KG3xfhr3SQe63gcyyLGnmXgZpJIuzSwhAtP7BGt+8RpPGrr++S5oKqEwetGkT5seTUsQ8nsxunj
	AHJkxVbRGdiPAnI40mUBJv3H3An5R1wUZQDz2EU/2ObMim2OkKQ4KN7tjZ075YaF8m2ZENDab8R7D
	f9JiD5xLnoizcRZoASbl4QXPl5N5NmoRlFZy3BMnHM3QUEPAOF3zDQY0+/tpMq213BbGiyabsYXdS
	u1Lu8EEQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXNCQ-000000016gA-0grS;
	Sat, 28 Nov 2026 18:31:02 +0000
Received: from mail-wm1-x32b.google.com ([2a00:1450:4864:20::32b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXNCN-000000016fX-3F0H
	for linux-arm-kernel@lists.infradead.org;
	Sat, 28 Nov 2026 18:31:00 +0000
Received: by mail-wm1-x32b.google.com with SMTP id 5b1f17b1804b1-4bb6ba3b244so93261405e9.3
        for <linux-arm-kernel@lists.infradead.org>; Sat, 28 Nov 2026 10:30:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795890658; x=1796495458; darn=lists.infradead.org;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=AyiKezli0RYx9Mvjbqu7vMXhiT3k6KCySiVoTo3XEic=;
        b=lPNAmfeniR9O2+o53O5qq7pYK6pikFHOBliwGljV0qtgPb1dRA3qnsz8vsTpJ8MEoG
         ZHLYH7iN3OC1bqOzK1bE4Imp2orRAuIYfmdzU9Mn7X8iyQ4i+TmG8lznOtF5GQLx7zsO
         LIWRoAmrIADaK1WNtNSFhKPNMDwmsuLo4i88TUOCD2ETRivQRRdKoZtrcyXJF/ezQhTN
         tExw0plwdc/zmdUb3tvKxzYXZQWYsJLXNe5Qy2WxppXnhLB5x1YypTPZzC7fCGEYu3AD
         MUACOn8brkAosx/zDQmcsh1LDjdbt5hmqrqPD5TG6Fo28BroYlA4aD6rVwWoX8bu9hmh
         mPKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795890658; x=1796495458;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AyiKezli0RYx9Mvjbqu7vMXhiT3k6KCySiVoTo3XEic=;
        b=IQ6P8Emq1kYzF1tMDfXwRqh9BH3Y0XtS3a05BVD6X62R5FiA0jBEpD1SyN8YWfVaAs
         E95LGzSGtnbl1AlW9S7XXC2sX9lf2zq0MlRjPgz5nanEUmbeADBAsbiaTURD7nWZBK7E
         Yc+pS2nZT0apN07QpP6uQQZAGznLfQutLt3X58MQoOBqFMBBbV8g4Ck9VQ6B8wPfAD++
         RymrjZpaXSa1FJwh0r9DlLO7HMzuBTT/tKg9TjD8mR+ata4W0GosaXF34P3uziJpz1Am
         BRxHt7wDTrz3W920TkRQvC45HyNF0ioulIrccW7By1PU5UynVOFeW9FmEjLifG3K3MVT
         aRMA==
X-Forwarded-Encrypted: i=1; AL+hErFnxXyLlKIfcC48Ap6T9xqjr5hOCPLkL/97LAq16tKEdWk9+WXCx/5KLsL2sk30wn9vCHCcduPAciCaEynpBqs+@lists.infradead.org
X-Gm-Message-State: APuU4Z/5cYOv6NkS8hDsqvecqPALs62W9hiGxzXW1vpm5trEUhqYNcsn
	ay89fNH+xK65xO2kZtNuhMtQOjPh4FgNnMLKV7BHWkRot67/TeHdVVUR
X-Gm-Gg: AZFdTZfjggQIv7VoFfzqE5Dvpyg1aLzwlYk6v6ffdqC36nKtCIxqIP/5x66H66lDwBR
	f97Cp9fYFteaEMy7OITxZNzr7lKwQQX9JyqeP9dyskSRDWMcT/z/1cKzVaOCsBc4mSn5FAeQaJy
	2PCOkgQBbCOiuYAHDekSW/zIHSUGnYn8SPta+PZrvWKPWDaY4sMMJOi/TadaPObl6/E41y+jHmI
	c65Ud3nNVxVmRCftZliXzNwpqs7tnF+1yIeb1Ljdq21QU9qzeTMdOJkHDwSSk6AV8rYHu9tWYHE
	ZWHpAGLsGNNiRfTCScEx3Umo1a1GmPpLgnrbJR0auxAPxCLDw7fW9MhTh2f2mDp+XK7Czwac+SB
	KObcWv+HF0uyF3x3Bzl6xx5pnX7Rrngp5POUHDV/DtH1h4pgt7ohrKm1lF+YXnzv2NArw0K6bLZ
	vX8dEsB/fTeGPoGafJkRUbR4X9uDPk1v6Zj9NEEtyKwYvdGvCXDa6JMMVCvTFVzJDjCdfmYBgvG
	V9jEM/JD+VL0Ih8aaeuYijWRyp6wc2XOg++1PM1CHbuvbaPy+UnVm4two2tvn60y7ngH6NvesfA
	PciDH04IKoIpM6cr4CfuEThyDprH+0isu7CQZ2EP32p6ZBcUoVJevzSTjOZ8ttBUPSVSnZugubJ
	ViRLQLEKrOtybfj5o4cbvJyeXNvmJFPiQB05O7398J7U4GW98lCwKRjd+64Ji+rLT4qFQFQS8/6
	MGlxCHQV6lj9qVc7Fqqns7X6221FII4FaBZnvAby1GvbRgLqYWyPmTmOHaDUHj3W7cApg/mbVyM
	BlQo1u4zZKL2W0Nr6xdz1rTrg==
X-Received: by 2002:a05:600c:3b91:b0:4bb:7e4e:de53 with SMTP id 5b1f17b1804b1-4bb8881059bmr690441835e9.12.1795890657825;
        Sat, 28 Nov 2026 10:30:57 -0800 (PST)
Received: from jernej-laptop.localnet ([2a00:ee2:6a02:9300:bb69:6bcf:1b11:e85b])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853368d3sm772328825e9.1.2026.11.28.10.30.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 10:30:57 -0800 (PST)
From: Jernej =?UTF-8?B?xaBrcmFiZWM=?= <jernej.skrabec@gmail.com>
To: Maxime Ripard <mripard@kernel.org>, Paul Kocialkowski <paulk@sys-base.io>,
 Mauro Carvalho Chehab <mchehab@kernel.org>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Chen-Yu Tsai <wens@kernel.org>, Samuel Holland <samuel@sholland.org>,
 Hans Verkuil <hverkuil@kernel.org>, aiyengar1990@gmail.com
Cc: linux-media@vger.kernel.org, linux-staging@lists.linux.dev,
 linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev,
 linux-kernel@vger.kernel.org, Arun Iyengar <aiyengar1990@gmail.com>
Subject: Re: [PATCH v2 1/2] media: cedrus: fail buffer allocations that do not fit
 with -ENOMEM
Date: Sat, 28 Nov 2026 19:30:56 +0100
Message-ID: <RfFbI8ONQVOfjM3r1bq-gw@gmail.com>
In-Reply-To: <20261128-b4-cedrus-generic-fixes-v2-1-af8472be660b@gmail.com>
References: <20261128-b4-cedrus-generic-fixes-v2-0-af8472be660b@gmail.com>
 <20261128-b4-cedrus-generic-fixes-v2-1-af8472be660b@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261128_103059_823786_C7DE8B5A 
X-CRM114-Status: GOOD (  13.84  )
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
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Dne sobota, 28. november 2026 ob 18:35:52 Srednjeevropski standardni =C4=8D=
as je Arun Iyengar via B4 Relay napisal(a):
> From: Arun Iyengar <aiyengar1990@gmail.com>
>=20
> Behind an IOMMU, vb2-dma-contig builds buffers from GFP_KERNEL pages,
> so a buffer pool that does not fit in memory invokes the OOM killer.
> CMA allocations fail directly and are not affected.
>=20
> Set __GFP_RETRY_MAYFAIL on both queues: the request then returns fewer
> buffers or -ENOMEM.
>=20
> Signed-off-by: Arun Iyengar <aiyengar1990@gmail.com>

Acked-by: Jernej Skrabec <jernej.skrabec@gmail.com>

Best regards,
Jernej

> ---
>  drivers/staging/media/sunxi/cedrus/cedrus_video.c | 2 ++
>  1 file changed, 2 insertions(+)
>=20
> diff --git a/drivers/staging/media/sunxi/cedrus/cedrus_video.c b/drivers/=
staging/media/sunxi/cedrus/cedrus_video.c
> index ad4ec3490775..9b2d24e77fdb 100644
> --- a/drivers/staging/media/sunxi/cedrus/cedrus_video.c
> +++ b/drivers/staging/media/sunxi/cedrus/cedrus_video.c
> @@ -602,6 +602,7 @@ int cedrus_queue_init(void *priv, struct vb2_queue *s=
rc_vq,
>  	src_vq->dev =3D ctx->dev->dev;
>  	src_vq->supports_requests =3D true;
>  	src_vq->requires_requests =3D true;
> +	src_vq->gfp_flags =3D __GFP_RETRY_MAYFAIL;
> =20
>  	ret =3D vb2_queue_init(src_vq);
>  	if (ret)
> @@ -616,6 +617,7 @@ int cedrus_queue_init(void *priv, struct vb2_queue *s=
rc_vq,
>  	dst_vq->timestamp_flags =3D V4L2_BUF_FLAG_TIMESTAMP_COPY;
>  	dst_vq->lock =3D &ctx->dev->dev_mutex;
>  	dst_vq->dev =3D ctx->dev->dev;
> +	dst_vq->gfp_flags =3D __GFP_RETRY_MAYFAIL;
> =20
>  	return vb2_queue_init(dst_vq);
>  }
>=20
>=20






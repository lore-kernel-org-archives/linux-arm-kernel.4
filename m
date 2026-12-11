Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2810A606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 16:32:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=RvKu+eWM;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WTQvEN98
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=SmYCKdPG4CWhYLPvPSNULo30+Mhrp+oN+Xi11CUHBlk=; b=RvKu+eWM45Ji44O7eQ9Du2e/wa
	kvkzBOaYzNZO+KCqTAOvsuC8sAYvCZJkYUAONmzfSfBUeqARNXMx4BwMG5WXBZo+SKX5xFyWZqWwI
	ykp81xorz89w7f+Yrb+3olGKgfsNnhwYSWqEYoZ3eCOn+Higy4Wf29HT8ndmWfxjDGl0WpVq4hrf9
	jwX3/9FyLlAPu04/NY89rMlogB7SjVmQG9xGV9xlg+ZWTBz8TlIo62FdWzzeW7T6vlcP/9wA7RUsU
	hN6EpKb862p7vTwoHX7anEwd7AyA9mbVR2YhcdCJIvgEVa9xxubz6dAd+yBE6cmRX244oaobZkkhK
	xF6PVdtw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc3XX-00000001LOT-0HAE;
	Fri, 11 Dec 2026 16:32:11 +0000
Received: from mail-ej1-x62e.google.com ([2a00:1450:4864:20::62e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc3XU-00000001LNb-0CJT
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 16:32:09 +0000
Received: by mail-ej1-x62e.google.com with SMTP id a640c23a62f3a-c521de65d01so190756966b.1
        for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 08:32:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797006726; x=1797611526; darn=lists.infradead.org;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=SmYCKdPG4CWhYLPvPSNULo30+Mhrp+oN+Xi11CUHBlk=;
        b=WTQvEN985sgioHsjY5UvqmkubcKnYn0j4q5kcR7IeZ0WXW/C9ZUVKqylYSMy/Q6BFT
         3AjR/P7Lh21U+dHVMc1FqAoA1+JW3VrbXQ4cdrJHcme4ggylncgxLJwcWTNOT0D57Vdk
         bMejaJrwzsRWsamxagOBEB/TA9yPbP57TlJXlW7PdA02ioQEgWwLWC6XY9Oe2kQ7Ibnu
         tKbPvutRMLEBEoz2MeC0LyeR1WvR8ZrgWPWzjISAodR/kcZxNKf4xR1bfsvlvKdYSmWV
         D8O/gzmWJCWqGUNzkI/WVyilDQ07r5SKO/+0Rd29boHqF3EIEk7pZCIC65bTvnaknbE7
         Q5jQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797006726; x=1797611526;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SmYCKdPG4CWhYLPvPSNULo30+Mhrp+oN+Xi11CUHBlk=;
        b=oljexhgt3JHiJJQfz+R+HT+wOTUA6uMS5yDA4sQolVpjSF3txLwDLTTf2Fcy7QiQCp
         og/U1pWk1pGcZp1+JkpMT2gB6dolTIiTYhwfa/gcvYGmfHN2dn6eINiJKbDQLSqsPcvZ
         fatU0oiSlb4yHoBaA9oJoSrB9Lk7vHpGi66G6Koct9TBizYVTZNpWZf1qeqaOHPH6EfE
         YjPcookDhFNj3tpyuJOYg1A+NXz6C3Mw/U0RuVsKPiNfmAbqiJ6rR7L9RrPDGNjXmLWq
         0p0X3n315B5V0FvT4nH//Cepvnhsk459OMHMTpJ1co9rezhtZ32f2Dj6XucfEv4e/dbp
         kD7A==
X-Forwarded-Encrypted: i=1; AL+hErE4AgXz0AJY8rLIoUlCF5Rolk0iLcsgwU8QuMaEu1FWhD8zx+AC/xV82ZLx132oK0re7b7zgm7p/stlxaUKJXOb@lists.infradead.org
X-Gm-Message-State: APuU4Z/3XVRw5rP9VZpslCMytSKysHzfAAyozjPPJCafWrT2sQ9QMQJT
	CHDBhy7YFesSVkFachjC9gBt6g6AygOANyhHWUDvRzzsWXxcUZRjkfZj
X-Gm-Gg: AZFdTZc3crZgzK2k4T4G120lMIKoGBWSv8I2UU8brzLHLYep6gaTwrYkpKBDcbg0gAg
	a6t8VAnQ2TlBWV+Uqwtmfa8fSMyn5zm4x+/oJRoDU15O8NqRIAT2etap06hers9M5v6y8hO+eKh
	vs2MbiC9EXNHlHayWqIwhQ4VQQF42m7odQKoDTwxUTcLlX61Ml4Uo7T0dpTH0V1I+wC4++q6jT7
	fjy+w6mSlIdlzfQf+mLJpIH2kzOUquraaq4L/aArGD32fsx5zx8MWPbqtc97qUeJlZ01y6oZNZx
	JaBOdi5zM7/vh5ECf+P//L92Fvbuy2fZ2c87/ksck6W0HN4eNfjM2gd2t2K7fNCdHgTczZFF1lj
	lJqvLKEQMpeYITQXn7RjD2xt9+nJENVDKXdOSUm+XR0A1Tw0Y//bwRTPlI+RHDgn/e948jEU2Yw
	2e9pW6yal/t6RSKv4/gH4hqLKK3fIw6v7U9bHMRjSpFRYzNee0kyuiY+1ASJaDUlMz0VCfEIqfO
	y8nPE5O8EKgXyQA7ivTKbG89Am90U/mcKq42YM+xGfxNM3QJjkYS+8rE7ojOo4kLBSweEu7ngvD
	EtG4ikvHDBuKGOiX8kdCxiRfft3c+VjfY1ycAUiRIFNlj7a0FsU6g48obf+2HU9MYcOyWLu06pl
	Iv56zxNOoeVuHK56ZNmIY9Be0sId2acH6Usj6JwB5e+T5DeCtiYB1iywwx9HNsz4kGR44AbOUju
	yF5QQnTXekRPwy3yixQG0Lyg8M29hXInjmgy519pxSA1w8assXfsz4lfwy0UwIct79EmxymPqYN
	sCNzl7akipa2Y0LKsbHLgmYjwVNUUhQ1CC/PBDizHkgLp5yo3SmqiNi
X-Received: by 2002:a17:907:940f:b0:c52:6163:706f with SMTP id a640c23a62f3a-c55d1546c01mr229291066b.45.1797006725909;
        Fri, 11 Dec 2026 08:32:05 -0800 (PST)
Received: from jernej-laptop.localnet (213-161-4-90.dynamic.telemach.net. [213.161.4.90])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e341e7a242sm6586804f8f.25.2026.12.11.08.32.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:32:05 -0800 (PST)
From: Jernej =?UTF-8?B?xaBrcmFiZWM=?= <jernej.skrabec@gmail.com>
To: ulfh@kernel.org, linux-sunxi@lists.linux.dev
Cc: wens@kernel.org, samuel@sholland.org, linux-pm@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev,
 Tian Xuechen <202300460064@mail.sdu.edu.cn>
Subject: Re: [PATCH 1/2] pmdomain: sunxi: Unregister H6 PPU domains on driver removal
Date: Fri, 11 Dec 2026 17:32:04 +0100
Message-ID: <UVXsH-8lRsGsmQRbBvwBiA@gmail.com>
In-Reply-To: <20261211092003.1138803-2-202300460064@mail.sdu.edu.cn>
References: <20261211092003.1138803-1-202300460064@mail.sdu.edu.cn>
 <20261211092003.1138803-2-202300460064@mail.sdu.edu.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_083208_096817_CF097F28 
X-CRM114-Status: GOOD (  18.67  )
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

Dne petek, 11. december 2026 ob 10:20:02 Srednjeevropski standardni =C4=8Da=
s je Tian Xuechen napisal(a):
> Unloading the H6 PPU driver leaves its OF provider and power domains
> registered after their backing storage is freed. Delete the provider and
> remove the domains before releasing the device resources.
>=20
> We found this issue with a static analyzer we are developing to track
> memory objects that escape to kernel frameworks.
>=20
> Fixes: ca677196a91f ("pmdomain: sunxi: add H6 PRCM PPU driver")
> Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>

Reviewed-by: Jernej Skrabec <jernej.skrabec@gmail.com>

Best regards,
Jernej

> ---
>  drivers/pmdomain/sunxi/sun50i-h6-prcm-ppu.c | 11 +++++++++++
>  1 file changed, 11 insertions(+)
>=20
> diff --git a/drivers/pmdomain/sunxi/sun50i-h6-prcm-ppu.c b/drivers/pmdoma=
in/sunxi/sun50i-h6-prcm-ppu.c
> index cde5a27e0809..ed9d0fd4049c 100644
> --- a/drivers/pmdomain/sunxi/sun50i-h6-prcm-ppu.c
> +++ b/drivers/pmdomain/sunxi/sun50i-h6-prcm-ppu.c
> @@ -182,6 +182,16 @@ static int sun50i_h6_ppu_probe(struct platform_devic=
e *pdev)
>  	return ret;
>  }
> =20
> +static void sun50i_h6_ppu_remove(struct platform_device *pdev)
> +{
> +	struct genpd_onecell_data *ppu =3D platform_get_drvdata(pdev);
> +	int i;
> +
> +	of_genpd_del_provider(pdev->dev.of_node);
> +	for (i =3D ppu->num_domains - 1; i >=3D 0; i--)
> +		pm_genpd_remove(ppu->domains[i]);
> +}
> +
>  static const struct of_device_id sun50i_h6_ppu_of_match[] =3D {
>  	{ .compatible	=3D "allwinner,sun50i-h6-prcm-ppu",
>  	  .data		=3D &sun50i_h6_ppu_data },
> @@ -193,6 +203,7 @@ MODULE_DEVICE_TABLE(of, sun50i_h6_ppu_of_match);
> =20
>  static struct platform_driver sun50i_h6_ppu_driver =3D {
>  	.probe	=3D sun50i_h6_ppu_probe,
> +	.remove	=3D sun50i_h6_ppu_remove,
>  	.driver	=3D {
>  		.name			=3D "sun50i-h6-prcm-ppu",
>  		.of_match_table		=3D sun50i_h6_ppu_of_match,
>=20
>=20






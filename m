Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41B12606A325
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 16:32:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MPNvwH1k;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T/ARpCFl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=SH18uoKwhi/hrRjz70EIy97IzZgJsKk6vrDlOmmu2bk=; b=MPNvwH1k7jNQZZ+DrHAzsHewOC
	6gKzyE5c0fe3PafmO/pY2+cUZq77LeZ6Zs5cg2hWieTLpYe+CZor4aEOEfkI7CgjAg7h0urEZzDrY
	BGUPlJYvJt5PLcmKkCPxYlnSXAIKeCaAbobwDKGA9rilLhLEyv2iQTyo7t+4kqtRqUoz4O57fgSMr
	16u90tI0Y13KszgqDpZuy5TH+ri8yylslfak+4C2azuZwHDoxGdawwOrQNu6UezzYaOgSxoW8adgQ
	N2t4eJoLfXCNcuofnT8u6D3TfWaBNRbJFzRbkzWNNjsXnfrt9Si3+Zv3TZ0Tw1NeFLvZh92O0SGeR
	wxpE0uGg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc3Xw-00000001LTD-0o5S;
	Fri, 11 Dec 2026 16:32:36 +0000
Received: from mail-wm1-x330.google.com ([2a00:1450:4864:20::330])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc3Xu-00000001LSU-2ozR
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 16:32:35 +0000
Received: by mail-wm1-x330.google.com with SMTP id 5b1f17b1804b1-4bc29f6040eso6687085e9.0
        for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 08:32:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797006753; x=1797611553; darn=lists.infradead.org;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=SH18uoKwhi/hrRjz70EIy97IzZgJsKk6vrDlOmmu2bk=;
        b=T/ARpCFl11YktDnphDJUuyCQiG8U+1j1OtalJvVf7jtc59C62hjeDMSvphLrD8MCTX
         UJEKbnn9jBo7qruzuW+I1UQe7n7MIJwe/iAnfBaW8k2eDNxleNY4Tj4YL/fZlve7eHyU
         XM8T0j/PNDBdxUeq1qqpGsgOQelsuqKGT2XLSSjbAnHl2kLlEu/g8tf4BgnLPewyScrO
         5sCyWU8FZeFo2kqdVWGXyyChGti7Dwxhnnw/B72CpfLuGTQXIBP91aAvZZeZ+TMIQJRM
         z2BBswTAknd2ocFbKGmcPgb5IMCE0zfBOcvRTgEQw2OeWDfMTKb8CCDiuCZnqKWOvCz6
         2gfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797006753; x=1797611553;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SH18uoKwhi/hrRjz70EIy97IzZgJsKk6vrDlOmmu2bk=;
        b=xbV1ke8GktYku8XOfwHEuXDs8TfCb/o3bgD0ShsLIVGf+VJJJ4agFvo+bdipencBB/
         w6jx3CQ/8re1J9XAefB60Ny1OsSmbbW5Mp1c1KgauE66OUu/IfeDJXrDWjArQ+HFWhsP
         MUJ/fCylP5Q4WC2Y23ZMRWtmFtne1cnue82Ml6frAOJscrg5cMmguz4fvU9y7nFIwxgV
         Tlxtuw765YUffhB5Krq2GLqFbHpO8fdrz1La6vhrfBelzrR4PomNZagbtfWG1s5HXYum
         BrHrhCWEfZx8UxoiUMTVaMyHwUxUEDgjNEch1463Fe9p0FTMY/dAGaKOMXX4JP/bw1ek
         ec6A==
X-Forwarded-Encrypted: i=1; AL+hErHD+jm50p6j+2Q1zP+1deK+PCfgKXhWJa8DptUu9tGofnDzTxOBsvyxDyx4ZL9DhvzzMwxnEOdQUDo9CJfefjT4@lists.infradead.org
X-Gm-Message-State: APuU4Z8y+PQXf6xbn8ieyhvJXxUZGtfz2IGYkkoL4GQi9eAePXH5VGY2
	SoJ5twUHSd76NJ239qMUKFtX6gufNEfyXMVDCh3DR+qKtOyWV8qDq9M4t8Rh1NO/ZW8=
X-Gm-Gg: AZFdTZeOWdB2SEvMlOgmeQMee9PSC7a4ie5p1ZTHZ31sAvFyoiJrWZkVRlJfQ49R3l0
	TNDIVxKbtSux1AIrGDm7uhkvF2Yrcg/Jwa3aIxXPFytKouGBpoUKbtYwgwSg5pHJ8VdP/WqEOra
	yp0HWvilCFVsK//xrZDKnJON6lczCbn9Z6tApteZ5vh1icbFrtPDbEGgWhamL91AdLRjnN67OLb
	gNrVJF7C1/FVKUL0zG8EUzdAQswhyrO87R5xsD/33yI/aN+ey2awC7n4xGT9zi+lOfdaRqsbLKJ
	UFYIVSZiibrqRqc2GFE7ghmbcJUY+j1kgiSHxad8+HRVUbe5Cme05cyiPlHfyy+8l4qmOawEdfF
	bBlDLmfoAPQ/p8Iqa3Bjzurh/phiYmGB1EAbFIMK0irvdfbDKlX8xGvbHWkv5yAAibhTApnSTdw
	W6c0yUJbv6oX65Hc5MZhVHIkGhrP6bWrR4DCeLC2yXJLFnJDFQUw7Mo4ZMBAZArDq8foPwlE67c
	i16C2B+q7MF+NcMqFBct1l+bmPODqJhoLrbeWcuwc2UYpoQuN+seKtMV6/zIJogl1IxXtTB0u9N
	yE6zkgWvqTvCIA1KfAlkRMozCSzGX0jqs6P0YyTuEng2OiKKSsMt2Qf89pi4rzKD/3F+wNbC47R
	oOYugQjuwQFTiLiq4mmQsExH9nCyOWV579BFws4z7zDN/jIR0PL6gKqhjHJ7GVZkD813qdp2x5/
	XoenXW/Ql+/XCseSf7aulCj/IN2RoMqyZ3IZa9jG/gpg7IrK65shKvwhtrdCi3lmGiKsCpOZZHz
	/DZcrSnVXkXeitVK6/Jn4G5zmVXxlw4RDm3G+IpjYhC6WkbqdvNWRsO
X-Received: by 2002:a05:600c:1384:b0:4bb:b0d8:333c with SMTP id 5b1f17b1804b1-4bc27a404c2mr64035885e9.31.1797006752786;
        Fri, 11 Dec 2026 08:32:32 -0800 (PST)
Received: from jernej-laptop.localnet (213-161-4-90.dynamic.telemach.net. [213.161.4.90])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a4960absm88305175e9.8.2026.12.11.08.32.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:32:32 -0800 (PST)
From: Jernej =?UTF-8?B?xaBrcmFiZWM=?= <jernej.skrabec@gmail.com>
To: ulfh@kernel.org, Tian Xuechen <202300460064@mail.sdu.edu.cn>
Cc: wens@kernel.org, samuel@sholland.org, linux-pm@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev
Subject: Re: [PATCH 2/2] pmdomain: sunxi: Unregister PCK-600 domains on driver removal
Date: Fri, 11 Dec 2026 17:32:31 +0100
Message-ID: <A7lPVBskS8Ot_K06WBJg4g@gmail.com>
In-Reply-To: <20261211092003.1138803-3-202300460064@mail.sdu.edu.cn>
References: <20261211092003.1138803-1-202300460064@mail.sdu.edu.cn>
 <20261211092003.1138803-3-202300460064@mail.sdu.edu.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_083234_726767_C6B792B4 
X-CRM114-Status: GOOD (  18.77  )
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

Dne petek, 11. december 2026 ob 10:20:03 Srednjeevropski standardni =C4=8Da=
s je Tian Xuechen napisal(a):
> The PCK-600 driver leaves its OF provider and power domains registered
> on module unload. Delete the provider and remove the domains before
> their managed storage is released.
>=20
> We found this issue with a static analyzer we are developing to track
> memory objects that escape to kernel frameworks.
>=20
> Fixes: 76e4310115ca ("pmdomain: sunxi: add driver for Allwinner A523's PC=
K-600 power controller")
> Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>

Reviewed-by: Jernej Skrabec <jernej.skrabec@gmail.com>

Best regards,
Jernej

> ---
>  drivers/pmdomain/sunxi/sun55i-pck600.c | 12 ++++++++++++
>  1 file changed, 12 insertions(+)
>=20
> diff --git a/drivers/pmdomain/sunxi/sun55i-pck600.c b/drivers/pmdomain/su=
nxi/sun55i-pck600.c
> index 81c3b18a38a4..781ed91369c6 100644
> --- a/drivers/pmdomain/sunxi/sun55i-pck600.c
> +++ b/drivers/pmdomain/sunxi/sun55i-pck600.c
> @@ -202,6 +202,17 @@ static int sunxi_pck600_probe(struct platform_device=
 *pdev)
>  	return ret;
>  }
> =20
> +static void sunxi_pck600_remove(struct platform_device *pdev)
> +{
> +	struct sunxi_pck600 *pck =3D platform_get_drvdata(pdev);
> +	struct genpd_onecell_data *genpds =3D &pck->genpd_data;
> +	int i;
> +
> +	of_genpd_del_provider(pdev->dev.of_node);
> +	for (i =3D genpds->num_domains - 1; i >=3D 0; i--)
> +		pm_genpd_remove(genpds->domains[i]);
> +}
> +
>  static const struct sunxi_pck600_pd_desc sun55i_a523_pck600_pds[] =3D {
>  	{ "VE", }, { "GPU", }, { "VI", }, { "VO0", }, { "VO1", },
>  	{ "DE", }, { "NAND", }, { "PCIE", },
> @@ -256,6 +267,7 @@ MODULE_DEVICE_TABLE(of, sunxi_pck600_of_match);
> =20
>  static struct platform_driver sunxi_pck600_driver =3D {
>  	.probe =3D sunxi_pck600_probe,
> +	.remove =3D sunxi_pck600_remove,
>  	.driver =3D {
>  		.name   =3D "sunxi-pck-600",
>  		.of_match_table =3D sunxi_pck600_of_match,
>=20






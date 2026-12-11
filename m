Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9A6C606A334
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 14:44:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=BLlDToP7;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=ISU2rN91
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=1Ke+c40SmxdfNwniUotHRP8hZ9AkzT+3Ac+zJpEmY3Y=; b=BLlDToP7FTH5g0
	BY6ECsJNQCQAeuEdaf0maz1vZM9y63xpG7Me06ZJAuZ9h9XT/IZUkJpeqjsxyPSJtxOnwfrgiD7Z9
	O0fJSbVsxOdp6I0ZmIyitXpIdCGbdwq6MP1gWVbIy0IObXsR+wv609w/kRP0Ad+OOv6KvL3rZwaUc
	3VbfLH620u8iAYlCCumaj3uePMRbzVGgWSZqf/8F1RUF3LGBVAdRBH55IRQbtE91TYlAGmw0D1ju6
	WnCAXPF0lzqRPDSOLlS8SZjE2duCQbbMu4Go/Q3w0y1doQgrD1cSbf2N/W2UPJso3hRmDSGquvpfl
	eKS48eVWaW5aIL56hkug==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc1qv-000000010fU-3htV;
	Fri, 11 Dec 2026 14:44:05 +0000
Received: from mail-yw1-x1136.google.com ([2607:f8b0:4864:20::1136])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc1qt-000000010ew-2Pka
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 14:44:05 +0000
Received: by mail-yw1-x1136.google.com with SMTP id 00721157ae682-8b51389f58cso9854787b3.3
        for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 06:44:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797000242; cv=none;
        d=google.com; s=arc-20260327;
        b=cRrjBdvloxyp5/qUttANEoI+U0Dg3A1KP3pZfa98Ta8FXTI8IpifpXhzb5awiyX2YK
         3lv4prMYY8E0SISkh7IslqZW/ibvxAjCRsXs381JrKvMTT+vM/hFLzuvtkwV1pSGgJAZ
         t4wB3Y+qsGb1H+h8yhSwH4TUjxO0UCd1Z2nlGaXyYIPYFwPePmwvFcmCwrFjZiv+zDUP
         hHjQo8jyY1nDCuuIsc/9qVqLQe7U1ZvXTAqjCb2lO8sDOLzfMfB5QbZoc9MrIT0kfwqJ
         xNVAKh5rQFZQk1soK836j17jT2Lh3SXjw2Dw6U4cI0YxhL+T4z7fsaht3c5P3tKrrmKQ
         sfCg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=1Ke+c40SmxdfNwniUotHRP8hZ9AkzT+3Ac+zJpEmY3Y=;
        fh=IuCWLcb+v8/kjP5mzWLJ0lXaC+EE8/X6SmXvBOVR4tc=;
        b=ixrMDDg9HmdPzaXOXl1fB8tYsGNM2/fCkWZH+Op+zM7k/uDfU9Dnd13gePmHnAEr3G
         7O5nSryIobYYDyhYRFcF4YxLHuigMlhTklXvNkEL1yfHY4jZe/bpQGo4baOOSfe0+gaj
         LLbdgIKO2h9oo+9rOj+l+8m6VvrPcMO+0ceaF73YgakTxmU/G1a8cqqf5gt8Xy5NlGHz
         t0ZOSUU0b//Nqr+L0j0cDX5y1pMtFjC0Xijfsll2lE5RmxyZ+6QzbSekufCAl0tGMKP8
         GaXHpD+xKM/odpn0UwBq1ZLeLTUKNOOspRP9gmySBdCBr3YSh1B/DYtMrMm49dBi3sc+
         zPlg==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amarulasolutions.com; s=google; t=1797000242; x=1797605042; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1Ke+c40SmxdfNwniUotHRP8hZ9AkzT+3Ac+zJpEmY3Y=;
        b=ISU2rN91U1mbLwF8umEQcih1u7Nvt39v5NKPc19C0iLSPSGMX5WiwCWi3ujRKFYf9C
         w3W4Sued4h52mMFzK1tHqt0xhQAuMETVJd8OOICzTnOkn7OxKp+te3abfIy1S5pkvatg
         RcvEvmqI0uDsdUJZEUWNgPTD9lUh8nNtE6f2w=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797000242; x=1797605042;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1Ke+c40SmxdfNwniUotHRP8hZ9AkzT+3Ac+zJpEmY3Y=;
        b=AAetNDZco6QqjMRhmvrBTibgZBf6fNsJziPtQtXtXREZrX33MDShX8HJ9/Ar+Sbeza
         CQCJQh9B/M7xdigB19e5BDj0xgGn7vQLP8YlbkD54hOja8m9eKgjbFOI3GC8aPdduNog
         GgarSUnsWPZuKZ6VBlaXuuCWB0EbAuHqT3VWY+XNKf6/6XgoUTVRmbSpHJx/LluxLgSn
         Rkl+6ihrQDtBGTDbi/qKJj7PEqUWddKlYeBokYMezKkkLjhUcdgGExgNY6Zu8FOrGCm9
         Aopb5QLwzUu+HrngY/l2F4X84nDoRtSOBZbbQSj+uDqTNdT9PVPkfzcIXD/gowHY53Ix
         qNSA==
X-Forwarded-Encrypted: i=1; AL+hErEsgceRv6OzgFQaIpItWIG5A0k7TiqIjp5fu67gpLoqYxkOspET5y5WNZfkaPJYiNfPvAPWeYKBKgK7pQwAk7qb@lists.infradead.org
X-Gm-Message-State: AB4q+uFPCjuVYbq9THc0jXQohaDJof4/7lO0VLxyNte9pdAO1MS0IhBi
	SsLDTqA0qDnYksIobSwxWq3qCY5ttSwmuiGDXCLJp8nFss8CFdfT+bmOUiUZzDn/gXPv72rL52P
	OczCjY2x4ASXBOQPc6mdVL85oLyBOwVFstZ2ps5dg5g==
X-Gm-Gg: AZFdTZdvoByjmvl3JxQcfgEc3RjXyTqolZ6kwEsboBgn1SDte+OJbjzvpNvikdCwWcI
	mf5mq8urw5etyVl4SfseulEAvypkZyafp5CGg6iQWyhEgcE2AVl53zOBaZJUL+1pLqGa4cOV2hf
	4h6783gnE+weJbMBCbsLvP0MeMnLZ0urAjbWMYlCLOFoQsutwCibGg/69ly4EIyhj4/On3Z+QM9
	YIztBWVaYnF/pQ0uxgXK3wCU41UAollJmMEtLlr7git1PNWObppBGR4HpiqOnXKfJVpky7RJ3Q6
	OXZBCw4MbdX5wuqP3SMfp2FoKavPlmlWDIUk9ZI8VhEgIsQuHCAMULsZtsF4rcELrHltMN/jebz
	EEvG0DxUILU0G+1Ng6jw9LYmCEYzoOmK5EI7z2dNgrvlkDQtlUm2IUsUHvTbnY70Y/stDeKshqM
	nBaKQ8AmXBisGl
X-Received: by 2002:a05:690c:4cae:b0:8b4:d2c9:6e31 with SMTP id
 00721157ae682-8b75eb76669mr12523287b3.109.1797000242350; Fri, 11 Dec 2026
 06:44:02 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261202103901.577431-1-dario.binacchi@amarulasolutions.com>
 <20261202103901.577431-5-dario.binacchi@amarulasolutions.com> <axlyHTzqvNwrLoRA@houat>
In-Reply-To: <axlyHTzqvNwrLoRA@houat>
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
Date: Fri, 11 Dec 2026 15:43:49 +0100
X-Gm-Features: Aa3M54oSvkWA0qlDwpCtrX4xZTki97himKy7AMpWjSjAdFJ_KHx8NKmS-vY_TYU
Message-ID: <CABGWkvqoSV6c+Jc1jMxyLyGrW+DLw-3Nrm0xO8JXL_Y8y00svg@mail.gmail.com>
Subject: Re: [RFC PATCH v2 4/6] drm/mxsfb: Implement hw state readout
To: Maxime Ripard <mripard@kernel.org>
Cc: Valeriy.Yatsenko@bshg.com, simon.holesch@bshg.com, 
	michael@amarulasolutions.com, linux-amarula@amarulasolutions.com, 
	Leonhard Hesse <leonhard.hesse@bshg.com>, =?UTF-8?Q?M=C3=A0xim_Pedraza_Padilla?= <maximpedraza@gmail.com>, 
	David Airlie <airlied@gmail.com>, Fabio Estevam <festevam@gmail.com>, Frank Li <Frank.Li@nxp.com>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Marek Vasut <marex@denx.de>, 
	Pengutronix Kernel Team <kernel@pengutronix.de>, Sascha Hauer <s.hauer@pengutronix.de>, 
	Simona Vetter <simona@ffwll.ch>, Stefan Agner <stefan@agner.ch>, 
	Thomas Zimmermann <tzimmermann@suse.de>, dri-devel@lists.freedesktop.org, imx@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_064403_619610_CA022C21 
X-CRM114-Status: GOOD (  13.97  )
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Maxime,

On Wed, Dec 9, 2026 at 4:24=E2=80=AFPM Maxime Ripard <mripard@kernel.org> w=
rote:
>
> Hi,
>
> On Wed, Dec 02, 2026 at 11:38:52AM +0100, Dario Binacchi wrote:
> > +     /* The clock rate is rounded and may not match the one of the mod=
e */
> > +     if (!drm_atomic_helper_sro_find_refresh_from_clk(mxsfb->drm, mxsf=
b->clk,
> > +                                                      mode->htotal,
> > +                                                      mode->vtotal,
> > +                                                      &pixel_clock))
> > +             return -EINVAL;
> > +
> > +     mode->clock =3D DIV_ROUND_CLOSEST(pixel_clock, 1000);
> > +
>
> Why do you need to round things down here? the helper above should make
> that unnecessary?

You are right, a plain division is enough. Dropped in v3.

Thanks and regards,
Dario

>
> Maxime



--=20
Dario Binacchi
Senior Embedded Software Engineer
M. +39 328 0625246
dario.binacchi@amarulasolutions.com
=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=
=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95
Amarula Solutions SRL
 Via Felice Cavallotti 25D, 41012 Carpi, MO, IT
info@amarulasolutions.com
www.amarulasolutions.com


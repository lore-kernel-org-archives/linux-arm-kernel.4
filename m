Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7812606A68B
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 11:33:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=er9jXzjB;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=HwL/O2ZF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=qlRRfwd7cZOBiZO71B3/+xEjNF73HGUaeQRMmC60QsM=; b=er9jXzjBYMIGcL
	2c8yQI7xufcgS03h0vpgkFZWtqRMN11pGX3qHr+m77o1bx9+GGYbiTNzhAk4RRohvXJIdo896d6eF
	2QxG4TjX1sN6uGxxnp4xeYsOPFg8pueiGaAeP7CgnH7rn7okBvJN2X80DuvpMqxSBmx+Qea2pZOks
	ICVTbDlx2HHTfzooa6xL8lk0KOM+cwLVuyRXfCI1sFKe6MmU6FWHulAs1jgH3XRAPtshe923lGGME
	pO+MpszuZu+JAZFzMcru9SaX5Bnk+CQHz8JpiLZ48y4kiW4x7BDmXNo7lioW95BCXpbMtrYKSFiY5
	SXCcBUAO+KfWSqzMSWhQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfbeF-00000007pzI-28yO;
	Mon, 21 Dec 2026 11:33:47 +0000
Received: from mail-ed1-x52b.google.com ([2a00:1450:4864:20::52b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfbeC-00000007pyM-2fPi
	for linux-arm-kernel@lists.infradead.org;
	Mon, 21 Dec 2026 11:33:46 +0000
Received: by mail-ed1-x52b.google.com with SMTP id 4fb4d7f45d1cf-6ceed510723so1538625a12.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 21 Dec 2026 03:33:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797852822; cv=none;
        d=google.com; s=arc-20260327;
        b=bE3aUFLUdgW7Pze6aDxr0jpUBF+UqzNsHaSPdx/QOsETX+z8hrtKZ+HgdBH2utvOeZ
         lRAwKHxnyLPPCrM1Wlh0t68J0RTqs/OVsIHf/J4E3uS9I1AcTrtqn11/tkeiok9rYDRo
         qKSdoRRzIYnNh/TboElQRXqcu/otaM4DpbTjhLc5/LkKsG+HnU357j5Uln8fEHpP/r08
         26rdkfmWxCGowBJB4nrDIlQdQONsPkFTYGViME8juRZDDhAtMSVLupRpnMl/d1weDFaz
         xfMyZY9y9drITEH0ciTNdlNeof3hTaOISpQZ1gMWpe8hjVshD3C4MJ0PRsR9GETVy0i9
         lwFw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=qlRRfwd7cZOBiZO71B3/+xEjNF73HGUaeQRMmC60QsM=;
        fh=xSFHHttdEH4cvpbz4UyXQSSkfz3iqaBhU48njn1xvsw=;
        b=A8CimU6eXHxjsufww3BD/ZHa/EG5uew2UH14Nwi+Ghzwi+0ftn2yie/D8eJza50+oI
         VDaTgRNMYYXgEfBfB5Br2dSrez7tUpzttH3w4FKAr4MqKqSmSAdOQ37UDCbtJotEtq3e
         a9NM9FtpJRJ3F+l2XgJKoaDIra8CukelcZApBV964GfpB3S8TKBtmD1o6qtUOkYeMnfQ
         rnTG7wPGxoHtDBj1d0nBGdVV8avqdXmOoNYiGygB47Jv3xL2y4mThbD1yfH6uX/HuNRy
         VDRS39jvoOapRJU9LESp1PichyBMLOi1rcC8iSegNav7efwUt4YVmVcN4YbMwJK/qLfp
         O3bw==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797852822; x=1798457622; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qlRRfwd7cZOBiZO71B3/+xEjNF73HGUaeQRMmC60QsM=;
        b=HwL/O2ZFGeFSZV2YoaWZ5+wzkVDICEkEmog9uCwd+0UMQYkuVY+2kNz/q15GohGjcN
         9J5Dh7ZJ9o8+baPrqHyseP2wSZ4xhdoHD8yAzhlsFu/tthKiFO2bsgAmG07JV2R1aHv6
         l2Kb0uhT/ini7p1cDG/qyLTEUPSSGsbLdsZOzeS3r14PIMyOl2/2AB/QgjMfR+CSeAxI
         KceLl3SOznYY3Dg1wrkMBO7qFPOyOuSmj7NQOX7o9xXDlSExn+Q3anzpf3u4Gs/Gwa+W
         L0YmFe7XLdXA0Su+m6Q+l6wjuTbpGXEMIK+xUvw0iIp8QtHI9i+nUecoCwhDu1o2a4L/
         GOwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797852822; x=1798457622;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qlRRfwd7cZOBiZO71B3/+xEjNF73HGUaeQRMmC60QsM=;
        b=n98emtoQ1yv17y9yS/QwoTjuM1I4aNQeFO+BJ3xVYeVdbbQnIVvI02BE8PAHg1D+Ob
         /9o1ipKFnAL0aIOWidbw4sEukl3hV9sRL0ZDcyGyKbSph2/at07m+vV347gkTb5mAuPL
         R9jJaAZaBpPq8MK3sNS8jtae5L8KO7RcXb7bA/+64TAmYnDQmKeu3J1t8LH4i6vE0Kvg
         +oonEzAWLTodcetpziaJJaf6I+mwCddzRvgVYqsC4vAClqJg18KtfO2LpRtscuxUjFHe
         CiNwYtrT4gMVnJ9Mv6l4Hk+vcyOpIgKZ4dIqtrn8h7YsqE59Fq+G/NaS+/jFN+JD2SNr
         Mhhg==
X-Forwarded-Encrypted: i=1; AL+hErGiE2SYI2Be+kSfqhN68Tx4Vn6u0r8LNmwwHSRiLyC2uY7q8WLk5K8bqvA0V5N3vnHtgwsSyDtkyNiraWlci2CC@lists.infradead.org
X-Gm-Message-State: AB4q+uHlr665nCbkYIJtWh/TcoOwZF56T7MukDtpo+Th5iczU0caV09F
	oxvp/MWs/mKOJBbh9HtLDwvsfbmsEg4QZBJdPhKHZehX+BVxgKvin3iBQpRwAzAL5ylBV8tgmRF
	GE5WreOwBURrd3AxUWhEkhCSZHzFqkgo10D+ctsI0yg==
X-Gm-Gg: AZFdTZf3DzugE1P5Mzp7Ucy/LpQzcCYZbY6NUHB2zWQXUHe2DaU/ewXJPstOONkri6t
	6+beDXwRKrD/NWbNDu9uD/9afO0cODONPpfQHt/esfCUunkGzhfwRRzAem2U/NiF7NT7yxqPNRI
	f1mXCss+j/0ATZGv+y8KJkcRQhOw8/WhEsCeuTEQf7TyUNHpf6sD3lVbRqEy6kBZXaLNgXRFtem
	Ls50OBKoVA7HYOL+S7NKYDZYoBvRLGx4UdO1r9cAEodc+InD0Fn72xqnYZMKPa+Tc7MDejyjrF+
	+DpkdmX2DycubwcK+7VkS0mYqVzPUNeFMDIbaGhjnhGDJKFrPJzI7XR8iBBaMlRJT9xuJVBg9sL
	tcnnOYJRWM2DO2Pc6WYaNXGQ32tiVrg2u/eVHBJlS7QMhDnwb8gI2K/xS1JvYjBqi9d0LJq8y2T
	q2CS2tFZ+MqOHctQYl
X-Received: by 2002:a05:6402:a0da:10b0:6c8:7d56:a0d8 with SMTP id
 4fb4d7f45d1cf-6ce646a3f51mr2812064a12.41.1797852822370; Mon, 21 Dec 2026
 03:33:42 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261218-google-soc-list-v1-1-1f8ecc79dc45@linaro.org>
 <ayVn_tMn2vUQ8Z0C@google.com> <b05d854c-7238-44e8-9352-5fab3ce94599@linaro.org>
 <b0179aed-5a92-4145-8baa-b16106223218@kernel.org>
In-Reply-To: <b0179aed-5a92-4145-8baa-b16106223218@kernel.org>
From: Peter Griffin <peter.griffin@linaro.org>
Date: Mon, 21 Dec 2026 11:33:30 +0000
X-Gm-Features: Aa3M54pjE6YndqfdTnbtvUTKAlSIgtp0xpHkbcnR84MZZ4BcFgTqPK7pfWfImcQ
Message-ID: <CADrjBPo=6GUUQM0VM1qOmWbjfwcMHq1+c=-g42QkFCsYC17=ZA@mail.gmail.com>
Subject: Re: [PATCH] MAINTAINERS: add google-soc mailing list
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Tudor Ambarus <tudor.ambarus@linaro.org>, Brian Norris <briannorris@chromium.org>, 
	=?UTF-8?Q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
	Douglas Anderson <dianders@chromium.org>, Juan Yescas <jyescas@google.com>, kernel-team@android.com, 
	google-soc@lists.linux.dev, linux-arm-kernel@lists.infradead.org, 
	linux-samsung-soc@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_033344_714885_BE585A40 
X-CRM114-Status: GOOD (  29.67  )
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi folks,

On Sat, 19 Dec 2026 at 14:14, Krzysztof Kozlowski <krzk@kernel.org> wrote:
>
> On 19/12/2026 08:17, Tudor Ambarus wrote:
> >
> >
> > On 12/18/26 7:06 PM, Brian Norris wrote:
> >> On Fri, Dec 18, 2026 at 03:46:45PM +0000, Andr=C3=A9 Draszik wrote:
> >>> A dedicated mailing list for Google Tensor SoC development is now
> >>> available at google-soc@lists.linux.dev, archived at
> >>> https://lore.kernel.org/google-soc.
> >>>
> >>> Add google-soc@lists.linux.dev to the GOOGLE TENSOR SoC SUPPORT entry
> >>> alongside the existing lists.
> >>>
> >>> Signed-off-by: Andr=C3=A9 Draszik <andre.draszik@linaro.org>
> >>> ---
> >>>  MAINTAINERS | 1 +
> >>>  1 file changed, 1 insertion(+)
> >>>
> >>> diff --git a/MAINTAINERS b/MAINTAINERS
> >>> index 08f70fe7acaa..409e4e1b0fe7 100644
> >>> --- a/MAINTAINERS
> >>> +++ b/MAINTAINERS
> >>> @@ -11595,6 +11595,7 @@ GOOGLE TENSOR SoC SUPPORT
> >>>  M: Peter Griffin <peter.griffin@linaro.org>
> >>>  R: Andr=C3=A9 Draszik <andre.draszik@linaro.org>
> >>>  R: Tudor Ambarus <tudor.ambarus@linaro.org>
> >>> +L: google-soc@lists.linux.dev
> >>>  L: linux-arm-kernel@lists.infradead.org (moderated for non-subscribe=
rs)
> >>>  L: linux-samsung-soc@vger.kernel.org
> >>
> >> Since we'll have two soc lists (Samsung and Google), does that mean it
> >> doesn't really matter if Google SoC stuff all goes to both, even thoug=
h
> >> there's a pretty distinct line between "Tensor built on Samsung design=
s"
> >> and "Tensor built on Google designs" SoCs (and therefore drivers, DTs,
> >> etc)?
> >>
> >> As a developer of "Google SoC" stuff, I don't care -- I probably want =
to
> >> see both. But I wonder if a developer/maintainer of "Samsung SoC" stuf=
f
> >> would think differently about the non-Samsung-Tensor work.
> >>
> >> Or maybe I'm thinking too hard. Information overload is the default, a=
nd
> >> everyone always has to apply their own filtering (manual or automated)
> >> regardless.
> >>
> >> If we did care though, I suppose we'd want to split the MAINTAINERS
> >> entries.
> > +1 for the split, otherwise one ml entry is enough. The idea for a
> > dedicated google-soc list was to not pollute the linux-samsung-soc
> > list. Keeping both under the same MAINTAINERS entry defies that.
>
> I think the problem is merging GS101 and LGA SoCs together in one entry
> as well. Or rather having two mailing lists is the result of that merging=
.
>
> Years ago I was using Patchwork to manage Samsung SoC queue, I stopped
> it probably somewhere around 2020 but now I am back to it, epsecially
> after b4 review interface. Since GS101 patches are sharing Samsung code,
> thus are supposed to be taken via Samsung SoC, then I need them to be in
> the patchwork.
>
> If you remove samsung-soc mailing list from GS101 entry, I won't get its
> patches into the queue, except being CC-ed.

I'll send a patch in a moment to split out the entries. I meant to do
this after creating the dedicated google-soc mailing list anyways.

Thanks,

Peter


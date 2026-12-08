Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DF69606A68C
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 19:30:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=HSQ32awi;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=Z8kwGPqN;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=iLhYyVrk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=wyG7wZR3PDOH7LSsLVDaMTbpjHDP4q5JPFguLJgF6Pw=; b=HSQ32awiynhHFR
	12TM6gI8uJvF82/nf2nghQRspYIJKrORRPOdogSbOrse2XqwzumS2W72T63zVyEbg2hTJ5JQWHpPz
	M1lQcBWBCopa96XgPfZ1dC8Xptd84pjTyVe5CIR4C7I+62F4++E+02ae9lY6Af+GgOBjBh9zic7/H
	KpAuEsDi0OpwbNV3BVdi6j1u/6DtXiT0FMO1dsi6LLkLDrXXgQCspwWifvfmCZY+WEZCiWQ+P+4+w
	PDp0ujwCMycBZ6d3nQ0Vlyol7L9iUJVFRcpiePfhuVtbQ785zFNgk7XW+9RO/ySZ3bW1VdDMc8ckI
	0yYUqAk3stHfPGFprJ9g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb0tB-0000000A8QF-2v9l;
	Tue, 08 Dec 2026 19:30:15 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb0t9-0000000A8Pj-3AAo
	for linux-arm-kernel@bombadil.infradead.org;
	Tue, 08 Dec 2026 19:30:12 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:Content-Type
	:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:MIME-Version:
	Sender:Reply-To:Content-ID:Content-Description;
	bh=wyG7wZR3PDOH7LSsLVDaMTbpjHDP4q5JPFguLJgF6Pw=; b=Z8kwGPqNJCGoM1jFdibfODcN6g
	4H8ZJwzkDtSJFpCCL6Cy1imSVyTYdwZE8pZ9bULCjMAaPIwHXmVs1M0Jgfr+0krzrG5zZhhOx8JbL
	e3Nfp2pCuTvIj7lJ08V+Uj470kzT2TqCF5MMKro3qGxWkMSZ1MbO/nxjfwsYB5tcLJvmgTyhGPX2H
	kE5hFd5uO3ggXAStfJMOYmNAVi84akOmQXWNcANo5cQ6MPhnQ84xWC2wfMowlbXx+V4+77fsn78Ev
	u2hrYLrtaxM2YFEkcP1hugO8UyMlv6UKtXPpxjprH/FKRkcTTqY7lVw7uUkSRixOD6lxET3wvUJXm
	++HIVgng==;
Received: from mail-ed1-x531.google.com ([2a00:1450:4864:20::531])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb0t6-000000007k7-2EGi
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 19:30:10 +0000
Received: by mail-ed1-x531.google.com with SMTP id 4fb4d7f45d1cf-6b8815693e2so166358a12.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 08 Dec 2026 11:30:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796758206; x=1797363006; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wyG7wZR3PDOH7LSsLVDaMTbpjHDP4q5JPFguLJgF6Pw=;
        b=iLhYyVrkdMvTdcMIwIJcFAW+a5ci2kZOhqt1ZhzLY/4P8TUC4Lew7sKhwrnR8SNJnJ
         PgYrPlZE5gr9ITktTZKTNqMzLXQEhLe1C37H2in018Z1nSOCurVlId3cVtOYH4Y9qnfx
         KeY61/G1A7WerhbsXZMOxiZTM+PrKzGObEA7g=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796758206; x=1797363006;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wyG7wZR3PDOH7LSsLVDaMTbpjHDP4q5JPFguLJgF6Pw=;
        b=hn0aieitN030Yb/3+8GO0B3+OspTIhglAxcaw8Qf607HeQgTJqPsHsOlQdSYvJXdxX
         SPUHoBk2vEHpTMG69IIk+Ei8Z2YrZgDL/NBjj5uCx0Y9cE9mFQ2ZUbkyT/BN5USdJgeK
         gQeN27cB7Mor6ZIN19zcQZ/xSkYWyAMHrHujdRUam06EMyDeTtxff3235icsYjKTVFhU
         ek77Jq2Cdhj0ILstGjOIiH7sE5IgNtTPCU8MgwErSoY9H/7rg4NgobAFVKLbrCwNNDFb
         74gV76+QpraiiGjYeKPC2m29D3KIaor4H3PY5IdggV1GLYiFj/VPljRMzGIDLiLdyT2Z
         a5Pw==
X-Forwarded-Encrypted: i=1; AL+hErHjzhbXHN3XOEst3QXUVj+57Rv8rHANjWqYPnXqekpRD2TUba8Ot5aFszmgK6DOPmobrOl2KAmB1arYVmzPjnfK@lists.infradead.org
X-Gm-Message-State: APuU4Z9AO0KWKgLEaRZt4uGa2YJ1xUrtgPt+I3cdSVk6osydt5jdvlu+
	0sO/OjA90+dfeSS81RomH+wpJgB2ib1r2cWudg//sMrDDmj67HrHx+z39sIV1JfqO6vv5QM6Hqh
	F7OxGhlBz
X-Gm-Gg: AZFdTZd7yFWGT46/6x9JAXcv0BdDNrqzE94i1MehhoCifwHxSL+PXJlOOV8GKvB2ZUO
	U9pBB9gNEUfMhkVFsZQ/Fdq8V5exe15o2X31lKgL4Qw0Oaxou0gqngheRM+ZEjDGx+G73TalE4F
	vJapKG63ufePBEzAseiqI997+PNSDjr0NLsJ008pv3Jfw303se5byIgUMEgHMsbsGMyfjwDRMRh
	PxJgSrYSmZL4YbyEzD8Ge3F9suZe81NsgZQqdDGnamiYzmorwvYB/JnD84EtxoVLPTbU68MJnLi
	NCwuGqc+/qMVrWQLz71quKqJ1in9XS7QVskc/4hXx4WPJSR8GoYdIVrfc8WANCZoNXShKKEojbo
	9A/xGxYbl234bcxp3GRVACf/L2bJZofRZYZuceMhb2Jxp8ScmvvdqsgWLPWSz39wDf4tKJIGlWR
	UCrMULtfeQepgDhbjuHYJ6pNLstI3LeWphDfW15FX9/528Goj5pUbde8zQ8JlayPNmXx3M9kt+p
	tytkiKzoRptBE9PIR23F8E9n6PN/Ej+CzvBRAu453KHHmzYUPXgdXvVqPJ5Y/ByyKzoTd9xlS/D
	i0vQ8JzxewP5/3Vz7RHUojS/RoxgQoLxyBLKQcQYIbtMGjCNB2FWDPV9DscGs3+XLBo=
X-Received: by 2002:a17:906:3e50:b0:c55:8652:d134 with SMTP id a640c23a62f3a-c5596099644mr38981666b.13.1796758206183;
        Tue, 08 Dec 2026 11:30:06 -0800 (PST)
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com. [209.85.221.48])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597c6eab0sm5454666b.64.2026.12.08.11.30.04
        for <linux-arm-kernel@lists.infradead.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 11:30:05 -0800 (PST)
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-48dee593f18so167613f8f.3
        for <linux-arm-kernel@lists.infradead.org>; Tue, 08 Dec 2026 11:30:04 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEKTCMYFwHRX9L8VKJSVbSso2hpSy8oTI3CQqOTRYIkjdNgVoa9LI+20nlP/Vkj5RHLyEhS5cZKM+6PxrK31vm7@lists.infradead.org
X-Received: by 2002:a05:600c:a46:b0:4bb:e561:dda3 with SMTP id
 5b1f17b1804b1-4bc0ed3d1e2mr6885765e9.23.1796758203262; Tue, 08 Dec 2026
 11:30:03 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261206-drm-misc-next-manta-auxbus-v2-0-390b739ce0db@a-marquet.fr>
 <20261206-drm-misc-next-manta-auxbus-v2-3-390b739ce0db@a-marquet.fr>
In-Reply-To: <20261206-drm-misc-next-manta-auxbus-v2-3-390b739ce0db@a-marquet.fr>
From: Doug Anderson <dianders@chromium.org>
Date: Tue, 8 Dec 2026 11:29:51 -0800
X-Gmail-Original-Message-ID: <CAD=FV=X+Yra26iOocqzDUZhR=zkHWBesR9EPwx4qw1VeVmJtdw@mail.gmail.com>
X-Gm-Features: Aa3M54rKpr41ADhx1EPdlNg5f1MuofJ7uHMIBoml3_0FOBm61NIHlL3xI2mySZE
Message-ID: <CAD=FV=X+Yra26iOocqzDUZhR=zkHWBesR9EPwx4qw1VeVmJtdw@mail.gmail.com>
Subject: Re: [PATCH v2 3/4] drm/panel-edp: put panel delays in lexical order
To: tb@a-marquet.fr
Cc: Andrzej Hajda <andrzej.hajda@intel.com>, Neil Armstrong <neil.armstrong@linaro.org>, 
	Robert Foss <rfoss@kernel.org>, Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
	Jonas Karlman <jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
	Luca Ceresoli <luca.ceresoli@bootlin.com>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	Jingoo Han <jingoohan1@gmail.com>, Inki Dae <inki.dae@samsung.com>, 
	Inki Dae <daeinki@gmail.com>, Seung-Woo Kim <sw0312.kim@samsung.com>, 
	Kyungmin Park <kyungmin.park@samsung.com>, Krzysztof Kozlowski <krzk@kernel.org>, 
	Peter Griffin <peter.griffin@linaro.org>, Alim Akhtar <alim.akhtar@samsung.com>, 
	Jessica Zhang <jesszhan0024@gmail.com>, dri-devel@lists.freedesktop.org, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-samsung-soc@vger.kernel.org, Lukas Timmermann <linux@timmermann.space>, 
	Henrik Grimler <henrik@grimler.se>, Hendrik Noack <hendrik-noack@gmx.de>, 
	Nikita Zhandarovich <n.zhandarovich@fintech.ru>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_193008_826897_950FE4DB 
X-CRM114-Status: GOOD (  11.94  )
X-Spam-Score: -0.5 (/)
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
X-Spam-Status: No, score=-16.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

On Sat, Dec 5, 2026 at 3:44=E2=80=AFPM Alexandre Marquet via B4 Relay
<devnull+tb.a-marquet.fr@kernel.org> wrote:
>
> From: Alexandre Marquet <tb@a-marquet.fr>
>
> No functional change. Ordering is actually pseudo-lexical, as numbers
> are compared as a whole (to get 1-2-10-20 rather than 1-10-2-20).
>
> Signed-off-by: Alexandre Marquet <tb@a-marquet.fr>
> ---
>  drivers/gpu/drm/panel/panel-edp.c | 136 +++++++++++++++++++-------------=
------
>  1 file changed, 68 insertions(+), 68 deletions(-)

Thanks for doing this!

Reviewed-by: Douglas Anderson <dianders@chromium.org>

Pushed to drm-misc-next:

[3/4] drm/panel-edp: put panel delays in lexical order
      commit: 570d9191b150d6bafe1c85ba9b36d01990c88179


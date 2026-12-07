Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8868C606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 20:17:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0pXL3jtf;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wyjtUOhJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:In-Reply-To:References:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=U47XMXqvntfg0Y40d070K4EWItB3u3M+/Gw5bMaD4eg=; b=0pXL3jtf9FfM2LUzCtWzMUDQTk
	e8XRkpr3MCl+8PTOW1GCPO6APPniRZyvs97LkVX9rV/fxRhwVsLgSmcDKeZCt1L2QTbAemmcwN/3f
	7EDJRMlm6NxkQdMGb+4sJSbYv/xqOqlWCkLMOSzyvWqdpzQ0Z9BpeFa4hh0RAdMjQEKZ36tevsHOU
	ejPfpkfmLaA9SYWxY0G4tzjlKTemVKff9zS+xVI/dio0JgOjRGk8lXpn5XN/o15J+zXqv681c13Ey
	1+1KierIY6+7kltzgtzMKc+N+5v3t3TFYWp0P5Qhx97xvPMu1E0pYFi8h8GjRX2FInUT/nY2zltb4
	AD3eP+SQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaf8x-00000007CSD-25ef;
	Mon, 07 Dec 2026 20:17:03 +0000
Received: from mail-pg1-x535.google.com ([2607:f8b0:4864:20::535])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaf8u-00000007CRI-3CGm
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 20:17:02 +0000
Received: by mail-pg1-x535.google.com with SMTP id 41be03b00d2f7-ce14e15a4b4so540325a12.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 12:16:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796674619; cv=none;
        d=google.com; s=arc-20260327;
        b=joNPfatGaGKFEJ5G9tghlNom/McX9ak1jG6nPn0q2ExxE1HnE4l4nU5l1PIQg/xqPq
         0UvzhAfsAz3c2TfB/Lo9+vPRqQ0j270fVMSVHTd/RLY9MvuMV3x7AnC8tnvJrLmOnmCJ
         VVP+WX2TMHtPExym8CMh5UryBYcteKf/KEzAOqkLUuz9yOxH2v6kRArBBg3Wx75hMrA7
         2nrZl8BEoswlMBpoIsFVnI94Bx4xrp2/LoS157FaHaSGXNgiC9Qw32Ev+aBvCZiZ6EsN
         yFsmiOyvrV05XQBa+rDF53AEEEfQk/HNk9N7+ykPxL3LE7ChmburM5Y4Q2Gril74qRLl
         n+sQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=U47XMXqvntfg0Y40d070K4EWItB3u3M+/Gw5bMaD4eg=;
        fh=EIiLIizIUMA85bF98mFYUgT8RphxhAq7ryHaWBhLHIY=;
        b=LzxPM0yJcJOdvOJou/Yv3pIc+WMLyhNDNhRrnPDKdpFoDve84zgoOL3QcfJYB8xGcJ
         anOdd2UHRVHeHZSgpPRzpn9Kzy8ByvRytVNIO5HGRJAX44qTPVDdVAKUBpkqoGPJ53Af
         jW6m6hfDGfxP0SO1XmmQiGDgRonA25EEfE7/9gowcKuQmC1K6FbsYbz+Kk2/er5/f4KW
         C0+an711XoR+3EVqn+RF9xGT95JwC5ewbGMgbFe4VcKC8cqR63tf1lB+OS9ZlyqwJHAu
         dfNziTT17vukugHhYNmJXm6l+sUVsVMAO8ZohUNzSNriZ7DzNVgDzxmuxmn+iN8/y77c
         InzA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796674619; x=1797279419; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=U47XMXqvntfg0Y40d070K4EWItB3u3M+/Gw5bMaD4eg=;
        b=wyjtUOhJCFq34LzC0e14OwSaPDyZPxdvLQRgziCxB0hVO8jKCQ9hCyRioy7whkmkUs
         GJjiCovhf7VT0tqANw5r7sof7NBYL4uwQmnB2SRn9jdwp3jeDm0U8eYk9ARqnPmgjlwB
         +7cGtwa+XhcJTBKShvwMfNQBO/9rF5pS2WwGXE2z1XmpiUjE+ltkLs2yEL+rY5oEQs7l
         Nf2Q7kviUP/qQ1Cju6eQPS6VnndOV3U9O9deNG7pXcANkZoDPb1Li7dLRsQL3QwkORGM
         rAolcBJZXmdOXnF6mJMZmriLe5zWEI+Ke+9Xs3IfgQBj/8PdXMf+NEe2V3jL1nnSVcBO
         DK1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796674619; x=1797279419;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=U47XMXqvntfg0Y40d070K4EWItB3u3M+/Gw5bMaD4eg=;
        b=VelD4GFxmP+xk2jCmtOgJ9GWYERvymeig7jNxdB26yP6dOhtXUZKYbJCk9fMm9iPY4
         YrG1e/Ej7Rggkjhif+0M5lUhCPxvKqNIy9TapRYjQ/k+jjWYvJT3GTLHbBwrIs/61YWU
         OnSTfyaHi7N+JPZvY7sw6WJEVz7V7ur8kgnplsP2858dDYi1qbOrA3VRNM3cFPU+c45a
         mUM5DYd172AAsYUqgVXFbbxhJfm7kMk6EriwROKnwIbcd2tP1r8r0/xTmIsnXN2Uv4mi
         xq8tAh6wHxvNzkvRZLjk3FGaqmILOvgte+6rz5yJbStnxnOwe4WFMKEH2tUyNutS3X3Z
         +Lxg==
X-Forwarded-Encrypted: i=1; AL+hErHgglkm+wJi3PkdlplhsiSIqxS2oH0RghQEaFD+KICY/mYQu6+QhbAyC5DPa/rckd2SjB1XSKY5/NnZsWixGzbp@lists.infradead.org
X-Gm-Message-State: APuU4Z83pUzrqSl3+ZDNNByUhJpTyJiqgqxSNI701HnJDnarqHoq8dtj
	mMusotpoZxu5YJycooTRfs4mvTcenS3pgUHXOK1t2iRg5rRbeAfoFynJOYsDVs8lg/xIoK/Pn2v
	giXFVe9OdIWCjnCQXV/L4mTan6RB+7fQ=
X-Gm-Gg: AZFdTZehfjXBxWoEncL3cexDxPttJKZInrkT04kVd+dIY6hqD9F2ptxA5923OXi23wA
	UyZ5n9XEPxhNvb/sWcv7jTzI2cL2YOEmo0PfdcyJ6JtUA+wdbJC+sc8PAdZSrX+JUOgpku2u6+m
	vTdejDciNPqvPhwF0OjOhuZ45nxF++tBv44EvBxmS0KagZ0G8BOTdcH5ycDEMpGDYSGxOrXwAlF
	GPaOl3GQCTA7HG8ayjNjTE247CLzb22sUfsCK7zW0Kr8kY1YpqDXAO3Nod6BCwY5mXeHDGR6UVi
	UfgWcerX4TwXFDEecS7QMa+fidUnYKSVJh8pXk2QXuaEn+SkaO8o7Sqnl9eheRHB/Pa7X5Zcl0G
	kg6UwngvH5vVGA0X5O1YjoOI5JM6pNALEfldXcW+ECEbzWT7ZH2Uk+JtsXXR9AYPgMB/IJZhtpz
	8/Rbf3bYv0mduzuQPyjhq7TcieQpZi02jgZhYfTcvomLPRPUlPgKupj8eRW+ddJg+dxLa26+RSn
	IwEqrYnMZIMEPdLzJ3rhLazrRbIf3B4GNDrMtc=
X-Received: by 2002:a05:6a20:6a0c:b0:3eb:5240:b62 with SMTP id
 adf61e73a8af0-41562f108b6mr11349255637.78.1796674619036; Mon, 07 Dec 2026
 12:16:59 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261201-dw-hdmi-qp-bridge_attach-v2-0-a00c3e230898@gmail.com> <20261204111712.14198-1-imselfish@stek29.rocks>
In-Reply-To: <20261204111712.14198-1-imselfish@stek29.rocks>
From: Joachim Eastwood <joachim.eastwood@gmail.com>
Date: Mon, 7 Dec 2026 21:16:47 +0100
X-Gm-Features: Aa3M54o14ZBhqD4wCgIPmtB-cmueEWfLPeofZBYm3xJzJN8M35w6vulvAj1e5J4
Message-ID: <CAPSPb=ss=ztGPg+cROFA=7k9a-tDoE5PLUxgHH9dj7oYgyToRw@mail.gmail.com>
Subject: Re: [PATCH v2 0/4] drm/bridge: dw-hdmi-qp: Fix HDMI output on H96 MAX
 V58 board
To: Viktor Oreshkin <imselfish@stek29.rocks>
Cc: Sandy Huang <hjc@rock-chips.com>, =?UTF-8?Q?Heiko_St=C3=BCbner?= <heiko@sntech.de>, 
	Andy Yan <andyshrk@163.com>, Neil Armstrong <neil.armstrong@linaro.org>, 
	Robert Foss <rfoss@kernel.org>, Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
	Jernej Skrabec <jernej.skrabec@gmail.com>, Luca Ceresoli <luca.ceresoli@bootlin.com>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Alexey Charkov <alchark@gmail.com>, Cristian Ciocaltea <cristian.ciocaltea@collabora.com>, 
	Nicolas Frattaroli <nicolas.frattaroli@collabora.com>, Dmitry Baryshkov <lumag@kernel.org>, 
	dri-devel@lists.freedesktop.org, linux-rockchip@lists.infradead.org, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_121700_810785_33FD0D30 
X-CRM114-Status: GOOD (  34.97  )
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
X-Spam-Status: No, score=-8.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Viktor,

On Fri, 4 Dec 2026 at 12:17, Viktor Oreshkin <imselfish@stek29.rocks> wrote:
>
> Hi Joachim,
>
> On Tue, Dec 1, 2026 at 16:34 UTC, Joachim Eastwood wrote:
> > This patch series is an attempt to fix the broken HDMI out on the H96
> > MAX V58 board. On this board the on-chip DDC controller doesn't manage
> > to read the EDID from the connected monitor. The root cause of this is
> > not known. I attempted enable pull-ups and lower the DDC speed but it
> > makes no difference. So the solution is to use a i2c-gpio driver on the
> > same DDC pins.
>
> I ran into the same EDID timeout while adding this board to Armbian,
> but on my unit just enabling the internal pull-ups on the DDC pins was
> enough to get the on-chip DDC controller working, and Armbian now
> carries this DT change for the H96 Max V58 [1]:
>
>         &hdmi0 {
>                 pinctrl-0 = <&hdmim0_tx0_cec &hdmim0_tx0_hpd
>                              &hdmim0_tx0_scl_pu &hdmim0_tx0_sda_pu
>                              &hdmi0_tx_on_h>;
>         };
>
>         &pinctrl {
>                 hdmi {
>                         hdmim0_tx0_scl_pu: hdmim0-tx0-scl-pu {
>                                 rockchip,pins = <4 RK_PB7 5 &pcfg_pull_up_drv_level_5>;
>                         };
>
>                         hdmim0_tx0_sda_pu: hdmim0-tx0-sda-pu {
>                                 rockchip,pins = <4 RK_PC0 5 &pcfg_pull_up_drv_level_1>;
>                         };
>                 };
>         };
>
> Tested on Armbian's v7.3.7 kernel, with no driver changes for this.
> With the pull-ups, EDID reads were reliable and 4K60, 1440p144, hotplug
> and audio worked just fine, while with the default no-bias config on
> the same setup every EDID read failed with -EAGAIN.
>
> To be fair, I've only tested this on one board with one monitor, and
> without a schematic I can't tell what else is on the DDC lines, so it
> may depend on the setup.

The pinctrl settings above actually works for me as well. That was
surprising. Thanks a lot for sharing this :)

> Do you remember what your pull-up attempt was exactly? It would be
> interesting to know whether the snippet above works with your setup.

I am pretty sure I tested with pull-ups, but I guess something must have
been different. But this best outcome I guess. I will respin the series,
dropping the drm changes since this board apparently can use the i2c
controller in dw-hdmi-qp.

I have tried it on two different TVs now. An old Samsung and a recent LG.
Both work with no issue.

> > Patch 3/4: Fix HDMI by using i2c-gpio for DDC and enable HDMI sound.
>
> FWIW, my earlier workaround also used i2c-gpio on these pins, but with
> the pull-ups enabled; I never tried it with pcfg_pull_none as in
> patch 3.
>
> One advantage of i2c-gpio: the internal controller can't do DDC/CI.
> dw-hdmi-qp returns -EOPNOTSUPP for address 0x37, so with only the
> pull-ups, tools like ddcutil can't control the monitor. Over i2c-gpio
> on the same pins it works: I could read and set brightness and volume.
>
> So for me the pull-ups were enough for EDID, but i2c-gpio also gives
> DDC/CI. I'm not sure which is preferred here.

My main concern is to get EDID working as the H96 as a TV box is kinda
useless without it.

Have you tested CEC, btw?
I kinda suspect it is broken. But maybe just adding a pull-up will fix it(?).

> Patch 4 is the same as what Armbian enables for audio.
>
> [1] https://github.com/armbian/build/pull/11671

I see that you have some other fixes for the H96 as well. I would
be nice to mainline these as well.


best regards,
Joachim Eastwood


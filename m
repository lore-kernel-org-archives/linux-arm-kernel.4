Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11EA8606A334
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 08:41:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=z4o2+/T2;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sd4Z4tIB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=4OTv+LegNyQKA9ClgXtHmITEgh3pUasJv3UAydMPQyc=; b=z4o2+/T2SVh79y
	6gkpG/yxKOGp/IYwxvVkrM0i1I0cKLIBmIZnbeR0H07/DJJ1hbdHxFwj7ddzA3wwqRzGutZnI734Q
	nbQZWYmMceXOGqC+xpWqG48/FuVhDjAz4pA0X9fFfhKGEX+K67jdY9zOy6dgRAEFyKTpdhc0dVjkR
	Aidu9ztrcyEGjKLUi/uBQ2hbiEkJZiaYI6jvgWqjJKsSfaL47RmhRuK4IjxFZDQWa1qPToSRJz74C
	3y3K4bAjfHvktEGIRqsWQHapXV2yp1Xnti3gTdEO3lELwz8DvTGD9CQcIBtUdzLleSVHp8N25U5yY
	M1v9Z0nm8/m6Sobt6EnQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgHuT-0000000CpIK-03Gy;
	Wed, 23 Dec 2026 08:41:21 +0000
Received: from mail-qt1-x836.google.com ([2607:f8b0:4864:20::836])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgHuQ-0000000CpHZ-1CV2
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 08:41:19 +0000
Received: by mail-qt1-x836.google.com with SMTP id d75a77b69052e-5602618c178so15209851cf.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 23 Dec 2026 00:41:17 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798015276; cv=none;
        d=google.com; s=arc-20260327;
        b=VpLLfFkBnCMeuQ1HS9crHqHgHzk9SlEwlndPgYWVIgRorrewSyKghR0nfBQ71IeFhw
         foDcRpVG3M5WIn1U1k/8RpTWgbuSmm8FoCo60JCvVLhZMvyvk0NAevNfGFCgoj1qfNSw
         Z1v5BMKu78+5qKO+BEj9QD+uF9U2cwAj3yLN04X0FBM86+JuZ5WdhyBB8zWPN+gAA6Xr
         AbwaytT6oVGFHnpU9Rg9M0llbc2I1QYiuVzM7Uv3nui1zrgk9naYCVQJM459n/Ji3N3Z
         /MxwcFhLKCmzgFu/RwoSU8UywfCyPHCqYLJzd5pMvY1OrteaSflR1AwBqjxEtSUHp5vC
         tVbA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=4OTv+LegNyQKA9ClgXtHmITEgh3pUasJv3UAydMPQyc=;
        fh=mEs9d/YPzD+v/cKrYesWKd4NHUdoyn5si7+m40Xd0gQ=;
        b=igCiiXqJis7QSg8e4vq3TiZ/tmtH57fa0LF2ukHNTQ11nInnwH31f94WW/qilFv1Zl
         TXZvX2sdouTs+rWO0UyoJKO3163PG2GbKobxJBE4MEeB5W2I3r61IFfyIrSUbV/L3ird
         aJdHEZzcl0FB1IpcpzMVxLNkMtdsmBHMeSoEEOV/gzDJ8mJwewGNMbSTX667vQH2qLvG
         VS3yyo528fysCKCV68t+0vGzibxEITWQfi5L69AHkwD70s7YC4tGtpy50vQgkwQHoSje
         /SkHEA7fYYJwpyg2DMw82UysMY8mPUM7EmPWORt34WX5BchvqQU/ri9fR/VtqrfDQQlN
         Q9bA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798015276; x=1798620076; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4OTv+LegNyQKA9ClgXtHmITEgh3pUasJv3UAydMPQyc=;
        b=sd4Z4tIBmxK4w8uvjAlXuE+XHzqrDyDgHBxcvRMF9wZX76pbpHWttuDxTZHu5Q04Qh
         dQHCrMphYlLGEBn00CxhdJpWPlQEBNyA3+iMbnnIy+5A/DftMWQPxk0RrtekJt2TusEC
         is3pa0a3jWONLMxBp+uvYippUxcjolsWu1XgLxAU9JGY25/BZd48Pbp0bhwvd/1EJW7X
         y6jUNnHsyOIz9+MnTkQVnD4u9K9okmRei5Syxqj76evEjoel248ubfFXSRMk2NfYXyG3
         kyfSt2A4+E2gVdjQ0Yb0R3TqxPnNX5chqO8gHx+rozZNGcpwSl1HAnuVWHLEDoUlPS9H
         DUlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798015276; x=1798620076;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4OTv+LegNyQKA9ClgXtHmITEgh3pUasJv3UAydMPQyc=;
        b=hkIVCxsi4Ng9ES2fkFqCUjmPD4DjGOF7vO1bOY32SBV1TFLORVZZIe/iIYuzXR1noG
         IDCt/Ai/OyMa1+tmxl5D+uCdBOGhrqD5bAkXSB9Uw3CWOeabQe/nNlI40BBvIG/VNC9O
         DsKeRCBPgAMU8X3Mu8hNQ19Y3iK4M0iaYuoKrtWy9derLoZRVESs9y8o0A6e8CaVNm+U
         +36Zmdra+Gk+e+HOqHLjbEsVoMaOjJh6BB34fFBKmzYA4b0Jbhrv8tCsRy0sHCNlbQo8
         8e+7/eswz/JWc4M1F7KXp/K8R8GnOI/ohsw5yyY2PADbP75iK6DlbFMfj8n7NCKU0NYP
         0gTw==
X-Forwarded-Encrypted: i=1; AL+hErHst7jFjNbsyT4GISysDsPX2Or7n/bfcOLScesWpnD6doTByAR1ErKLXC3BgoRtsXvBxXj1YRVci28iuAPaZHfj@lists.infradead.org
X-Gm-Message-State: AB4q+uFSJm+Z5C/VGwGV02GhhhbJN02pnTkiaDmDkHoVcXVe3FHaDTa0
	WSPwwU95avtoN+II++9SDxWvGeuDd06Kx9v0qoBxozb1w+07vqHRZgE7Bov1CECl6bV2BGyGJhc
	b3TUmrLvZr9XwW2Y5TndNnTMYiKwaXH8=
X-Gm-Gg: AZFdTZcW3i6kL4lkN/0LikzuHEDJy9XX1T0n0toOI7QFMBGtGFYyyVOjHe+hMUmvOgX
	Oav29gTEcoCRXOWBBiO+oAQUmBC22sbwjQGmfUR07PB4MyN3K8GjbdD/5rUMl94xjEXivNd4I/f
	BVMqAOciJ300yIdSFZwGV/2u4L3mxEUo2qSNnWGLcuwBYhhzXXQUBYuI8Utvk79evByaY6OU+nM
	mds1tp9mUvWhoTmL1zTg8aVwm46XzMhOum2ERvfvKF8QVYhZ36s/qzDEJ+XnkuJr9B2MavPH46G
	wsnM5Q1Q7D5a5VJNrlY+KO1pVd523O+O4jGWvoKv9vIzoUrc4lA+EbIeXpnPZmlXaNAcw133in4
	afKzxJBpvzvP7zE6zQNIbRhrmPapuZACeIxNe8BVyaLrJicL5daXErAmMjkV0lS+pJDesvsB4YM
	E=
X-Received: by 2002:ac8:5f82:0:b0:55f:bbc0:7d22 with SMTP id
 d75a77b69052e-5608f525c8emr92473731cf.61.1798015276636; Wed, 23 Dec 2026
 00:41:16 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <cc09e1bfb22d9a78df97889ccced0fcb39903305.1798009238.git.ryder.lee@mediatek.com>
In-Reply-To: <cc09e1bfb22d9a78df97889ccced0fcb39903305.1798009238.git.ryder.lee@mediatek.com>
From: Akari Tsuyukusa <akkun11.open@gmail.com>
Date: Wed, 23 Dec 2026 17:41:15 +0900
X-Gm-Features: Aa3M54r1JH_EmEgsPOatdAkkkP4K3N4fLkz9ByWqdguP8cxV2nz-xJ1YJE9eFe0
Message-ID: <CAKr_iV4Xb+yB=UP3sq_Jdut-pxSFeuT8Yf=aLuJFLJ6Zc4-FKg@mail.gmail.com>
Subject: Re: [PATCH v2 1/2] watchdog: mediatek: add MT7629 reset controller support
To: Ryder Lee <ryder.lee@mediatek.com>
Cc: Wim Van Sebroeck <wim@linux-watchdog.org>, Guenter Roeck <linux@roeck-us.net>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
	Philipp Zabel <p.zabel@pengutronix.de>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, linux-watchdog@vger.kernel.org, 
	linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
	Sam Shih <sam.shih@mediatek.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_004118_338436_B62B19DA 
X-CRM114-Status: UNSURE (   9.50  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.1 (-)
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
X-Spam-Status: No, score=-7.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FORGED_GMAIL_RCVD,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Ryder,

On Wed, Dec 23, 2026 at 4:10=E2=80=AFPM Ryder Lee <ryder.lee@mediatek.com> =
wrote:
> @@ -68,6 +68,7 @@
>  #define DRV_NAME               "mtk-wdt"
>  #define DRV_VERSION            "1.0"
>
> +#define MT7629_TOPRGU_SW_RST_NUM       13
>  #define MT6589_TOPRGU_SW_RST_NUM       12
>  #define MT7988_TOPRGU_SW_RST_NUM       24

Please sort by model number.

> +static const struct mtk_wdt_data mt7629_data =3D {
> +       .toprgu_sw_rst_num =3D MT7629_TOPRGU_SW_RST_NUM,
> +};

Best regards,
Akari


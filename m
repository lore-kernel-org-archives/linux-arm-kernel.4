Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8676606A684
	for <linux-arm-kernel@archiver.kernel.org>; Sat,  2 Jan 2027 18:10:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lJrNNjC3;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KhfFUdlZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=lT5g7XOtFK/0mMBRTcsEG9lPvb/B8gyGMl/Xz0lUDkg=; b=lJrNNjC3cxhUgg
	6aU6Q74o1xJFzCHtueYTWFto1GIrW8QSsMrOJtuxLtuRhoIiprMDo3etsHmlfYBpN44PlE1xkj3oH
	rSjfGyUGXrTiqNnpXPeGZh0WwDECMKk6c0BvwzvgVkfhQ0BD7IZVRANYbP/lxiOrTdOh6akfj4QUv
	Fi0mA1e22hkOlH97D8KAGLngYxcXSSTyLKJzM9SjJ1WZb+kRscJmI+49yMNws0vJgMHtco7TtiVXf
	MiBnq6dEwt933e0AnWIvtXaqbPt1vOA/W0YF247Iw4H7zl9CJQ+C13r3eyThwmQ6lBMhvknWpQjRn
	G0JtLHWU3e9IpPkDTezg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xk3Z4-00000002lu0-26xV;
	Sat, 02 Jan 2027 18:10:50 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xk3Z2-00000002lto-3aYX
	for linux-arm-kernel@lists.infradead.org;
	Sat, 02 Jan 2027 18:10:48 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 050984427B
	for <linux-arm-kernel@lists.infradead.org>; Sat,  2 Jan 2027 18:10:48 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9E1151F00A01
	for <linux-arm-kernel@lists.infradead.org>; Sat,  2 Jan 2027 18:10:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798913447;
	bh=lT5g7XOtFK/0mMBRTcsEG9lPvb/B8gyGMl/Xz0lUDkg=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=KhfFUdlZtZZ1SmcMyuMonYnT16ABi9MAgzCQEChx8tMUweBNgrUXv7smmHyjPy82k
	 H+bxuEUxzht1nuXD5fx7jStliHVWoaytbYwJ8O4s0lr34CLUvUeaMQMeLgiAri3KI6
	 5y55pRYKrpxIV8ilHdhq7oF1f4CTVA2widxxOkMpN8J5JelW0vrxUgUFMbBquITS34
	 ywFLLb0zLUzg1VK79MlVRc3ZCy5KZW5aeOJqIQ5VIPuqwdvWN7rWemteHpBszP6U4O
	 Bp2V3lsm4BPg+h0ggq3kZRSSEi+1F5RVs2CJ3sRC4Uv2RMDaPq0kduYgpP6wssqsFa
	 I7orfimMoGFJQ==
Received: by mail-lf1-f49.google.com with SMTP id 2adb3069b0e04-5c568ad69ddso7047317e87.3
        for <linux-arm-kernel@lists.infradead.org>; Sat, 02 Jan 2027 10:10:47 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErH0U7R6l6tg2LtAzFBCQIlYIGN2+Fu9DGwyVhlmyjEJkM8vAiEtOq6WBGWxBxUCMLq7N5kUpSo9fYybQjLiAapC@lists.infradead.org
X-Gm-Message-State: AB4q+uHn3LLU0KU5F0NYEMUujKGBXboHDAzsTHeZk5CTOOQZV/SVCENj
	xuhPLu4vSJYLayVuHgLx5pk3WZJmHjSORPsS0JBU5vlb32HUlLHERYZnM/OqbYM+XoYRg1PKFNt
	Qi0CIHtCN++AdrITwZR0CwWyqc5+cD+k=
X-Received: by 2002:a05:6512:12ca:b0:5c5:6ee9:286a with SMTP id
 2adb3069b0e04-5c5a3d09c59mr7598000e87.36.1798913446390; Sat, 02 Jan 2027
 10:10:46 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20270102140417.1204477-1-hjf3108@gmail.com> <20270102140417.1204477-6-hjf3108@gmail.com>
In-Reply-To: <20270102140417.1204477-6-hjf3108@gmail.com>
From: Linus Walleij <linusw@kernel.org>
Date: Sat, 2 Jan 2027 19:10:33 +0100
X-Gmail-Original-Message-ID: <CAD++jL=MUSczcLA+4VOo-uQAhhgx1xNxhcJ76ZJk-TDwsWCJLw@mail.gmail.com>
X-Gm-Features: Aa3M54ovuCSJToVwWVvQvpEKrQe8B8CCvSTgXe3KszdRGWK4tBpDdXK-lAWMz2Y
Message-ID: <CAD++jL=MUSczcLA+4VOo-uQAhhgx1xNxhcJ76ZJk-TDwsWCJLw@mail.gmail.com>
Subject: Re: [PATCH v2 5/7] clk: bcm: bcmbca-pmb: Add BCM47622 support
To: Ho Jie Feng <hjf3108@gmail.com>
Cc: Lee Jones <lee@kernel.org>, Florian Fainelli <florian.fainelli@broadcom.com>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	William Zhang <william.zhang@broadcom.com>, Anand Gore <anand.gore@broadcom.com>, 
	Kursad Oney <kursad.oney@broadcom.com>, =?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>, 
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, Guenter Roeck <linux@roeck-us.net>, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, Stephen Boyd <sboyd@kernel.org>, 
	Brian Masney <bmasney+clk@redhat.com>, Jerome Brunet <jbrunet+clk@baylibre.com>, 
	Ulf Hansson <ulfh@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>, mfd@lists.linux.dev, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org, linux-hwmon@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-clk@vger.kernel.org, 
	linux-pm@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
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
X-Spam-Status: No, score=-12.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Jan 2, 2027 at 3:05=E2=80=AFPM Ho Jie Feng <hjf3108@gmail.com> wrot=
e:

> Move the clock table to match data and add BCM47622 specific data.
>
> Reviewed-by: Florian Fainelli <florian.fainelli@broadcom.com>
> Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>

Reviewed-by: Linus Walleij <linusw@kernel.org>

Yours,
Linus Walleij


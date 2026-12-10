Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E6F2606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 19:40:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=w4ZlwWLC;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xG9bX2c+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=cwnTEaTjD9GSl6TBD4gF+w0eq1tSd9sudlGmKkPOL28=; b=w4ZlwWLCy3J6xPSx14i5cksgys
	nV5vUUpjiygfuS/t6ktyZs+pKA9SgrIrCCsb7tYaRIXVpb57IJuJlFwtQW0G19lL0BdTQUmUa8RbV
	HpG3OewEr6a9Z/F1JSs2QrQ/11/UbVy6FrC0WH0Lya587t4CD93+aTjSp8YYofpYpD52d3YuSHbEZ
	cfSaab/g2RAXe1LlgUg8b6gW2QJWt4uKyg5S464Bemt40kldNdPA/ipQ6KcPaUAYMfrSC3Uqg+QiE
	XwqQNwnn0KdCljLAOrweGQjgYLvAgLtjqTUtz2GzcUXDa/yOMgbvDtzYBpIp4CDGf04l5AEPWQKez
	Z37ykvNA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbk0J-0000000GQML-1pDh;
	Thu, 10 Dec 2026 19:40:35 +0000
Received: from mail-wr1-x42f.google.com ([2a00:1450:4864:20::42f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbk0H-0000000GQLL-0Npk
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 19:40:34 +0000
Received: by mail-wr1-x42f.google.com with SMTP id ffacd0b85a97d-4c4b8e58cfeso80204f8f.3
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 11:40:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796931631; x=1797536431; darn=lists.infradead.org;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cwnTEaTjD9GSl6TBD4gF+w0eq1tSd9sudlGmKkPOL28=;
        b=xG9bX2c+9IQECX5McDBvzaZ5t4MVZtYNqAYvGJ/cfRp18e4dcU2vNcg/t7hnyCUBRc
         qG41+uvLdnyDSdoW+LMzECJZNHI6knS17kgIk5mwIlXuDJn+HzNB4Ky4fscXoMVDf0Eg
         rKqJ/hGkNOH/M+ewERsKFZCALaXt+smXNKG8h+IzX0D3m4BBJ5wTangkEgzi8cmxnlPS
         YtgnDbqFH4LJSkBj8KGe7rAMvrRfFQWqAaLqFPAtXyC3uqFqRB2CMkfLyjbu/Sk5GRcH
         l5A2rsWq8zAm8Oz1d32mKZysRK5GW2lyhJC0ipgzRGyC96nO8KAXzA2dedpzDlCMa9gk
         SZcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796931631; x=1797536431;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cwnTEaTjD9GSl6TBD4gF+w0eq1tSd9sudlGmKkPOL28=;
        b=aEIQtrWkqEdezF5M0P1XBnJxK8ENyHIMK2cr2X5q1HsFnrx0WBV0HfwjhIxbp7hssP
         CHp3g43jyhmsE3pckP5QhLMeXdH/hL89AbdF46Kv2AYrJPyyxed3Tkuezdkh0syLTLUr
         r3ceNgNz+1O6FBQzuwlG9L/NvbGJ0JxFdXfBJuLhHJrg/a0o87uUjjIZUsIEDDOXAk74
         OpLSkzKtXxilnuSF4IfP6S0JAhgQO/dXFt7W02t+Ya4+ac8/vgZ8mQMfDGUNkSlqxcyy
         VoYCqjJdXvYkAujooiU0d7s9gLVt1NJFKdBYoOm58CIeKWiTLhRSUyyG3d5RsG5koLDS
         Ha0w==
X-Forwarded-Encrypted: i=1; AL+hErEpxKhlXYFxm7EV3gL6LPL6i7S8WO08DvzNQJ51rOYK+q8JQFH+a+jhdbyHmZ2nvYJwkZ2wyqdIukfieoYPMFrS@lists.infradead.org
X-Gm-Message-State: AB4q+uHyy2ZCuP8MHKfKeB2l/cwF/xiREoxL26nvEiqhK9RDRlZZJqOP
	geuSKYTlWSJeVCStNBsOqyk4iQEBqF6iSCF1ocb+UNd2zoDHTLD48TuQ
X-Gm-Gg: AZFdTZdes6GkYbw/iXFaDrOm87GhVuwxJiZo22qmJq1fy2wccCX3M49oMuWrPL9r98+
	RGITAS1EBS/Uk3sJ7xe2g9SRzqZVdVymquYIOPabbiIx0GNAFAgKDXQCSkIwEgaV961cpXo1hNj
	aIwZNbo9Vb/4cylfrRHWoUEdxTHs37JfUXbUD3TAVT4Lh+5djcYSuvPlWdFvtqdpnpu5pAjzjpt
	qoVyceU/Ax+hPMTOiAHhUonip8qe7YDbTqomU+BsPeLZqrGGuDN/45hdV912FEVrtBMhR3fJd0J
	f6w9RE7LYA+y2T6GJVCu6J+1a6JtOsz01StporjZQMSUSGULQRR0/AHg8//qgsWSNsyhfLupBxD
	kFlMSegJ/FYq3ckOGaEJ8EPuNO0FRXgZvKELPVm8yCybsVR8y0wr0xRPdzdkiC2veQo80mu/CGR
	Woe3rnB/TwSJZksf2IDolBFRWihQ+s94QOwPcq11MhGAtxRdrx6qZ5Cw/i2oAQMm3krkJr/WomC
	9rNZzbNjG6z6YzFsCZ+PghkXF2902aokqED42DUwXmz0rLFpq0vTZbwv6Wmi+H0FzuYt+lJjOHG
	6jvNEbkOUydYJeuwC3G1FqhjO0e6GFwNhEhk6bHt8qgd1+NxQxXMFCg/SxI2I2ANgdUXAn4xTZl
	fLvGzRvcE/qsh5qa4l0yId2uen59chRbnx9FqaVSmeVRuXWicKSPZciXuLyjYV8QEcCatAzgN7b
	jw9dol8ZiTIph2zLOa+zBo7TwNC64dOYyqUTfeJ4R2PMa4lNCPpI8dbp7eczvhoJ1avJtq4jMLo
	CkFpz7LhGVqEzimCGy+kpO2f5bbTip/KY5bLikjXnW7k83VG64khcPQ
X-Received: by 2002:a5d:5d01:0:b0:48d:db77:d124 with SMTP id ffacd0b85a97d-4e33afbd9d0mr582623f8f.6.1796931631066;
        Thu, 10 Dec 2026 11:40:31 -0800 (PST)
Received: from jernej-laptop.localnet (213-161-4-90.dynamic.telemach.net. [213.161.4.90])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e34290bac8sm376864f8f.48.2026.12.10.11.40.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 11:40:29 -0800 (PST)
From: Jernej =?UTF-8?B?xaBrcmFiZWM=?= <jernej.skrabec@gmail.com>
To: Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>,
 Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Guo Ren <guoren@kernel.org>,
 Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>,
 Samuel Holland <samuel.holland@sifive.com>,
 Daniel Lezcano <daniel.lezcano@kernel.org>,
 Inochi Amaoto <inochiama@outlook.com>, Stephen Boyd <sboyd@kernel.org>,
 Brian Masney <bmasney+clk@redhat.com>,
 Jerome Brunet <jbrunet+clk@baylibre.com>, Chen-Yu Tsai <wens@kernel.org>,
 Samuel Holland <samuel@sholland.org>, Philipp Zabel <p.zabel@pengutronix.de>,
 Han Gao <gaohan@iscas.ac.cn>,
 Alexandre Belloni <alexandre.belloni@bootlin.com>,
 Maxime Ripard <mripard@kernel.org>, gaohan@iscas.ac.cn
Cc: linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org,
 Paul Walmsley <paul.walmsley@sifive.com>, Palmer Dabbelt <palmer@sifive.com>,
 Conor Dooley <conor@kernel.org>, devicetree@vger.kernel.org,
 linux-csky@vger.kernel.org, linux-clk@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev,
 linux-rtc@vger.kernel.org, Icenowy Zheng <uwu@icenowy.me>,
 Han Gao <rabenda.cn@gmail.com>
Subject: Re: [PATCH v2 08/17] clk: sunxi-ng: mp: set the update bit when changing the
 rate
Date: Thu, 10 Dec 2026 20:40:28 +0100
Message-ID: <ciz2BJlESMKw51dH9QHMMw@gmail.com>
In-Reply-To: <20261208-v861-v2-8-5f227d05c20a@iscas.ac.cn>
References: <20261208-v861-v2-0-5f227d05c20a@iscas.ac.cn>
 <20261208-v861-v2-8-5f227d05c20a@iscas.ac.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_114033_296924_3E82E12A 
X-CRM114-Status: GOOD (  15.04  )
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
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FORGED_GMAIL_RCVD,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Dne ponedeljek, 7. december 2026 ob 17:09:47 Srednjeevropski standardni =C4=
=8Das je Han Gao via B4 Relay napisal(a):
> From: Han Gao <gaohan@iscas.ac.cn>
>=20
> Like the divider and mux clocks, an MP clock with CCU_FEATURE_UPDATE_BIT
> needs the update bit set for new divider values to take effect. Set it
> in ccu_mp_set_rate() as well.
>=20
> Signed-off-by: Han Gao <gaohan@iscas.ac.cn>

Acked-by: Jernej Skrabec <jernej.skrabec@gmail.com>

Best regards,
Jernej

> ---
>  drivers/clk/sunxi-ng/ccu_mp.c | 2 ++
>  1 file changed, 2 insertions(+)
>=20
> diff --git a/drivers/clk/sunxi-ng/ccu_mp.c b/drivers/clk/sunxi-ng/ccu_mp.c
> index 7cdb0eedc69b..e1407e439889 100644
> --- a/drivers/clk/sunxi-ng/ccu_mp.c
> +++ b/drivers/clk/sunxi-ng/ccu_mp.c
> @@ -243,6 +243,8 @@ static int ccu_mp_set_rate(struct clk_hw *hw, unsigne=
d long rate,
>  		reg |=3D ilog2(p) << cmp->p.shift;
>  	else
>  		reg |=3D (p - cmp->p.offset) << cmp->p.shift;
> +	if (cmp->common.features & CCU_FEATURE_UPDATE_BIT)
> +		reg |=3D CCU_SUNXI_UPDATE_BIT;
> =20
>  	writel(reg, cmp->common.base + cmp->common.reg);
> =20
>=20
>=20






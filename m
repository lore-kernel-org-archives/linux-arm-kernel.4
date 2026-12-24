Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05F92606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 24 Dec 2026 03:45:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mHeHtPyL;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zyT09D/P
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:In-Reply-To:References:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=gMPTCkAy+JIBypDS3tWrNmTMHzjGs6JW1YUy1VG2zs0=; b=mHeHtPyLEkFr2y7LMC5BqkexjU
	13sK/ZpBUjAXaG4eUEml95lxc796p9BR38bbp0ltR7DXZV2FQiEFRQMd3aoMA1fdmB9ykYSV7EI+n
	9h2ZBMiqYSDUq0v5pDibHJnlpNSmYGBiSjqqpe0k4cTW7jCxD0Q/xuyuhf+KwxvouP1oYRjjuCB2a
	PaYxaXeahfkM6ZH6E/UE/INVwXITJVmfQJ5FJ2JuIOwuAN4ynFQGzwN6A2GXFvLWs92Zj7ThQgtNg
	0vWofiVAnb1+GxUa1DfLeVnmxZQM4v4HxLgFgjPeOPp9yVwXcTWomyK8Ea1R9z1er9uYFsAvZ2udr
	tInDd7hQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgZm0-0000000EONh-3w5b;
	Thu, 24 Dec 2026 03:45:48 +0000
Received: from mail-ed1-x535.google.com ([2a00:1450:4864:20::535])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgZlt-0000000EOLs-1xIx
	for linux-arm-kernel@lists.infradead.org;
	Thu, 24 Dec 2026 03:45:44 +0000
Received: by mail-ed1-x535.google.com with SMTP id 4fb4d7f45d1cf-6d0207e1610so464828a12.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 23 Dec 2026 19:45:39 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798083938; cv=none;
        d=google.com; s=arc-20260327;
        b=Ugzb3nybWZ0R5xEXhd2An/Fc/KFhYGoLBwKM7EABdTnupg4TkSGUYaUjTZjAttM24n
         0dSKig7JEJGhxiZGuQ6fK7YqrLrVYyX3GxE14O1XH7DhQsHsKSQDleIZYIPY4eqt+J5I
         k+iH+xvf6v7JYNnsbjx7MRBuNNMbscz1eKNPHkhfSZfn2xygpMHN3iG8AxEBYtERmcO8
         TCa2wi7Je03x38Vgonv0h+XQzJMqwVeotgVowSQly8Dx3z+KKXQzjmW4fVrl6tphrf/F
         avhmluijqxMR3cERTcUzLIXOOHF5YHRNioR4v1JYLm2TWkf8KQlh7IqQvTrC4TH4OxN3
         aY1Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=gMPTCkAy+JIBypDS3tWrNmTMHzjGs6JW1YUy1VG2zs0=;
        fh=Gyf2KdKptWny0eL0iWyqgO4pmcUXC8keiVYiriuDl84=;
        b=LNTfDkErzs/GZQG63q26EmK1YHYC5Q6DKj8Hq4T7NL8YyAHNvOxcCopsoFToc714Iv
         JjmKQot6/UkNdk2iOMB1EbDbBmYIBL7ZNSkkWrZMRqA4JAchW/eeMA9w3CEnsZkZEw+I
         hHzPeq8Vp3wnJf4V3Aciaq8ZVSF3hLeUNdmsC0DLQXULL74DW/n5rFNCTIiB3I/XJIyn
         5xwy0rZ7Z7qC3b4t4A3akWPdfWLrnM3OB4o8LvzWl88rnB2ubNR+J3tyKvrUoG6yRfih
         wTvhXg22d1Wd5NlJqoM+QO1eF/WAjXeVwsgHEZgoq5PjCX7Jmg0ouDT/C7o7L8H9/KTM
         c9QA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798083938; x=1798688738; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gMPTCkAy+JIBypDS3tWrNmTMHzjGs6JW1YUy1VG2zs0=;
        b=zyT09D/PM/xOQkSHHONaaP1bvGnuvc65PJxLEGCysPpg7dPoi5SOUC+RPm8SVd3tC/
         vC8C3g4+cNgIb+C0mNm3Voev1iNFypndzWsDSgwvwi/nEGGfORuSVe2/CCTZ2M+urTCi
         AQO3WTLqCG0d4I85SDcRF0FokxZAG4HxAfAd8LJasfR6XnUmd5EecO6cr62/LZ6llt0L
         SFWMN2gpLqFGjWyubXrjqpBybnoFXTXttetrX0GQ09CRS77Kd763N+ckgZdN/Juebjr5
         s+J0ZGQr+OaQS4ue4bGu39JY/D+as+FgQRDDUUOJGsfyo+kA5N35Ewpd/UpqUBC8fxHq
         aGqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798083938; x=1798688738;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=gMPTCkAy+JIBypDS3tWrNmTMHzjGs6JW1YUy1VG2zs0=;
        b=JK0MqwBAmjFbuORqBb4JsaDz9l9qpFuhJsmMU1waqcT6ASg+mchniUNhqWFYi0B3KE
         TE2c+gbIR0xuHXMiuVABZOyRscYeLATAxwOGC2ndDEDJpODP40gLNfO61XPMivKHsjvk
         6lh+06bi0woQcqLRpEkoTe5hgjvvHs9tc29Zlw2A3h3m8aJPXnVBBmhawSASCYZRC0Ge
         n8cV8RgPHGonpnIb6vRKhk02PAYt05AIB0cYA5X+WxpQcdTdxMgdqhZ5MT3/7bbsa1Iz
         DOteSzydPkbAd+9ELFOdBOkeD6vopBiTloA2wyj++XApZBkHW+z9Z8aVbKbDTKqQ39iG
         gaIQ==
X-Forwarded-Encrypted: i=1; AL+hErGar38waZDKAgeXsXBB+zDV3ylzUxImOci7/mYJr+94MTBVws4LCcV9WvgPck7P8kLf+W/2rcXLxtCBH5KH6mP7@lists.infradead.org
X-Gm-Message-State: AB4q+uGhYeLLN3FjlHx9q5eT4D+XgYK0fZbmjzOOFIVI1gr/AbnNydTS
	zQiYHBz0JvLjqFLiOSGreYYx9acNTKQg1jSHRmU7sYqtQwmYIJ35ZF6gOemj0DlbaunrSe9bSUN
	2NaKZ0njc2ygkIq1yk+HcvHubPVH2pDc=
X-Gm-Gg: AZFdTZeDnnso1KCNAW3zXODrt5fNX4Wpyj/qwnW1LyA1Pl8beZB6gmMaQBVHLJ7dkTA
	itzHP21ChOKYdCCzofuclZPsQEpvwr327x+KWeUBJ3iHsnF7L7mD0MBQJwo1YbuYQ3yCw7MBe1u
	Gz6Y9v93ZgVxMwz6sGy+BWtWRKGbiD2SVp+uRc5xfoiW+mCBxanNotSYxkGJm3BEDrQUCv5Ik1m
	GTDfgpcFxZvAfRErPP8F6bgcZ4eT5ZfktvYG2GOUUxdD14v3wT130RLfltRSsLx4RMGrjGlk/Qe
	wVp/4v8M4Sm01KupO/Vao4fOP3k/QZq9cQ9RInbiAwYmzpFjEms9m7TBpAQET6IQ7u/MUg/iYhO
	Lp+5nzhmlmaK0C07T7KDN5+V1Il0Bq3Vto7ZDmCQFPC+0NdPIDfYJqjk7khCPZSVOB1YvYdVRvI
	YKEVBL9kzq3xiNwspLNQ==
X-Received: by 2002:a05:6402:c4c1:20b0:6b7:c8fb:53cc with SMTP id
 4fb4d7f45d1cf-6d2fcc6013bmr4811301a12.1.1798083937951; Wed, 23 Dec 2026
 19:45:37 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261204-dcphy-rx-v1-v9-0-fad1cfe7f536@gmail.com>
 <20261204-dcphy-rx-v1-v9-8-fad1cfe7f536@gmail.com> <ayv7V6zJ4fMbToWq@debian>
In-Reply-To: <ayv7V6zJ4fMbToWq@debian>
From: =?UTF-8?B?5qWK5pm65oiQ?= <jason98166@gmail.com>
Date: Thu, 24 Dec 2026 11:45:25 +0800
X-Gm-Features: Aa3M54rurr894B-XTDe9dPlPauAj21FPcUa5FlveJyt_JWgwAXdMZgw5oZNwJr4
Message-ID: <CAPwA33+ejvFMgDmzwk3+4hZELTry6SxqTePT=4GWQeYn_if15g@mail.gmail.com>
Subject: Re: [PATCH v9 08/10] phy: rockchip-samsung-dcphy: Support the new
 phy-type and direction binding
To: Manivannan Sadhasivam <mani@kernel.org>
Cc: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Heiko Stuebner <heiko@sntech.de>, Guochun Huang <hero.huang@rock-chips.com>, 
	Philipp Zabel <p.zabel@pengutronix.de>, Michael Riesch <michael.riesch@collabora.com>, 
	Sebastian Reichel <sebastian.reichel@collabora.com>, 
	"Bryan O'Donoghue" <bryan.odonoghue@linaro.org>, Quentin Schulz <quentin.schulz@cherry.de>, 
	linux-phy@lists.infradead.org, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_194541_545349_7E5F9258 
X-CRM114-Status: GOOD (  10.62  )
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-3.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Mani,

On Wed, Dec 23, 2026 at 10:18:52PM +0530, Manivannan Sadhasivam wrote:
> > + bool legacy_mismatch;
>
> How about 'type_mismatch' or something more descriptive?

The design comes from the v5 discussion [1]: phy-type defaults to D-PHY
so that the existing DTS do not need any change.

This is also what leads to the mismatch case: a new DTS that uses the
PHY_TYPE_CPHY cell without setting phy-type.

I would prefer to keep "legacy" in the name, so that anyone reading
only the driver can tell the mismatch comes from mixing the old and
new forms, and switch to the new form by setting phy-type and the
direction.

How about legacy_type_mismatch? It keeps both meanings: the mismatch
comes from the old cell, and it is a type mismatch.

[1] https://lore.kernel.org/r/94d47cab-10c6-4ec3-84a0-3bddc9d67f5f@collabora.com

Thanks,
Jason


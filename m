Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 917FA606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 28 Dec 2026 05:48:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0Wqu1zrG;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L6fyfvCz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:In-Reply-To:References:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=qnaYJ2/WVzd8uE9V7pkaiB4PZrgFM++x5SGkOiWx0+8=; b=0Wqu1zrGYfGUo5mkix44jxgw7n
	o+6fNJRQb8Jnx1ZSwEAowTg2APOK75daMMbqWHU2qoAIEmMp0TIUZhhJBnrCJ9OK+I0wOyd3VkdQA
	K634o24xaEXK1uczbC0YwyNTGG2Lkho8txjtrINLPezhDVDVYl/2s1e+SRSBpssqYSHPV1baH5L8X
	cja9OTOsyHcZR8mLR6KAZT9fD0iIfvyAbgFgxSaAuTgBsfyM8u8po5gH7lYvrDYtl5RTsmmvjNMMN
	MSCY1StgJ6PJl1bfpa9qi0ypHwl3mDaAYIfYFEsoaevL0vRsmegzUGf3f6mfyiCd9ofNBKZtpOPzf
	E9JhU/3Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi3bF-00000001e2c-0Adr;
	Mon, 28 Dec 2026 05:48:49 +0000
Received: from mail-pg1-x535.google.com ([2607:f8b0:4864:20::535])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi3bC-00000001e1u-1fTB
	for linux-arm-kernel@lists.infradead.org;
	Mon, 28 Dec 2026 05:48:47 +0000
Received: by mail-pg1-x535.google.com with SMTP id 41be03b00d2f7-ce48c455f41so232379a12.2
        for <linux-arm-kernel@lists.infradead.org>; Sun, 27 Dec 2026 21:48:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798436925; cv=none;
        d=google.com; s=arc-20260327;
        b=a+TBTj8SovKSdHmj0dlpozhSeDpRyQYS4y4GfmKMaA8dR6YXooejK5aHx+eXxFaDWa
         r/+89j1ddt/Jp3HEn6c90jEKMnPlcZ8pEj4K6/VEHCLDAPnbj+ng9YGY7TQKgqCp+64Y
         ObR4VdgPSVE8O7huW90R+zYvwh+n/5mONtGbNe5wnyUKZnRC2IOUzNiHPWSybNNUhYzo
         gTD6iiiD2jDXE2OQxHMT+BhI8mUSvboHRXSEzlGOK/QzdhehSbbgAcwRKbR8rAqLe+v9
         k6UgAMAVZgL9VQT3zmJODvAaPZIL0QkBvK22jtAshEtfMItSomnaa9cRjcxAslKQ8MZ9
         yFig==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=qnaYJ2/WVzd8uE9V7pkaiB4PZrgFM++x5SGkOiWx0+8=;
        fh=T4I9HaosTl+ESV8mN0oUMDx3L8rYE37R0apKEzCPDSM=;
        b=n0ckKSRy553BpA7BkkbHGp1xiBpJjFoloMdRxVgICDxNkBzSpVrw2xgZtYYGQhgsLZ
         X9kuiF9InglSK74VnyIP6XddPfHH3d5LMhRcKAVhMvm1rv5+JM23omjAOvg3rd6wvekt
         jWsjhBhAJxbB9pk6ogqNth6RosVJApcy+fPjycMUAKuNjA/H5mPH0gUOYKLxjth6vm2C
         t+C9ZMpCmjswFHoMpo6YkxXtGc8uqF+w6S7H4fmTEbh6oAVNx/bYCgUdi+QqOdskeny1
         C5tSjdRWQHLk2HZf5q7sV8nMe+8gt5xlleJ66G7hNY6BfmoPHpo4xp6rOTQsWxaJ+8fn
         ZbpQ==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798436925; x=1799041725; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qnaYJ2/WVzd8uE9V7pkaiB4PZrgFM++x5SGkOiWx0+8=;
        b=L6fyfvCzzW9sfw1DGku3pjbF9HLmtjwM02Q33OBHL1b3lnD9kTF+img1TgBFMSgdpF
         4CGev2ykmp/kyBXCMlahGgJtKH0lB61J1D6nlf3sepQvqba9bAdVEJi/ZlQWLJAI+gZw
         Vo2Wk53vUauePxobSTJ8zjJp29gSlMmO4sneB8H3LpjQtK1eIe+q4yb+HlNs8BrU+qUu
         eo+3s5wg6QyuvdT/xz/71hPRyml7FZo606noz7SJpZjeAynC8M95RsYXXhS7HyPnfxTr
         lOZqTMhvvTuiMv9I/ekm2fv7VapepgwY49JPXShTxK3agistZw7hCgDemIapA9fcLKBF
         o1Xw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798436925; x=1799041725;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=qnaYJ2/WVzd8uE9V7pkaiB4PZrgFM++x5SGkOiWx0+8=;
        b=C0T0rDNlK88GWjDHi/ADTbfLS8k/P13A5ByoPzGbzfJ7J2mFisCVuqXj7j5e2SLNNd
         KJc5zBImMP3TKs2QR9keja4AvJUc5pG4b4MD0FurHZktg2GepfzgMRclMDmxzeO3q1OE
         ztwvZU4ZXLc04BOmH7lSU+tWSm296A/yILk5KhuVaHngYlvDcQGBCna8yttSFHAl3kIp
         +JwJ8OA+JsJh7a0t9/J3UDdrg+j+FFNAwojp8p9ZEz9iqIxAD1py2U5TxCwqf6h1nVKZ
         VCE3cBzWiCiVWxZQrJJqb4iVf+LhMh8pICwxzSgi8+mUfiWeoOrFoqSWU6+ZecUDB7GW
         tYdw==
X-Forwarded-Encrypted: i=1; AL+hErGxBukgl/6qsEsArrlQP+H/wSSW11qpKkhWd2bz0AgE9vzBVysxkJzzzGmmc4Z6Knaj68qBC2JjjVg44Z94uDKE@lists.infradead.org
X-Gm-Message-State: AB4q+uHlygfIHF+bmzpcWM6MFIKqbYUMFzCQ55AXxS2SlyABHaPDblW7
	+uDL9stdBK1S8Nu3I3KCpvAAW0hDSw1VSVImeWbX5owaSoxeapyQm4eSgxRXOjWvKKYpldmjkw1
	Fjhf6LLBZvygPzkh3wcuWDzE9zgTJHAc=
X-Gm-Gg: AZFdTZcWEqlmedmDNstXyqaLzWR23H1jIsCdGAV+eYQMtR/LA3Ue27OO/UvEnW3eMF4
	P1kLbRK6jHfYnREfgl3n3t42r/0FEdfOGja3Po8g6NhvPWLj2Rmt9oNC3kY+dW2CH31Lxs5z0Qr
	1chAQlt1KBWxkD9xhsIbW6O5Pv1umhB2dMNWY97F230kiInrFrQdy9FcoQr3EIkmaprn0fMjRfO
	pPKa3eP6+q372q3b0NCGEAlVYgyDPGm/bmvsfaIOpqHn01L2UYyZ6Ij+824fEhYn2oG5GpG+S3v
	I9wdlncniG0XTLi4HVw9AKCK9tH8uGXSl7ITcYJHNYZx9xk4qpz+aofbSQ+ORXTx4XWY+Rgjo8R
	QO89Bw4geVYvyqft2BcnAUlRXWVOXyNZmAc4UejdySxWR3zX296eXpn/8V8ngkzhgTFhIU8Tlit
	cmmo20fnQ6aPpILn31QYcotMm4YxFUudUJXIpB0ZYMAHbMwUiSbX02YNOG4YK4/OY30TOXYg==
X-Received: by 2002:a05:6a21:8b07:b0:414:98ed:1100 with SMTP id
 adf61e73a8af0-430e02b1723mr17648466637.57.1798436924817; Sun, 27 Dec 2026
 21:48:44 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261223125105.4862-1-phucduc.bui@gmail.com> <20261223125105.4862-4-phucduc.bui@gmail.com>
 <ugA7Qp3ZSuC6Bf6l732XkA@sntech.de>
In-Reply-To: <ugA7Qp3ZSuC6Bf6l732XkA@sntech.de>
From: Bui Duc Phuc <phucduc.bui@gmail.com>
Date: Mon, 28 Dec 2026 12:48:32 +0700
X-Gm-Features: Aa3M54o6-fHuoNrsVXbCukiuFeNl3R2damnSxpaYbVwUXflbbu3Zh4zCBLrjR-Q
Message-ID: <CAABR9nF902E8e=8JhiAHPNKW94P5TG0ZH2_NnXEULpPFUXj0qw@mail.gmail.com>
Subject: Re: [PATCH v2 3/3] ASoC: rockchip: rockchip_i2s: Let runtime PM
 control hclk
To: Heiko Stuebner <heiko@sntech.de>
Cc: Mark Brown <broonie@kernel.org>, linux-rockchip@lists.infradead.org, 
	Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
	Sugar Zhang <sugar.zhang@rock-chips.com>, 
	Sebastian Reichel <sebastian.reichel@collabora.com>, cassiogabrielcontato@gmail.com, 
	linux-sound@vger.kernel.org, linux-arm-kernel@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261227_214846_463502_A2009737 
X-CRM114-Status: GOOD (  13.99  )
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
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Heiko,

Thank you for your review.

>
> I assume this was tested to hardware, just to make sure there is no
> behaviour change?
>

As noted in the cover letter, this is only compile-tested so far. I only have
an rk3576 board, so I haven't been able to test it on hardware yet.
If anyone with a board supported by this driver (e.g. px30, rk3036, rk3288
, rk3399, rk3588, rv1126) could test this, that would be great.

> > +     ret = clk_prepare_enable(i2s->hclk);
> > +     if (ret) {
> > +             dev_err(i2s->dev, "hclk enable failed %d\n", ret);
> > +             return ret;
> > +     }
>
> please add a blank line between the clk_prepare_enable calls

Thanks, I'll add the blank line between the clk_prepare_enable() calls.

Best regards,
Phuc


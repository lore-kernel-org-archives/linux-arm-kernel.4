Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B59B7606A322
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 07:08:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2W3rOhEn;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=IXWsai46
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=9vM9mKLSUrYAJKt9WhQBH7RnUOPSMuuzLzJ1fZIHnjQ=; b=2W3rOhEndQRfW/5xvTFx17toSd
	u0Tax28aOrkzl82wMxux9PH/zrE7po2DpD0y2kEYKTopr/Z4PEneFFQltyILgi+JW+rRXDo3VxJLL
	jgzQ1hECfpJetfedmY7+yCfhKN5HxMbrFXuq4dx8mMPxe8fOVeYoMDxhv5npRE7X1rtiZYJeIS8ji
	Edno3lpGovhg8fniZUGs0/LvguIflReeTjy/g/mZI2rLanY8U80/nm8fSwJ7LzlS/CCDsyQVw9fnT
	kSAJv9m3o538TbwXvaB2H0FPZIh2hnXlAkvniF0Ji3DTIhlW8qnAxXvYSwX2Tjk67CeZplYN/K4nx
	y0euAKRA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYeRj-0000000AUBR-0fpQ;
	Wed, 02 Dec 2026 07:08:07 +0000
Received: from mail-dl1-x122b.google.com ([2607:f8b0:4864:20::122b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYeRg-0000000AUAt-42nS
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 07:08:06 +0000
Received: by mail-dl1-x122b.google.com with SMTP id a92af1059eb24-1b5bbedcdbeso2688564c88.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 23:08:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796195284; x=1796800084; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9vM9mKLSUrYAJKt9WhQBH7RnUOPSMuuzLzJ1fZIHnjQ=;
        b=IXWsai465qFc5ubzi5AMxNnbXUgbiFXrLWsuiTz1FRHCtKAGptXBC81QjMJl+ei918
         5wMPQASUZ0eJ84VADd3KLhVh0e2f1LenfssFz7qVz4yT5ISuLNE38IVS18Uei4fzvL6e
         7Ve7hb99ZB+YvLp8JlXoyqqLu70fKESRkUhb2ZFAKSuD6bfGKvxSViZOhjd1wWYaTajD
         otE/MHrkBrjy+MD+V4cWeB56BP/vP//C5nvP0b4N0B9U5AB5EfBRFffjW7b9AoICyntP
         N4zep1xnRzzxgbBP3W2Na9yz2gNEqgea5IM1LDm+GahME1MIz8OM007SyBXWfilykbHH
         eZ/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796195284; x=1796800084;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9vM9mKLSUrYAJKt9WhQBH7RnUOPSMuuzLzJ1fZIHnjQ=;
        b=0K48jlGHJwF9mJwt4cfNSKK44qz54J3BiP2Bg923wxphZ4vK1EMDIVf0ISv+j7rRGw
         yUjnYt0XAtPHrjcJ+zj44LPvfg+EKFCLXWOrgX6yTcm4NPp8q4KugUbLf06Go1Qrqhj3
         jEqmt7ncLAmC4HarHAQRDIPkz9evh1xchCx3Xs7CFQaafpd35w2JME9Td7I8olzdL+ea
         ew//RtNuq8ku0vhH+aPpzFOK6LF0knco1uQxBB4VZPS8j+8sznxVHwQJVeXasystc9ME
         LWXPbMES/lRWOCWrm5Qg0VwCJ/CPWbKD4d3waLypP8+T9/xezk0G3YS9CtI9qnXxDgGH
         FFcA==
X-Forwarded-Encrypted: i=1; AL+hErEP3EOcETE+rSgVYwGW0sUz360ORycJwcA8bRtIiGmKHRtTjEdqIBv2JsQd7I1FeZQXlkElbnuHvuwMFfCyPPMG@lists.infradead.org
X-Gm-Message-State: APuU4Z+toKqtcgR06xTddaKerlfgEvgWOmOQJxrQ3eFhTXJXvU+Co93w
	u5RwQ9bv5FG+UvwRtBhWzUvM73RqYN5jglA1vONxrIil6GddBgmzv5YU00Sgiskl4ic=
X-Gm-Gg: AZFdTZdMBQtYN51l0UX6vGddwEdKKAkB4ZkXKf6oc6kGRluQSLyClFXFB4jUTVGLdRU
	iapVzmQdw6u+Ls7tcWZCQ47CHXXTnekehUlVS6ElWOLfrKkkitkg7NRo1/bxnlxT0B2rBPDBHq5
	jvWCNFIrk+Iuf1x6m8V7gXy7Yy1q6wIJaQ6axwqqeGVS2oouJ39zK3+mYgsfV0tia/rSXySbktB
	PVtjRMjSkHmBAVOu6TXJK0NBnEqhox++Q4tq+MBshnB+oSUfZz0E8/3rDcjEWY3F8U3OuIBAPEU
	9WKTtbStvO5a9jn6SXjLRTfBu1MyTnYC8CbOmTdmgp/azQLO/600nXh+Rn4D9E20u0y/WcwM0hK
	WKCHP1ll3R7iltqHgA1Q7LSfIKlaHOcrHznPST6H/meqZckI9IrQgi4HMd1ScMTwogei/Gax5o9
	D10IqvpCHFoT2c2xQ78rPlumDboOjfr13+6LXgQRpqxzFC7T0ujPK1WtvUwk80rtDGDQ8AMtuq/
	Uv+tPKaaJggoXafcdXZ9JuI97esNhUTLqje43evU546c5nfqyya0DRNXCQpnuy3CUJayXj21Fwc
	YD731+rXDD8gNmKhSIa0dyCurECBG8WNQWzpV4EpxlaV5sqz+w==
X-Received: by 2002:a05:701b:240b:b0:1b5:c45e:5e70 with SMTP id a92af1059eb24-1b5c45e5e75mr1846294c88.22.1796195283313;
        Tue, 01 Dec 2026 23:08:03 -0800 (PST)
Received: from localhost ([122.172.83.31])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b556847fdasm100850161c88.13.2026.12.01.23.08.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 23:08:02 -0800 (PST)
Date: Wed, 2 Dec 2026 12:37:59 +0530
From: Viresh Kumar <viresh.kumar@linaro.org>
To: Tian Xuechen <202300460064@mail.sdu.edu.cn>
Cc: vireshk@kernel.org, linusw@kernel.org,
	linux-arm-kernel@lists.infradead.org, soc@lists.linux.dev,
	linux-gpio@vger.kernel.org
Subject: Re: [PATCH] pinctrl: spear: plgpio: Unprepare the clock on probe
 failure
Message-ID: <aw_Dzwm11Pd-7uwY@vireshk-B250M-D3H>
References: <20261201132243.3299893-1-202300460064@mail.sdu.edu.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261201132243.3299893-1-202300460064@mail.sdu.edu.cn>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_230805_018534_0B35CF79 
X-CRM114-Status: GOOD (  10.58  )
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
X-Spam-Status: No, score=-10.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 01-12-26, 21:22, Tian Xuechen wrote:
> plgpio_probe() prepares the clock before allocating the parent IRQ
> array. If the allocation fails, probe returns -ENOMEM without undoing
> a successful clk_prepare().
> 
> Set ret to -ENOMEM and use the existing unprepare_clk path so that
> the clock preparation is balanced and the allocation error is
> returned.
> 
> Fixes: face7c04b030 ("pinctrl: spear/plgpio: Pass irqchip when adding gpiochip")
> Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>

Acked-by: Viresh Kumar <viresh.kumar@linaro.org>

-- 
viresh


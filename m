Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 329AC606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 14:10:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=M7oWOtTc;
	dkim=pass (1024-bit key) header.d=thingy.jp header.i=@thingy.jp header.a=rsa-sha256 header.s=google header.b=JfP6NUF0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:In-Reply-To:References:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=1B4MZfe3LGsiEfcHkq0OSrELW2JjDUixAoWlAI2fkHM=; b=M7oWOtTcNRu5g6mxaR5VFcS0p1
	FgnjHNtkryanlyhOPtpziQKRF21mxSVhOx0whyYZA0UOZrGwXUq586Lo2pcZRqtskgZFRh88IBzvF
	mHyzJI0l6dT665Ngnl2gQwae7Ud2y7yabRYavSo9VxLdmIxl5ZkBIfyyXQRwqPOCHRJM2lUKLJq9Y
	GgxXV6d4wuC4m2sEVZdFvn5RhF2sgx43GjGuzZyZy5ISeeO11YUe0tNM2HfjS423bGpTla28mzgKe
	eIfrOOk3HpscIOFSDkvu6oUDDjrL+HsKwtrkRK2JQEm6vursz59uWRffRqgKEFdEWehGK+EwdQY/Z
	jsM11JTQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc1Jt-00000000vFR-1HJz;
	Fri, 11 Dec 2026 14:09:57 +0000
Received: from mail-dl1-x1233.google.com ([2607:f8b0:4864:20::1233])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc1Jr-00000000vEo-0kkP
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 14:09:56 +0000
Received: by mail-dl1-x1233.google.com with SMTP id a92af1059eb24-170135e43c7so2331415c88.0
        for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 06:09:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796998194; cv=none;
        d=google.com; s=arc-20260327;
        b=R2PvKSk1d6mW/6UI/As/Of1zYjJTx5H5n7rnzZMa88WxKXC6oxUZv9/IjgWkMP3Uxo
         185N4ILQok3cFdbf2LT20Dd3GGZDrkkDc4ClrbUZYkrLgNi7VQiiDdJ0eUcKq/E8GL7N
         bP4rI8Q4KeOR8sj09gvn0g5X8qY4luhlifVSg0ElDF+ppV0VY+Xx4F9CQ/dKrYKqG4mT
         PaOmIJeAzLlmoY0zKFOTVIxe6mXeaycPWQl8SlH8JnehkbWPNmqvhkPmbmJxYXqRdwU2
         KTloupuUpg12y8Iq/8K2d1lDK2iyYQBGbSRoUo3tHqvbpvfP3GaLMzSugaJmKsvy/CwN
         PuCA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=1B4MZfe3LGsiEfcHkq0OSrELW2JjDUixAoWlAI2fkHM=;
        fh=52pBB08GCwleHe4X1hkWndHS8iHyQkfhk4SpCdFGPIE=;
        b=C/iKWRd5mgLzGHIVzfidm5y5xWpjvvW6wuGSirxAF1DQ1QhSeGs38AYP5s2kjF2fzW
         9TRKfsSrwQHRsk6JbkUk7Ix2a5b4Eg83zgO5aJY8QTVaG8oasa0550RoooyNzFRXnXJo
         Qq7pqPf9bCB5yHyTsw2tx55Oja2RNROM1ObnumIcr6Qzu/cjDvjy0JYl9W2gCI408Q1t
         G8l6dvJdp7kSncA2YkXHIGmBtyiwMKb3BC/0AnSCwF+B9cu7SwYoAh7usfh9DoJ1e1Kd
         1mOrpf5D2p6wqZ5QU5Qv9UyoW82a16PIDAlpCGWGZppAb2ZoIhQxC51fSGz30OoJ/26T
         /Gxw==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=thingy.jp; s=google; t=1796998194; x=1797602994; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1B4MZfe3LGsiEfcHkq0OSrELW2JjDUixAoWlAI2fkHM=;
        b=JfP6NUF0j/HUzimRou6DpR6dSq6VEIcwlKe2CFNs6X3RxLK5CWwOjzqT2ghUQUamgL
         B96dMPUUqCMHleRtPlHex3fi3x8+jyi3wnHleOyycxEV2vD8dTRj7pX6I6W05T8/y9fG
         QhloBt0VKD7AVGMKSvQUXtCpT+i4ypluJIhTo=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796998194; x=1797602994;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=1B4MZfe3LGsiEfcHkq0OSrELW2JjDUixAoWlAI2fkHM=;
        b=ci73yDlIPnU+PSU9iE3pBhPnULNtCwvn/Hlby51O7vD6X0xp0s0Lj8gPDOTKyWDAAl
         UaoMVz+LjQScYnLOS0p38/fYn5CBPTqS2uve/CUwRa24egxPRVea9ZvT2Vp4E7FVwRGk
         ZlIKbjv/z00d+AT4kCePDfvEKEvEuRxsx/5tm1ZA+R9c7t9MZdk15JT6bJ5pxt4wwKEg
         SZIgyw8NVoW4gR1yjagKUlQGXEuX7zgohOtyaQ1n+7/Mk4CrW05zATyOxGg9xt2YzTh3
         Zf5UKiAKrZXxobt2OtyB0XCNWS4tEJ811xqfMV2HW/np9UqLY6lM5+ENLnPyyhUg+hCC
         QLyg==
X-Forwarded-Encrypted: i=1; AL+hErG/qzjOct8U3CKdn1SjsM74Ewwy8I+zVMpDwkboNX6+/zYlWgd2ZIg+3UMBHV4f/PHBlTUigArqRFFETIdYuCpI@lists.infradead.org
X-Gm-Message-State: APuU4Z+CLMOezrqIgXPBcxAF1jnecdqG3wt3hHrmXyuZQhno0zQQm1Pw
	8OXZbSp4HTgfF3BPsq1w3KDYDVTPMW8Gh5PP90+ICzerYH/Yo+MFw68YsyKrmifbIm7ZqEyQbVn
	JqCGFFhnJn1TtAPKVbDwUjoRp0aWzFPVgcc6myySYEA==
X-Gm-Gg: AZFdTZfxLQgGEdi7CY1eZVrEth7YouOchulCjBgRyIigUUAbtgdArFt9Kxr/zJSTz31
	cWo/0xNx9PgfyXrMVHRdUyZ5NTcnDMXat0YoD1S2H+GOVUfbf7cHdbwQbk/0IT6x67wcUl48nyp
	Go0jA2jyzuqNPMmjIDtG3TNfG0FUtn02IXNZ3WsGI2srfmYkVKy+tVMmmAXf/NCU17rN6bdMyfl
	T64hq3ExayZ6IsISchTcrbCv3Rk9xIrn2CtTG8hjNLp9QRBgZj/G0lO9m72K7Hwngc3XQ7gVmzB
	XYc/s6Y0dgz92FeMbdVAatfoC5uiP4dtcuKsNoV0ieNwZZL8SejuPLYsURj22P3RwATdIV0sY4n
	RvwHAcYPj1E412X/dH313VyOxPANJm3mRZ2YCRkNgpUER72/gP04i56QXjtZ+zq3qXtwOTSOke2
	86GolP
X-Received: by 2002:a05:7022:1703:b0:1a7:216d:157c with SMTP id
 a92af1059eb24-1b614f23791mr2540825c88.34.1796998193967; Fri, 11 Dec 2026
 06:09:53 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261211135837.1216279-1-angelo.compagnucci@gmail.com>
In-Reply-To: <20261211135837.1216279-1-angelo.compagnucci@gmail.com>
From: Daniel Palmer <daniel@thingy.jp>
Date: Fri, 11 Dec 2026 23:09:42 +0900
X-Gm-Features: Aa3M54rl0B_KmjLCV537AxXsrguCC1Y6OCHzzGYN0G6zX6Sh9ydrt8s3gH8jZdc
Message-ID: <CAFr9PX=bnNzVOozQofh2F2UyNAikQvizZxa=rbF088jyEY48nQ@mail.gmail.com>
Subject: Re: [PATCH v3 0/9] ARM: sigmastar: Fix DT warnings, enable in multi_v7_defconfig
To: Angelo Compagnucci <angelo.compagnucci@gmail.com>
Cc: Romain Perier <romain.perier@gmail.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
	Jerome Brunet <jbrunet+clk@baylibre.com>, Russell King <linux@armlinux.org.uk>, 
	linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
	linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_060955_441909_390A0B4C 
X-CRM114-Status: GOOD (  13.08  )
X-Spam-Score: -2.0 (--)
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

Hi Angelo,

On Fri, 11 Dec 2026 at 22:58, Angelo Compagnucci
<angelo.compagnucci@gmail.com> wrote:
>
> This is v3 of Daniel's "Sigmastar DT warnings fixing" series. v2 has
> been idle since January, so I am reposting it with the review
> addressed.

Thanks for doing this!

> I am working on the mainline support of the SigmaStar
> SSD202D boards, like the Industio Purple Pi R1.

I'm not sure what parts of the SSD202D you are using but it's (I
think) fully reverse engineered now including the DDR init so you
don't need any blobs.
Maybe we can work out the bits you need and split them out of the >700
commit monster branch I have and send them first?

Cheers,

Daniel


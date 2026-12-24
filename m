Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39BDA606A321
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 24 Dec 2026 09:44:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3JoZbTN9;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nrzZMmsr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:In-Reply-To:References:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=5B2v9P2YYvMQQQRKLPI0q2cx+y4U4v0r+SwglqmTgQA=; b=3JoZbTN92iWnotS5nhAqKHXexa
	GK9x7IWjkV5JJ2lR0dZL4frKyhZ31iOx7aUrXtTHIbg+wCmeM2zgBBljyikeYCHIBCg69Fqqh8b99
	WW5+Gi7OJBspEARgiPcNr9YDl6NAM83IxpTmtSPCBC2be1UnaKxCR4dfOBv8xevHYINwNYc/Dvkmh
	MjgAnXG9Hd3FIFWPVk79zEXh1dNr/SFHlpQYu6y/JeyOtDWf8txCGFvVv8wmKMe1drGkntA0pCQnQ
	rqlLJcJ/aQT0/zv8CO5JmVwnj6D5ffXd9axL9nsXLb2X1DmLpWzyBx4sHypUIZ3rPYnFGt6phvZ9z
	SYiQZ+RA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgfN0-0000000EouU-3p1d;
	Thu, 24 Dec 2026 09:44:22 +0000
Received: from mail-qt1-x82a.google.com ([2607:f8b0:4864:20::82a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgfMy-0000000Eot3-2Apv
	for linux-arm-kernel@lists.infradead.org;
	Thu, 24 Dec 2026 09:44:21 +0000
Received: by mail-qt1-x82a.google.com with SMTP id d75a77b69052e-5608a42a7c0so3641891cf.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 24 Dec 2026 01:44:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798105459; cv=none;
        d=google.com; s=arc-20260327;
        b=RZhaxSkpdMOQNFqI7CgJ/bFCRkWTnCl+2GYAyIxmh5hWDk/iG3PCxUKuP2D1heAesT
         ChaUoQx9/BKALyzm780g0r46lFIb+2pqAVRosxG0LPJGboxZIsaHrZ2vtpmKjH8DwK4E
         1BE/vnnDsDTl+N6ID5g8Y09zmmMco6fYp+q2UojyB6nPuIo9lVWaXbA6KGNn5NWg8yoW
         lZJn4gXDZwnSZommMXIt2OnasovhMiTt2YLJJ/JOVst0wldtvDEz7ti5WQhd96UT1vfk
         ZHODud/l2IUfW0lIyasl7mzNR6wwqu8flNohB9aTnANa7vWK3TuBRAv64HSyT8TDVEVl
         PRzw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=5B2v9P2YYvMQQQRKLPI0q2cx+y4U4v0r+SwglqmTgQA=;
        fh=UaMtewirAKQj2Vft2GCj95Zh9VQomrvS4BHSrO6/K0s=;
        b=eU+/QG7DNrJWHz601hgcw8+6mBzcQUQqeK33gAfaO+MGBnYxgtnQuKXl37HbmT9OZX
         0Ud7cDyWt2ubJ8SYa/i2bu153pyFk86aUU6YxRJfnVWA6iTVFHRNPLG59litoa6AAnEU
         oBd4tZ2NJjsjb4S2lRD4X/TfKnN6J2xuZ61b2ifF+7gnVq25h+asFxJDB0b7TPpLMCEU
         yua7YuS0//+AatgVTJN9XABAM/Zv3kczZD8UV1pjkTqeANLCGYvtsAA+sTPrQf68YDrm
         YxCaujMe3BiRDtfHlJS+G+XV1ihwrsuLss9X39Ogp0DGhBHEoPhGGdHWcT5zAVv6JS0d
         YYaw==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798105459; x=1798710259; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5B2v9P2YYvMQQQRKLPI0q2cx+y4U4v0r+SwglqmTgQA=;
        b=nrzZMmsrPNNODm3gZKibrKb0H1ChC/ZnLL8ef9QIwYzQJ9UTX0NNZHcGTG80EykWih
         x21s7DEWPrwLZl+yQzjROd4EVGRLsLNFueFhbryXXi7/2WceK0J6oaVaWJ5MYOQK9sh6
         TYtfOAE6idA7MJXWDabLb2/mTkmXlJG7xduM0y9zepo9VILkHsEjRY2zNNAwdueZNUoA
         PrAXBsr2Hs/pPA+OYCnWSAfb4HgCU3WodB6y2RjcJE/FQ/S3FTlIQ70wTVIQtBq5mAx0
         iHK8PZFOTELlLWRmXUhJXdNvgLm02LlaUlvQHI3fgdiQEX6Gq/JvQgQtnUuszxq/bQmR
         weVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798105459; x=1798710259;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=5B2v9P2YYvMQQQRKLPI0q2cx+y4U4v0r+SwglqmTgQA=;
        b=U0F6BgVK6QrBgYYcqeWvkvP4i+rL+FAw+46V+EeRZvt+rQ+TsQFx0T8D0aU8z1z15K
         5H0JtbITDZz4ZNuTh0zfHnJ/3WDebfEXlC9fR0f6sOOpjX3QH0s9lCYxDGuebGUs76Wu
         3yOOglCfL1VebBuWiOawgH9k4u0oCbVbXx0R9gErfVcZo9U4fqBIGuzPrWahMts7fydM
         xuYckmuEc52YHuENGZDtyVw2/tOX3Z+sJBjZ5/xW8PvsxFo2NatqgQo4IbCoL7ZHClIG
         Si53J71nsnSP44GlBkN+/3/334bXzFKcQk+ZguMhLgiVj2kwJAM3+nZWbpJj2S+Zamwm
         Dugg==
X-Forwarded-Encrypted: i=1; AL+hErEWjXv5IDd+KF2qjJPCWLVT9z033+9nNG2JzHoc476W2/afQmu0XepvSLVxq7XE5ehlNz4B5ucEvzag4XJD8PY+@lists.infradead.org
X-Gm-Message-State: AB4q+uGNnp5aycw++gf0mfSmWKExro5zFbr3o3IvhjjxR70EPiVPRGn8
	vKHfiy5YkuUXi4OlYdmq/iB+zx26bpygWTujZ15aPMa0LeHBGq1ZZ6swd22KDsyDoKlahlitbD7
	F7J9RKuIHIIzNxcvTBZJ6TrUz7Tlij8s=
X-Gm-Gg: AZFdTZfzY8vl0j+dQX81TajaI2NoKYE/YYFU0+Vu7pNMb0W41A4wtnWjXNDIOSSdZaq
	dJQJxLrL43Knf6D74daeeCz3U0+csEQQsWbLUeSWRTgs8kJq83q8IdWi25A5KATnj4TlvTRBZwM
	y7Op9GkkAybSjuR2c8cl6QcY2xTB7BsesvofGPNAf3dbV55IX4bTflSHO0MsleE1FBPyxwcivCv
	mAIN1fsoI/p65z0e5yOad+o7k8438u3JtIL12xq7IVtgETYzZvTh4vBnOsGhV68RizvT4h8ijIx
	Dhn5qv49qMyPQ84lBJfUe7jfyysbwG2oy/gVm2lvgMILjIEL+RTlFMbS/HeyCBanj2HK4Pp+cMT
	KNSffV8CZ8glKbHgySSf+r9oL4WLJhZ/jQJy+aqZq+YygSep0FRUYcSQ9LA==
X-Received: by 2002:a05:6214:860e:b0:921:de0b:11b1 with SMTP id
 6a1803df08f44-9249fb1b168mr174419396d6.0.1798105458991; Thu, 24 Dec 2026
 01:44:18 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261222-sc2-pinctrl-v2-0-1c5966113162@gmail.com>
 <20261222-sc2-pinctrl-v2-1-1c5966113162@gmail.com> <20261223-bazooka-mantra-61d57d5ce88e@spud>
 <CAEsGsFnOomk53qAh4h+Y7oBvnjXay-5hBZt3mmcQbpV6t3uVLg@mail.gmail.com> <5516705e-6ebf-43e8-b923-c6ddad5bba39@amlogic.com>
In-Reply-To: <5516705e-6ebf-43e8-b923-c6ddad5bba39@amlogic.com>
From: Mayank Raut <msingh2127@gmail.com>
Date: Thu, 24 Dec 2026 15:14:08 +0530
X-Gm-Features: Aa3M54qzbLWvOmVdlRsC79JBEU1BfY6Rm_DBv9c2pkguVfgRhh6cP43jhdsfi0I
Message-ID: <CAEsGsFm5Ptp-f2s3D4m2G75yqF8=W7s96ia4x4m0S5dxjM+ByQ@mail.gmail.com>
Subject: Re: [PATCH v2 1/2] dt-bindings: pinctrl: amlogic: Add SC2 peripherals
 pin controller
To: Xianwei Zhao <xianwei.zhao@amlogic.com>
Cc: Conor Dooley <conor@kernel.org>, Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Kevin Hilman <khilman@baylibre.com>, 
	Jerome Brunet <jbrunet@baylibre.com>, 
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>, Bartosz Golaszewski <brgl@kernel.org>, 
	linux-gpio@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_014420_575660_FE57CA51 
X-CRM114-Status: GOOD (  12.28  )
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

On Thu, Dec 24, 2026, Xianwei Zhao wrote:
> SC2 can reuse the existing pinctrl driver for the new architecture,
> pinctrl-amlogic-a4.c. You only need to provide the corresponding
> bindings and DTS changes to support it. There is no need to add a new
> driver. You can try it out locally.

Hi Xianwei,

Thanks, that is much better. The per-bank GPIO registers on SC2 are laid
out the same way as on S7, so I'll move SC2 to pinctrl-amlogic-a4.c,
test it on the board and drop the new driver in v3.

One question before I do: SC2 bank A only has GPIOA_14 and GPIOA_15.
They use bits 14 and 15 of the bank A GPIO registers and bits 31:24 of
PIN_MUX_E, but the driver maps the first pin of a bank to bit 0. Would
you rather have bank A described as 16 pins in the DTS, or a small
driver change so that a bank can start at a pin other than 0?

Mayank


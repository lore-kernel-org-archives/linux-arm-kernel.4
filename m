Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 512DA606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 01:18:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=AJo+MDAe;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=nMdMq7bt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=IEfg43uDqFqpoDQDLAgU4EdY1sBu+lUvAK3CgSOCoOA=; b=AJo+MDAeWqQ4u3
	dLy21Mjq2Qi4QenWIsmDApgMfgL80RqqzwbPkSzPxfAiVZMgfHLO4jqs0TtBJixVeplb0fmY/U2Mn
	E8yjhYe+KCCO+VCEkOh3gRGEA16fVvzoxG8OFq7N0yKz6ysAwbgU8MIQ17eywa5oTEbQE887c6uMa
	zrKV9zJR+vJhUYI8YlG14vaEKPEp1911UHi6+N34ZiRoIxxezArmV+fUvOdSK5FdyVrBYCOy9peaf
	ZS6HCuXXoxYuwGF9IemYsXZ9gaAeg3yskztY+6OL5j6DXsnsUQ+juwZk6UBwlawh0kNSN2LkDNQuy
	ytTXt2BXfY8CCt+ZbAtA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYYyr-00000009rTM-06l5;
	Wed, 02 Dec 2026 01:17:57 +0000
Received: from mail-pg1-x52e.google.com ([2607:f8b0:4864:20::52e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYYyo-00000009rSy-2e7d
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 01:17:56 +0000
Received: by mail-pg1-x52e.google.com with SMTP id 41be03b00d2f7-cd69954c755so8974386a12.3
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 17:17:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796174274; x=1796779074; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IEfg43uDqFqpoDQDLAgU4EdY1sBu+lUvAK3CgSOCoOA=;
        b=nMdMq7btajKPDXdtr3G0hD6cy0HMARVvsgbzZFWsgVsJjiRpIssABrNcCuoF9DS5Y+
         9+MeNmuJNQtUOTKD0bJ/J0kmyafkt1XL32QlcRCwSIkutuhd7FB/Xq8Ey6354qWhRPJf
         1/qPoP6lVjjh4FbFwWjoBVUKXq1yFNLJSF7Ms1i0mnOgSGAUzblHiJ8epSms3smUFaDb
         HeQttH5EB8puXuvewpQqNko4ymT7SDjQWbd5iSZk0xzFoLzwH/5tHdO7SrdCiTp7RqZh
         BUUHbSwDxJSuve9frPzn5YrZ4vbmDzzRVLa764ewolx8PFWu2lTymlSchW2QjkGJBofE
         0aYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796174274; x=1796779074;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IEfg43uDqFqpoDQDLAgU4EdY1sBu+lUvAK3CgSOCoOA=;
        b=Sn5ED8NbSyBCkxa2Dz5cDCMb5zZmqpJehuRrPyY62V1s2g18Wk2fuEHPUrDvGJ1wB8
         gLqa4E7ieH1Ahq/Y8pqFUXzdq3ahshT2p2Rd15XdtF3SAF8jVcyKVEIFcoOzeBuEfw1b
         iqaJ96DqbSd98A8nIkVKPPIQQHwIE2LgatwfdKOw5dBXWNBWZ8ACDHU8i6yt+TvdBx/C
         wzYVGtmVNdLxmmeNKE5A1gb3A2ZNDXwkQ0bIO90Fl09zdjiiYgWvI+ILNQq10ZN33Ebx
         8P38h07F9mooQwVyd5oLbcvavNtgqZoNL4WOxStwl5/BG1dUnX6+XuVbLk1UYy/ejTUD
         B+WA==
X-Forwarded-Encrypted: i=1; AL+hErGqCH7JZvOYP4amtJweGu58pYwSQy66rzXo0mqm2azRgh96IiQu8UXyPwLQeJ9UklyGgUCy326j99Hm43rBaJuc@lists.infradead.org
X-Gm-Message-State: APuU4Z9EScGP3F4KO3cN6bFgnYY7cVN1TchML5iU5opYqsbIRLq4r8Mi
	kS3VsPakfDku99w1dV2OcV8O9n+u4IW1BS/ORJVdmsG0/xKFYvnOIDWAQvRHq7pfWWM=
X-Gm-Gg: AZFdTZd3rHlbLat9uS5Gj6qenJ60m+b0JhEluV8baxQu+NONmLJ4lhiEboZB930FW4R
	X94je6y6FS8QWnTCHiqFDa8pZQhiSv9++TVHuOip37Yt1i7g/LLCBXq9KIwvRBwGwUT5gPW76xY
	PRwp+RYfK/oMUg5qlS+4wUjrCvDIowao0mi5KQoirl4Cn7UC5UbyW6td3BTcmiRZJXVtZprF7Sr
	0V1R7KiRiZmDUOgXQp6N2lOgR0IRvLzr3vp15doCfc0yl4eUs5wLIdcCBHtd5Yhmj++ahfG5PyL
	U9V4CByb8nbAZPP1u2Bun4U6qfqye3XskTgN5UQBu1C7unlarO3aA+iMeKDYJjrn7k1+X77rQPp
	b6+XtRmXR1STpK2J3+vl7CyBb7ebO4RnUvmCu1qxFlpJN25xHZ05PtqJN/5H5FnQZC6izwsXOg6
	KfJZFD1jNIhOxRe3oVVCizX6jkYq16VKQgVxMW6svo7svyFzYuQ+1EehCgVFSEeEXVi4AbOzcuQ
	urZZdx3QWZsgeMVmfJ18T8x30v4LkwbSYaxoJwV0Te/9ryaga+B6pPXCQlraTrfetk+zK24VLhp
	9RYj7harF6iw2o61Sy3Q0keDeYeQXGomcMDR0Qi6K/M5QUU=
X-Received: by 2002:a17:90b:1649:b0:3b1:2810:dfd6 with SMTP id 98e67ed59e1d1-3b41cb50c4fmr40056809a91.64.1796174273445;
        Tue, 01 Dec 2026 17:17:53 -0800 (PST)
Received: from localhost ([71.212.200.170])
        by smtp.gmail.com with UTF8SMTPSA id 98e67ed59e1d1-3b40578dca0sm63189207a91.2.2026.12.01.17.17.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 17:17:52 -0800 (PST)
From: Kevin Hilman <khilman@baylibre.com>
To: Aaro Koskinen <aaro.koskinen@iki.fi>, 
 Andreas Kemnade <andreas@kemnade.info>, Roger Quadros <rogerq@kernel.org>, 
 Tony Lindgren <tony@atomide.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Christopher Obbard <chris.obbard@oss.qualcomm.com>, 
 Andrew Goodbody <andrew.goodbody@linaro.org>, 
 Paul Walmsley <paul@pwsan.com>, Russell King <linux@armlinux.org.uk>, 
 Rouven Czerwinski <rouven.czerwinski@linaro.org>, 
 Ettore Chimenti <ettore.chimenti@linaro.org>
Cc: linux-omap@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 Christopher Obbard <chris.obbard@oss.qualcomm.com>
In-Reply-To: <20261102-patch-ektor5-dm8168-dts-v3-0-9bd6d1d128f2@linaro.org>
References: <20261102-patch-ektor5-dm8168-dts-v3-0-9bd6d1d128f2@linaro.org>
Subject: Re: [PATCH v3 0/9] ARM: dts: omap: dm816x: fixes and peripheral
 updates for DM8168 SoC
Message-Id: <179617427255.4194226.12120671775670671430.b4-ty@b4>
Date: Tue, 01 Dec 2026 17:17:52 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.16.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_171754_741768_2001B5AC 
X-CRM114-Status: GOOD (  10.10  )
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
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Mon, 02 Nov 2026 20:52:46 +0100, Ettore Chimenti wrote:
> This patch series collects several fixes and peripheral enhancements for TI
> DM816x SoCs and the DM8168-EVM board:
> 
> - Pinctrl: add correct pullup/down enable defines for DM816X SoCs, which
>   they appear to be inverted respect to OMAP2/3.
> - SD: explicit pullup disable in DM8168-EVM SD card pinmuxing.
> - Storage (MMC): Update MMC node settings, dropped mmc1 hwmod.
> - USB: Update MUSB node, enable multipoint mode, dropped usb-otg hwmod.
> 
> [...]

Applied, thanks!

[1/9] ARM: dts: omap: dm816x: Add specific pinctrl config defines
      commit: 91bb0a92239fae81352fcda21af4b5b6ecaa07b0
[2/9] ARM: dts: omap: dm816x: use dedicated SoC pinctrl
      commit: 8f8dd3ae72ebcb9411e720fb98b5f3e1f30219f8
[3/9] ARM: dts: omap: dm816x: Fix pinctrl range
      commit: 039631bb1d1871fac8312f78e6f5a58a82e740b5
[4/9] ARM: dts: omap: dm816x: refactor and align MMC node
      commit: d71b088dc1d3d5cff0c80a3f1a6f4b02040f0713
[5/9] ARM: OMAP2+: ti816x: Remove mmc1 hwmod
      commit: b427c226ca1cef4805df5c8c6ccc72739b292840
[6/9] ARM: dts: omap: dm816x: Update USB node
      commit: 569296291bdc0e984de8f235cdf6058687f7b17c
[7/9] ARM: OMAP2+: ti816x: Remove hwmod code for USB
      commit: cbd26c6a4ee2605a3ffbde95d250792f11a05def
[8/9] ARM: dts: omap: dm8168-evm: Correct SD card pinmux
      commit: 339bbf47e050412f82fe9e024c8f0d6d65903aa1
[9/9] ARM: dts: omap: dm8168-evm: enable MUSB multipoint support
      commit: 15b20a6e0c673491d68bc6425f58ced2bd6c5059

Best regards,
-- 
Kevin Hilman (TI) <khilman@baylibre.com>



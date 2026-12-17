Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40FBD606A320
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 04:15:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=w5/EjbRm;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OcAVZcrf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=kzwQ42nMGB0k1uBsZDkRF5jjue2xYSMtgvCOQe8hdU4=; b=w5/EjbRmfB2axX
	ADKCGjtAy9ypPYbKO8Q/tL9CS7nZ/cRaO6gVmzJH5vhPscVhFbh3O/7BZxsgZBXi6RPN3ApBqnaVl
	4sZJWPLn5mWngIpoMQgJE7AT1pePKnYF/tKvfBMEKzM8hQuSXKJQqu9/FOkDCDh426DDnU8XpQlmS
	l/hQexSb9lNFo6aTjkn3jPumYdBPkmUiP3I5w716tD7snodN+AIMyoZQgAazJ3yg1+jLT40k4hEIF
	8g4OgddUNEIIeAr4LLV8Z0D3jsm5c8Tu6Z42JrQ47QF3TA6EKGL/WIOchE2bB7JlfdN3EfztXi99V
	4Pobs1zlFaOEVS2gB8+g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe2tb-0000000FfKv-0lVZ;
	Thu, 17 Dec 2026 04:15:11 +0000
Received: from mail-dy1-x1336.google.com ([2607:f8b0:4864:20::1336])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe2tP-0000000FfBA-2yip
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 04:15:02 +0000
Received: by mail-dy1-x1336.google.com with SMTP id 5a478bee46e88-38431138772so323007eec.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 20:14:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797480899; x=1798085699; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kzwQ42nMGB0k1uBsZDkRF5jjue2xYSMtgvCOQe8hdU4=;
        b=OcAVZcrfBwpSgfV2BUIhMp5gBPlDAxFGtyhl2EekS5Sma1ziS5zlH9cASjBRxwTDf7
         LLkyt+nA8l327RxD/y9dnbMTwKrnoYZ7lIvXpSJo+UhWYwtN37Dr9bUJWsy7tztE4XVk
         6uLXOMUI99PMRTNEltW2dvyNJaRMLzbVnaa/oTLhJbdiq8UCYACzXXsKmPZpfbzh9Kfi
         sWwFNuJAK9GJjhzDJ7I3Ha/ukoUfQoB84a8V9lVRKXYdRBoemxUFkJ9TM2lc/u1AUCGP
         72pmt1H4r3SsUS3MWMy4qUk6QK6283cd4UQpKEFNdVL6GC6HMz0rb/VKP2Qx03qvMBmt
         tpPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797480899; x=1798085699;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kzwQ42nMGB0k1uBsZDkRF5jjue2xYSMtgvCOQe8hdU4=;
        b=gyCSAnHgA8/T6fTxdjBEDoV/ZHsFwyvr9o5bKwSuy8O05wg/1aaBRy8ytn8zNtHI66
         5634rOzxQIDcoorZfItMUWF+VdTVeoauRaaPNak5o0c7mqXrRqFlUmVNqSIboiCQ6VoQ
         oR3cKNG0S0yN31WfwSfNxnUIjFpWMEQtFcpEH6fYeXOYe1kgerJnU7yxlCR/2HdZ1TwG
         1uD4zq71UpOSs9tvDE+b9RaXRZs/+Fd/qIrtAey7pwpo32ROQhnlwFruUF5poYIHgjoz
         iURbkVjQSOVMn7fSkG7OxOdNAVIq39/jR2SG+Dg0bcJFTDunNk/HaRfuN296IgCFgMBl
         wGhw==
X-Forwarded-Encrypted: i=1; AL+hErHg0mJKNYtX2uHFy0qQLtL0grtZKJPf0MOrKow8W33/yEdcKFOJD7PMN/HMuNZcV3VJ2wkDz/K9TCxTg9ETZoVP@lists.infradead.org
X-Gm-Message-State: AB4q+uE5NtV/fWwZinV6Jag02CxFowvHQH5JD95XDGR2h1ZBpEpA9dvS
	OeI8Rii/fPeJm7TCPmu37ph9lQTCEX9FRvP/PL7rx1aths+mbWuPKBze
X-Gm-Gg: AZFdTZcskzwdbYG/3UaXqIxVqg9DpLneuDuy5woL4ymv3o3Ym7asxGc5oUSFuaPQtgn
	EI92QRLaagT2ScgZywdn8nn+zVhMbtFgzJSoBxw+xITpiD+9c9jTZVCzRmNdJdU9UKg2S2crIYc
	0/JN+Df1OY0UxL8DqCMgUaAaqQ8LMXhkhdhVcMj+wLjZMw2aZxFcUKCM1Xijvxp9xPbXn6+uMIg
	CExQrjMR+6y93FcZVbfM+r3ln1i0Gev1oQYb9Za3OcQQqwPm+zUJNXh2QxPIF4nmpXU3HLnU9Cu
	11C2TnOEQtp5vTTWX4SSpO61GpLZ/aU9HrQg7GMt+nVgUMD5Al1+uZv0DJV7zVktfKm/usnFFrH
	7KpOKft/2lcl6WmBfdYfvu4UMLgjBsIml7ndyBmBcMK5lTOgk9MB+z+HnwgttnthP3/0tYA/4cD
	iGW/Ke3jQP+t7CU/+/qN2MbY5/JrXev0fR+fe/5es7HQSpc55npw0q4p3Ga4G67brIAGEJVkLw7
	Ohb3IBRs3xNkNpEYAX4rF6q1BxNmYmcfwkxLJPOxGU5NAvJnK+kt688khcrSbqNe7Xz+26G8Vmq
	kTnCUo6DgqEucwUVBOZgG1ND1zKBcdno7sr1rMA3Rngo1Kgj2hwBXa/y0AC5UNQmhvFmSj65dFo
	cjzPEk54R+2a5Jg==
X-Received: by 2002:a05:7300:2306:b0:38a:654:a30d with SMTP id 5a478bee46e88-38a725a51bamr545473eec.6.1797480898848;
        Wed, 16 Dec 2026 20:14:58 -0800 (PST)
Received: from aaron-m75q ([188.253.120.162])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a682d0sm18143399eec.27.2026.12.16.20.14.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 20:14:58 -0800 (PST)
From: Yaozhong Li <yaozhonguwl@gmail.com>
To: Lee Jones <lee@kernel.org>
Cc: Heiko Stuebner <heiko@sntech.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Joseph Chen <chenjh@rock-chips.com>,
	Chris Zhong <zyw@rock-chips.com>,
	Zhang Qing <zhangqing@rock-chips.com>,
	Sebastian Reichel <sebastian.reichel@collabora.com>,
	mfd@lists.linux.dev,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v7 3/3] arm64: dts: rockchip: fix power-off on Firefly-RK3399
Date: Thu, 17 Dec 2026 12:14:26 +0800
Message-ID: <20261217041427.926-4-yaozhonguwl@gmail.com>
In-Reply-To: <20261217041427.926-1-yaozhonguwl@gmail.com>
References: <20261217041427.926-1-yaozhonguwl@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_201459_828828_3371A4E2 
X-CRM114-Status: GOOD (  14.06  )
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
X-Spam-Status: No, score=-13.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

poweroff on this board drops the rails and immediately brings them back
up, so it reboots instead of staying off and U-Boot reports a power-on
reset.

Firefly's BSP drives GPIO1_D0 high while the system runs and low during
shutdown, before writing the RK808's shutdown bit. Mainline does not
describe GPIO1_D0 at all, so nothing drives it and the shutdown does not
stick. Describe it in the PMIC node, with the settle time the vendor
uses.

The BSP releases GPIO1_B5 in the same sequence, and in testing the board
came back up when that pin was still high as the shutdown bit was
written. Mainline describes GPIO1_B5 as the backlight enable GPIO.
pwm-backlight drives its enable GPIO low whenever it turns the backlight
off, including from its shutdown callback in device_shutdown(), which
runs before the PMIC's power-off prepare handler. When pwm-backlight is
not bound, nothing claims the pin; on this board it is then an input
reading low, which also lets the shutdown stick, although that is not
guaranteed on every board. The pin is therefore left to the backlight.

Claude Code and OpenAI Codex assisted with this patch.

Fixes: 171582e00db1 ("arm64: dts: rockchip: add support for firefly-rk3399 board")
Signed-off-by: Yaozhong Li <yaozhonguwl@gmail.com>
---
 arch/arm64/boot/dts/rockchip/rk3399-firefly.dts | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/arm64/boot/dts/rockchip/rk3399-firefly.dts b/arch/arm64/boot/dts/rockchip/rk3399-firefly.dts
index 3d22ae64..4de9adad 100644
--- a/arch/arm64/boot/dts/rockchip/rk3399-firefly.dts
+++ b/arch/arm64/boot/dts/rockchip/rk3399-firefly.dts
@@ -343,6 +343,8 @@ rk808: pmic@1b {
 		pinctrl-names = "default";
 		pinctrl-0 = <&pmic_int_l>;
 		system-power-controller;
+		power-hold-gpios = <&gpio1 RK_PD0 GPIO_ACTIVE_HIGH>;
+		power-hold-delay-ms = <200>;
 		wakeup-source;
 
 		vcc1-supply = <&vcc_sys>;


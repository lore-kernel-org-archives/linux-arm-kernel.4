Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3AAA606A333
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 22:02:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QKRvpLj6;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=CUkxL99O
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=bAwG2BO0N+fsN8x8oGu/EzxdBt+IXxSGpLc2GzhEoq8=; b=QKRvpLj6lQeoYn
	Z+Av8CC2N0SqWhWnXGgztLjDRk71zjw0UE+zssU8IQzdP148X2voQPS0l2s0bkNtT2o+lALkfRwkR
	idHrtanreYrGeA5OoQgTLrRJj4BKJj5K7N7zfxba6O84201nNLfD8uiKSoF5MhvZSuaIo/zhjzPFY
	tXtHYxi+PwruNxCfs3trdRx9OaAf5aOV4skIwtjT5iKlQ+C30LjW2/787A6wVwIzPeZ08ux7sBrlQ
	louUR9B5M874hEiKkRWRefYzoyGO312UjAlObWG1YyKMo5wJeSBJS7c1CxkgQaBO3k0f7gYX60lVW
	OPZD2W0THG7dcOTNxjDw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZEsz-0000000G4tx-0swW;
	Thu, 03 Dec 2026 22:02:41 +0000
Received: from mail-wm1-x32e.google.com ([2a00:1450:4864:20::32e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZEsr-0000000G4ph-0ddY
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 22:02:38 +0000
Received: by mail-wm1-x32e.google.com with SMTP id 5b1f17b1804b1-4bb6adaf0f1so2014545e9.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 03 Dec 2026 14:02:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796335351; x=1796940151; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bAwG2BO0N+fsN8x8oGu/EzxdBt+IXxSGpLc2GzhEoq8=;
        b=CUkxL99OYNs3JIVRhk2pMb7H6DlfzoPrJ6dB5AycYyiAI3HbF+WTbOMtVM4scgmHme
         xX8tCdnxy+VxJ6WvuAkuCgX2BVTrLJXN9bCeORt/lJkdJbPfmjkK4Rsvjn6t/5iQNydr
         Q9Kqs4ENoYWim4UmRapMXPIzkbRc1Bpb27JqKzBIFpT6VxB11KeYGoUdvaWUuWoAYwiG
         o8ihdzjpyrd54WgWjbJVhhLgw2KfdOFVRSmypJPnlzRtRTCfx6zQTyUr0qUdlUNhR8Rq
         qitBCgsNRaSz9Nduvkcf8ssinCn9M9rEpNUyt/yG/EeLYjKA5/AsHBj9llpq3SIybGxc
         JYyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796335351; x=1796940151;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bAwG2BO0N+fsN8x8oGu/EzxdBt+IXxSGpLc2GzhEoq8=;
        b=GadqP41nGYVRKw1pp5gkPWNND/D1gpsO21+BudK7uUX5VwCLHuHjT/dOwJgAapt59M
         T1Vxj0+dbu+ha6Nit+HvmFIfRK7CloEfGKapN/jwybZ21Zom+6NIJ1ysbdPHQAA6t3vN
         5l8ReMZgP558AvDc8JU+ruUvnSMszVO72TF1Dd5GKa8cP7CUryFuEDEouH5QP1ENXFAs
         KtCs+j9Jf4ruui3syrmb979/vdz9TqHjpI9Vue1tvO3YsNJ4lknZ5Ms7oHfRldy+FJVx
         /YAgNUv7IH2hb5aUpgyAu8Rn576eo17ANg261mMgz9ae/CXEmKpf8DJ741y7dH4Ex4QO
         H/Rw==
X-Forwarded-Encrypted: i=1; AL+hErGeleXV9CQ+DVfVlfdpkYSpZq8XVBNtja1laQUsV6h2UnrcwE3XrtgFa0Zt8MmvaXPwTSCupSNbpB2nKqimrSdg@lists.infradead.org
X-Gm-Message-State: APuU4Z9uynlX66THrHJI8cV+eDybsNFW0FyQeY14q4uNr1bmrozFbECu
	KZrfmXg0n56n8lNyVN8dJkZ7cJ2sviq4HSTM26sEo29VGgq2xju6MzuYqATEcQIhm5U=
X-Gm-Gg: AZFdTZcDxemZQAe8bfRIJC0aniYcUVHtu3yzPjVlTJmtuOezMhWwfPUXWNrJDIT97mS
	n+gvbkOUSZ6kaUj64sqdTUseceOpJEzGGzP8/6VVxgrVBW+msW0mBBBVHUf4g42Z9GeaSdLNhhq
	/MriBIwaWhanH9FOBfaRAc344gBYjxrun4WQbNg5YD+m9sN0gbbPXdJioZPFhRo97R6y6A5jxaG
	XwU0gVuFMM1X1UyM1yvitnXqQezMG9WBaERFAGn28maJ0eXSvc3B6qMHrPCgy3qJK6Bqx6i9xgG
	wvEvXCJ9KCxZcG9jJkET5SJD8hZOU1y26Vyu+zrWP4fQler40f07SraoQgpJRQ/3upADYIhG2Df
	9rtmy2gEEOwm6c9DFFqy3uuYk4nARDRQ0Uvk+dDyOR7un9nAZtunjognC5l7xn/I4efTciETopj
	SYQpzPg0U7boEV18303MwtXqLo0rkyJe7VfBofNn9J7yideuEluWCqgfaDfxEZZjS+rJyXv+J2Y
	WQWE7rUHBqDfQwHsOy8U8C72P5lMLE8EIz0nYLvoZqOOVH2QTSYNpqNJIJ0O3hxr/mjMqocOtdo
	ON8JQXeJ2U1VPKK2v/nVu9ug/Dl0FB60aQGwjw==
X-Received: by 2002:a05:600c:620f:b0:4bb:e92c:b10d with SMTP id 5b1f17b1804b1-4bbeb6ec2f5mr345195e9.2.1796335351171;
        Thu, 03 Dec 2026 14:02:31 -0800 (PST)
Received: from [192.168.1.123] ([2001:8a0:d6cd:9000:86f4:4e71:9fc8:3183])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea0b7f47sm5394975e9.0.2026.12.03.14.02.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 14:02:30 -0800 (PST)
From: Daniel Drake <ddrake@baylibre.com>
Date: Thu, 03 Dec 2026 22:02:25 +0000
Subject: [PATCH 1/2] arm64: dts: amlogic: meson-sm1: Fix the NPU interrupt
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-vim3l-npu-dts-v1-1-66070d7ff83e@baylibre.com>
References: <20261203-vim3l-npu-dts-v1-0-66070d7ff83e@baylibre.com>
In-Reply-To: <20261203-vim3l-npu-dts-v1-0-66070d7ff83e@baylibre.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-amlogic@lists.infradead.org, Daniel Drake <ddrake@baylibre.com>
X-Mailer: b4 0.14.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_140234_323262_AC03D4A4 
X-CRM114-Status: GOOD (  10.01  )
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On SM1 the NPU interrupt is SPI 186, as confirmed in the Khadas VIM3L
vendor device tree (mesonsm1.dtsi in khadas-vims-5.15.y).

Override the interrupts property accordingly. This fixes interrupts on
the SM1 NPU and allows NPU jobs to run to completion on Khadas VIM3L.

Signed-off-by: Daniel Drake <ddrake@baylibre.com>
---
 arch/arm64/boot/dts/amlogic/meson-sm1.dtsi | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/boot/dts/amlogic/meson-sm1.dtsi b/arch/arm64/boot/dts/amlogic/meson-sm1.dtsi
index 8f5b850b1774..dae336d5f820 100644
--- a/arch/arm64/boot/dts/amlogic/meson-sm1.dtsi
+++ b/arch/arm64/boot/dts/amlogic/meson-sm1.dtsi
@@ -587,5 +587,6 @@ &usb {
 };
 
 &npu {
+	interrupts = <GIC_SPI 186 IRQ_TYPE_LEVEL_HIGH>;
 	power-domains = <&pwrc PWRC_SM1_NNA_ID>;
 };

-- 
2.56.1



Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 026F2606A692
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 11:27:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=sN/v5N8f;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CujX10nE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:In-Reply-To:References:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=n+WTYWDfDQXzCbf1NidE02kWLDp3YshqN0xWu5Yo6Es=; b=sN/v5N8fu+itj52aP9ItpN78gF
	I7mMoD3HNqLi48deslJykqDHj+B45FubquqsJ/qGk1NswGswbOvNByyQPvjhh3FCTmqZUFTzvS1Lj
	L8a+FaTKFJ6IatBQJy/K0BwfGPmsbx58ekvp7T6CEadfgeyTgf3TnkGyXHkW39qMFRCA89GUB9aFJ
	xv0s2+HsEEyC5TGe1pc1T3DZ6JVE+XH9whJ99sY1F5kdQatPK/b9vU0kgRgahIRDThJ5haKoH4jny
	3SIlBe8EwUmgvllKE4Dtzzuodpvvc8XccvqGTbhpQNZUEpUa6P0xJx7S/vtGk64Sp3XppBEJCvt4K
	0PIourkQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd4DZ-00000007MEx-3tKa;
	Mon, 14 Dec 2026 11:27:45 +0000
Received: from mail-pj1-x1035.google.com ([2607:f8b0:4864:20::1035])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd4DU-00000007MB9-0Z0b
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 11:27:44 +0000
Received: by mail-pj1-x1035.google.com with SMTP id 98e67ed59e1d1-3b532dfb874so1968527a91.3
        for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 03:27:39 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797247659; cv=none;
        d=google.com; s=arc-20260327;
        b=X8ftZbZxn8wNvTfG/T6G2MwYT0mjuwyZh/dmwhE1ft5yKsxJgIz8u/4t0RpFZ5WNUb
         J1OMeZCQq52zO5ESUD74BZbKNMpiq8Pz6cRqD5BatelZorcOsKRB/2wzF14DMkbefup5
         AqbMSiQ8EdNMP23/0AIxuYxtKEqJXg9WV2hOjq32FXe0i3/uR89xRAG5EDH2Z8Zo3w7U
         1RosYAN5AKj4ddFw614odQQzYurt+c6722JrhBGYzUABppcElnobycRlYYqxDtABM2A+
         m43aGKAoCCU7cM9dskX+uddhKIDdb5JgCiQp81Ii7b9E9lGkdwzjBdjis36VTtv3stR8
         lLxg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=n+WTYWDfDQXzCbf1NidE02kWLDp3YshqN0xWu5Yo6Es=;
        fh=VDc2Vx8nrCDyobGAHbXoaE/0UgywvDk9crDRBDdS+FQ=;
        b=epKHsHK5w4+n5rnwxg5tr+Ya4DM1fLFH2KwtBWgpQbzmTQ7sEALDFpVi97XUuIK1j2
         2pAyiMsrg+zoAA2qOusgZ4DyUYS4kzd/gnxYQEFArun7boigpi+av5D9gWBsO3NquolR
         Q+xPURMh9AwLW5sImUYmc5vR+MVBMEK4JdWFVzyZ+lnh5U6snNeBtMhLD7tQFJGP0xGk
         8b3j1v8BarAk+9a9ZDu59xPeHUW8RcIFJvEzGr9U+9czfQytzmjkVJY3yEwoBL5wy+RY
         2vEpgsslhyKAIoKs81WkpoqLDombxSJJRFK9zezk3Ps1QL8w+wPlOY9LnWIUzlHEJd6V
         Nrrw==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797247659; x=1797852459; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=n+WTYWDfDQXzCbf1NidE02kWLDp3YshqN0xWu5Yo6Es=;
        b=CujX10nEMT7TVTJRVX2uWMDhyaoXYteH0kctbhrMSs6s9wvWJxDEa0xA/88DO3zT+M
         5mnk8G4IgOcNPPSFEYtiLSigXA6Mq5nQpsPWsAnlDojD+7Zh9S/juNY91jibO1V0mFkq
         pi2NeYnHPCN+yH37qfP8zn0oA3Z82rzQObNGdkHA+LG3j6g2JGGZVj7oKt+djE9hW5tB
         kQsp+W/5WQQQKGr9J9+2pYVAL5YNXazLpkmyky9YUwcMRfK7WGVWGa1olglzhG62QTch
         rU7ixclC/tNA3uJfLRcaZfeeTO1Bf4IjYlFHecHmbcV8gVB6/jFnEkJb2H8O/IYEEI15
         fssQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797247659; x=1797852459;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=n+WTYWDfDQXzCbf1NidE02kWLDp3YshqN0xWu5Yo6Es=;
        b=gTWE5d1pHooc+8U9f07Ou6GucHqpND8cTgV3inGIupXPgT8Kce4DLbguNxDx9jOgFx
         SsXn6KXfv0m25ShS17l7NCft0IUEGJ/Ev05ApNiYCZVvnPgaWmo2yWpd96oVsIpfNE00
         sTop3+FkCuC1M0Ll9MhPgYVa0Ou1Jh7rBlPiSbCA570ZtzXgx9Me5Ft20U+wiRqCtSnJ
         ou8eKFQB62gqOPADTT+6nj7XIQ66is3AGo2PVwtqTWEuBx2ihV8QLTbBfA8PekPcFqMT
         ryYzmad/6M9iJRl1zmAXvD3LY71PfvzPoPY5s4zbIDoe8ZvSculR9CnFSwv+W97VKJ44
         Yt6A==
X-Forwarded-Encrypted: i=1; AL+hErFWVxvfJ+mP9HgTZLySy66SE6TjSuUlxIWgZF0RdRe2oIW+3MnvgYWN/5SIkjpXtlkCajpy/mszuwhXAcB09+uO@lists.infradead.org
X-Gm-Message-State: AB4q+uHtQ3ST9ogH7kCvwqRMoKmHYkZo4Xsqfmm41y13nlI2b9nroBez
	gm17XNq9F/mwBswJW0xMoUp6oTtGP+isV9i6PhT5mQ4q5afg+DCuf5ialFpwcLsi3KUCPD9SI70
	d+MM3uXAck7w2l6dHu4xmNCml3q7UOEY=
X-Gm-Gg: AZFdTZcePHmSY5ZZjuHBI8Fw27qr5me4FZbHuuUSN2v17XVWJcrr8jqLLd+nbgNW0EB
	69o3yzEyoGs2wQnKFL92kb8eifkV78x2XFL2S0/Nou6s+x7uJvZDXf84tnOfG/cPc4X1J9yhIPr
	0v/uijlZ1ueT4T4ib0KWlkRfIK0+aGan7REFctezlnuzwH0U8+c2TX35NxFs6WJWB9QfmC9olNt
	DvpbEL73nmNLR5pvNA3yGP/VQRD00TnMX3ub4S4hKS4fCLOtvZE9sZPtDJcI/agEtIk0BumXy/P
	HCfpfoz2wDldNubP2X+sOoaJIb12aqAa6ixsZunKxtWU4W0DY2/+KF5djIBLHgxZPT/FvJSaGHS
	p98J+KKNkg3Po7hkuzc1R6HX4XsZHN+KQQCZxQ2n/KSXCdzmsVjDXVju+i5jf4aoVKdV5CuOzEo
	5krx9L3Zzli2aeBU5/IdStKvZTyc0k7yfks95XiyTeMAoln3xO
X-Received: by 2002:a17:90b:5784:b0:3b5:35eb:5e98 with SMTP id
 98e67ed59e1d1-3b8e9d2fbfemr5223532a91.6.1797247659017; Mon, 14 Dec 2026
 03:27:39 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261201-s2p-d08-v1-1-e6905d3dc4e7@mbzuai.ac.ae>
 <CAABR9nE+YSjdWG4nLiGmZz-wtHhpE-cO4_4VrR3CL17v+hTKgg@mail.gmail.com>
 <CAABR9nFzOmWEd=S5Gks_NgRFMETNsC1bBSckUYnbCBwSohyq2w@mail.gmail.com> <y6UYhxmQSrO71uD87sbBfg@collabora.com>
In-Reply-To: <y6UYhxmQSrO71uD87sbBfg@collabora.com>
From: Bui Duc Phuc <phucduc.bui@gmail.com>
Date: Mon, 14 Dec 2026 18:27:27 +0700
X-Gm-Features: Aa3M54qmbbm4sw4IXM_mwQ6_bKLVXvNDycTsyC0-kGZFzXi7IxXjjf35p-pbV6g
Message-ID: <CAABR9nGho4qr1_NORgqBi=ugCLeNxNGFP9H39rqOv=Dd3Egy_A@mail.gmail.com>
Subject: Re: [PATCH] ASoC: rockchip: rockchip_sai: Fix hclk and runtime PM
 handling in probe
To: Nicolas Frattaroli <nicolas.frattaroli@collabora.com>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
	Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, Heiko Stuebner <heiko@sntech.de>, 
	Pei Xiao <xiaopei01@kylinos.cn>, Sugar Zhang <sugar.zhang@rock-chips.com>, 
	arina.kharlamova@mbzuai.ac.ae, linux-rockchip@lists.infradead.org, 
	linux-sound@vger.kernel.org, linux-arm-kernel@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_032742_684261_6B5C294B 
X-CRM114-Status: GOOD (  12.98  )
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
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Nicolas,

> What's blocking the CONFIG_PM=n build? If it's something common to all
> of Rockchip, then I can at least stop worrying about CONFIG_PM=n even
> needing to be considered in drivers. :)

It looks like Rockchip explicitly enforces CONFIG_PM=y at the platform level,
as established by the following commits:
- 7db7a8f5638a ("arm64: rockchip: Force CONFIG_PM on Rockchip systems")
- d1558dfd9f22 ("ARM: rockchip: Force CONFIG_PM on Rockchip systems")

I tried dropping "select PM" from ARCH_ROCKCHIP to test with CONFIG_PM=n:

diff --git a/arch/arm64/Kconfig.platforms b/arch/arm64/Kconfig.platforms
index c52dc955df5f..a9407e1e98a0 100644
--- a/arch/arm64/Kconfig.platforms
+++ b/arch/arm64/Kconfig.platforms
@@ -357,7 +357,6 @@ config ARCH_ROCKCHIP
  bool "Rockchip Platforms"
  select ARCH_HAS_RESET_CONTROLLER
  select PINCTRL
- select PM
  select ROCKCHIP_TIMER
  help

Config used:

https://gist.github.com/BuiDucPhuc/e8a9d870d78f417d6f53ae8de6b2890a#file-config

However, booting with CONFIG_PM=n initially triggered a kernel panic:
Boot panic log:

https://gist.github.com/BuiDucPhuc/e8a9d870d78f417d6f53ae8de6b2890a#file-kernel-panic-with-config-pm-n

To work around that boot panic and continue testing CONFIG_PM=n, I
disabled the &gpu node in the device tree:

--- a/arch/arm64/boot/dts/rockchip/rk3576-armsom-sige5.dts
+++ b/arch/arm64/boot/dts/rockchip/rk3576-armsom-sige5.dts
@@ -300,7 +300,7 @@ &eth1m0_rgmii_clk

 &gpu {
  mali-supply = <&vdd_gpu_s0>;
- status = "okay";
+ status = "disabled";
 };

With &gpu disabled, the board booted under CONFIG_PM=n and I was able to
reproduce the unbind/bind issue, matching what I pointed out back in
June :

https://lore.kernel.org/all/CAABR9nF8GebpxX0ry-MMLCfsyPJ6EUpkEtYdASAep2jX+d5gnw@mail.gmail.com/

Unbind/bind error log:

https://gist.github.com/BuiDucPhuc/e8a9d870d78f417d6f53ae8de6b2890a#file-ubind-bind-with-config-pm-n


>I've wondered before whether
> anyone actually uses CONFIG_PM=n on real hardware.
>

I think this hard dependency on CONFIG_PM=y is specific to Rockchip's
platform/power-domain design, whereas other platforms or SoC vendors
might still run or maintain CONFIG_PM=n configurations.

Best regards,
Phuc


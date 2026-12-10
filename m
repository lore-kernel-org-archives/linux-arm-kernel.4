Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E909606A325
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 13:08:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=JqJRqKEu;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AsuW+SDk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=R1Yt0OpUKyvRd1SFwcdgqc+s4gbfywt+EqWgnmWZojY=; b=JqJRqKEu8vVIDLz+GlMCO4ZV5g
	AAIqlrpuvgWkfXf28sp6RlBBC1fdbdCKlmq121Ag9WthTsVdCJ05YBy1BLU2fuKch9MO4/yrp+9L8
	Z798qir39GrUJ8AAxikFCrd9aTci1nD2qEeJddf0dGez0vkuLp/ZIO0hgIDXVZW7ibsG5HwzwK6NI
	twdOazI+85FHZ9xvttDOmRVXlYPlRzHgNfgQIdUlmXHcjxyq03XSGfFdsFc2uUd7Ih+p4pLcXqXjk
	8weQB6vBj6z1q89Ro/OKpyxwZVaJ1dSceq+rUo9KbClkiJ4oHxdQ/QfYIgV1Q6QiD6r+IZiWe2xvV
	0g9vQWnA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbdsr-0000000FAuv-4B4Q;
	Thu, 10 Dec 2026 13:08:30 +0000
Received: from mail-wm1-x32d.google.com ([2a00:1450:4864:20::32d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbdsp-0000000FArA-0Ard
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 13:08:28 +0000
Received: by mail-wm1-x32d.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so17458765e9.2
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 05:08:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796908104; x=1797512904; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=R1Yt0OpUKyvRd1SFwcdgqc+s4gbfywt+EqWgnmWZojY=;
        b=AsuW+SDkaiTo++oHdnZkJ2smkCRCTJnNgUKpJUxCI/5Q14/1XzWu3Y671+vevTmDdV
         PkWtmqnguoboFtUc2JWS2A6OTXCSY9HfSmHz1c6L8Iiyy1VZ54jzpWw8TlcCEZoHnkSD
         KkDi9OGLbaDXRMQ/Euv+CjzDkRKsPpu/xDOWpirBWidF4vrsb9e7W7r2/5e+NbMGqklN
         HmllztJPf1hUo/KgUIItjpWI8W/ajWIFlTjalJsyb1cl6HO5PFIqgiiqmDjD4/bMYfgl
         Usi/vLyxYZCwOgZozi5ZFHDLgIpc5BYy3ERZqMNgtrZiau0FqZQidGF/6GRx03nO9Q7P
         oJVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796908104; x=1797512904;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=R1Yt0OpUKyvRd1SFwcdgqc+s4gbfywt+EqWgnmWZojY=;
        b=Vzgt4maVAvjy6Ii5DNHKAJhc+oxggT2xh3mpvVuPg6i5gsIGVg3hCJIAHzoZCs7WOW
         PGhQx5VuvQd2fp7JP2y5rGi4p/ZLa8TFLbYa+/ez92j7V9+u73bXWMYX16Rf+ejQiYBY
         BAUAUoK8ZVsNq6MXLYLhrnhCYTP00J/yJNfnlDR2+FM0zE8lHMwPZ8+Xee4qscrqR5fq
         JEXYLRocmpL+tLqOYhrT0YBSmi7k/BDXmwIny2J5KQNIWR3kgUMe2BG9izDwKXRAy3/t
         f+1r1QSNQP9NahZtEpISWTpoyS8xoY39jLcnslVQwSYLGPdghVwJgfWkBeOgoAPV6tdc
         9imA==
X-Forwarded-Encrypted: i=1; AL+hErHR65jN98T4nL+kqs6Puk5qcKhK68I1dclCHVKbmMzZweJcKhCpRv3V3f6UWbo8NSY9bjXPqjhEw4FWpbByioj3@lists.infradead.org
X-Gm-Message-State: APuU4Z9Qi9P/r+qgdiKPXacf01vOtHeYUzHxhyXtO77Pg6zhg7LZwojO
	6WpMQk4psHVEuhZJ/5dHL8kc9Gz8KsGS0bPEFhzt43h7nH2gBFSK2xt1
X-Gm-Gg: AZFdTZeCswrcB4Ct2HfZXfHXaBMzb5y9oK2j7I6juweYM30zdbvznnEn5TFvuh43hrF
	Nglew3oErpKtTa1P4QLAmoaNtaizbcNj88zz8zj/oKQnqs6OlMgT/a+EQ1V2IozsDHszfsx2If+
	GYb4VibuFKoebQDg+O5lpRZSq3LFJXTNG8dO3K5ny5kvrT+etmjKQZ+r4DtWoVPgB9AxvyeDIBO
	Eob5Klxm21ZFT1VcoqEjzdY/o+cEa00XiD0VNqPF+OUU4Ygp2m7CAiT0m0qYOxH8Grjijujsojm
	wY0XJyzIobP+b89wB9pD2aZDTz8LQCXYkh0WrrCbJkyvsp+43YqfR8SAc6lqUql8zRalWmVoqbj
	DKyjSBkLz246Ep6PIYU+tFfVF+iV3qbf32BK4mBvR+ByyejoE/3XGJnBzuSbkAEkp9MTHMxaUKV
	/TP4PqiFMxDzvTXuFbxD0mizxfXw8Y/aPGHya8+MsQrPWIDbiMu8NHX3HnhPSqwfxpGenj8qU+t
	7DgjoaVOqW5hdCmeFnCr+gb68GZD9Kq8eBcZ4uCTgjpryR9IXA9fRojtsqh203/DtCuiv4YB7sE
	dXWlv1/zjLJzOHjrj0EZ5NVgDBgf1TGMu+9nCN/6ygnBDka7Beg=
X-Received: by 2002:a05:600c:800e:b0:4b6:267a:dd6e with SMTP id 5b1f17b1804b1-4bc0ed31000mr116421155e9.28.1796908104294;
        Thu, 10 Dec 2026 05:08:24 -0800 (PST)
Received: from angelo-Precision-7550 ([2.58.136.216])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1b4e5613sm80900785e9.15.2026.12.10.05.08.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 05:08:23 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Heiko Stuebner <heiko@sntech.de>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Weihong Guan <weihong.guan@gmail.com>,
	Simon Glass <sjg@chromium.org>,
	Jonas Karlman <jonas@kwiboo.se>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Angelo Compagnucci <angelo.compagnucci@gmail.com>
Subject: [PATCH 0/2] ARM: dts: rockchip: Add Luckfox Pico Mini A
Date: Thu, 10 Dec 2026 14:08:19 +0100
Message-ID: <20261210130821.2029783-1-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_050827_419604_6F705E94 
X-CRM114-Status: GOOD (  11.82  )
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series adds the Luckfox Pico Mini A, the Pico Mini B without the
SPI NAND. It boots from the microSD card.

It applies on top of v4 of the RV1106/RV1103 series from Weihong Guan
[1], which adds the SoC devicetree and the Pico Mini B. The binding
patch turns the Pico Mini B entry of that series into an enum of the
two boards.

Tested on v7.4-rc6 with that series, on a Pico Mini B with an erased SPI
NAND: the board boots from the microSD card with the root filesystem on
ext4, read and write. dt_binding_check and dtbs_check with W=1 are
clean.

[1] https://lore.kernel.org/r/20261208165948.1280063-1-weihong.guan@gmail.com

Angelo Compagnucci (2):
  dt-bindings: arm: rockchip: Add Luckfox Pico Mini A
  ARM: dts: rockchip: Add Luckfox Pico Mini A

 .../devicetree/bindings/arm/rockchip.yaml     |  6 ++-
 arch/arm/boot/dts/rockchip/Makefile           |  1 +
 .../rockchip/rv1103-luckfox-pico-mini-a.dts   | 44 +++++++++++++++++++
 3 files changed, 49 insertions(+), 2 deletions(-)
 create mode 100644 arch/arm/boot/dts/rockchip/rv1103-luckfox-pico-mini-a.dts

-- 
2.53.0



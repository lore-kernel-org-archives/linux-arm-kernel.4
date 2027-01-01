Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BE14606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  1 Jan 2027 17:36:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=JjnwR1SU;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=onr+6cJJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=D8lWwdgtVrWr4YAN23be5n4czkKMk3AruZ20pnX1SMo=; b=JjnwR1SU1Z/U8M
	Nfn+s8oBLBVDUcMVWaHato0uiPLY7tlTiq/fOTc4+AYWnKQFf9EjUew2a1rmTbS707tgrxDzvTMG1
	2tJjQGWSraTq4h22IXYAKQGwmt1Y+KGS7h5WSUgmi4MYn7F6TLxD0NmOsCaXOnlxEKQ/Nuem23B9d
	YmPkCNGBC3mKfAfByDntsUM50irHh2yiz1wpiFqDAasFqj/OowhkgKoBL5SGVxWyC9YWI0EhaX+tN
	kgSmjywu9FTLlaQgVmsJ68Xt3bwvY8iXNDNg/9SuRxZpUmkkdAKqMYnmc9YS7stiDX4h8DfNf2y7n
	eVOxwHG+27AYlvIWAkOw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjgXn-00000001ixp-0F30;
	Fri, 01 Jan 2027 17:35:59 +0000
Received: from mail-wm1-x336.google.com ([2a00:1450:4864:20::336])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjgXk-00000001iwv-0u5J
	for linux-arm-kernel@lists.infradead.org;
	Fri, 01 Jan 2027 17:35:58 +0000
Received: by mail-wm1-x336.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so56768075e9.3
        for <linux-arm-kernel@lists.infradead.org>; Fri, 01 Jan 2027 09:35:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798824954; x=1799429754; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=D8lWwdgtVrWr4YAN23be5n4czkKMk3AruZ20pnX1SMo=;
        b=onr+6cJJIouFGwXb/rtkiwHytN/Ae23OttdEqr4MuXQqWuYu0p38Iv9ETb+ioYD3sa
         gLAuEBaqRwN7SfORJAr6lFd9XvqGcukrkvi9C3p0uayY59tG+yJHdibRELOMyGV2/H0k
         Bx2HX1wcS04QAjdxwh55rIW9RI7G+jYN5jawZsW6JphePhczUkX4efDjsTiV/t8/JCeC
         S0RANiYtmtre1XZkS2gf0vsb0BWTckAxDjP7qx/qcpwXUU7p6kcfkNTZx3akUt8VqQlM
         /WC25emCpH8u8mUv9Q7Z7dM9Z8Mc11Vp6DkvGrAZ7QFPxC9mc7kReI96xKx9DGWk3pzG
         B3DQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798824954; x=1799429754;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=D8lWwdgtVrWr4YAN23be5n4czkKMk3AruZ20pnX1SMo=;
        b=TpAwHyToqXG/Clxz+7fqpnBCaH+tS0Ca+BGYVF3ximUqZusQOu4E9sOSjS3i+ncW5s
         cHMhXilGTx9Aff0HCghr/NJ3yHdtF0g3CPFNJkvk3b6KlQpBiDW3AQcA5VxDIEwOB16M
         Evdws1/IL7ZIyTjbzQPiqqT1WyynIAWpHXjy5os1DN3zOvmwEj9nj6KVjA1tiTwGI+8l
         r9iyOxIhFVFI5FZ4Dy1KrcSxBLdnsz3pXL1kIluKu9PIWEPG02kA9gfNYouSRByiLWdM
         GdaLYumsKzgXTMy9frQv05oAA49iCvEAkvj4nTUdvfRKs7FCzRdE/mdcdCUO1z4amXH3
         kNJQ==
X-Forwarded-Encrypted: i=1; AL+hErHBbglD+tXV1GnT9I22R3jEdlwXczeVCy6VSdIg6XmqInlcv5YXkD12GUSRzmnuQ0S/C0lj2rv+Zx26rdDczFGZ@lists.infradead.org
X-Gm-Message-State: AB4q+uFXhmz1sxciUWd2joTVfz2HGWG4D8IXHff+1Rdc03tsXl1hd6t1
	PVQWA2KVoRjZvJWeqAIzMw4IAijAQd5k8Oy2dLvUYTgZrU8QLOQphSI=
X-Gm-Gg: AZFdTZdwnZxHzDs0QchTUb299Kzq3lzYrHuwvdl579QZyHVem5iz2mWacblxHRjtU4X
	DIWGOWnfR96RtrO9A7p6hpfWgX/lvWZbQPuTqOSNzVwa7vAKEI9azdSU1byVcnJh4wNchfVfHV0
	Qv1FOSdovLteTp8fMrpA7fZrCqKoQg6mkeN2yvYLiCGHgfVobwGv4Vr62ZXIszmozTN4fLgtpJA
	RjQIr4DcISg6vLwDIv3CpP+oaaRsXF2kvzlv8oJSI7ADg/XHdpbVY4Fd+6O7GWfgJYV70TuWDVk
	giIr9c72qNfOjkUus7vd3Knm9FQ7Ih+HwGbNxiluKe5NjJH8vAJrXfJDcyQuGuOdTWyvGG9lxiY
	zs2LDTicLBBrnYQjMvoiAeHvK71qQP9yUMvPkoRTgDAVBY/W2NSO5KXBEvYH6bH91pg3F5TuqD1
	xOVpB47laZwKPN1Y3NBKi1YyPYMaBi9wNPSd27ZBXfWtLA4SckZFZw1b5/vXq98NgXkoS9yoP0t
	3LIdYm8C5p3bRtq8Nu/FWJnWe61HqySugS/3DYNR9J0i7M5VEiVFGAYzRuSo922TWue8eTdBTip
	cL9JVDnz0tQtDmZlR6wuJGYEDYXDYl1H9by2hTNhYBFgWO7RMzx0bTjp9bOVYiNZCpwLN5bskYO
	vU62a+0tXwjK7cn7tz4Au2tEag6jc4y65y4xOjQ==
X-Received: by 2002:a05:600c:8519:b0:4bd:bca1:ff60 with SMTP id 5b1f17b1804b1-4bdcf8ba224mr491772335e9.30.1798824953858;
        Fri, 01 Jan 2027 09:35:53 -0800 (PST)
Received: from localhost.localdomain ([151.57.72.156])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bf43731596sm137783105e9.3.2027.01.01.09.35.50
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 01 Jan 2027 09:35:53 -0800 (PST)
From: Francesco Saverio Pavone <pavone.lawyer@gmail.com>
To: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
Cc: Helge Deller <deller@gmx.de>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Andrzej Hajda <andrzej.hajda@intel.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Robert Foss <rfoss@kernel.org>,
	Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
	Jonas Karlman <jonas@kwiboo.se>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Luca Ceresoli <luca.ceresoli@bootlin.com>,
	Sandy Huang <hjc@rock-chips.com>,
	Heiko Stuebner <heiko@sntech.de>,
	Andy Yan <andyshrk@163.com>,
	Chaoyi Chen <chaoyi.chen@rock-chips.com>,
	Damon Ding <damon.ding@rock-chips.com>,
	kernel@collabora.com,
	linux-fbdev@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH 14/27] drm/rockchip: vop2: Scale ACLK rate up for RK3588 FRL display modes
Date: Fri,  1 Jan 2027 18:35:38 +0100
Message-ID: <20270101173542.32845-1-pavone.lawyer@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261223-hdmi21-frl-v1-14-ec4c74878c2e@collabora.com>
References: <20261223-hdmi21-frl-v1-0-ec4c74878c2e@collabora.com> <20261223-hdmi21-frl-v1-14-ec4c74878c2e@collabora.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20270101_093556_281386_6CD78F27 
X-CRM114-Status: GOOD (  19.71  )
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Cristian,

On 2026-12-23, Cristian Ciocaltea wrote:
> At the default 500 MHz ACLK_VOP rate, the VOP2 AXI bus on RK3588 cannot
> sustain the memory bandwidth required by high-resolution FRL modes (e.g.
> 4K@120Hz), leading to rendering artifacts and POST_BUF_EMPTY interrupt
> errors.

On my ROCK 5B+ the boost is enough for linear framebuffers. With an AFBC
one I still get POST_BUF_EMPTY when something else uses the memory, with
ACLK_VOP at 750 MHz. So this is not the problem from my mail on patch 16,
and I'm not asking for a change to this patch. sway gets AFBC from Mesa
by default, so it happens on a normal desktop.

To narrow it down I show a still picture of random noise on Cluster0 (the
only plane, full screen, XRGB8888, no page flips) while CPU threads run
memcpy(). The TV is an LG C1. POST_BUF_EMPTY interrupts per frame, counted
from /proc/interrupts because the kernel message is rate limited:

  mode           ACLK_VOP  buffer  threads  per frame
  3840x2160@120  750 MHz   AFBC    1                0
  3840x2160@120  750 MHz   AFBC    2        180 - 420
  3840x2160@120  750 MHz   AFBC    4        911 - 930
  3840x2160@120  750 MHz   linear  4                0
  3840x2160@100  750 MHz   AFBC    4                0
  3840x2160@60   500 MHz   AFBC    4                0
  2560x1440@120  500 MHz   AFBC    4                0

AFBC here is 16x16 | YTR | SPARSE. Without memcpy() there are no errors
in any of these modes.

All runs copy about 10 GB/s in total, so the number of threads copying at
once seems to matter more than the bandwidth. My guess is that the AFBC
path of the Cluster window tolerates less memory latency, but I can't
confirm that from the driver side.

Andy, Chaoyi, Damon: is there a known limit for this case, or a VOP2
setting that would help? I tried these while the test was running:

- the cluster frame reset bit, which the 6.1 vendor driver sets on RK3588
  and mainline doesn't
- the "dma stride 4k disable" bit, which the vendor driver has only for
  RK3576
- fixed NoC priority 2, 3 and 6 for both VOP ports (I found them in
  regulator mode at 2)

None of them gets rid of the errors. With 4 threads I get 870 to 923 per
frame with these settings and 911 to 930 without.

Starting sway with WLR_DRM_NO_MODIFIERS=1 gives it a linear buffer and
avoids the errors.

The board has LPDDR5 at 2400 MHz with Rockchip's DDR init v1.18. The
v1.21 notes mention POST_BUF_EMPTY on 4K portrait panels. I haven't tried
that version. The kernel is Beryllium's 7.4, which has Collabora's
rockchip-v7.4 and not this v1, plus some patches of mine. Mesa is 26.3.3.
The test program is here:

https://github.com/dongioia/rock5bplus-rkvdec2/blob/a489d9a2fa6e/scripts/vop2-afbc-underrun.c

I can test patches on this board.

I worked on this with the help of an LLM (Claude), which also wrote the
test program and ran the tests on my board.

Regards,
Sav


Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B957606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 24 Dec 2026 13:07:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=t9vErXRo;
	dkim=pass (2048-bit key) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=aD/2oyIu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=9DA/IWCO/qlshMsJuv55GQGkuOukPTXTzJcA+6uyTgY=; b=t9vErXRoo+de5YM2JL0NZ4FLFp
	pGx89LXn392Lh2RowQaVZYc/F8Lg8gY2P3TT36lPkVqMCMIqoeAwamwO+ETQdYdfsREzF3Yd8Apdt
	GvnAZ5iLaUcJXstuYYGWPpyPPEByGHl37fMvxzb6EWlgwD+ASltZ7Jc1Pn6v3VEinpXm37yO+cnIj
	GYi9Z22S71RObHQ6l9OKs6REFjDK0YCS8x2+GLXSR2CuuKRnp2d1balgCTidOmh+e7p50eyg6bz9S
	lG3kYRGu+s3/uP95tMy1t8vGu4Um8qbCXT5DOEqiDHIZGT9OhRE6Kc/DVWMqPCgY1BAgPKXCSFpJW
	fK/S566g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgiX8-0000000FAE0-18CB;
	Thu, 24 Dec 2026 13:07:02 +0000
Received: from mail-wr1-x42f.google.com ([2a00:1450:4864:20::42f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgiX4-0000000FACH-2MQX
	for linux-arm-kernel@lists.infradead.org;
	Thu, 24 Dec 2026 13:07:00 +0000
Received: by mail-wr1-x42f.google.com with SMTP id ffacd0b85a97d-4efcbe2087dso1823454f8f.3
        for <linux-arm-kernel@lists.infradead.org>; Thu, 24 Dec 2026 05:06:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=flipper.net; s=google; t=1798117616; x=1798722416; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=9DA/IWCO/qlshMsJuv55GQGkuOukPTXTzJcA+6uyTgY=;
        b=aD/2oyIuwqj/KQ+A4zZSmBSPGVk/OTj1ZwWVaUAum4mhzDek5bnp7uByc2yzI5jUTR
         GfOB+DNpNSA8vK6yMHVLvduBxPcSgBK3w4cqcuE3hKLwO3GjwuTdesBSWxGhNVq7Qgbo
         bdLgu0PSeZthpWYJK0E/qA5x7A5q32kE801RUcqpe8x53Uw6dUBghs+YSlE+flqsXI46
         sJnkRhdmL9SA0GVECNRFSv18xmu9+rxvof6NyQw7++l8p0WNLQCdAdUVVlaJYO4DEphl
         HlpvswhNKagjhTKL5CEeaYxNSZdM4cYm2jQvMmbggDdMN+SULrgPlbeLvtNTWQqx6n6s
         ATDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798117616; x=1798722416;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=9DA/IWCO/qlshMsJuv55GQGkuOukPTXTzJcA+6uyTgY=;
        b=Cbj73DDaH14mAvOEiA47Gsw+MoG5DASFT7HNwTFq4YNw4vy1GB7bEcY3RNVNIo9caR
         grugUymbUqz3UNnKNmmfUIkRChOlOtaNmk+r6wRXVSJuSGdZa4ziBVpwKM8z91RUkuLs
         TBOjw81GyHkoIb9+mFBxGgOqMOYyANKUb3O2KaMOwTlqbPGOpdwuf6hL2A3kv5hSTpx7
         bX4nvHt54wcv8QRvE8ZgB/qPhXTbWRWfuLq0i0Lgp/bGxVeuLSTSBAqRm0hEFgLNdMro
         HEZLNh6Sg0nIutSYCpsAJOt8Oit5lMNmFJGRgBt1iaamCcLma2chjA3ngAKftELXToDl
         Wsgg==
X-Forwarded-Encrypted: i=1; AL+hErH7vFI8d8J8QaVQnNGSUKqA8kEXeaUj0ACo4BCG7B/PxPKrbKeZQSD3ewW8ZK/7J76iJq5pmGzEgNxu6vVFDuZN@lists.infradead.org
X-Gm-Message-State: AB4q+uHg7IylN2kxiknxmBF5WIC+hDWZpi6UzTwdLOPiBk/sMabmi0oP
	CNTp4N+YIcGEeAZXnrHI5zLyA3UHyA6wPdnE/Va06Voomy4xBs1cqZFBKrlsZg6lizo=
X-Gm-Gg: AZFdTZcvQ6Ln0b15ARuy7cNczfw1z9dQtc/YJDQ99s3opx/ObsdnGbYZ55LeQA8hZ98
	OE4XTuXXyJvxySwvrjlxaOIgAWJQxx3qFgki/5jNpjBHrP0xzf9Fulr2TbbWNowpXFMVfkL2z9s
	e1WLuv2Z68gNRvmFz/USM1AbMhyhzzRUx716DirJ+Whhg3CvecBwf0kwNHUCTpsmdhLR2SQ8gSW
	yidOY/ExeFtJuyMJ3Nb9f/Hc8a67s5dxp6y+6XVxvVqFOU2BEBzxG27TL7KG/EeP3KQeIzL1ezI
	yDX01hqh5c7zrZbvwkt9sNCgtWErx/Udz+ZBIEtdfy8OxDfiHAZf6JXJGyPXurQo6jhhN3wQDew
	HQxtGGCRHJu/9XX7z2IHwlZD7f29DBsfi0TITja2TubDhjsTwjmuvJEpxJWBitwdAr8UBbpRwJX
	kRs99Un7/YzJJ5MMBXT3Eh4PPqxIs0ucBMVNIA//zMzuSfw9ulKAnpZ718SGOqJciIl7yuqeNJN
	JjJIN8ifANUwR9Mn71b4RHGTpykPJzmWgx6bLJQeylNEfrL3MepCxyn+l8hOYv98++juAgAROIm
	7tLLprhHmWydMQay0au5qnC0+W+G/bCmWRd9XA/Rhkx3ZgGyvY+yC3OeKhwrKLoK/c8=
X-Received: by 2002:a05:6000:4283:b0:4f1:5210:8d0a with SMTP id ffacd0b85a97d-4f152108ea2mr2161513f8f.2.1798117616304;
        Thu, 24 Dec 2026 05:06:56 -0800 (PST)
Received: from alchark-surface.localdomain ([5.194.92.14])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f0a61d2a20sm15678455f8f.7.2026.12.24.05.06.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 05:06:56 -0800 (PST)
From: Alexey Charkov <alchark@flipper.net>
Subject: [PATCH 0/6] phy: rockchip: samsung-hdptx: Describe and manage the
 PHY supplies
Date: Thu, 24 Dec 2026 17:06:45 +0400
Message-Id: <20261224-rk3576-hdmi-supplies-v1-0-de2670cf7eb9@flipper.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQ6CMBBA0auQWTNJO9gavQphAWWUUcCmY40J4
 e5WXb7F/xsoJ2GFc7VB4peoPNYCW1cQpn69MspYDGTIW6IDpnvjjh6ncRHUHONcamzMifzALvT
 WQElj4ou8f9u2+1vzcOPw/L5g3z9rRNTCeAAAAA==
X-Change-ID: 20261224-rk3576-hdmi-supplies-30926be5ca10
To: Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Heiko Stuebner <heiko@sntech.de>, 
 Cristian Ciocaltea <cristian.ciocaltea@collabora.com>, 
 Sandy Huang <hjc@rock-chips.com>, Andy Yan <andyshrk@163.com>, 
 Chaoyi Chen <chaoyi.chen@rock-chips.com>, 
 Damon Ding <damon.ding@rock-chips.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: linux-phy@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, 
 dri-devel@lists.freedesktop.org, Alexey Charkov <alchark@flipper.net>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2915; i=alchark@flipper.net;
 h=from:subject:message-id; bh=G8iBAw8wb4LFGWgBymDzVhW5ZOAcn+oYV64XduN+hww=;
 b=owGbwMvMwCW2adGNfoHIK0sZT6slMWTrSryWTC/4YW6UGLo7+oyJ7f2oLVl2ay79FpOcFdL+7
 Kv5HcuGjoksDGJcDJZiiixzvy2xnWrEN2uXh8dXmDmsTCBDpEUaGICAhYEvNzGv1EjHSM9U21DP
 0EjHWMeIgYtTAKY6l5GR4dlTHQmFyRsbH0/6a//Mc55v4A+mNRvuegm98n3z0y8yQI+Rocvtxbz
 Tix2/xSxcd8vypV7Twpe1G6P1uL13TtydNaf4CgsA
X-Developer-Key: i=alchark@flipper.net; a=openpgp;
 fpr=9DF6A43D95320E9ABA4848F5B2A2D88F1059D4A5
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_050658_620971_950EA98F 
X-CRM114-Status: GOOD (  15.08  )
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
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The HDMI/eDP TX PHY on RK3588 and RK3576 is powered from a 0.75V and a
1.8V rail, which neither the binding nor the driver know about. The rails
have only stayed on because most boards mark them as always-on, or, on the
remaining ones, because the RK806 regulator driver always reports its LDOs
as disabled, so they escape the cleanup of unused regulators.

Three boards depend on the latter: RK3576 EVB1, RK3576 EVB2 and Khadas
Edge 2L. Their 0.75V rail is not marked as always-on and has no consumer.
Once the regulator driver reads the LDO state correctly, the cleanup
switches the rail off under an active HDMI link. On RK3576 EVB1 the
display then loses its signal for good, and the system locks up once the
display gets switched off.

Describe the supplies, make the PHY driver request them, keep them enabled
for as long as the HDMI controller is bound, as its registers and DDC
depend on them too, and add them to the three affected boards.

All other RK3576 and RK3588 boards with an RK806 PMIC mark these rails as
always-on, so they are not affected.

The patches do not depend on each other at build time, and nothing changes
for boards without the new properties. The RK806 regulator fix will be
sent separately once these changes have landed.

Tested on RK3576 EVB1 on top of next-20261221 with the regulator fix
applied: the 0.75V rail stays on through the cleanup of unused regulators
and while the display is off, the EDID remains readable with the PHY
suspended, and the picture returns after hotplug and after switching the
display off and on. Unbinding and rebinding the display and PHY drivers
works too. With the supplies removed from the device tree, the same kernel
fails as described above. The RK3576 EVB2 and Khadas Edge 2L changes are
only build-tested.

Signed-off-by: Alexey Charkov <alchark@flipper.net>
---
Alexey Charkov (6):
      dt-bindings: phy: rockchip,rk3588-hdptx-phy: Add supplies
      phy: rockchip: samsung-hdptx: Manage the PHY supplies
      drm/rockchip: dw_hdmi_qp: Keep the PHY initialized while bound
      arm64: dts: rockchip: Add HDMI PHY supplies to RK3576 EVB1
      arm64: dts: rockchip: Add HDMI PHY supplies to RK3576 EVB2
      arm64: dts: rockchip: Add HDMI PHY supplies to Khadas Edge 2L

 .../bindings/phy/rockchip,rk3588-hdptx-phy.yaml    | 13 ++++++
 arch/arm64/boot/dts/rockchip/rk3576-evb1-v10.dts   |  2 +
 arch/arm64/boot/dts/rockchip/rk3576-evb2-v10.dts   |  2 +
 .../boot/dts/rockchip/rk3576-khadas-edge-2l.dts    |  2 +
 drivers/gpu/drm/rockchip/dw_hdmi_qp-rockchip.c     | 21 ++++++++++
 drivers/phy/rockchip/phy-rockchip-samsung-hdptx.c  | 47 +++++++++++++++++++++-
 6 files changed, 86 insertions(+), 1 deletion(-)
---
base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
change-id: 20261224-rk3576-hdmi-supplies-30926be5ca10

Best regards,
--  
Alexey Charkov <alchark@flipper.net>



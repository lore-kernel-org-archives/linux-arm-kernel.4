Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 984AE606A33B
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 01:33:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=TApH7Pyf;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KBrl/epf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=LpY/78TCyANwdnOitGQIpsrWsiYRyOThXWOPPSvpLow=; b=TApH7Pyfr73OuFfoIWd7BxFqgC
	0H3yDticcv/k2ghZDyZlcVtVAKcbctT0Bi/M0yilWSxmhN1ba1m75j8jfSXo5KCp6YThCC/d5UJ2j
	Z7Fd3BP7tcDfsBxd7vo58CAFRKuwsp6ekN7h+p+OvRsV915UaflnCM3NwKDQiX+ac66OMJRtnsZwY
	Rdf/A60ykvXFrVW6WfZX1GMbcRTRh6Q3q57oTDsgw3PI6kHUVx/Iunhbh/nZRTv2nY0cgRBcuMwTo
	nb+5aNwdkFUSLp/rMD5CsisPgdBEtuwXF5FnzVp4yRJAk5DXIWg02CHq19piZBZA6PvgSAMwuN2lj
	2jWRRg/A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYvhZ-0000000D8FM-2MJK;
	Thu, 03 Dec 2026 01:33:37 +0000
Received: from mail-wr1-x436.google.com ([2a00:1450:4864:20::436])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYvhV-0000000D8Co-49QX
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 01:33:36 +0000
Received: by mail-wr1-x436.google.com with SMTP id ffacd0b85a97d-4c4b8e58c9aso3028649f8f.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 02 Dec 2026 17:33:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796261612; x=1796866412; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=LpY/78TCyANwdnOitGQIpsrWsiYRyOThXWOPPSvpLow=;
        b=KBrl/epfP1ghiV5ze0ZDWWw1FhtkBEk+r+23I3dcVfRsQEhlDo5rx7QR/tfsY7nXNf
         KRpLQMgvI2MPNx1MEmEx0f8I7CY2nctMTyj6OgtUn91WfmhBYPoS7QjLTC6Z1kjl995y
         7LfOjcbdSuRlJ8kfH02mXV02dCSYhl4+UCrqiT3XtEfWvh18G0kiHSZZhB0aIcqnOtOM
         ii3vnYv01UnZaYrjQPWolpwdQNe168Aprmxxc6Du4VP0X4ONkElzE6euWlhDUQh143yA
         nePCoeLkDWehZVpAFay1WscWEgkdhkEVyyxl/NPqGP5GY66MsW1zbsfhtnVcZrP+96TW
         tjHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796261612; x=1796866412;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LpY/78TCyANwdnOitGQIpsrWsiYRyOThXWOPPSvpLow=;
        b=aO1NHK2SZrpYwyDFgIcOe5ZATQb+b/pffTzvkaS4Fs33OXsQuGF7yyH61mOxI/xp1Q
         vc10ly5l6jKFkz0bjyyqN28In+IFUR4gdORgmBXcn6tVkqb4oTEr594ilzBW37BgTpcn
         ZoJDIPZPnYwHGa8DzavEdClMCMLlukMLpbPUBKBR6SnzIe95xDJ9VrfCOSAUdttBKlcN
         5J9x5ye+nT6b1gNZN6AhLseRyufhy9wrpA3BAWV0Q4AkLkbklv1dzvG8Re7zFlG5GwCK
         sjj0Yki9jZ0OCLqwhYWZTjPa6KF8Cr0iT5wDtmfDw9ocGoKdsn81/PmET4w4J0h6327g
         JbyQ==
X-Forwarded-Encrypted: i=1; AL+hErEwccKl5MHebCTZVj3FeMKIcHLOeOELIfoVtIH10cM2hTHmKDqb7DWdNFQYBeP06PqOzuKGI0g1+bqL4pzOxuwO@lists.infradead.org
X-Gm-Message-State: APuU4Z8U5ZXZhoBBE7Ixh//4hKSN2YBuY67KEuwtJFi45SwiCOLQXZ4K
	pV61wsj57hMIUhMiM/myiWdE+xxaSWSBSK9WpdSDxK/lf432zMQ8ibc=
X-Gm-Gg: AZFdTZcKHCSKISNQtO42ZFKlqk+oVaV1aBhNbIwkN4xFpcJDAgMBJ9SX6NpnK2X1WPB
	317wmG8rN58X5vTe5G7SDqeREplALUxyWX4vQsYgxIVMJrpxkoU6eo7ti+m43XtX2/0LJezfRs3
	c01kADREMnBitZv+h7LwEFVZafQejxqRpY355kbnIQoNbrTgmRgO5knceZ4iFSrpjGy3oZxkFzM
	526mfAeKPh0e0VERpC1jR+QSsOVcN3f20qblHPHsy/ptb013Y9E0x3UWSh7Jpnm86qNeRSy8QAM
	jxxdAQmc2oFzFp27taaYwmALgI8x0UofoeO2L6hEX/1jjYzMDCm5a46prWlmgWsn4ec5wuIJsZG
	0dOdnLbaEmWK030MOZwAaXrrxEKDIRcnmb3sjswLQBq6fM5NrT0Dn47PZGxEnlHLxq9EVYPpuZI
	IMrSjssbIsFmkb5tkqcumJJbe8/+/LqjMBX2M1nGAxNhftfVy5pmRXDcWPGcsDCnlzV8DVxUxb0
	TZzudx7ZCea7Q69pyrXizruH55pho27tcifwbNNsbns7tMN6syzuSugypItecK53DDHSBRKQYMC
	PSbLAyQQBxJfvKXSZEgbW4+CnjiVpEF0Ph5D2nxk+sprXQ975ybBD9BpsWRBEh7vKWg3EGXVO4q
	/jUA1hXuQ4qoXRRZpJsbz7TlkZ4iSjRBv/iuAlQ==
X-Received: by 2002:a05:6000:26c1:b0:48e:5e20:1371 with SMTP id ffacd0b85a97d-4abacfea2c9mr85870834f8f.4.1796261611616;
        Wed, 02 Dec 2026 17:33:31 -0800 (PST)
Received: from localhost.localdomain ([193.207.118.159])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b2050f1sm78226989f8f.38.2026.12.02.17.33.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 17:33:31 -0800 (PST)
From: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Dmitry Baryshkov <lumag@kernel.org>,
	Robert Foss <rfoss@kernel.org>,
	Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Luca Ceresoli <luca.ceresoli@bootlin.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Heiko Stuebner <heiko@sntech.de>,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
Subject: [PATCH 0/2] drm/bridge: Add Rockchip RK628 video interface bridge support
Date: Thu,  3 Dec 2026 02:33:22 +0100
Message-Id: <20261203013324.30650-1-gianfranco.mariotti94@gmail.com>
X-Mailer: git-send-email 2.25.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_173334_040318_C54CEE1F 
X-CRM114-Status: GOOD (  13.48  )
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
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series adds device tree bindings for the Rockchip RK628 (RK628D and
RK628F) multi-interface video bridge IC and an atomic DRM bridge driver
implementing HDMI-to-LVDS mode.

The RK628 integrates an HDMI 1.4/2.0 receiver, a bidirectional parallel
RGB/YUV/BT.1120 interface, an internal clock and reset unit (CRU) with
fractional dividers, a line-buffered post-processor (scaler, timing
generator, and CSC), a dual-channel combo TX PHY (LVDS, MIPI DSI, MIPI
CSI-2 TX, or GVI), and an HDMI 1.4/2.0 transmitter.

Patch 1 documents the complete hardware DT binding (port@0..port@4,
supplies, optional reference clock, interrupt, and reset) for
rockchip,rk628d and rockchip,rk628f so future support for the remaining
input/output interfaces can be added without DT ABI changes.

Patch 2 adds the atomic DRM bridge driver (drivers/gpu/drm/bridge/rockchip-rk628.c)
for the HDMI RX (port@0) to single- or dual-link LVDS TX (port@1,
port@2) pipeline, tested on NXP i.MX8MP hardware driving a 1920x1080
dual-link LVDS panel via RK628D.

Hardware note on HDMI RX vs. DVI framing:
Unlike simpler HDMI 1.4/DVI receivers, the RK628 HDMI receiver requires
true HDMI TMDS framing (preambles and guard bands) to lock symbol
alignment and color depth; raw DVI TMDS signalling is not supported.
When chained directly to an upstream HDMI transmitter bridge with
DRM_BRIDGE_ATTACH_NO_CONNECTOR (where no HDMI sink EDID/VSDB is read),
the upstream transmitter must emit HDMI framing rather than defaulting
to DVI mode.

Gianfranco Mariotti (2):
  dt-bindings: display: bridge: Add Rockchip RK628 video interface
    bridge
  drm/bridge: Add Rockchip RK628 HDMI to LVDS bridge driver

 .../display/bridge/rockchip,rk628.yaml        |  253 +++
 MAINTAINERS                                   |    9 +
 drivers/gpu/drm/bridge/Kconfig                |   16 +
 drivers/gpu/drm/bridge/Makefile               |    1 +
 drivers/gpu/drm/bridge/rockchip-rk628.c       | 1907 +++++++++++++++++
 5 files changed, 2186 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/display/bridge/rockchip,rk628.yaml
 create mode 100644 drivers/gpu/drm/bridge/rockchip-rk628.c

-- 
2.25.1



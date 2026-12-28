Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10287606A682
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 28 Dec 2026 11:12:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=XMkldoJq;
	dkim=pass (2048-bit key) header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=HL/7G8Z8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=r/KcDl+iNTAc98RKcekUfNcs4NAzp/np2dzgL8isEZ4=; b=XMkldoJqSTCSjndwFaKWkjB6XD
	+aT4SywwSOdTu0DGDq1awoeQz2vQPnTGjCOTYeKKH9uCHQ4ELZUlgUpYQrpptG73pT+bmjxqJ5fAe
	S0+uXVNs/23c8xOXxaxlzry6QI8txctRq8A7bEDGSodfgiQjbIWZ4TlA5zkN84mqICqH/7FuhYZSU
	73zr7rqqrLhVtoFwmg7FUiVEmmRpqMt2qxClbQfLqscU+ekDbQwVzo808Mv+Zux7DBn9YcDh7Fb25
	Jz9mXnJE++4Uzeq6RgzMMflY9VS4u0SLVLhuuJVNnfgDs8biM848FD7Yr3qGwwf9uL1E565xzlO4b
	PSDNXZGQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi8eJ-000000024dE-41mO;
	Mon, 28 Dec 2026 11:12:19 +0000
Received: from mail.andi.de1.cc ([2a02:c205:3004:2154::1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi8ds-000000024Qs-0HBx
	for linux-arm-kernel@lists.infradead.org;
	Mon, 28 Dec 2026 11:11:54 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=kemnade.info; s=20220719; h=Cc:To:Subject:From:Reply-To:Content-ID:
	Content-Description:In-Reply-To:References;
	bh=r/KcDl+iNTAc98RKcekUfNcs4NAzp/np2dzgL8isEZ4=; t=1798456311; x=1799665911; 
	b=HL/7G8Z8/lRZI9cx0g+VKEgYIVHbvHMGJuvjVykrmR32OKmqlYCSF8SrgBFcDs5R3AbKQkRDeBd
	VHOeoqpcP/YtXLng+2Hyy53fEXIyPU5kXlKQgc68HIudIwqT1aCSFydXT4/6MjsHsJ/7WARZrz9ds
	OUTdrt+2xN/guc4x6F8+T/NIDWCDxne7Nbt6QyM4HGIm1WZ5auTqnTG/JXaSLsZiRjXIcrdF4cGpZ
	37wa1um8El0ZdxYtZoldoR10ll5hgTvVBcy2Tzdos3t1WE7DpqlsNFDtSHETu4xnpMQt6wgqYAEhz
	LOEV0vu5tvZ6hzLgkb5jyiefEAkd8V6agsiA==;
From: Andreas Kemnade <andreas@kemnade.info>
Subject: [PATCH v2 00/11] drm: panel: Add support for Epson Moverio BT 200
 display
Date: Mon, 28 Dec 2026 12:09:53 +0100
Message-Id: <20261228-b2-panel-via-bridge-v2-0-d33db8c0c0b5@kemnade.info>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAIJDMmsC/22Oyw6CMBBFf4V0bQ0dag2u/A/DooWpjo+CLTQaw
 r9bUOPG5Z2ce8+MLKAnDGyXjcxjpECtSwFWGatP2h2RU5MygxxUXoLgBninHV55JM2NpyYhRks
 ot9IoAZalZufR0mNZPVTvHAZzxrqfpz6Ex/uQdP0PO1HoW/9cfolivn618FcbBc+53FhbKFMoW
 dv9BW9ON7gmZ1tWTdP0AnyusFbgAAAA
X-Change-ID: 20260921-b2-panel-via-bridge-ba42974b612f
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Jessica Zhang <jesszhan0024@gmail.com>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Andrzej Hajda <andrzej.hajda@intel.com>, 
 Robert Foss <rfoss@kernel.org>, 
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
 Jonas Karlman <jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>, Marek Vasut <marex@denx.de>, 
 Aaro Koskinen <aaro.koskinen@iki.fi>, Kevin Hilman <khilman@baylibre.com>, 
 Roger Quadros <rogerq@kernel.org>, Tony Lindgren <tony@atomide.com>, 
 hns@goldelico.com
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-omap@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, 
 Andreas Kemnade <andreas@kemnade.info>
X-Mailer: b4 0.17-dev-1b309
X-Developer-Signature: v=1; a=openpgp-sha256; l=3229; i=andreas@kemnade.info;
 h=from:subject:message-id; bh=YB4TFXWuASELPqV6OfnM6S8dMdnWcS/Pcb4p+qPCl/Y=;
 b=owEBbQKS/ZANAwAKAYRhRfpAKNzxAcsmYgBrMkOOCI5uetLaEVEb5yicIM81VpM3XtHOTOwYC
 vxLtbnfQXCJAjMEAAEKAB0WIQTY6xCZL0TEE1XHfFiEYUX6QCjc8QUCazJDjgAKCRCEYUX6QCjc
 8eHcD/9dzHLymu5VZ73Mzd8WudcVT70IytHwUk+C8xyOVL4sa+SFpdYvAV2lSn17LVv5OWfipqI
 CuD2wfMfw5Tv3EOYayHlvUpKf2PmOMe3WMavba4HlHEpnPkZ9BwBu7IfQLXHQmmSWYQe7NqqvxQ
 JU748eUu4eTMw5q4+lzOWVBu9N8/zLIxMXlRsa0/zTapCSfr+bpnUFJzCRZlVO2SavB5J7KA7fK
 u2FtvV9TtPReQlSXcpPThm3DQK7lFOkbmVe1y9zp4AvvccqO+9ORsjJ9N8lw9TdSe1FFiDha49O
 hgrhkVH5H428WlKUD9lbPnJ2X2vXoGBV+ARlfgm3FdlTmFpCYng4K7fUmGaL4ZVpp3IG4Bj7da3
 ncNfr0Er07KltsDpoouheGEbKfsl8G3ge6P4LmJHgQCrEfy2Quaj456NDnmfz8ZFwOohfz8Rsfy
 B9NTD8cKJXuNOs5nzNNsSHksREliTvI+WVxy19EgU9N1Xx9B8QciyLXSWPZpdgQOrnVbdPcF1rw
 hyH2yahfi3bbIk+cpTVoZbFrRrtBOEB2t1V0oy75BnwSkC5lUgWfaJpMuEOcVhTszFgTo/cYmBF
 J7c7c2GAReDc+Fj7jvpiIv+nSaT/NNePkWFeHSEfRQ7861ZTR8hNTPVhvjqSnb17fOkEovAhhU3
 BDHxAnu6hEBTZpA==
X-Developer-Key: i=andreas@kemnade.info; a=openpgp;
 fpr=EEC0DB858E66C0DA70620AC07DBD6AC74DE29324
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_031152_109775_70F0FB42 
X-CRM114-Status: GOOD (  14.77  )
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The Epson Moverio BT200 AR glasses have two displays. Each is behind a
TC358762. As disassembly of that unit is not feasible, not much can be
found out about the display chip itself, so no good compatible name for
the panel can be found. Also I do not have access to a full datasheet
for the bridge, so my knowledge there is limited
As the panel needs to be configured via SPI, add support in the bridge
for that, also the initialisation needs to be moved to pre_enable()
to be able to use SPI in the panel driver alse in prepare(). To be able
to properly narrow down any issues, add some read checks. Since two
lanes are in use, the intenal PLL needs to be configured to derive
proper clocks. Check for success there.
Input clock is set to a plausible value derived from vendor
PLL configuration.

Issues / Limitations:
- SPI only works if bridge is pre-enabled, probably does not matter
  as the main use case is to control the display behind it and
  SPI transactions are properly rejected if the bridge is not ready.
- error messages on first read in reinitialisation without reset,
  no practical problems seem to be connected to this.
  As in most cases, a reset will be there, it matters even less.

Signed-off-by: Andreas Kemnade <andreas@kemnade.info>
---
Changes in v2:
- proper PLL configuration with input clock
- NVMEM usage for intialisation if available
- display initialisation split up 
- style cleanup
- error message on backlight init failure (Uwe)
- description for lptxtimecnt
- do not move LCDCTRL setup
- wire up backlight
- no mod_devicetable.h include (Uwe)
- Link to v1: https://patch.msgid.link/20260922-b2-panel-via-bridge-v1-0-45ff36b364cf@kemnade.info

---
Andreas Kemnade (11):
      dt-bindings: display: panel: Add panel for Epson Moverio BT-200
      drm: panel: Add panel for Epson Moverio BT200
      dt-bindings: display: bridge: tc358762: Add some missing properties
      drm/bridge: tc358762: Move initialisation to pre_enable
      drm/bridge: tc358762: add SPI master support to control panels
      drm/bridge: tc358762: make LPTXTIMECNT configurable
      drm/bridge: tc358762: read back ID register
      drm/bridge: tc358762: Basic support for 2 lanes
      ARM: OMAP2+: enable shared gpios
      ARM: dts: ti/omap: embt2: add eeprom
      ARM: dts: ti/omap: omap4-embt2ws: Add displays

 .../bindings/display/bridge/toshiba,tc358762.yaml  |  16 +
 .../bindings/display/panel/epson,panel-bt200.yaml  |  52 +++
 arch/arm/boot/dts/ti/omap/omap4-epson-embt2ws.dts  | 178 +++++++++-
 arch/arm/mach-omap2/Kconfig                        |   1 +
 drivers/gpu/drm/bridge/tc358762.c                  | 333 +++++++++++++++++--
 drivers/gpu/drm/panel/Kconfig                      |  10 +
 drivers/gpu/drm/panel/Makefile                     |   1 +
 drivers/gpu/drm/panel/panel-epson-bt200.c          | 367 +++++++++++++++++++++
 8 files changed, 918 insertions(+), 40 deletions(-)
---
base-commit: 9ca8ec2d657977718af097b914509fa4fe7e482a
base-tree: https://gitlab.freedesktop.org/drm/misc/kernel.git drm-misc-next
change-id: 20260921-b2-panel-via-bridge-ba42974b612f

Best regards,
--  
Andreas Kemnade <andreas@kemnade.info>



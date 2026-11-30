Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E14DD606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 19:10:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=T72bz8S/;
	dkim=pass (2048-bit key) header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=0JukO2UH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=rEzu8oe67GDzeQshNnfKmVU++PKImndI65yqKH/Xs4g=; b=T72bz8S/rEdKSlTJ9+/clkDqdh
	WLBvCXK6GOIcJOetpaSXTs/KdYaZ19pAgSvwr4COA6zi6mKccGFDRho7QgXC6e+tiRbYvc2osRgPv
	IV1rY/90bxaULs/AKvObdmyvIKwjlTEO/biWvovIB2ta4b6WXfkI5UyXsuG/CgMAqYybXikZIk5N0
	ZrjvpXc7bjGJ3w61AAmbkz057+mwz47JO0QMs5W32MnLaH7H1rNA4R+m7Dw/IhF69kiOIryCg4zbh
	p0sI+8EsMjm8LuMZpBMda4p+lBxZh9VHQvthSLTRYjp8yItnMkJw7sK1rko19z84xpOffPOMX/3ot
	HiiK+RWg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY6lR-00000005iYL-3dYZ;
	Mon, 30 Nov 2026 19:10:13 +0000
Received: from mail.andi.de1.cc ([2a02:c205:3004:2154::1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY6l7-00000005iQN-182S
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 19:09:54 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=kemnade.info; s=20220719; h=Cc:To:Subject:From:Reply-To:Content-ID:
	Content-Description:In-Reply-To:References;
	bh=rEzu8oe67GDzeQshNnfKmVU++PKImndI65yqKH/Xs4g=; t=1796065793; x=1797275393; 
	b=0JukO2UHFSdgrS35hooMw5k9QfrclA+Bmxru5cwq6T8KsRCJMFQCWV2o7NP+S0dQudiJomza7ny
	dz4kV8loA1ndYeqX+MkOVoQvTa3WkyVROzMAGGALkg5KkbJH4LHwNGF8uZa2Cduf/ohi9lPSeIdpO
	1XofkXY0JxZQAB0Xp95dzV9lsxnVPCeZw5uRV/+02KLXyWyP1/MT2sBskUk06rmnVFY46lp/2/2fg
	RC9ko6g9uLMYMXhzy/5Uxp9imVPAMKW5AS+IW41kPD/QjpDpVPjiypJoLSpd+soJddJ5xOwKnq4CU
	MqvZgX1mRMwafCnFOiCrwu8HfytWkRc4B2tw==;
From: Andreas Kemnade <andreas@kemnade.info>
Subject: [PATCH 0/4] video: backlight: Backlight for Kobo Clara 2e
Date: Mon, 30 Nov 2026 20:08:06 +0100
Message-Id: <20261130-bl-aw99703-upstr-v1-0-986a15505ad7@kemnade.info>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAJrJDWsC/yXMTQqDMBBA4avIrB1IDFjiVYqLZBzbKcVKxj8Q7
 260y2/x3g7KSVihKXZIvIjKb8iwZQH0DsOLUbpsqExVW+sMxi+G1fuHcTiPOiW0taM+UIieIuR
 sTNzLdi+f7d86xw/TdH3gOE41dpkzdAAAAA==
X-Change-ID: 20261130-bl-aw99703-upstr-163cfacab9cb
To: Lee Jones <lee@kernel.org>, Daniel Thompson <danielt@kernel.org>, 
 Jingoo Han <jingoohan1@gmail.com>, Pavel Machek <pavel@kernel.org>, 
 Griffin Kroah-Hartman <griffin@kroah.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Helge Deller <deller@gmx.de>, 
 Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>, Russell King <linux@armlinux.org.uk>
Cc: dri-devel@lists.freedesktop.org, linux-leds@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-fbdev@vger.kernel.org, imx@lists.linux.dev, 
 linux-arm-kernel@lists.infradead.org, 
 Andreas Kemnade <andreas@kemnade.info>
X-Mailer: b4 0.17-dev-1b309
X-Developer-Signature: v=1; a=openpgp-sha256; l=1412; i=andreas@kemnade.info;
 h=from:subject:message-id; bh=5TTf4njByvKyNJJvquka86HfmdDV2ANWKtJQwzBgEGE=;
 b=owEBbQKS/ZANAwAKAYRhRfpAKNzxAcsmYgBrDcmnf5B05DiBjwbUXAK1P5B8NOXqLenVFudcE
 B8YpNJ6gKeJAjMEAAEKAB0WIQTY6xCZL0TEE1XHfFiEYUX6QCjc8QUCaw3JpwAKCRCEYUX6QCjc
 8TriD/9d5ydfRMPlqHtc+1utpZGMpkBmtlPVPbT+KI7PEDFtZrRbKGZpAzvVcw+hZQsBjEYAQ+A
 NUg3+jP1RKmsyc0FELgY+OuKWnXOFpHVkINI78Nln3kKQDuJ8p+NEJ8LQC+gLQYcq6u0DtWNZOm
 a58kxQ4uv1BttAtiDIIQdYv57NHt/4t9uXRG25eS3PI2/n04bLnFBvEQXkdn3G2GmeVuwNGMoa6
 nvsni261kL3XbEiRXu1wnH4vDri6qb4hwqUqv3iSDPbZ18l4FnoXWaa4OUEwA2g4AlkHC2gMXjW
 va+ns884kCqPQNK1zdViFXWkQwjigeUyS6z30DDkfTQxPDRIJ76pMbuTbouvVz2V8WIJWARFx9n
 D1mT4dq1GYRkvmaL5unFa72wP8K8cmRjSTm7HkiK1uf1EYugQWuOrXagfBvko5rjgEdURHyJcHK
 ah8xOEXJl3VdE81/rdlynr7qL/0lKBy98nLGvHE8CKG3/TP0AX6jY8I0MY/dCw8TtTWPGsZ8FNZ
 KeNWbN0D5tatPRt6U1vh8vXZb9gmchyCLtuk+NCL4uPgFO3W7bPNezHQhwWtUNAI1WVo2EuhXcy
 84W/WqRKVb9XEgipgN/Z470ewfQUteycREheIjulzDOzOgOOChzhj0GWW0Cv4J05iDFlSkpAtyc
 rfkFa+xOJnFJNtw==
X-Developer-Key: i=andreas@kemnade.info; a=openpgp;
 fpr=EEC0DB858E66C0DA70620AC07DBD6AC74DE29324
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_110953_311291_70BE7E22 
X-CRM114-Status: UNSURE (   9.91  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-23.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add Backlight for Kobo Clara 2e. It has two backlights with deferent
color temperature. Label them to give userspace a hint what it is and
avoid referencing it by magic numbers. It requires shared
gpio support to be enabled for both backlights to show up,
so if these patches are independently merged, there will be
commits with only one backlight, but I do not consider that as
a regression harming bisecting.

Signed-off-by: Andreas Kemnade <andreas@kemnade.info>
---
Andreas Kemnade (4):
      dt-bindings: leds: backlight: Add Awinic AW99703 backlight
      video: backlight: Add Awinic AW99703
      ARM: dts: imx: Add backlight for Kobo Clara 2e
      arm: mach-imx: enable shared gpios

 .../bindings/leds/backlight/awinic,aw99703.yaml    |  96 +++++
 .../dts/nxp/imx/imx6sll-kobo-clara2e-common.dtsi   |  34 +-
 arch/arm/mach-imx/Kconfig                          |   1 +
 drivers/video/backlight/Kconfig                    |  10 +
 drivers/video/backlight/Makefile                   |   1 +
 drivers/video/backlight/aw99703.c                  | 471 +++++++++++++++++++++
 6 files changed, 611 insertions(+), 2 deletions(-)
---
base-commit: b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f
base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
change-id: 20261130-bl-aw99703-upstr-163cfacab9cb

Best regards,
--  
Andreas Kemnade <andreas@kemnade.info>



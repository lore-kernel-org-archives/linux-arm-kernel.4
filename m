Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2F9F606A683
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 22:59:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=sDV6wFUN;
	dkim=pass (2048-bit key) header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=rHOmDr6S
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=jvFNohF/umqR0hk5NcDW9kxGFF+5IyNjF3EZ+4I7gqk=; b=sDV6wFUNYKEp/xhQRZK5VDj2+m
	7RMYRa3HPPkt3HPz0rq5FfPm7SV3TdkW4hOejzhdSuJFdlPKhAqJyvNdpjTZKUURc/wV+MzYkeAay
	Rr6oz//VUQEpltbzrlEtbDvgkEBRhP4amm0qEBhu7jXUNn6uhqrElHPV9O5OHH5YI1rV2sc++NC8P
	MW097lrZVXpNWjluiC6z0GHlT9JMxRd/+X6UcyTJN4qpW64QjAlnrHzUeINY98vBVENtNLpZxRMiO
	fry1zm4T/jVx7/5x7B/K8TOtJLSOieivrEPSflbRHD5XMKiSEgfAyn89wASVf7rpB4l+afKgQjqeL
	k0oba9og==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYtIS-0000000Cy1z-0mJ1;
	Wed, 02 Dec 2026 22:59:32 +0000
Received: from mail.andi.de1.cc ([2a02:c205:3004:2154::1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYtIM-0000000CxxQ-3rX8
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 22:59:29 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=kemnade.info; s=20220719; h=Cc:To:Subject:From:Reply-To:Content-ID:
	Content-Description:In-Reply-To:References;
	bh=jvFNohF/umqR0hk5NcDW9kxGFF+5IyNjF3EZ+4I7gqk=; t=1796252366; x=1797461966; 
	b=rHOmDr6S24mBLvHvgqor009Occo6Qc2mezLxv/G08suc4yNYoxJfJ4nVCPcxk/5MGJVye8E1eVs
	nB2D5pDyZ+mX0aSev4KhRyy9nsuctUyFgHuoar59lKEQXgvLsk0pA6OIqsWInPtk/zRjErjxF/zQO
	vkCaSMBCL92+z7vVOS7ykctz3C4+jU7myJz7AQ6aMBCNAE+Z3xOBOKg/bCT4S0LG1eaajxYSAX0m5
	qzHVjMAEJdc47wUwGIOKfzrdU8qgrOREmLD0si3X0zl46OkCJBi3A4GJkBsa66uUg0AEcIVWQdmjm
	iQzqx7mmzle+r+a1/Q7vX4zJ2LQ7QaQLjR/Q==;
From: Andreas Kemnade <andreas@kemnade.info>
Subject: [PATCH v2 0/4] video: backlight: Backlight for Kobo Clara 2e
Date: Wed, 02 Dec 2026 23:57:35 +0100
Message-Id: <20261202-bl-aw99703-upstr-v2-0-cc41570c0404@kemnade.info>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAGOiEGsC/32Nyw6CMBBFf4XM2jEtBLSu/A/DYloGGR+FtIAaw
 r8LuHd5knPPnSByEI5wSiYIPEqU1i+Q7hJwDfkro1QLQ6rSQutMoX0gvYw5qAyHLvYBdZG5mhx
 Z4ywssy5wLe8teSl/HAd7Y9evndVoJPZt+Gyfo169P/lRo0JzLEjnucqpOpzv/PRU8V583UI5z
 /MXlivCEcUAAAA=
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1865; i=andreas@kemnade.info;
 h=from:subject:message-id; bh=nxABPUwPhAs84+0bnw7Xz8S/oiKgbH7rvJ6nb8+adPE=;
 b=owEBbQKS/ZANAwAKAYRhRfpAKNzxAcsmYgBrEKJzN4FCy02TmCNucDEWAZOFAzNsqsob6TR+h
 HZiHlh2zR+JAjMEAAEKAB0WIQTY6xCZL0TEE1XHfFiEYUX6QCjc8QUCaxCicwAKCRCEYUX6QCjc
 8c+7D/9/TSNryhoYUKtIrBDeLlwazt9aXkuF6RzAw/4wgJv62bkmMMrel2211yAQ9fd7z6ov7xT
 XbkjE87xKCDhZhcv4lw/DKQsC3IppJNN0u4uMUxj/InBK8fwrFHZKlaLCx8Mm8ltRcylAKW7Skp
 7YOz0g8hTWHH2TBnp/Pb2r0wL+qOteZrfje9V5knyzHFGBGI40w5aYtzDNv+/TQzU82EwVz1Kn7
 BsUaXEm75BbrVv/Fq14wYqpW1qYoGalcslScwpbetTK9xCANsrpNFUpnq23faruljwkRNzyVJ5+
 5Ep7/P9ydfTCotN9n+7Kmd1c6xfeKj0tdt32S5cf/G2b7oSBqP0smZsnnVSJjuAswo4UjEnCeXl
 KsaWmN5+vU/Sfdj0U54cpySADKInvBR/FVyIBkU+ggth04GWA1Dz0JD+MuJu7BeLBBPjPd5OtdS
 eMNbO6wI+c8r8BCmeclAk8/p642MPqBLVPIBaOPQId910pvByvHh9I2HIHq3vJ+dCpA6tVXZV+V
 Xr7W1jkpu2zK4F01VO2KEU2DTuOFLXKP7QfNf76QvBnUlxFrBjoCb6DMIjgjbZ5NpT2tNBYJ5yY
 oUxZ4802INj9y4CQKtWl/l/w3avglrDAMRiHz90E7DAFAVE/fircIu8xlnVI825OnaC5zU0Q84c
 PgINASEGMjV4GXg==
X-Developer-Key: i=andreas@kemnade.info; a=openpgp;
 fpr=EEC0DB858E66C0DA70620AC07DBD6AC74DE29324
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_145926_988687_DDAC4E5A 
X-CRM114-Status: GOOD (  11.17  )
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
Changes in v2:
- fix number of zeros in binding and code
- remove fading setting (maybe add bit later with a proper sysfs control)
- remove runtime pm and set regulator/pin directly
- use generic suspend from backlight class
- add some more error checking
- fix gpio error handling in probe
- use named intializers
- remove unused includes
- Link to v1: https://patch.msgid.link/20261130-bl-aw99703-upstr-v1-0-986a15505ad7@kemnade.info

---
Andreas Kemnade (4):
      dt-bindings: leds: backlight: Add Awinic AW99703 backlight
      video: backlight: Add Awinic AW99703
      ARM: dts: imx: Add backlight for Kobo Clara 2e
      arm: mach-imx: enable shared gpios

 .../bindings/leds/backlight/awinic,aw99703.yaml    |  98 +++++
 .../dts/nxp/imx/imx6sll-kobo-clara2e-common.dtsi   |  34 +-
 arch/arm/mach-imx/Kconfig                          |   1 +
 drivers/video/backlight/Kconfig                    |  10 +
 drivers/video/backlight/Makefile                   |   1 +
 drivers/video/backlight/aw99703.c                  | 462 +++++++++++++++++++++
 6 files changed, 604 insertions(+), 2 deletions(-)
---
base-commit: b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f
base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
change-id: 20261130-bl-aw99703-upstr-163cfacab9cb

Best regards,
--  
Andreas Kemnade <andreas@kemnade.info>



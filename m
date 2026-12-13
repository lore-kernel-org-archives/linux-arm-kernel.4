Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6723D606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 13 Dec 2026 09:42:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LIpi6Rxb;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oy1sYuhK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:MIME-Version:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-Transfer-Encoding:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=JOBMnOb4nD1+GLJzYCqI0HDiIZtHoM+XqOjNx6g3+Pw=; b=LIpi6RxbIBP9MKR/GHoWZV9mX8
	WZlOxgoGyA6VUuTAS0bnHK2sSDKOlGyjfxcmkPP8FZs8lhLmvFqRuUWr3JOxiBztEIWZmhxVvKM1V
	1/MdYLV7H500OdxfSudIi2+pjzPrDOG/1eP5Y1lzRKneX4+6dYfg3UwxqGe5saxiqOt98QDubaEcv
	yaPcn/cLQAU63qcl45xVmZSSaQeYsRHd7GrQbc0RZYLc9SXA6UGIP/Pe7cHBa/xXqO8NnbYWV/o28
	dKoj4yrvU+y9vi2NgeuSE6rtTvPmmyZx9qP+ZeTLfSoh+iHcKpKkOQvLL51M3Y3w8LUcoC2+vZidZ
	7gFbnlIA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcg5a-00000004TB1-0Rpi;
	Sun, 13 Dec 2026 09:41:54 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcg5Y-00000004TAe-2xQS
	for linux-arm-kernel@lists.infradead.org;
	Sun, 13 Dec 2026 09:41:52 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id C897960120;
	Sun, 13 Dec 2026 09:41:51 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3B5ED1F00936;
	Sun, 13 Dec 2026 09:41:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797154911;
	bh=JOBMnOb4nD1+GLJzYCqI0HDiIZtHoM+XqOjNx6g3+Pw=;
	h=Date:From:To:Cc:Subject;
	b=oy1sYuhKxo2R0JJznIh7D3JVQUR9YA8Aiu1wSG7CA5Pcmysp1YIhjVS0EHEgVUstx
	 y7PDHhrcdAXW5F4ZdZ8fhuy+UccGchhVP/HszegN0OBu0YonMpJsnMG7FzPCUGtyRH
	 QO4iAYIQWke04dAZmATpaCctcue8KuSN75JLLAtlRS0ix+QBCTIJ6k4pZiqBgU1Dgw
	 dfbfknhmF3EMCI1o5MxXhID5vGQHDs2z/trwwu4O2cRr75oyuCXktrK9kxgK79hQmw
	 Kqrt0lgFR7V7yxdpu7pFW1qNIbrygNMagdj/MpB2iurzC05AClwllQ0GM1G+1EmZ22
	 nyVt++Qwo8DiQ==
Date: Sun, 13 Dec 2026 17:41:47 +0800
From: Chen-Yu Tsai <wens@kernel.org>
To: soc@kernel.org
Cc: Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej@kernel.org>,
	Samuel Holland <samuel@sholland.org>, linux-sunxi@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org
Subject: [GIT PULL] Allwinner device tree changes for 7.5
Message-ID: <ax5oW1ggS9xOpUb0@home.wens.tw>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="9VYyOaRIJqjyKfVs"
Content-Disposition: inline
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
X-Spam-Status: No, score=-21.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,INCLUDES_PULL_REQUEST,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--9VYyOaRIJqjyKfVs
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

This is a follow-up pull request containing initial support for the
Allwinner A733 SoC.

The following changes since commit 36f8ec4c77f60c9303e96a8063d55ac467697648:

  arm64: dts: allwinner: h6: orangepi: Move ALDO3 to Orange Pi 3 and 3 LTS (2026-12-11 01:30:46 +0800)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/sunxi/linux.git tags/sunxi-dt-for-7.5-2

for you to fetch changes up to 2f8e02bf2c902f1cd995dbd770c6c13ee8e65349:

  arm64: dts: allwinner: sun60i-a733: Add PCK-600 power domain controller (2026-12-11 02:16:08 +0800)

----------------------------------------------------------------
Allwinner device tree changes - part 2

Initial device tree for the A733 with clocks, resets, power domains,
pin controllers, UART, I2C, MMC and RTC available.

Three boards based on the A733 gain initial support:
- Radxa Cubie A7A
- Radxa Cubie A7S
- Radxa Cubie A7Z

----------------------------------------------------------------
Alastair D'Silva (1):
      arm64: dts: allwinner: sun60i-a733: Add PCK-600 power domain controller

Andre Przywara (1):
      arm64: dts: allwinner: add Radxa Cubie A7A board

Chen-Yu Tsai (1):
      Merge branch 'sunxi/shared-dt-ids-for-7.5' into HEAD

Enzo Adriano (3):
      dt-bindings: arm: sunxi: document Radxa Cubie A7A, A7S and A7Z
      arm64: dts: allwinner: add A733 SoC description
      arm64: dts: allwinner: add Radxa Cubie A7S board

Junhui Liu (1):
      dt-bindings: clk: sun60i-a733-ccu: Add Allwinner A733 support

Vinicius Pedrosa (2):
      dt-bindings: serial: snps-dw-apb-uart: Add Allwinner A733
      arm64: dts: allwinner: add Radxa Cubie A7Z board

 Documentation/devicetree/bindings/arm/sunxi.yaml   |   8 +
 .../bindings/clock/allwinner,sun60i-a733-ccu.yaml  | 107 ++++
 .../bindings/serial/snps-dw-apb-uart.yaml          |   1 +
 arch/arm64/boot/dts/allwinner/Makefile             |   3 +
 .../boot/dts/allwinner/sun60i-a733-cubie-a7a.dts   | 379 ++++++++++++
 .../boot/dts/allwinner/sun60i-a733-cubie-a7s.dts   | 328 ++++++++++
 .../boot/dts/allwinner/sun60i-a733-cubie-a7z.dts   | 340 +++++++++++
 arch/arm64/boot/dts/allwinner/sun60i-a733.dtsi     | 678 +++++++++++++++++++++
 .../dt-bindings/clock/allwinner,sun60i-a733-ccu.h  | 291 +++++++++
 .../clock/allwinner,sun60i-a733-r-ccu.h            |  38 ++
 .../dt-bindings/reset/allwinner,sun60i-a733-ccu.h  | 129 ++++
 .../reset/allwinner,sun60i-a733-r-ccu.h            |  23 +
 12 files changed, 2325 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/clock/allwinner,sun60i-a733-ccu.yaml
 create mode 100644 arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7a.dts
 create mode 100644 arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7s.dts
 create mode 100644 arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7z.dts
 create mode 100644 arch/arm64/boot/dts/allwinner/sun60i-a733.dtsi
 create mode 100644 include/dt-bindings/clock/allwinner,sun60i-a733-ccu.h
 create mode 100644 include/dt-bindings/clock/allwinner,sun60i-a733-r-ccu.h
 create mode 100644 include/dt-bindings/reset/allwinner,sun60i-a733-ccu.h
 create mode 100644 include/dt-bindings/reset/allwinner,sun60i-a733-r-ccu.h

--9VYyOaRIJqjyKfVs
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEE2nN1m/hhnkhOWjtHOJpUIZwPJDAFAmseaFsACgkQOJpUIZwP
JDCBbA/+PZHzAqQu6eUqsmxGHvGkX/kLwQC0TlvhRIkyY+HgYcGjSDE90xgsF6Z4
0NkLDYlJ0x/qBG8f1pT9Z7B02rJy6n4HQNdwnBDScwC2/sP1KzCp4yGd3B6Tmlhg
3MvWhjzuFktG7MYAgd0e6f07Uq+C7TazHyCYYZVhEA+F4Ad3wgtNmpZMReM1v/bN
CVWD99+6l1np6ndczdRaVefhbdGL07KAnLao/7Dq4t0filH3UQEHCUDoNjGmMMZo
VCb/7UAkDDG6ZIQN9f19swPREtLpYPs21feHPUMOK2La+dbKb1HzPc6xMGtI9b0N
LQRjztWI0VwMVBsZKwbLWXKa1bXTjD1dhFnfo0L8VBmpqtW678i34g5YcGvgLiRa
eIkAME1L7jUOdAr5b0dRaQCcEjJkpcwlPHloVjrQtkWaI8uJGe5w1YTcB1usSMxS
zaBHAXxDzertW5bFhXXDfOuJ3uwSCKfCbXYRoMfqOiXYdVhSWemyguVCmSyInPka
Saj3xgH4g8IwcGkjjwfE0p8CXURjmlaxyi75vMrrmvbMIEa+pjz0Wqo8AH1OR6Yc
L7BtVyWCqH2De7Jd5Qo8irT9dX9nzHnLLYye6n/09LosDlz8NKOkjkF9+Xf6UVJ+
bknv+K5fMviid7Y8ZoMBneUyzfk9JJEN4Edps4J2f/07zhKZoSU=
=eX2y
-----END PGP SIGNATURE-----

--9VYyOaRIJqjyKfVs--


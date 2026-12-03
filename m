Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DA8A606A330
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 15:29:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QW64rGee;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XpktGYx5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=dS+jB3RjAkpqygfi9NSZv0lKYIv0X63V1Hf0FmlAmqs=; b=QW64rGeeu/jFbe
	FdxPQHbmfP+4kStmlVAWdBKuuUJ4KVXSfcfzv8NgNcKNFqFbqVVhbJC5harEOqXvkUARFQhglx4Dq
	o7FgHsXfEY1iBAXbE2GzRaR0fT/PRyQHjIHNWgZ/wCj2apbhKRor6BARP4FFwgJfLZ9WiGsQfVKao
	I4vKikwe6l0VmoTCQoFaXxzoKbtlg+6x4P2v+1sW5dZ17Hy5ij0z/JC0y5eVDrbFVmlWQFW9PWzF4
	y7Kw2/GEwVVJFw0HBkjOY25tXbNemmJnwOOswNebQmXrTDqBByCpBb1ezQm5j8tKFJqrzCnmjXSA3
	ZHlwNhISQ+lP2AN7+gFQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ8h3-0000000F7Xl-2Wvs;
	Thu, 03 Dec 2026 15:25:57 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ8h2-0000000F7Wc-1QOE
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 15:25:56 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 34AF240444;
	Thu,  3 Dec 2026 15:25:55 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6AA381F00893;
	Thu,  3 Dec 2026 15:25:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796311555;
	bh=dS+jB3RjAkpqygfi9NSZv0lKYIv0X63V1Hf0FmlAmqs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=XpktGYx5SOvWdtUNqFt87IAHo4JEiNsNKK/oXm2XSIdo2sEwdN3QFK8tNEvV2ZWiO
	 zvr9mGt5c1YJ7eojPzpJw/8uGNgeVpoxqZNomr/X1mmQoumkrFYUq+PGhgGuPwFycL
	 ru5Yg9Z8vxliBgWimKNKVpDVnreA/vXH7I8toEE7eoZpHX/CKVXmkN8ngLBC6ALaCl
	 VWpeh40vqtZvGj/mCOs4A6dmIn5zrhqmLawmD5NzXRSeME7miwoIotOKHb78ertrEr
	 Y6MGrtSPAa+4aUVu4MiUDnMBALUsS74hLWvqdKNoCXiHdkYkRqDzggaghIzIfeEGI0
	 3z4S+XvsTZpCQ==
From: Krzysztof Kozlowski <krzk@kernel.org>
To: soc@lists.linux.dev
Cc: Krzysztof Kozlowski <krzk@kernel.org>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	Peter Griffin <peter.griffin@linaro.org>,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [GIT PULL 3/3] ARM: dts: samsung: for v7.5
Date: Thu,  3 Dec 2026 16:25:37 +0100
Message-ID: <20261203152537.145637-6-krzk@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261203152537.145637-4-krzk@kernel.org>
References: <20261203152537.145637-4-krzk@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3293; i=krzk@kernel.org; h=from:subject; bh=ZC+36MFpzohuu82QhZYXgkQXsvOolXo9H7Awb5B669w=; b=owEBbQKS/ZANAwAKAcE3ZuaGi4PXAcsmYgBrEYnz6OoF4pATvf9+i2tnf7WP4nMi4CGRY9xTH xTmN9IlTRiJAjMEAAEKAB0WIQTd0mIoPREbIztuuKjBN2bmhouD1wUCaxGJ8wAKCRDBN2bmhouD 1yDEEACJACj8yailxYo9m59X2F5AI8AnXBbGjUQIQX3NbzXTX/d7U/VdW4m8ct/5jgjT8nyW+pd IZ1BVe6l0y4tuf+VTVvmYP/xcV/RpAnK7TE19C3VETr+8Zn8UHmKNd0qwH2sl3smT8NZUc13hud 2gWWcoa0EvNYVki3d7j8kK0c3dJ1E9XEo1kExJkL6KlWUwosYPc2ccIf+d9783zaWIVml/NSeXb rRxzDdwxokIyBphtyyoMg76CsK5uUPeyXOsb2BJo5scQmcXn6yAOq0tQD9SxSCyvFjCy/vS5FXH m7e9X+GdQUgIqQeMymopQwpE7h5ZOU/T1XAV0DlxlY3Nk3SIj8H/WVnrTrERj78di7jIC3W9KoF OVaNSldwsV4ZSec/0Yq/5+GjRNBnXIfgwV72CvUazcfdikW5rst/pkoogSW9CKhAPPNldb8ZOxN QvPTWKmM7oZx/Wt8uvP8ux4n3UFWBKV5mxldKd6v1A2OBDrXhtO0al+SZ3gPPOhcCdQtouqdKtt EBkZiJYmqlROgHm8UO9urOb6TjAoG9yxY77i6Q7pj/naJK5Kp7acGv9mGsC7n6KsTNONfo5PCrR RwrWfJ2pHMKxKipMWFz615H2oCrzct7GqclrgXRTanZ9qbzk4jmAgS+w9trDsf/ab/OaUbnl1fZ D4I5jBkmblhAVwA==
X-Developer-Key: i=krzk@kernel.org; a=openpgp; fpr=9BD07E0E0C51F8D59677B7541B93437D3B41629B
Content-Transfer-Encoding: 8bit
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
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,INCLUDES_PULL_REQUEST,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/krzk/linux.git tags/samsung-dt-7.5

for you to fetch changes up to 601999d004ea467bac8f29196df8af296b08564a:

  ARM: dts: samsung: exynos4412-trats2: exclude memory used by secure firmware (2026-11-26 08:15:48 +0100)

----------------------------------------------------------------
Samsung DTS ARM changes for v7.5

1. Bigger DTS style cleanup from Henrik Grimler.

2. New Exynos4412-based board: Hardkernel ODROID-U2, older variant of
   already upstreamed U3 board.

3. Correct Trats2 memory range, so suspend and resume do not interfere
   with secure firmware.

----------------------------------------------------------------
Henrik Grimler (17):
      ARM: dts: samsung: exynos4: add or remove empty lines
      ARM: dts: samsung: exynos4: order *-names properties
      ARM: dts: samsung: exynos4: sort all properties
      ARM: dts: samsung: exynos4-cpu-thermal: fix indentation and sort
      ARM: dts: samsung: exynos4210: sort nodes by address
      ARM: dts: samsung: exynos4210: add or remove empty lines
      ARM: dts: samsung: exynos4210: sort all properties
      ARM: dts: samsung: exynos4210: use operating-points-v2
      ARM: dts: samsung: exynos4210: align all multiline properties
      ARM: dts: samsung: exynos4210-pinctrl: align all continued lines
      ARM: dts: samsung: exynos4210-i9100: sort properties
      ARM: dts: samsung: exynos4210-trats: sort properties
      ARM: dts: samsung: exynos4210-origen: sort properties
      ARM: dts: samsung: exynos4210-universal_c210: sort properties
      ARM: dts: samsung: exynos4210-smdkv310: sort properties
      ARM: dts: samsung: exynos4210-smdkv310: sort child nodes
      ARM: dts: samsung: exynos4210-universal_c210: fix alignments

Josef Schlehofer (2):
      dt-bindings: arm: samsung: Add Hardkernel ODROID-U2
      ARM: dts: samsung: Add Hardkernel ODROID-U2

Marek Szyprowski (1):
      ARM: dts: samsung: exynos4412-trats2: exclude memory used by secure firmware

 .../bindings/arm/samsung/samsung-boards.yaml       |   1 +
 arch/arm/boot/dts/samsung/Makefile                 |   1 +
 arch/arm/boot/dts/samsung/exynos4-cpu-thermal.dtsi |  72 ++++----
 arch/arm/boot/dts/samsung/exynos4.dtsi             | 187 ++++++++++++++-------
 arch/arm/boot/dts/samsung/exynos4210-i9100.dts     | 125 +++++++-------
 arch/arm/boot/dts/samsung/exynos4210-origen.dts    |  30 ++--
 arch/arm/boot/dts/samsung/exynos4210-pinctrl.dtsi  |  42 ++---
 arch/arm/boot/dts/samsung/exynos4210-smdkv310.dts  |  61 ++++---
 arch/arm/boot/dts/samsung/exynos4210-trats.dts     |  60 ++++---
 .../boot/dts/samsung/exynos4210-universal_c210.dts | 118 +++++++------
 arch/arm/boot/dts/samsung/exynos4210.dtsi          | 179 +++++++++++++-------
 .../boot/dts/samsung/exynos4412-odroid-common.dtsi |   6 +-
 arch/arm/boot/dts/samsung/exynos4412-odroidu2.dts  |  41 +++++
 arch/arm/boot/dts/samsung/exynos4412-trats2.dts    |   2 +-
 14 files changed, 570 insertions(+), 355 deletions(-)
 create mode 100644 arch/arm/boot/dts/samsung/exynos4412-odroidu2.dts


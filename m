Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E263606A333
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 15:26:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ffvl4lGK;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=arJwgNHA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=zB1zvGlIkdV4TBDBxHWVkN/a46xn10GyNDCpp3aGgS8=; b=ffvl4lGKllk510
	ynSJcdFA/qrsAyJScK9vx68VoTGiNEVKBozx1zmuvH8VoSCKx8KbYzmyrhoHPtpZxmUpXhe41wRsX
	e9lVZ1nK73Rx1xqyEy5aoN73411S2UCdTk0mHeLUkAk5GWXiub+uP+B2tK+OyEOWOnxMPtiRM3xL3
	VJyxNIrILz9vRlfn2uum+KsgIfQty4n2KLX6ZAOl1ys86ARhJTegMU2R+gn30jhon+NVOJQBDlev7
	B7Tnl3VhR2zKx1Kbrrcws7QITVQy0TGBVo1Fn5RZQS8II3BdETJ459zMjxRJv4IBI0NFnpCEX7WJ7
	0Cwt79Oq772QGJP6ec0A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ8h0-0000000F7WK-3kzp;
	Thu, 03 Dec 2026 15:25:54 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ8gy-0000000F7VN-2sN4
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 15:25:53 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id EE0C862A23;
	Thu,  3 Dec 2026 15:25:51 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 849571F00893;
	Thu,  3 Dec 2026 15:25:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796311551;
	bh=zB1zvGlIkdV4TBDBxHWVkN/a46xn10GyNDCpp3aGgS8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=arJwgNHAy961dI8W5DBQEV91TuylVFEFa3iNcaD/yjtf8xpEnfq31TitEI2rpD8Jy
	 xrsoHo+pJn0Tm21diay4G4RYVRyW1x9URH/BSg4Fi9iEXEurwg9rfP+jPSIJL91EJm
	 jHTkxk8TBSWemMFZAEV5eL8xy85U4nZA1cSyiocIRF0bkaVhFQfZQHmjNDPAotxRxq
	 tXfSPJ2GQkXNqTqFDTbPBUGZFKQPflTNcZL9O7t8v9LX8NosZEaoMj0zbXl0G+7HXa
	 AeNJYmrHMfWcOZheDDAgHRB5tfgmluuDNbfzaRd02vBLitPdDsGP4v1BaZ1JmdgkxR
	 cSMh3CmDs4wyw==
From: Krzysztof Kozlowski <krzk@kernel.org>
To: soc@lists.linux.dev
Cc: Krzysztof Kozlowski <krzk@kernel.org>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	Peter Griffin <peter.griffin@linaro.org>,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [GIT PULL 2/3] arm64: dts: samsung: for v7.5
Date: Thu,  3 Dec 2026 16:25:36 +0100
Message-ID: <20261203152537.145637-5-krzk@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261203152537.145637-4-krzk@kernel.org>
References: <20261203152537.145637-4-krzk@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3130; i=krzk@kernel.org; h=from:subject; bh=Fzby9rEeTbjwC28jYcc2fXOC5FkHmNYyVxdai7RccwM=; b=owEBbQKS/ZANAwAKAcE3ZuaGi4PXAcsmYgBrEYnye3zOAotpI0kA2ppsekC4AdWX7qgn/dWkO NH/fwnDH0SJAjMEAAEKAB0WIQTd0mIoPREbIztuuKjBN2bmhouD1wUCaxGJ8gAKCRDBN2bmhouD 14uWD/9ywfmxnl0S/S9U6KI45U5Vs5bDqHNpoEi1P4Xbt+7tPxc4vHJx2v28hXry/JSPebYO3hG T86oYDXqAzQgKF8g2fz3VL6r6FtdSfoWd3XGsLlb/kgMSlcV/StInQDDiQ1UVTZQUO7qz+rtMEC xQfZlHyAuJBSCM1xe5n1CHxeoPjdPrDgdpKOC5Az4fkAdEyW1PKO8A/IIxBa4ntvEtmmld1gNfh 8jzgdskkoji8juyODJi+C0ncrdseR3qwy+M52il1he58j0cdzHx9XlmI9GYYBBxAmnK7selXC3P jSilA2ijI3QdTaAop+qNdMr6TL2IMFf0yqBNHyKlRqS45PSMQNBE48KXin9gO8nzHAvdl1f+DsR xRYPhvNUb1q7KwF5JJAhVkzmOfla99/xlZOkbNkYNk4pGc7ihNy7pq2hUOqIUG4bWWL5p2WZ1Xn p0fDMF9nsu/hp9lzpOKba9Imx0jFTSTkUzCxEi15k9mgzUhZA9/PMODlZNkMtZx2goRnfbgjU2B BYpnM8pw7ZkHW3lgPE4Q9FKo6v1BxlSE5BecV6V73EK1lvP/QyDxKOF1tPwr+GeSUO81A+gTmpY oCBEfOiUyWZqaSwXFicKd6wPrWQg+hCvGUO+ZVDh5zeTKZHaTQNN6Tca2OQZbDzZvAiieZ3Xos+ qccCGEapvMfDXdw==
X-Developer-Key: i=krzk@kernel.org; a=openpgp; fpr=9BD07E0E0C51F8D59677B7541B93437D3B41629B
Content-Type: text/plain; charset=UTF-8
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

  https://git.kernel.org/pub/scm/linux/kernel/git/krzk/linux.git tags/samsung-dt64-7.5

for you to fetch changes up to 9fc107eb98607171cc06f6a0cc429c73ed285e33:

  arm64: dts: exynos: gs101-pixel-common: add BC1.2 completion time (2026-11-29 11:29:47 +0100)

----------------------------------------------------------------
Samsung DTS ARM64 changes for v7.5

1. New boards: Samsung Galaxy Tab A 10.1 (Exynos7885), Samsung Galaxy
   A20e SM-A202F (Exynos7885), Samsung Galaxy Note8 SM-N950N
   (Exynos8895).

2. Google GS101: Add thermal management.

3. Exynos850: Add ADC.

4. A few improvements here and there.

----------------------------------------------------------------
Alexey Klimov (2):
      arm64: dts: exynos850: add ADC node
      arm64: dts: exynos850-e850-96: add soc thermistor node

Amit Sunil Dhamne (1):
      arm64: dts: exynos: gs101-pixel-common: add USB-C PD timer and revision properties

André Draszik (2):
      arm64: dts: exynos: gs101-oriole:: Revert "arm64: dts: exynos: gs101-oriole: add pd-disable and typec-power-opmode"
      arm64: dts: exynos: gs101-pixel-common: add BC1.2 completion time

Geert Uytterhoeven (1):
      arm64: dts: exynos: gs101: Drop CPU masks from GICv3 PPI interrupts

Henri Ommer (2):
      dt-bindings: arm: samsung: samsung-boards: Add Samsung a20e
      arm64: exynos: Add support for Samsung Galaxy A20e

Sam Protsenko (1):
      arm64: dts: exynos: Drop deprecated regmap from reboot node

Trần Trung Nhân (2):
      dt-bindings: arm: samsung: Document greatlte board binding
      arm64: dts: exynos: Add initial support for Samsung Galaxy Note8

Tudor Ambarus (1):
      arm64: dts: exynos: gs101: Add thermal management unit

Umer Uddin (2):
      dt-bindings: arm: samsung: samsung-boards: Add bindings for SM-T515 board
      arm64: exynos: Add initial support for Samsung Galaxy Tab A 10.1 (2019, 4G)

 .../bindings/arm/samsung/samsung-boards.yaml       |   3 +
 arch/arm64/boot/dts/exynos/Makefile                |   3 +
 arch/arm64/boot/dts/exynos/exynos7885-a20e.dts     | 123 +++++++++++++++++++
 .../arm64/boot/dts/exynos/exynos7885-gta3xllte.dts | 129 +++++++++++++++++++
 arch/arm64/boot/dts/exynos/exynos850-e850-96.dts   |  22 ++++
 arch/arm64/boot/dts/exynos/exynos850.dtsi          |  12 +-
 arch/arm64/boot/dts/exynos/exynos8895-greatlte.dts | 124 +++++++++++++++++++
 .../boot/dts/exynos/google/gs101-pixel-common.dtsi |  12 +-
 arch/arm64/boot/dts/exynos/google/gs101-tmu.dtsi   | 136 +++++++++++++++++++++
 arch/arm64/boot/dts/exynos/google/gs101.dtsi       |  28 ++++-
 10 files changed, 580 insertions(+), 12 deletions(-)
 create mode 100644 arch/arm64/boot/dts/exynos/exynos7885-a20e.dts
 create mode 100644 arch/arm64/boot/dts/exynos/exynos7885-gta3xllte.dts
 create mode 100644 arch/arm64/boot/dts/exynos/exynos8895-greatlte.dts
 create mode 100644 arch/arm64/boot/dts/exynos/google/gs101-tmu.dtsi


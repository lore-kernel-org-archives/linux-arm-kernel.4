Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84893606A336
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 15:26:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FWwqLz4K;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oBuQNEzz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=vqTyRtIlysX0G1B47PKk5CU2zOzpbZiNCjvi31351F4=; b=FWwqLz4KeOkihfhiJFnM6mrWJh
	bWORFesr6nTquEyAxasa+sV/0AKoOpLZaqNnSD42fVSZZGZ7c8PzaJEXXhGZw7BvFrCKaa2pzh7AV
	y5+OGiWvjUWTfkF7y69FXkb3I9/jAaEC8/elhqcLgE3duxQunDC7lni1NllhXVlYbAjA8OMnC2NoZ
	vZLdrOndUsr3b5C5L1iRPDNbileOVDraTE/sNPHpC17yirXC+zgJyGbfWIT7hvR2qOLIZHCaQCXtR
	mhKl75zM54WRqxiSWYVNkESc57u6L/3fCeLvAeUROlYv/J6gpTd5L0O5OdJ8g35U17GfMvDCtGuOj
	CXfdsPNw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ8gw-0000000F7V7-3Dfr;
	Thu, 03 Dec 2026 15:25:50 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ8gv-0000000F7Uy-0LNx
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 15:25:49 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 3850B62A0E;
	Thu,  3 Dec 2026 15:25:48 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5B3F41F00893;
	Thu,  3 Dec 2026 15:25:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796311547;
	bh=vqTyRtIlysX0G1B47PKk5CU2zOzpbZiNCjvi31351F4=;
	h=From:To:Cc:Subject:Date;
	b=oBuQNEzzfzdhrgGuVmBA/mqDPM5std+z1Ai6fpga8TLvNfr9eSO6JfUsHTPVboq+L
	 NgOJrcOGrk1WD/UJJHmBRffgnMSANd9sAN3ykXYl4sYaWbYiifEF1R6ya6YytVbixQ
	 FUTPBURbmVyPPB4NZ5mFXLRp7G9HvA/gUE7c4WnDri9f/tTk1Qz4157LAeJa7GpYF0
	 rdrifakw3EUX+0j/BMGJlnipU4tP7eZOv8kiis2KbkMS0DmN/49CGDrwCGgQNn/Kcy
	 FHWeUC2rAyHoDxvAsP5081yGcDJUAiYX7tMaqIG4t1pA9LkrH9j5dVdyDgFOsuyVsa
	 j66xjZZ2xBUYg==
From: Krzysztof Kozlowski <krzk@kernel.org>
To: soc@lists.linux.dev
Cc: Krzysztof Kozlowski <krzk@kernel.org>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	Peter Griffin <peter.griffin@linaro.org>,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [GIT PULL 1/3] samsung: drivers for v7.5
Date: Thu,  3 Dec 2026 16:25:35 +0100
Message-ID: <20261203152537.145637-4-krzk@kernel.org>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1315; i=krzk@kernel.org; h=from:subject; bh=SQOymlbz54bLsMkajsSZrTeoj5y1KEa6+b84Kv8KeZY=; b=owEBbQKS/ZANAwAKAcE3ZuaGi4PXAcsmYgBrEYnxkSoSNQ6XGffPsTT0E+aW4ury9EVnjP3+E 9Vp5+apgNmJAjMEAAEKAB0WIQTd0mIoPREbIztuuKjBN2bmhouD1wUCaxGJ8QAKCRDBN2bmhouD 1441EACDBqqYoM/+m4vqUXlgrLUe8iXm4cQSsc9c1R7GODreXtQHXjCbdJoE4FcMIBM6E6sotX2 wbfH+Iqti+wj0HKSvNxBLUTGSaACiQrtzLi9DEUGAazDLRVOPILZnrUPnq9e0sFBSEj/DQp+6HO bIxQxHhktuKqSoearc/3oQDZe0nPMU0agamQNY4iGnUeqaGD9KZNTD0ips7lZ8AqbitIrj3QVUo 1iJ+HMKrfRAKBf42GP9/SuDe/PdlEAE4jsWSdY4uTNUSHb1kjxRkcrjIiieMwvzwNUbM0wQwY6/ 4+L/tbY7H1MsWL+vjeIKAsOxIJ5QFxQIPEQY+paDB7IQinboQaY+F4nFFPXZWaGT7Mptvtw1K7k hbDwMigfs8Ge2BtgK5Ul/DntYp6GymmhdTu74z5S4F0P42ZHESlC0xIENnZz2kaIfr1cGqLw5LT x3IvUUd/ILvHUVHSfwTqpQWV8qA0FIfJfDzmoQGQPPtpOSQmrCUh2sI+5r3N+fEbP1Fkq5ZVe3H uuXRxopZMAWQ2cbHcjmywyEaS5FUXTe5ORmgMUvT4eADazK4860neGHH4L+UO84slGuX+Y65A/b TieVIFxaPRTN99fz04UbkjlpN/vudgHLxEBZjL9J0RHNR0+3Pkr5YQadIz9UukmzGKdj7Fw5i3w cf4GmJaiBB+s4LQ==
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

  https://git.kernel.org/pub/scm/linux/kernel/git/krzk/linux.git tags/samsung-drivers-7.5

for you to fetch changes up to 45c8e9469b692b45920d2a238003a5f8362b05ac:

  firmware: samsung: acpm: Don't use pdev after putting it in acpm_get_by_node() (2026-11-26 08:20:41 +0100)

----------------------------------------------------------------
Samsung SoC drivers for v7.5

1. Document compatibles for syscon/sysreg on Exynos8855.
2. Correct error path in firmare ACPM driver interface exposed to other
   drivers.

----------------------------------------------------------------
Alim Akhtar (1):
      dt-bindings: soc: samsung: Exynos8855 SYSREG compatibles

Krzysztof Kozlowski (1):
      .get_maintainer.ignore: Add Krzysztof Kozlowski

Suyuan Wang (1):
      firmware: samsung: acpm: Don't use pdev after putting it in acpm_get_by_node()

 .get_maintainer.ignore                                            | 1 +
 .../devicetree/bindings/soc/samsung/samsung,exynos-sysreg.yaml    | 8 ++++++++
 drivers/firmware/samsung/exynos-acpm.c                            | 2 +-
 3 files changed, 10 insertions(+), 1 deletion(-)


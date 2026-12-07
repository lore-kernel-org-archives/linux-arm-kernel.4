Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C157F606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 05:15:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GWcuFtGj;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MRrClk+d
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=REnMsFVPg7OIz2LrKz1U1MbBdlfzkfyqyjAmsl93DUo=; b=GWcuFtGjL77U+fZLiJtELCtWgh
	IEVgsSLATPA7Wpaw+XUqTVau7zoE66UEUt8GIfx28mYIAEvNZxk+v2V2IwU/wZfi+zCCuSmMEoaut
	HGQFAyVdeOW8+Ip39F1RJzixVyNntoOVSpHSk1Sm9261PoETbV9NqmwPW1zxmVngAu8VIaCn5/lNa
	Pp6MnoglCy8Meq8nMiTtPCC2FQWRWUFQu9lRFNSCutvMMC8DuRDJttd0pvKaEt1O+Pt+EpPSKEHCB
	0ywTv9c0uX5Xd+0Bcfb0F4aC6GUiZcsUGbrBUq8wmaYMfT+LL4qmjjAlDuykwEE0Y6dLW2PmQWou2
	L20i4t5Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaR4L-00000004eAm-1QEK;
	Mon, 07 Dec 2026 05:15:21 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaR4H-00000004eAe-2OCi
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 05:15:17 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id B5BB06011C;
	Mon,  7 Dec 2026 05:15:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 94F8F1F00A11;
	Mon,  7 Dec 2026 05:15:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796620515;
	bh=REnMsFVPg7OIz2LrKz1U1MbBdlfzkfyqyjAmsl93DUo=;
	h=From:To:Cc:Subject:Date;
	b=MRrClk+dES0phcQ0sczCrbT/MOUoDdoAUHvcRfiCEFm8r0Hi3K6PCaDeR8HiTzAxG
	 BOsVhJnEwH1So3g24sFrqdSKDwSK5y5BeItf0OkEwlW7sUMr0COdNI5vAdmV1a2mqD
	 kcdsKMfFH6W54C9aIzOR39ZFFF4IPSKnuVqwqcdJyGHbuc97HMrc2GYYaQB4rzQVw3
	 iHLWbMeKBLs5jlz3TZUT3Ik6PBdrg+ceTPjwGxCPAq+NMofxzozjYcUO1NpEn5ivPQ
	 5hWsOVbchTbfKjsX8UTtgnriPRXHQkzVD48oz80Q2EGtuYEhX2wOo4X1G5CR2FlJNl
	 uVliV8lAjYP9g==
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Linus Walleij <linusw@kernel.org>
Cc: Krzysztof Kozlowski <krzk@kernel.org>,
	Sylwester Nawrocki <snawrocki@kernel.org>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	Peter Griffin <peter.griffin@linaro.org>,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-gpio@vger.kernel.org
Subject: [GIT PULL] pinctrl: samsung: drivers for v7.5
Date: Mon,  7 Dec 2026 06:14:57 +0100
Message-ID: <20261207051459.576858-2-krzk@kernel.org>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1878; i=krzk@kernel.org; h=from:subject; bh=EWc2nC9rSUAfB8tpV81Px2PBztV8+EcnQ6F7Fa4yVvM=; b=owEBbQKS/ZANAwAKAcE3ZuaGi4PXAcsmYgBrFkDT3WBGlJWoz2UqQCwod72XmqKiMysCUNglq AKqeeST3d6JAjMEAAEKAB0WIQTd0mIoPREbIztuuKjBN2bmhouD1wUCaxZA0wAKCRDBN2bmhouD 196OD/9dt3qadD5Wiiw20n0Mo56VgSdWrmyIjVy6p7XgfanIgzyWJCPH62fsUrmf7NjkN5af6w4 ntf9xU6nHKLvLUXiZjZ21NgX8dKVR2bBUgi+KkoSRJ2Fpt5ZCmTzGzfzW1HvqmJVPGonWB/FS7M 7ShKyhaszIlDmxrJg75xU4zKwg7ciuvnxLAmu7+1YSI/pFUF27+x4LOPhay3P7Gn9Zra9PM2NRi yhYc4+p4ZvWHgjYTUUlycDz1PecQ8Xo3gGieUwa/hGm6bNckrnToBtr8gwfsBVE13MjG8i2RQeq vd2n9/Ofh8WcpITPkNfCK/RVpat3XyaLiulJ6BQVeBc2t8pKCWwYqSSfCDrL0SLqdBnCUp3giZW B6X0CLbCY6vHxJ0S0nfhZaMXEo165Mu9QlXbu5uqiTDcMMP5yy7Zp37JaDzlwOmZ0t6xvC7cvBz UyFqXQQRgIzdBIvSJoCG3rX9evNHR8CW08DFNpdnhKfr8zeLIfjaOctrJoFm62maPwawuSs30Hs HdcklBOFPGgtZdP3mc1rvl3IF+r+js0UYPok+Me+NqRntY/OHlO/X+zxG7f6NlqJbKu18yYIfcf smzsrEs3C21KRd3KyoDaHBF3DiISoSMvssPvwSD2+BLQjhfNpKZqwhlN9dJILr3dzOvlncQvzmw nhAYutogUSQM6qQ==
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
X-Spam-Status: No, score=-24.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,INCLUDES_PULL_REQUEST,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/pinctrl/samsung.git tags/samsung-pinctrl-7.5

for you to fetch changes up to d795f062a8d693600b8bda45ad820ac39ef2b9e9:

  pinctrl: samsung: keep bus clock enabled (2026-12-01 06:00:04 +0100)

----------------------------------------------------------------
Samsung pinctrl drivers changes for v7.5

1. Add support for Exynos5515 SoC pin controllers.
2. Use safer snprintf().
3. Google GS101: Do not toggle the bus clock on each register access,
   because it does not work well with PREEMPT_RT.  This was probably
   also too granular approach with overhead for each pin handling (like
   acking IRQ).  Instead just keep the clock enabled after probe.

----------------------------------------------------------------
Aiden Isik (3):
      dt-bindings: pinctrl: samsung: Add compatible for Exynos5515
      dt-bindings: pinctrl: samsung: add exynos5515-wakeup-eint compatible
      pinctrl: samsung: Add Exynos5515 pinctrl configuration

André Draszik (1):
      pinctrl: samsung: keep bus clock enabled

Bill Wendling (1):
      pinctrl: samsung: Use snprintf() to construct pin bank names

 .../pinctrl/samsung,pinctrl-wakeup-interrupt.yaml  |   1 +
 .../bindings/pinctrl/samsung,pinctrl.yaml          |   1 +
 drivers/pinctrl/samsung/pinctrl-exynos-arm64.c     | 119 +++++++++++++++++++++
 drivers/pinctrl/samsung/pinctrl-exynos.c           |  80 --------------
 drivers/pinctrl/samsung/pinctrl-exynos.h           |  20 ++++
 drivers/pinctrl/samsung/pinctrl-samsung.c          | 111 +++----------------
 drivers/pinctrl/samsung/pinctrl-samsung.h          |   3 +-
 7 files changed, 154 insertions(+), 181 deletions(-)


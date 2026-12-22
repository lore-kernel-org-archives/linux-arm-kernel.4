Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0311606A334
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 17:05:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dEv8Cuq9;
	dkim=pass (2048-bit key, unprotected) header.d=arndb.de header.i=@arndb.de header.a=rsa-sha256 header.s=fm3 header.b=G6X8ZYVa;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=XEg8WAt9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Subject:References:In-Reply-To:Message-Id:Cc:To:From:Date:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Sc0XRFljENMTknHW6PBusZnj4QmlXdUN3N1SNmBTGlc=; b=dEv8Cuq9TJHWbq
	w0Z/bXqnzgKI5/PUqnzU66cGLOWr7VGjgyUE7dhOXLOC6cW2IcItOQU4oi4KxQjgR33fgkQ7lM8Fr
	5orihjHS+FChYXqSZhbgc4SgFYAAnDnEpftxWKtoVBuoVpjZP6syNSTQQuFENcGYQUnCQp+uCRNsD
	003IuIpbcIM+71Ltund/0qw9T0oVc2spc1rWVrxBRErJ6bGyFVLBfwSgwR/gdHh01rugg11iPzbWB
	jrdhyHmPZs/jtu9qwfIhx2sQBUefB/AOrFCyA0AMFxLS+5xJfUnSoCV/QDFFSjWFtxXgA9TwgGkfo
	b8l+T/Qz0FYWzk/39O4g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg3Iz-0000000B9zf-3llw;
	Tue, 22 Dec 2026 17:05:41 +0000
Received: from fout-b7-smtp.messagingengine.com ([202.12.124.150])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg3Iv-0000000B9x4-3WsM
	for linux-arm-kernel@lists.infradead.org;
	Tue, 22 Dec 2026 17:05:39 +0000
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailfout.stl.internal (Postfix) with ESMTP id E75341D00185
	for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 12:05:36 -0500 (EST)
Received: from ams-imap-03 ([10.64.2.23])
  by ams-compute-02.internal (MEProxy); Tue, 22 Dec 2026 12:05:37 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arndb.de; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1797959135;
	 x=1798045535; bh=Sc0XRFljENMTknHW6PBusZnj4QmlXdUN3N1SNmBTGlc=; b=
	G6X8ZYVaiiwitTcIhDKm4iAHoHeT6M3HwOwLWpoIwRrULgyV+4qjJWWxO1++bADm
	6rSWGuYQSfahQH5PqZ8odqXwHJA4rSgZIkCRY2LwaO4Cmu+J11rQn4UMx9qOdlOX
	cZSwKco1c7cfsqaejbo14qSy4m/pATCJashh8+Z6RHXX+3ttm6S1L/qFO5KN/Kqf
	zIGHq9tbgS46t8QXj5of2rCIrHJGTeQVnNMR+j5BxDUqzQ6D3w0uIzpLO/R1QoXx
	ilqCdxNTq7zGl5Am8hO+dmafQg0/4qmtVGIFZCjg+RcJdCAGv0y2lEuDG8A/nzyX
	+A5SMQ3VNi0PKdxDPTzYJQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797959135; x=
	1798045535; bh=Sc0XRFljENMTknHW6PBusZnj4QmlXdUN3N1SNmBTGlc=; b=X
	Eg8WAt9RkwzRLxFzQVkojwzd5YpF4N+8ZA4XkMYghoDEhE0nG4aOulwmes7gSJx4
	1baT76e9UdaZ/aI4Q8TEV9iL67u9UVnHGOdIX+ymaeTkqsD2YQZCfh668QyOnYxs
	9a1p9FQsap0kTIMtudhc2ZgnqDs0RLGdr3nPMf4ziP6FKwgeWlxbjNXk+tH8YwEJ
	jiD5s5DXXt+0Tm2Eo9EjuCaQ+lsTLeVRjpAadZd49ApIHPxPHQ7GuLtbZ5yrMkqH
	rwsfUTOUis9D2eqUkfHGjyzmCanonOV5g+Q58l5lt7D55dBCA8jhu+GD0Mg+Ux3J
	anDxWEpM/0mrl7rTX7VFw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=arndb.de a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797959135; d=arndb.de;
	mf=PGFybmRAYXJuZGIuZGU+;
	rt=PGxpbnV4LWFybS1rZXJuZWxAbGlzdHMuaW5mcmFkZWFkLm9yZz4=;
	s=fm3:rsa-sha256:Jl4xcHunIXkq4PQG5k41KYLeh57alQNHph449pvlndbRYMu
	yRgzm3NjpoTEPLnpkmtyHQhbHBWW6/Qerni7jnn+Gtn2eObHyBXpQP0sZt3r1puT
	cVwFrDSt35uRvBvpDH3krN/Fw5WkzTg1XcMKL580Mczj6YVqk/IIyOEohfPqoOmk
	9yZ5Yg4tTzYywEjAEj5KMy15vAbznfxq9Y/IlGmIC+k7fnTKIx4xYurFi1nknl83
	LJ6HU+MIKFpFNVk0jRgh3dxAukE1PHrWIveth4yoJMzl/e302vkCHzSvaE3Tpjy8
	TCQRjj0527sBHgxl5zmyfXkA80IqOhyqOUp47Lw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:hAiuN2T/sEOhEUWqqfaEtIFobjc3rPtZLtXJxGf8pmc=:oaY/D7jdgHNNjRsNk4VWGN6+HsGx/ghRjjWMBTZmGKI=;
X-ME-Sender: <xms:3K0qa_iq4fMpFxxAfd8lWar9xlRJS82OvNqZlJ2DytJwkrbKvXDkLw>
    <xme:3K0qa21v3x4gc1LyiTZKbuBuC809DFKHpKrTzxk36bmRzndfn081o0VK3dia3oeta
    pnnApPvynNwttBk1HbfNSqC7Y_lAmgcRYA0q_b4xuE6ejEnsb80O4s>
X-ME-Proxy-Cause: dmFkZTF/ZDswK4DszUsS66gPNI7JpPaevKmBYYx6ipH/yZS+ZTcve1df0Kqeg7nVoPDfll
    GA9RctkjrH2XqIp8dvruByi4gMeTKH2DA6t2SzrOLza4v2ob35lKJJ/dXnU8DK9x0BjqIj
    FNbFSHNTJOXKHopYRx3qfwk0ozdAS0mpuHfNkif3NW7Qaj2rHP4x23Bb0op3WBP8eZVLsL
    8W19mUs+kgyChcNSc/Ye65IHzkH4VEDb7BT7FX1op6cZJhnL9KLZJOash6jlsjlBEc8WLP
    3VOls5JOqrnihuC17+wODPtDVe4NMMCumJRHYauWDxsRAgYyq7JIoIWQvfDalLdOyT4fq9
    2NIQ+TjqHLmf8meqYiz06VtZdnC5Aju/bfYFO8sViKY1K1QxaykiejcJ/sYg8+oLHICDD/
    knM2msJRuQ6Oa5hWSIie0LxoHyUQ/Sdn/voqv9iz34qiat9RnsBhTSShxfqUBzBAxpAPSx
    2GuCWduMljB/XK62WxCz/sV85lCs+RPW4UJS18ngA6/ITV/qAm+5ZR8H/m0COBC3BV76VS
    QUKtEzDjKzu6SImlw+shcn9fuZ4eX6hUwSBVQ6sJ+ia57LR3yWZkRI5VUADPm5GU8fh3Zm
    22ES2j6CGNl9ie6nHbwOnqU7e/RwmLysYdz165pZCgkv3TGgmSH/Ii8BykxQ
X-ME-Proxy: <xmx:3a0qa5Oh8nwXjrwDuuP0WKpi82ZIt_GYYWIHvObwIvQP_eIZF8Z2jQ>
    <xmx:3q0qay3EKbls5ucGETgwNQAo1qs82acZfA7xhSjrHqP3CUhczer-9A>
    <xmx:3q0qawmIl9_Ze9xAkWA-hH7DuMJgeJRVY5-mcMCpnXtOGxbiR-mQTg>
    <xmx:3q0qaxUsqhPmuvIDdQffZUAMptGP74uHmxVelGzLuGAecafboodReg>
    <xmx:360qa8HAlkxI9diYSELNeW0FUZGqfmlmFCLOiGwbLIT6MVnBfROqbHXQ>
Feedback-ID: i56a14606:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 8976732A009C; Tue, 22 Dec 2026 12:05:32 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 18:05:02 +0100
From: "Arnd Bergmann" <arnd@arndb.de>
To: "Linus Torvalds" <torvalds@linux-foundation.org>
Cc: linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 soc@lists.linux.dev
Message-Id: <d03eccff-966d-48d4-b19b-4d3b4d0f66f0@app.fastmail.com>
In-Reply-To: <9d9b755a-1db6-4f65-a62d-0dc9b505b067@app.fastmail.com>
References: <9221c135-d5b2-47ed-bbc0-a226edc5ac10@app.fastmail.com>
 <be5bdc31-251d-429b-b211-690d58f781a5@app.fastmail.com>
 <635c4f16-b6b6-45f5-a656-e7d41d8028d6@app.fastmail.com>
 <f77ac266-08c1-463a-be3e-654bcde93e5a@app.fastmail.com>
 <9d9b755a-1db6-4f65-a62d-0dc9b505b067@app.fastmail.com>
Subject: [GIT PULL 5/5] soc: defconfig updates for 7.5
Content-Type: text/plain
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_090537_964976_BD64D225 
X-CRM114-Status: GOOD (  10.23  )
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
X-Spam-Status: No, score=-21.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,INCLUDES_PULL_REQUEST,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The following changes since commit aebb7274476403040d582c61478df8f4a7bf9cd3:

  Linux 7.4-rc3 (2026-11-15 14:30:11 -0800)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/soc/soc.git tags/soc-defconfig-7.5

for you to fetch changes up to e6553fd396a28330a017a6a961c596321b7d46b4:

  Merge tag 'qcom-arm64-defconfig-for-7.5-3' of https://git.kernel.org/pub/scm/linux/kernel/git/qcom/linux into soc/defconfig (2026-12-16 22:12:03 +0100)

----------------------------------------------------------------
soc: defconfig updates for 7.5

As usual, several newly added drivers are enabled in the arm, arm64
and riscv defconfig files.

The u8500 SoC specific defconfig gets a major rework to get it in
sync with Nura (formerly PostmarketOS), which is what the remaining
users are likely running.

----------------------------------------------------------------
Antonio Borneo (1):
      ARM: multi_v7_defconfig: Enable ARM_SMC_WATCHDOG

Arnd Bergmann (8):
      Merge tag 'soc-v7.5-teo-arm64-cpuidle' of git://git.kernel.org/pub/scm/linux/kernel/git/linusw/linux-integrator into soc/defconfig
      Merge tag 'soc-v7.5-teo-arm-cpuidle' of git://git.kernel.org/pub/scm/linux/kernel/git/linusw/linux-integrator into soc/defconfig
      Merge tag 'u8500-defconfig-v7.5-soc' of git://git.kernel.org/pub/scm/linux/kernel/git/linusw/linux-nomadik into soc/defconfig
      Merge tag 'tegra-for-7.5-arm64-defconfig' of git://git.kernel.org/pub/scm/linux/kernel/git/tegra/linux into soc/defconfig
      Merge tag 'ti-k3-config-for-v7.5' of https://git.kernel.org/pub/scm/linux/kernel/git/ti/linux into soc/defconfig
      Merge tag 'riscv-config-for-v7.5' of https://git.kernel.org/pub/scm/linux/kernel/git/conor/linux into soc/defconfig
      Merge tag 'arm-soc/for-7.5/defconfig' of https://github.com/Broadcom/stblinux into soc/defconfig
      Merge tag 'qcom-arm64-defconfig-for-7.5-3' of https://git.kernel.org/pub/scm/linux/kernel/git/qcom/linux into soc/defconfig

Arpit Saini (1):
      arm64: defconfig: Enable ILI7807S DSI panel driver

Artem Novak (1):
      ARM: bcm2835: make RPCSEC_GSS_KRB5 modular

Bartosz Golaszewski (1):
      arm64: defconfig: enable the SerDes PHY for Qualcomm SA8255p

David Heidelberg (3):
      arm64: defconfig: Enable Maxim MAX1720x fuel gauge
      arm64: defconfig: Move bq27xxx into a module
      arm64: defconfig: Add modules for Qualcomm charger and RRADC

Geert Uytterhoeven (1):
      ARM: shmobile: defconfig: Refresh for v7.4-rc1

Krzysztof Kozlowski (4):
      ARM: defconfig: qcom: Drop Qualcomm SoC drivers with defaults
      ARM/arm64: defconfig: Drop redundant Qualcomm interconnect entries
      Merge tag 'renesas-arm-defconfig-for-v7.5-tag1' of https://git.kernel.org/pub/scm/linux/kernel/git/geert/renesas-devel into soc/defconfig
      Merge tag 'qcom-arm64-defconfig-for-7.5' of ssh://gitolite.kernel.org/pub/scm/linux/kernel/git/qcom/linux into soc/defconfig

Lad Prabhakar (1):
      arm64: defconfig: Enable Renesas RZ/N1 RTC driver

Linus Walleij (16):
      ARM: configs: multi_v5/7: Enable the TEO cpuidle governor
      arm64: defconfig: Enable the TEO cpuidle governor
      ARM: configs: Refresh U8500 defconfig
      ARM: configs: u8500: Update scheduling and accounting
      ARM: configs: u8500: Enable control groups and namespaces
      ARM: configs: u8500: Update boot and memory configuration
      ARM: configs: u8500: Enable storage support
      ARM: configs: u8500: Enable IP routing and filtering
      ARM: configs: u8500: Build peripheral drivers as modules
      ARM: configs: u8500: Enable I2C mux support
      ARM: configs: u8500: Update media support
      ARM: configs: u8500: Disable unused drivers
      ARM: configs: u8500: Build IIO sensors as modules
      ARM: configs: u8500: Enable security features
      ARM: configs: u8500: Update debug and CoreSight support
      ARM: configs: u8500: Enable audio graph card2

Luca Weiss (1):
      arm64: defconfig: Enable Novatek NT37705 panel

Marouene Boubakri (1):
      riscv: defconfig: enable OpenHW Group CVA6 APU support

Mikko Perttunen (1):
      arm64: defconfig: Enable DWMAC_DWC_QOS_ETH as module

Mohammad Rafi Shaik (2):
      arm64: defconfig: Enable Qualcomm PM4125 and WSA885X drivers
      arm64: defconfig: Enable PCM1681 and ADAU1977-I2C drivers

Prasad Kumpatla (1):
      arm64: defconfig: Enable Hawi LPASS LPI pinctrl driver

Shawn Guo (1):
      arm64: defconfig: Enable FUSB15201 Type-C controller driver

Srinivas Kandagatla (2):
      arm64: defconfig: Enable pm4125 audio codec driver
      arm64: defconfig: enable SDCA class driver and WCD9378 codec

TAKANO Mitsuhiro (1):
      arm64: defconfig: drop four symbols that no longer exist

Yemike Abhilash Chandra (1):
      arm64: defconfig: Enable DS90UB960 deserializer and DS90UB953 serializer

 arch/arm/configs/bcm2835_defconfig  |   1 +
 arch/arm/configs/multi_v5_defconfig |   1 +
 arch/arm/configs/multi_v7_defconfig |  13 +--
 arch/arm/configs/qcom_defconfig     |  10 --
 arch/arm/configs/shmobile_defconfig |   4 +-
 arch/arm/configs/u8500_defconfig    | 184 +++++++++++++++++++++++++++---------
 arch/arm64/configs/defconfig        |  75 ++++-----------
 arch/riscv/configs/defconfig        |   3 +
 8 files changed, 168 insertions(+), 123 deletions(-)


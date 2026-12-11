Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6423606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 15:55:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=D/V0mz5G;
	dkim=pass (2048-bit key, unprotected) header.d=arndb.de header.i=@arndb.de header.a=rsa-sha256 header.s=fm3 header.b=GoC4zHQa;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=stqjTueW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Subject:Message-Id:Cc:To:From:Date:MIME-Version:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=h1Jtok9h6tgG74IhUopAEScWxzw4ibDo5pWptBUvkQ0=; b=D/V0mz5GR2dmORJvSjmp+J8PVf
	8fjCgWeuU9s5V9yMry9Gzm3oSQ9M4nIrQpXazw9GCc8Y6YhvfWC4kSUKQDji5JrP3JtaqpbpwUv61
	L8E04JwCEQ/E2NzY9+JOuECUoufNFgSpM4krgBrhDeZF/VDevVfXSi6+X7W88Brj+2LZEXV88r7eF
	nl3cxr6GXowDalE8gy88udOOzZzbSzQ9GVmqBRLeQznitfnE9vgZTY8ptdyb02IarQ59mFoEg14E5
	a5l19QufaEBekHCfvel5LTD+c1t0Cf6aZmXOEvofy7VdIhqJl8+3CW5W4TwETk81P8v8/nP6nTpnR
	X5w2zPZA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc2xn-00000001EEz-1ONT;
	Fri, 11 Dec 2026 15:55:15 +0000
Received: from fhigh-b4-smtp.messagingengine.com ([202.12.124.155])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc2xk-00000001EEV-1edX
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 15:55:14 +0000
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailfhigh.stl.internal (Postfix) with ESMTP id B8C407A01E2
	for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 10:55:10 -0500 (EST)
Received: from ams-imap-03 ([10.64.2.23])
  by ams-compute-02.internal (MEProxy); Fri, 11 Dec 2026 10:55:10 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arndb.de; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:message-id:mime-version:reply-to
	:subject:subject:to:to; s=fm3; t=1797004509; x=1797090909; bh=h1
	Jtok9h6tgG74IhUopAEScWxzw4ibDo5pWptBUvkQ0=; b=GoC4zHQaoHlDeinD5Q
	qM+N1nrlTDs2T2xYW1iuPku5zipmXcwUKUwD+oGeTY2PG8LPFc87apzddf0oGDsp
	1vjihwJYzoOwNZfinWxCP7RVWPAdjYGD++ow8G8YvpHQZbjJUeYbRvMVXm6e+s+b
	PeHTo0hi+/lj/AhKM/i32xeQ/jrOLkUIPxJ6DIhYS66yTF+vpXFJSOxTMIiGGUb3
	gIqYpT4ZptY/28IciaIgpxNYkyOV/bBCGeBBVwTVEMALi0ljh1Cyiu5923GWsYY1
	OhlDiV/jAx1ROAqJvrDhYa+Geb7NMtnEsBFwuqhp631mYrp2Bu8xpjp6dAzEEzxO
	JewA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:message-id:mime-version:reply-to:subject
	:subject:to:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=
	fm1; t=1797004509; x=1797090909; bh=h1Jtok9h6tgG74IhUopAEScWxzw4
	ibDo5pWptBUvkQ0=; b=stqjTueWybyeBE1pK+cUptbe0z32FcalXwPKqWR287kT
	9NbS66A2tu2VzL6V/7hBSrA4DMm5U4ZUVaPd1LUWkIGHES/ASx3r8OuAz/n94v0y
	ZSfaVAYEXvWJYNb1UQplwSa9c9AT5Q12q4pXPSzEVOqHE13IirCtQlCcFpd7Gc8O
	I2SGbBZCroixk4FNUPWvKC3P5TltHav3BkgmIpP1aRaH0xBj3/QR+LFV88DMgqT0
	VZBzTqJOBH6oPSUVTti2r5pnq9fhkb0NzCjkjK8pmsn408xVPeoiotjz9TmPF+D0
	C3fSq1XXMZe3BhGY68hQLBZiYPiXGPNA18XymKKh0w==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=arndb.de a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797004509; d=arndb.de;
	mf=PGFybmRAYXJuZGIuZGU+;
	rt=PGxpbnV4LWFybS1rZXJuZWxAbGlzdHMuaW5mcmFkZWFkLm9yZz4=;
	s=fm3:rsa-sha256:s3iBfD9Mg6akUlc2/8FHrLPidX6vYKAp2P9CAIoA+bcieyz
	Y1W8XiQMyScNc665tafeX2lkeAi91OTod6AyuZlex7f0WN7B7+LqqDaPvye6UiVq
	gO6gbxAUW/abdAGr9OCShBPRu5HPCvkmE3fC8r6uyEAq+wxj8/GD5Uokaf4ip7DU
	9ayIMshS4l5UzEirjKvCWEccgRD/Xk9Ue2ZFDqob89z9jSGMP4LPJePR8NAbkoLl
	VNIzVCXglZGkxK3o5GPohkGGgmDX4PzPz5zbwgSXQ9y0l7xpDFBRDY8vCJJB/eqX
	F+UBceCA+ZyGrEi1gE7tbQWY77Ujl1CpM5Q8jgg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=10;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,message-id,mime-version,subject,to;
Message-Instance: m=1; h=sha256:fTZRAB6xod7JX3qgs98dyJEDk+Y6J+K9c/RYcPZNDmk=:vTF++HFDxtNQe84XOIITZagaQ7dEKdHIV9wChsg7Aks=;
X-ME-Sender: <xms:2hwca88YK4VQS2L7ZXdMfgyxD04EAjnz712daXGtwuyQHtvvqhqlQA>
    <xme:2hwca_hdBqgAvp_-v78iBY8zZpux5fcsMoTuM7l72N19jr9FFHZ1tGFWMrCsjzR85
    HD7hOQgclkTTPrXd8s5wDNZNKt3_ppSkNChgo-PUdsEdzPbR1Tu-HqD>
X-ME-Proxy-Cause: dmFkZTGdwAZwymEfjp2Rv3jNgHHeVFih3aWkjmTnVse+Qct2JCNgvx77pGprGkW5L4NnJG
    4rsiu8VvMV/UDlxoOaS0SeB1JBBDKDO/89F3CnsjWpO6LNUol0JJyVuEcTTNzAq4NP2sf1
    FDhRbZi/r7jO9Jln0E0BEzNdgQc86+4/sRRJJB03yfbgVx6T71tx+179Ignb+nENyJ7oGo
    a9go5EtjSft+gBt1aeyjTaKX9MRb8+TWCL4fu6DMGbD9HeSu3TXb1eZjZQ8bTPuRhGG7Wv
    bRkaKMqhcmQlPcwwrY4Wqlzdm55RPsAnI9tlnqtHiSt9QdzxC0ki5TyRT7vGbl0w4TUbcE
    zpACTBxmuCNJ+NL2zlYer8mUzV2q5+HIlVeunTnrOrwAgQIdUpNdxbZkSOY984634MByVl
    AbDSN1WQvb+4NZPTamQdkQQvN1sCwwn7ZYyxt/HhmAwhH3w7eTa//6wujDQhFkq02S5uci
    h915LGpWnO1IsBzvA0iKl+5pUPi73AEsLbvsbPcqfXuV0QHhuChk8D9yGO4HgCjaAJryVz
    yZA+MUC9NMgpQzbjTnuOTARpIGURLJUj1StHT6VFW54iX4lwq5ro7q4m61vlv4tpCAYd5+
    DIUYX8HGKtydi2Kw9H0FgsrNC+kgLJB/Qwf4vvG/ywpibyewTFQC4djLYypA
X-ME-Proxy: <xmx:2xwca-rGksWgSJrqk2jIoLn7u5xWirBZ9BKc5_doIsIGHzLqit1nAg>
    <xmx:2xwcazjUGWUOe5azZquMcWcfvjMSJZkyUdfwHscIszIDCRDdsqtYmw>
    <xmx:2xwca7g-XBeAIP9w6A_LWB6-s8ZhTE_IB4tXy27F7wQnINGUz65qPQ>
    <xmx:2xwca5gu4bnDuI9scpkvck3-rWisewEfhiaa-cZ2bZ28UC3_kpsFnA>
    <xmx:3Rwcazw-h4Rgny-zEDskt3VOkDdFSh_aqKD0VI-5HKOXNew25zyZ_niL>
Feedback-ID: i56a14606:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 251D732A009C; Fri, 11 Dec 2026 10:55:06 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 16:53:10 +0100
From: "Arnd Bergmann" <arnd@arndb.de>
To: "Linus Torvalds" <torvalds@linux-foundation.org>
Cc: linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 soc@lists.linux.dev
Message-Id: <3cc368eb-e97f-427f-a6f6-b2903422c664@app.fastmail.com>
Subject: [GIT PULL] soc: fixes for 7.4, part 2
Content-Type: text/plain
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_075512_482504_9BAA74B1 
X-CRM114-Status: GOOD (  14.43  )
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

The following changes since commit fe6ff8d5d675c01793b9f051d16055dd4aa75244:

  Linux 7.4-rc5 (2026-11-29 14:20:14 -0800)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/soc/soc.git tags/soc-fixes-7.4-2

for you to fetch changes up to 3d2181855c9afbde630e876f204a0ad8038fe676:

  Revert "arm64: enable HAVE_SHARED_GPIOS for all ARM64 platforms" (2026-12-11 14:48:50 +0100)

----------------------------------------------------------------
soc: fixes for 7.4, part 2

The bug fixes this time are mainly for arm64 devicetree files (ti,
nvidia and qualcomm) as well as TEE firmware drivers.

Most of the devicetree fixes are for minor mistakes on board specific
files to better match the hardware. The Qualcomm changes address
a possible crash when the kernel accesses a firmware-controlled ADSP
memory region, which could happen across a number of SoCs.

The TEE driver changes address minor bugs that were mostly found
through automation.

On the SoC specific power management drivers, there are compatibility
fixes on both Tegra and Qualcomm SoCs.

Finally, a Kconfig revert addresses a boot time regression with
on the Beagleboard, while the proper fix is still under discussion.

----------------------------------------------------------------


Amirreza Zarrabi (1):
      tee: optee: allocate a bitmap for all valid notification keys

Arnd Bergmann (11):
      Merge tag 'qtee-fix-for-v7.4' of git://git.kernel.org/pub/scm/linux/kernel/git/jenswi/linux-tee into arm/fixes
      Merge tag 'qcom-drivers-fixes-for-7.4' of https://git.kernel.org/pub/scm/linux/kernel/git/qcom/linux into arm/fixes
      Merge tag 'qcom-arm64-fixes-for-7.4' of https://git.kernel.org/pub/scm/linux/kernel/git/qcom/linux into arm/fixes
      Merge tag 'tee-fix-for-v7.4' of git://git.kernel.org/pub/scm/linux/kernel/git/jenswi/linux-tee into arm/fixes
      Merge tag 'tee-fix2-for-v7.4' of git://git.kernel.org/pub/scm/linux/kernel/git/jenswi/linux-tee into arm/fixes
      Merge tag 'tee-fix3-for-v7.4' of git://git.kernel.org/pub/scm/linux/kernel/git/jenswi/linux-tee into arm/fixes
      Merge tag 'tee-fix4-for-v7.4' of git://git.kernel.org/pub/scm/linux/kernel/git/jenswi/linux-tee into arm/fixes
      Merge tag 'optee-fix-for-v7.4' of git://git.kernel.org/pub/scm/linux/kernel/git/jenswi/linux-tee into arm/fixes
      Merge tag 'tegra-for-7.4-soc-fixes' of git://git.kernel.org/pub/scm/linux/kernel/git/tegra/linux into arm/fixes
      Merge tag 'tegra-for-7.4-arm64-dt-fixes' of git://git.kernel.org/pub/scm/linux/kernel/git/tegra/linux into arm/fixes
      Merge tag 'ti-k3-dt-fixes-for-v7.4' of https://git.kernel.org/pub/scm/linux/kernel/git/ti/linux into arm/fixes

Artur Kowalski (1):
      soc/tegra: pmc: Fix NULL pointer dereference in powergate debugfs file

Benjamin Kelenyi (1):
      arm64: dts: qcom: agatti: Make the ADSP remote heap no-map

Ekansh Gupta (1):
      arm64: dts: qcom: glymur: Fix fastrpc compute-cb reg values for cdsp

Francesco Dolcini (2):
      arm64: dts: ti: k3-am69-aquila-dev: Keep DP_PWR always enabled
      arm64: dts: ti: k3-am69-aquila-clover: Keep DP_PWR always enabled

Georgiy Osokin (1):
      tee: shm: don't warn on an oversized page array in register_shm_helper()

Hongyan Xu (1):
      tee: avoid accessing dma-buf shared memory after put

HyeongJun An (1):
      tee: qcomtee: user: check the parameter count from the supplicant

James Clark (1):
      Revert "arm64: enable HAVE_SHARED_GPIOS for all ARM64 platforms"

Jianping Li (5):
      arm64: dts: qcom: talos: Make the ADSP remote heap no-map
      arm64: dts: qcom: kodiak: Make the ADSP remote heap no-map
      arm64: dts: qcom: glymur: Make the ADSP remote heap no-map
      arm64: dts: qcom: sm8250: Make the ADSP remote heap no-map
      arm64: dts: qcom: sm8750: Make the ADSP remote heap no-map

Jon Hunter (3):
      arm64: tegra: Add regulator for Jetson AGX Thor thermal sensor
      arm64: tegra: Add regulator for Jetson AGX Thor system EEPROM
      arm64: tegra: Add regulator for Jetson AGX Thor module EEPROM

Jorge Ramirez-Ortiz (1):
      firmware: qcom: pas_tee: handle a NULL resource table

Krzysztof Kozlowski (1):
      arm64: dts: ti: k3-am625-var-som: Correct missing space

MD Danish Anwar (1):
      arm64: dts: ti: k3-j722s-evm: Fix USB2.0_MUX_SEL hog polarity for Type-C

Maulik Shah (1):
      soc: qcom: rpmh-rsc: Update CMD_MSGID_LEN to 4 bytes for read request

Mikko Perttunen (3):
      soc/tegra: pmc: Support nested PMC power domains
      arm64: tegra: Make the NVDEC power domain a subdomain of NVJPG on Tegra210
      arm64: tegra: Override ethernet FIFO sizes on Tegra194

Rob Herring (Arm) (1):
      arm64: dts: qcom: ipq6018: Drop undocumented 'qcom,ipq6018-wcss-pil'

Shukai Ni (1):
      tee: fix page count in register_shm_helper() error path

Thierry Reding (4):
      arm64: tegra: Fix address translation on Tegra264
      arm64: tegra: Fix memory size unit in comment
      arm64: tegra: Remove PCI ranges from VISION chiplet
      Merge branch 'for-7.4/soc-fixes' into for-7.4/arm64/dt-fixes

Tyler Baker (1):
      tee: shm: sync DMA memory for the device before it is lent

 arch/arm64/Kconfig                                 |  1 -
 arch/arm64/Kconfig.platforms                       |  2 +
 arch/arm64/boot/dts/nvidia/tegra194.dtsi           |  3 ++
 arch/arm64/boot/dts/nvidia/tegra210.dtsi           |  1 +
 arch/arm64/boot/dts/nvidia/tegra264-p3834.dtsi     | 19 +++++++++
 .../dts/nvidia/tegra264-p4071-0000+p3834-0008.dts  |  4 ++
 .../boot/dts/nvidia/tegra264-p4071-0000+p3834.dtsi | 18 ++++++++
 arch/arm64/boot/dts/nvidia/tegra264.dtsi           | 14 +++----
 arch/arm64/boot/dts/qcom/agatti.dtsi               |  2 +-
 arch/arm64/boot/dts/qcom/glymur.dtsi               | 14 +++----
 arch/arm64/boot/dts/qcom/ipq6018.dtsi              | 49 ----------------------
 arch/arm64/boot/dts/qcom/kodiak.dtsi               |  2 +-
 arch/arm64/boot/dts/qcom/sm8250.dtsi               |  2 +-
 arch/arm64/boot/dts/qcom/sm8750.dtsi               |  2 +-
 arch/arm64/boot/dts/qcom/talos.dtsi                |  2 +-
 arch/arm64/boot/dts/ti/k3-am625-var-som.dtsi       |  2 +-
 arch/arm64/boot/dts/ti/k3-am69-aquila-clover.dts   |  2 +
 arch/arm64/boot/dts/ti/k3-am69-aquila-dev.dts      |  2 +
 arch/arm64/boot/dts/ti/k3-j722s-evm.dts            |  2 +-
 drivers/firmware/qcom/qcom_pas_tee.c               |  5 ++-
 drivers/soc/qcom/rpmh-rsc.c                        | 14 +++++--
 drivers/soc/tegra/pmc.c                            | 23 +++++++++-
 drivers/tee/optee/notif.c                          |  2 +-
 drivers/tee/qcomtee/user_obj.c                     |  4 ++
 drivers/tee/tee_core.c                             |  8 ++--
 drivers/tee/tee_shm.c                              |  8 +++-
 26 files changed, 123 insertions(+), 84 deletions(-)


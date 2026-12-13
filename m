Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 632E5606A336
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 13 Dec 2026 12:46:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jAW7jaFe;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x+THysZo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=uLBRR7pa7VWC8fNrKO6UXFo21imzAW08WqrcWPZrmHo=; b=jAW7jaFeBuvVpvkHgJ9mNjp6cb
	bn1X6y11qJCrf7pv0u84pplnXvVJY2nBP+i92kB2kZyVR2fN7WmEG+Xhd28ckm+ve2CzTmRUlWyOY
	QoGjLpgn8RamkdsyS7Fg3fvPkFeAIghgYFukRu3VsXdiU7bN9bcm+rUSIdkDNvzlxcSF3X43UjYdq
	CEDNMruaFbyVY/NSYMZ9IyhrdiN+gMdt5XmoO3V/zuYH58OXw/ywRM25gOY+W8Fn7rNYNWrCqWHOJ
	aCxN2UyLw+Y9tqLaIKBpUFNLXDU3e5V2smVebUFNHD/x49LeScEkY0ilAaHKDVR4D/UwYQHv4a7jO
	gVvITA5g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcixw-00000004pPo-1ZhR;
	Sun, 13 Dec 2026 12:46:12 +0000
Received: from mail-dy1-x1330.google.com ([2607:f8b0:4864:20::1330])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcixt-00000004pPQ-3dCa
	for linux-arm-kernel@lists.infradead.org;
	Sun, 13 Dec 2026 12:46:11 +0000
Received: by mail-dy1-x1330.google.com with SMTP id 5a478bee46e88-386d1859e1cso1951292eec.0
        for <linux-arm-kernel@lists.infradead.org>; Sun, 13 Dec 2026 04:46:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797165969; x=1797770769; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=uLBRR7pa7VWC8fNrKO6UXFo21imzAW08WqrcWPZrmHo=;
        b=x+THysZoxC2eYqaArShMk4QCO7e4hmn0toGDbXXu33dzffrfx8U3eCdciAu9YxHRbp
         bvAjkmK4YxbO70MD2a2HSbwlmxFxKrgwvUpgpnja4giL4Hvsg6cYIXw68D1d0Wmy7qhL
         LZXWUhG2YNM8w0DR8DiUdKkCAmSDiS2jE22PjhY0+NkMYbiAmI1TiVNxLuJUd5Twue7F
         wHAlYLyaoGGrCC68eGDqnIXspcrhtwIXuM0FHLodpMEodDLUxPMsydNULRa9PrdZzhvB
         edjbIMpyPaR+xR3EUMnyYkRi8uHqlhiP02k2vSWsSkXrg+cwpSfN8PJCW79NqeZZUtZX
         1jow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797165969; x=1797770769;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uLBRR7pa7VWC8fNrKO6UXFo21imzAW08WqrcWPZrmHo=;
        b=O5X5pAOQP4Bz1+/hIvI9Ex8avHpU74/UUJ6VyW1YgHkQ/PA7LQVGea9wAOxIzZ32Pd
         xJ5DY1sOtFp/MmNYt7JSmluj+6I5UEcwrdpXI6FVKOExnSrwfoxXdMDQuRWiKdWYYkLa
         6E6ambxCvf23hTMk4TbkfW2gYQEu49hEsEJjpeQckr0IzRvPAf0f51l6hoAqEth4mheJ
         MFZf7Num5nLSd1XW3Q8Bmo7nF8OzXECP97CryfTZySh4caG8hrcqtBXrB9RlKv5vGTkN
         nMT/PBEFIE14iJg9NErSTnBwcF7RRTw/58IUdH7wC9SfS83l7U7ugO6xTcAnH0fSobna
         p1RA==
X-Forwarded-Encrypted: i=1; AL+hErEeCB75HhfQ/2NsK02sLV29UA+4urJqTmQv4ihXyrtKcnRO7qVxXd+Jg0QrxyXvXvupLnSWsZfeoE2jvb7yC8CM@lists.infradead.org
X-Gm-Message-State: AB4q+uGOXKVb/2tr9rtZCFqLPP8m+66ovtY/WN9zZiPVKezHUn3d7Gb9
	j/CYV7Yb3Pj4LhMfP+Yc5W8e/OxPBiN4gmbRocdbgYKkH1QVY+Cr9Wy1
X-Gm-Gg: AZFdTZf0nMI3RombB8FpZRUnBbpwuTfnvBGpcjpvURNecHzkaNsmtlX+nWcfs7kqIPw
	GTRvV3WjUzysgo0OuSBieefS8LXjo1Yi7YFXPQb6TPyfRX4fqwT0SLefsC0ZhYIhK3hldifxZw3
	fGZwfH01BUldvARbr+c5NIuLiT+jGH1kX5MyupH+QM65PqVOUWML8wFvFnQtJRRvvDSQ3pmKjY3
	UFVCqqJW21Y2UyLZrVvUsUEwMPdZx14xAVTlCNqZbWim2p9lHh7gM3wtsZxn6a3GdTp1Zs/cRYb
	r2rrbiJGpDtqWaFQ/6VGhVvn/q2th2gCbDNLiPfNF8Nqdv/URipDsVOFwOG6yoZ89u3Pq/r+0W4
	hFd/3SnPKxtw2u6B3eL6JRqv9BFWPAwH8MgVNOoXrOSqfZAOAr1rhFyyroDeVp9CzOnpKuaLWg5
	9yfor4z4GUTimq7wv6jS9GY3fWWN8v95in3SAkV/+3UXLW96YhD//S/f8FyCUnS/lQOixEYV6Q6
	hAOkwicWYn/6mhwZek2C0/waAmNBUEHmYMU6wK4U0tBWYrM1i1pSlu65tGAuG4QvkcQJf7iEDlH
	CvKkry0T8+JgXZd9FsfcAggbBPKC3DKDPTs9vk3SoW5U+zk=
X-Received: by 2002:a05:7300:7307:b0:387:632e:ab64 with SMTP id 5a478bee46e88-389f4d9d7a5mr6324183eec.13.1797165968716;
        Sun, 13 Dec 2026 04:46:08 -0800 (PST)
Received: from debian.prasanth ([103.183.205.154])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f770a967sm19881855eec.26.2026.12.13.04.46.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 04:46:08 -0800 (PST)
From: Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
To: Rob Herring <robh@kernel.org>
Cc: Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	devicetree@vger.kernel.org (open list:OPEN FIRMWARE AND FLATTENED DEVICE TREE BINDINGS),
	linux-arm-kernel@lists.infradead.org (moderated list:ARM/ASPEED MACHINE SUPPORT),
	linux-aspeed@lists.ozlabs.org (moderated list:ARM/ASPEED MACHINE SUPPORT),
	linux-kernel@vger.kernel.org (open list),
	Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
Subject: [PATCH v11 0/2] ARM: dts: aspeed: Add ASRock Rack B650D4U BMC
Date: Sun, 13 Dec 2026 18:15:39 +0530
Message-ID: <20261213124542.127482-1-prasanth.padarthi10@gmail.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_044609_908653_9030F6F0 
X-CRM114-Status: GOOD (  14.62  )
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The ASRock Rack B650D4U is an AMD EPYC 4004/4005 and Ryzen 7000/8000/
9000 server motherboard with an AST2600 BMC for out-of-band management.
This series adds upstream Linux device-tree support so Linux and OpenBMC
can use the existing AST2600 drivers on the B650D4U.

Link: https://www.asrockrack.com/general/productdetail.asp?Model=B650D4U

Changes in v11:
- Rewrite the cover letter and DTS commit message to explain the platform,
  its use cases, and the motivation for upstream support, following review.
- Keep the v10 device-tree content unchanged.

Changes in v10:
- Restore the binding Acked-by from Krzysztof's earlier review [R1].
- Place asrock,b650d4u-bmc after the aspeed entries, as in v7/v8.
- Use the inherited serial4/UART5 alias for stdout.
- Consolidate the root node and address DTS-style feedback.

Changes in v9 [9]:
- Enable ADC0 and ADC1 with 2.5-V internal references and pin groups.
- Add the sixteen-channel IIO-to-hwmon bridge.
- Rebase onto the Aspeed ARM DT maintainer branch and normalize GPIO
  comma spacing. The binding Acked-by and compatible ordering regressions
  were corrected in v10.

Changes in v8 [8]:
- Correct the validation report to multi_v7_defconfig with ARCH_ASPEED
  and MACH_ASPEED_G6 enabled; retain the DTS and scoped review trailer.

Changes in v7 [7]:
- Correct GPIOP reset/power/NMI button/control names and remove the
  obsolete F5 reset name; leave the binding unchanged.
- Subsequent review requested the validation correction and carrying
  Andrew's review tag forward [R4].

v6:
- Prepared locally only; no public submission. The sent version number
  moved from v5 to v7.

Changes in v5 [5]:
- Add I2C7 EEPROM/NVMEM for MAC0 and select rgmii-id.
- Use the standard OpenBMC 64-MiB flash layout.
- Add initial GPIO names and the reusable 16-MiB graphics pool.
- Drop the previous RX-delay-only justification.
- Follow-up review requested GPIO mapping/style and threading fixes
  [R2, R3]. Andrew's Reviewed-by applies only to MAC0/MDIO.

Changes in v4 [4]:
- Correct memory size to 512 MiB and add explicit flash partitions.
- Report RGMII traffic tests and select rgmii-rxid; that delay rationale
  was challenged and superseded by the rgmii-id selection in v5.
- Order peripheral nodes alphabetically by label.

Earlier public submissions:
- v3 [3]: board-compatible/DTS series. Krzysztof supplied the binding
  Acked-by and requested preservation of review tags [R1].
- v2 [2]: early board DTS, including UART5 via serial4. Its complete
  per-version changelog was not recovered; the archived patch is linked
  rather than inferring an unsupported change list.
- Initial submission [1]: board binding/DTS, with QEMU console and
  board-identification testing reported in the cover.

Review tags:
The binding carries Krzysztof's original Acked-by address. Andrew's
Reviewed-by remains explicitly restricted to MAC0 and MDIO nodes;
no complete-board review is claimed.

Validation:
- dt_binding_check passed for arm/aspeed/aspeed.yaml using dtschema 2026.12.
- CHECK_DTBS=y built aspeed/aspeed-bmc-asrock-b650d4u.dtb successfully.
  It reported unmatched schemas for inherited aspeed,ast2600-lhc and
  aspeed,ast2600-i3c-global nodes; no B650D4U-specific error was reported.
- Strict dt-check-style, whitespace, and checkpatch checks passed on v10.
  These checks are not a complete kernel build or boot test.

Both ADC engines, twelve configured voltage rails and recovery after BMC
restart were tested in a custom Linux 6.18.24 OpenBMC image with the same
ADC settings. That image has separate power-control changes, a different
flash layout and ttyS0 console configuration. The complete upstream DTS,
including v10's ttyS4 console selection, has not been boot-tested.
Voltage scaling is userspace configuration outside this series.

Base: 8db593481c8669eddb8b4e21ea44f3fa11d9f030, aspeed/arm/dt
https://git.kernel.org/pub/scm/linux/kernel/git/bmc/linux.git

Previous submissions and review discussions:
[1] https://lore.kernel.org/all/20260512175019.47548-1-prasanth.padarthi10@gmail.com/
[2] https://lists.infradead.org/pipermail/linux-arm-kernel/2026-May/1129461.html
[3] https://lore.kernel.org/all/20260518033440.17569-1-prasanth.padarthi10@gmail.com/
[4] https://lore.kernel.org/all/20260830182036.284736-1-prasanth.padarthi10@gmail.com/
[5] https://lore.kernel.org/all/20260915013110.4780-1-prasanth.padarthi10@gmail.com/
[7] https://lore.kernel.org/all/cover.1790079398.git.prasanth.padarthi10@gmail.com/
[8] https://lore.kernel.org/all/20261002062933.26497-1-prasanth.padarthi10@gmail.com/
[9] https://lore.kernel.org/all/20261027034911.99482-1-prasanth.padarthi10@gmail.com/
[R1] https://lore.kernel.org/all/20260518-rustling-watchful-viper-b9c4b4@quoll/
[R2] https://lkml.iu.edu/2609.2/00630.html
[R3] https://lkml.iu.edu/2609.2/00642.html
[R4] https://lists.openwall.net/linux-kernel/2026/09/22/1982

Prasanth Kumar Padarthi (2):
  dt-bindings: arm: aspeed: Add ASRock Rack B650D4U
  ARM: dts: aspeed: Add ASRock Rack B650D4U BMC

 .../bindings/arm/aspeed/aspeed.yaml           |   1 +
 arch/arm/boot/dts/aspeed/Makefile             |   1 +
 .../dts/aspeed/aspeed-bmc-asrock-b650d4u.dts  | 169 ++++++++++++++++++
 3 files changed, 171 insertions(+)
 create mode 100644 arch/arm/boot/dts/aspeed/aspeed-bmc-asrock-b650d4u.dts


base-commit: 8db593481c8669eddb8b4e21ea44f3fa11d9f030
-- 
2.47.3



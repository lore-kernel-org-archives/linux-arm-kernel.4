Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0868606A68F
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 13:58:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=w8t3Q90H;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uxtsHMgG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=rnpPGhgu656aV0+VSDeBLpSZYVOIamiIKqO7XiWGx3M=; b=w8t3Q90H+/OnIy6l4Ry68fKQs4
	R5gnlQmWZiQinCpmz0FdnluVXMRz6bnjplI/PWZ5YdQ2f9CaNhtPIDPFz3k5JPT1vbxuBH9n38Ywj
	c1Mf33vnPpDlV4ypIk1CLNSW88lMlOkadSP5Z+jGyDHWJlyRYYVrjzYyPsMnU0f3F4MLlG1EN2qJ2
	81gkWz3OK+PNNwLIqfLczq2qFUUF2BJyIgvXajxGIJRtc9kDehETZtYqKI6Yv4tzqqEG6mi5R9ENj
	/FCEeLa2CbRiYIC/TqpRDk0ayF5NlXyHwJNBrlOShqxkmlhpZ7f9hq7aQdwRZSAwzudf3bEff5wiV
	KmeAh7Mg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc194-00000000tUC-2n0g;
	Fri, 11 Dec 2026 13:58:46 +0000
Received: from mail-wm1-x332.google.com ([2a00:1450:4864:20::332])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc191-00000000tRk-0ERA
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 13:58:44 +0000
Received: by mail-wm1-x332.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so9534465e9.1
        for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 05:58:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796997521; x=1797602321; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=rnpPGhgu656aV0+VSDeBLpSZYVOIamiIKqO7XiWGx3M=;
        b=uxtsHMgG5dmDyF5uQjzuhFDLrDThi3PqsQIlSpxKnnV/wTZuIwyF2eJkVPVmCmSUVJ
         84gO0+Qbp4ZBusHVkwb6n9QErsILLgna2lytWQIMg3Bb78FiL4YpqnGKJxN6GJPp6GTh
         bW4/zJFXgS+t605yNPCKPQ3O8Ph5nOk0VcSB0/kfykOWyIbhzrwh43w2uKQIiKeEj64n
         3TPmgPPeov9JpI4GpwiLOYYYsOLvNRxjsFiqiOEvoWN33fz6HMA1YuxC7rdl+EbY2XBM
         326KZmjyW1s2JM52UxoyQjamqfQAtoi9CpJD/d7tSQ+bTDzRGOC6bSDXvON3VDMkhh3s
         /TUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796997521; x=1797602321;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rnpPGhgu656aV0+VSDeBLpSZYVOIamiIKqO7XiWGx3M=;
        b=epprrvw5+VqB8Rz2Au17Zq35CEtuSy4n8dYVjabQI4wg59nwXUb9vxgN8I5RgytpX3
         77ZiOW88VHwdzRF4ggZ2IJIn76nx3Ghn/vRUaKt+OKqh6L6ZLlN5KRxuL4qG+UEPCDc0
         U3GjchRJP4cx5k6AA/RNNttEzk+fKoXewjWJC5Kh87S8XdqdMJZnul4GCw6eezwD8gSG
         ypJz8cgxIXAn4oKQ57XHI7/PsnewLK7YLOxV25ro7Ei6DjKUYGUfndGSdAZEjXoLerZd
         ZqiH3aq/oFlUr51tGctx3QxbM8TlF8ltxYL+qYSbAzid0JM7EL0kZ07rhA3tlNHbhF79
         1wwA==
X-Forwarded-Encrypted: i=1; AL+hErHRD0iVGVwlWd/iGxtXj5dOBQOb3L81Dxvg0cfrgcFfn9GJ2xHE0ktEZLnjHo+EQsZHaKc2KgJQuqqsfm/qDF1f@lists.infradead.org
X-Gm-Message-State: APuU4Z8hewsSfUl1x3VRXBBgQmSyt8m+wHyC4/IH1B6wGFe4tchf21QL
	nNIFo6y/YodlxmZy/z7mCmawojo1TbWl3HyIAfjlzLFSNAhLp1vxbZs+
X-Gm-Gg: AZFdTZcX0+uSEVP6dvrtUdIWNcx9qIol4UHl50zVo7ewlzgrqUmkYhRry8xGl8HqaBv
	eSqjMwRT+WI7+GMWMWEh59hnfdcy6FvdWmvJsLOMfhthkDRqNcjPAlFGFQjnKAt6hHW50EoLHfp
	fUJIZllnyXv22/zUvfJYrIWZQoxtyiMQYhN1bNZyiVbbkAqdG/IzliwEDHR9NUPEb8OuBu52Huz
	es0noUiy6DLb2QYcHLBTbSIJ7htBZ292VDstZbSLsx/D/znEwiSqK5tI/gHeC46/unComLb1a7Q
	GCC05CRJUZOmnrq8kRCJRu6u81xjlRCeKCeiVuu+cxfX9y6zOArjVeJj/kBXFs7dIF/SFBl1uUI
	EUVMRmV4mEWpiGZhD5tMG7LvD0+Gq4Sl8XvEYzDb6/ht2Q2d0DMPVSAZrQIwUEAwhIBxwjvZzto
	1ij6OlHgqoKPq1wS7J3qp7Ldw2ea77ea4U7rCvurFCkUJnVV4tErhwqg9NPoQfdT7Bh4x8Ju2bG
	xi2EMkH9MVTW1m1fzsMmjqVyzElO5ORwXwqjiUDG49RvwLY8ZYVs9cFM7izChnCsCCVX16QnckX
	xTeSPdWHnWUunF/gxxmEuLHo+2Acav7CTRWZFpCKhl/EZiStPy0=
X-Received: by 2002:a05:600c:c4a6:b0:4a1:f720:74cd with SMTP id 5b1f17b1804b1-4bc27a471d7mr57704995e9.24.1796997520886;
        Fri, 11 Dec 2026 05:58:40 -0800 (PST)
Received: from angelo-Precision-7550 ([2.58.136.216])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc28b2dfe1sm42448275e9.4.2026.12.11.05.58.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 05:58:40 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Daniel Palmer <daniel@thingy.jp>,
	Romain Perier <romain.perier@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Daniel Palmer <daniel@0x0f.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Russell King <linux@armlinux.org.uk>,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Angelo Compagnucci <angelo.compagnucci@gmail.com>
Subject: [PATCH v3 0/9] ARM: sigmastar: Fix DT warnings, enable in multi_v7_defconfig
Date: Fri, 11 Dec 2026 14:58:28 +0100
Message-ID: <20261211135837.1216279-1-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_055843_133467_8E672B56 
X-CRM114-Status: GOOD (  13.57  )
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This is v3 of Daniel's "Sigmastar DT warnings fixing" series. v2 has
been idle since January, so I am reposting it with the review
addressed. I am working on the mainline support of the SigmaStar
SSD202D boards, like the Industio Purple Pi R1.

Patches 1-8 are Daniel's v2:
- Patch 1 changed. Its message now says why #clock-cells is 0 and what
  the change breaks, and its example builds again.
- Patches 2-8 are unchanged apart from the subject prefix. They already
  addressed the remarks on v1 (regulator node names, LED trigger).
- Patch 3 renames the BreadBee LEDs in sysfs: "red" and "yellow" become
  "led-red" and "led-yellow", as the LEDs have no label.

Patch 9 is new: it enables the MStar/SigmaStar Armv7 SoCs in
multi_v7_defconfig. It does not depend on patches 1-8 and can go in a
defconfig branch on its own.

Suggested merge path: patch 1 through the clk or DT tree, patches 2-8
through the MStar DT branch, patch 9 through the defconfig branch.

With this series, dtbs_check on the sigmastar dtbs reports one warning:

  serial@221000 (ns16550a): reg-shift: 3 is not one of [0, 1, 2]

The value is right: the UART registers are 8 bytes apart. The limit
comes from reg.yaml in dt-schema, which allows 0, 1 and 2 only. Cavium
Octeon needs 3 too. I sent a dt-schema change to allow it:
https://github.com/devicetree-org/dt-schema/pull/217

With W=1, dtc also warns that /soc has ranges but no unit name. That
warning was there before this series.

Tested on the Purple Pi R1 with the IDO-SBC2D06-V1B dtb:
multi_v7_defconfig with this series boots to a shell. The console, both
CPUs, RTC, watchdog, GPIO LED, cpufreq and reboot work.
Patches 2-4 change BreadBee files only: they were checked with
dtbs_check, not on hardware.

Changes in v3:
- 1/9: explain why #clock-cells is 0 and what the change breaks
  [Krzysztof Kozlowski]
- 1/9: keep the include that the example needs [Rob Herring]
- 1/9: add a Fixes: tag, use the "dt-bindings: clock:" subject prefix
- 2-8/9: use the "ARM: dts: sigmastar:" subject prefix, add my
  Signed-off-by
- 9/9: new patch

Supersedes v2: https://lore.kernel.org/r/20260101034306.1233091-1-daniel@0x0f.com/

Angelo Compagnucci (1):
  ARM: multi_v7_defconfig: Enable MStar/SigmaStar Armv7 SoCs

Daniel Palmer (8):
  dt-bindings: clock: mstar,msc313-cpupll: Fix #clock-cells
  ARM: dts: sigmastar: breadbee: Correct regulator names
  ARM: dts: sigmastar: breadbee: Correct LED names
  ARM: dts: sigmastar: breadbee: Switch from "activity" led trigger to
    "cpu"
  ARM: dts: sigmastar: infinity: Correct opp table name
  ARM: dts: sigmastar: infinity2m: ssd202d: Correct memory node name
  ARM: dts: sigmastar: v7: Move the reboot node
  ARM: dts: sigmastar: v7: Add sizes and ranges to sram

 .../bindings/clock/mstar,msc313-cpupll.yaml     |  4 ++--
 .../mstar-infinity-breadbee-common.dtsi         | 12 ++++++------
 arch/arm/boot/dts/sigmastar/mstar-infinity.dtsi |  2 +-
 .../dts/sigmastar/mstar-infinity2m-ssd202d.dtsi |  2 +-
 arch/arm/boot/dts/sigmastar/mstar-v7.dtsi       | 17 ++++++++++-------
 arch/arm/configs/multi_v7_defconfig             |  2 ++
 6 files changed, 22 insertions(+), 17 deletions(-)


base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
-- 
2.53.0



Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BFE6606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 08:53:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0MhBx5W3;
	dkim=pass (1024-bit key) header.d=asailor.org header.i=@asailor.org header.a=rsa-sha256 header.s=resend header.b=OKUivbSl;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=VTWw1Ozo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:MIME-Version:
	Date:Content-Transfer-Encoding:Message-ID:Subject:Cc:To:From:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=SPs1WoMjFfFB92aSrg0tbRIo/WYfZxCUREQGIea25JQ=; b=0MhBx5W33yY2+KFx7eXy2/1hnG
	MglGhzCxNRPJOpDC6NBm9IB3vlh2l0iSpP6/oO9DpFUDLfJLtfzbIkAzpw0vZUXsOGtNxYH3DAzG5
	SgxcXdEIrQkuSldflH69YS8pxdfY/4itozP0nq5ijpqk3Kg+G4+8EcKjufw6QlxA+mqWhT2uqF/RN
	EQXH534jZ75AuHEYf/QR2/bgljT85fWyIti2IJBQY5XFSUzV4cKmc49ADX6Q9KReIZt14XOCjkFKp
	jP8/pmFYfkL4/yGrqxPzzlEkxzfdd27VklaOYoGHIhM28Hmtqse8LPvtN93JpYG3YRuaUiozAQfCo
	2J2xl7lw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdklA-0000000D0zy-19W4;
	Wed, 16 Dec 2026 08:53:16 +0000
Received: from a48-189.smtp-out.amazonses.com ([54.240.48.189])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdkl6-0000000D0zJ-3F43;
	Wed, 16 Dec 2026 08:53:14 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple; s=resend;
	d=asailor.org; t=1797411190;
	h=From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type;
	bh=ooP8KxEzmY+8KmFeC8OoaeeGaQ84xma6UR8dzT/Sq/I=;
	b=OKUivbSlwTys1tfTJSEf+/vJXQwhSzeijyOtsv32lPvOPKGiudTPU3s/psliiYqJ
	qvZYKsv7WrsX2fz4bEyHBadB0ILJtShBXtuKgwi2WcbTn3A81YyWL6ICZfrJ7WIUfDt
	kr7dOJGtbYU7DaB6lgEdcLwhMybiCNTm1mv3R/84=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=224i4yxa5dv7c2xz3womw6peuasteono; d=amazonses.com; t=1797411190;
	h=From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID;
	bh=ooP8KxEzmY+8KmFeC8OoaeeGaQ84xma6UR8dzT/Sq/I=;
	b=VTWw1OzoxG6B0ZpOE3D/yqvn4LiotgiLoOjtnsAj+48fRzsuUiwL9eROxiMnGSL/
	SFetPGBUlq33aQqqsn1tUdDarfoaclMNToVGWEjXXQOtLSiB726O/EMLbnChZnMyMVJ
	xZZ+FNIjTgeal/GAnlY1cOnVbQ3JmZs9jQ5eCJhA=
X-Mailer: git-send-email 2.56.1.windows.2
From: Arthur Saylor <me@asailor.org>
To: heiko@sntech.de, devicetree@vger.kernel.org
Cc: robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, 
	shawn.lin@rock-chips.com, linux-arm-kernel@lists.infradead.org, 
	linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: [PATCH v3 0/3] arm64: dts: rockchip: Add NLnet XiGuaPi V3
Message-ID: <010001a27e0e3481-db7b50b1-4620-4934-834c-39d8da0356c8-000000@email.amazonses.com>
Content-Transfer-Encoding: quoted-printable
Date: Wed, 16 Dec 2026 08:53:09 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Feedback-ID: :1.us-east-1.LKYkO4ZnB31t8r5ASdUG7Zg3F9nIEylx41jWc2Re+v/QBeJiSm7F3/e6kqYa6Ul5ejXiiAZ81bUeCtknawiOZTTYNcGuEhETSFTno5F/zTJJf7kEwyh8JT+/vx8TsOaDjcJM7viQJj4qENHW/YFLo1MHj0r8FWmihWuKqqenh0Q=:1.us-east-1.bUdgMqWxfG2SVsrQjgiKGviqCgupN9bd/NLnQooLs3w=:AmazonSES
X-SES-Outgoing: 2026.12.16-54.240.48.189
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_005313_130488_0DE5394D 
X-CRM114-Status: GOOD (  10.60  )
X-Spam-Score: -2.0 (--)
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
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series adds support for the NLnet XiGuaPi V3, an RK3568 board
with eMMC, microSD, two RTL8211F Gigabit Ethernet PHYs, HDMI, USB,
a PWM fan and PCIe expansion slots. The first two patches document
the vendor prefix and board compatible. The third adapts KCrO's
board support for mainline.

Changes in v3:
- Use my real name as requested=
 by Heiko. Patch 3 retains the original
  author's name and the sign-offs =
from the linked commit.
- Address Shawn Lin's review in patch 3:
  - Model the PI6C557-05BLE as a shared 100 MHz reference clock for
    both PCIe 3.0 controllers. GPIO0_D4 controls its supply via the
    regulator, while the output enable is pulled high on the board.
  - Let SDHCI detect HS200 support from its capability registers.
  - Drop sdmmc0_det from pinctrl and keep the pull-up on the active-low
    card-detect GPIO.
- No changes to the binding diffs.

Changes in v2 following Sashiko's review:
- Keep all three regulators =
sharing GPIO0_D4 enabled at boot and
  during runtime.
- Enable I2S0 for HDMI audio.
- Allow the MMC core to power-cycle the =
microSD card supply.

The bindings and DTB passed schema validation. The =
board booted
Linux v7.4-rc6 with the v3 DTB from microSD into an initramfs.
Removing and reinserting the card triggered both detection events.
The DTB read back from the card matched the build before and after
reinsertion. The eMMC negotiated 8-bit HS200 at 200 MHz and 1.8 V,
and a 4 KiB read succeeded with the block device set read-only.

Both PCIe 3.0 root ports initialized and the clock framework reported
100 MHz for the shared reference clock. The two slots had no endpoints
to test link training. The PCIe 2.0 MT7925 bound to mt7925e and the
USB modem bound to rndis_host.

I used Codex to help adapt the DTS, prepare=
 the bindings and patch
text, and collect and compare the test logs.

  dt-bindings: vendor-prefixes: Add NLnet
  dt-bindings: arm: rockchip: Add=
 NLnet XiGuaPi V3
  arm64: dts: rockchip: Add NLnet XiGuaPi V3

Shawn's review: https://lore.kernel.org/r/7c930aa5-6111-4f04-98d9-1a0de8e2b=
b8e@rock-chips.com
Heiko's review: https://lore.kernel.=
org/r/PfgBS3E0SBGJN_FiGOv9zA@sntech.de
v2: https://lore.kernel.=
org/r/010001a2639c7236-3ae4d8cc-1534-4f3f-b19d-a0ef3c4232f1-000000@email.=
amazonses.com
v1: https://lore.kernel.org/r/010001a2635f1257-8c41961d-106e-=
416b-ad92-44090471db29-000000@email.amazonses.com
base-commit: =
07aa4b02beee4a457f4d96b3a26d1a51faa2538f


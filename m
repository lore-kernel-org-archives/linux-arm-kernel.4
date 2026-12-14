Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF18B606A6B1
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 21:07:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ksrFxkHR;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X1GIZka9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=GcrFEvJT22i8DD1SN6JOsRzcGDDyc/jlGYO0hTQRq4c=; b=ksrFxkHRKTeUTExnd1RouCeWJU
	yio5zrhEEK1kzVTmzYc5FgYN3N9BTNhjB/aE+XL7ls8BDn9vXSkErOHQCjVewc5UhZTkVRF/jTkXn
	ROY3eJxWR3E7tONkJdNb8MDzGjlDAmLSGjTS+b2ENdvPzC1TKsViKSFRubc2hSm9SQIh1/OGpvuap
	njFFWfic8bDNBVg2sK3XYcJn3AVFaiiTS/GJDCKshz5E5PfALReaIHvkuL06YoeF44VG7V+w3Qppo
	EF9BEDXJW8wsNF23WxKc5eFM+Ff8XS0ewbGZdDboKwbLqb4Xq1JLwS4ynE4a7PL2y2MlmpW5y6hYn
	J051mX6A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdDG4-00000008wI8-2wSw;
	Mon, 14 Dec 2026 21:06:56 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdDG4-00000008wHn-0BqH;
	Mon, 14 Dec 2026 21:06:56 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 83E82454B1;
	Mon, 14 Dec 2026 21:06:55 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797282415;
	b=jj5f50DBrCIGzby+LZ24X6eq/JnDMcsBxaxy8YXfwuSQ+XooW1hjwI1GOiVo2kRGYtQv
	 ZbzMlGWWtQ0q5ymk6KxYBTwEmwZexieIn8OcjEMAGkwcm4LV3yPjuhhvAVbfE/UCF5KwK
	 ikrTjvjfHOhtL0APi9Zq5c5ygj0yf5Zd+YSU2yWeH+3LAht42MlwulvSZqiR4JHdbNeJ2
	 H4a8kpgwtIvdrpv1rH3b5tEZZ1uXzwpZVEnHtPrvF+EKe3Rr9r0T0Q/AKYesecWD1D/I5
	 /FzqAbGc7Rlhzn/rPDUDchES3lChF1C3uhSrFWsOHSLAwsKRP0+eOd/DuUQwGc4mvyw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797282415;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=GcrFEvJT22i8DD1SN6JOsRzcGDDyc/jlGYO0hTQRq4c=;
	b=IeCoBsq6yG8Xxh6S8ecwpkZhhp5B4WKWWY0+oNBF6innpgsTydJSS5ul7+eHac5JYna4
	 qcSNBVkkoj3rFG/Fs/xt3GJgHbfSsb2W6TogyYTkvs/+BQivPgSy1li7A5R/PJ29wHPIc
	 +iZAcY8tL/pzWwp/f6sgRw231/Y/s7wb9dy8TVkh4/xZa9mqQ0WVtSaOqkj9UzgO4Bnhi
	 +A7KD0cpjC3uonsgpmmeOi3rWlHqQ7PUQGJa1JqKW7qvns1rtmtHZ+RIuTEyuJfywovWT
	 k1AEdbmBgUpsShCXZJ5OZfRzv1DVPtzpwNMhwpMZjKatqExc3dxMgSuMRQARspyzglQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id ACA9B1F01565;
	Mon, 14 Dec 2026 21:06:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797282415;
	bh=GcrFEvJT22i8DD1SN6JOsRzcGDDyc/jlGYO0hTQRq4c=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=X1GIZka9/9umD28QacYRUJ56anRcSmqei3YY8JcOJpueY5Zu0xsqA8vKmUURzNsNV
	 xDEiRAbdSKMrjyVN/mtT/JCMrAcheoyiSx6raIQkiMicFfkiCAvWNxI6MDB217pNin
	 +AbvDwleH4cn93XSjVIJz2iieOEjjTCw6AgOAg+MwePAKTmaDJB+5pAOYPgBrAAh+q
	 JqC7j0eGKOpKWisVelcSaEOTNL3hbuEMDhBbCjqzgUE6Re2+hGyFZ4PognXP/ZH30j
	 TaRoWUNZdWb2gc4/OOn4GXeg2bHdazkq/M5CJLDKpLMaGIlN4enhIfxjd9RW+YAGS+
	 7QDppL7Dy+ktQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 397F453D27;
	Mon, 14 Dec 2026 21:06:54 +0000 (UTC)
From: Igor Velkov via B4 Relay <devnull+iav.iav.lv@kernel.org>
Subject: [PATCH net-next v12 0/5] net: phy: postpone PHY interrupts during
 sleep with MAC-managed PM
Date: Mon, 14 Dec 2026 21:06:46 +0000
Message-Id: <20261214-b4-phylib-mac-pm-irq-v3-v12-0-8fef3c4163a2@iav.lv>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/4XS22rEIBAG4FdZvK5FHQ+xV32P0guPXWE3myZBd
 lny7p3mJkkhqYigg5/Dj08ypL6kgbydnqRPtQzl1uKGi5cTCWfXfiVaIh4QwYTmTFjqJe3Oj0v
 x9OoC7a609N+0As1a6SgTD1pmgre7PuVyn+kP0qaRtuk+kk+snMsw3vrH/GaFuf6vjpNRZZlhU
 mUQnL0XV18vdQarXCHA9xH5i3gnwEPO1skNohYExz6iEPE+R69c9ibCBtFrBPYRjQhDQCgGwYs
 tYtbIQSYGkdj4JkvAZrTYIM0KEQedNIgkmw3TyVjNt5nYFQJsH7GIGG8DBOsCYhuEs0XBZV/hm
 AkV2UITpYHM/zB8zZgDhs9/xaZGRTDMLrlM0/QDRpen7vICAAA=
X-Change-ID: 20261029-b4-phylib-mac-pm-irq-v3-f656d4e1c64f
To: Andrew Lunn <andrew@lunn.ch>, Heiner Kallweit <hkallweit1@gmail.com>, 
 Russell King <linux@armlinux.org.uk>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: Thomas Gleixner <tglx@kernel.org>, linux-pm@vger.kernel.org, 
 Maxime Chevallier <maxime.chevallier@bootlin.com>, 
 Lukas Wunner <lukas@wunner.de>, 
 "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>, 
 Wei Fang <wei.fang@nxp.com>, 
 =?utf-8?q?Niklas_S=C3=B6derlund?= <niklas.soderlund@ragnatech.se>, 
 Paul Barker <paul@pbarker.dev>, 
 Florian Fainelli <florian.fainelli@broadcom.com>, 
 Doug Berger <opendmb@gmail.com>, 
 Thangaraj Samynathan <Thangaraj.S@microchip.com>, 
 Shenwei Wang <shenwei.wang@nxp.com>, 
 Haoning Cheng <Haoning.CHENG@cn.bosch.com>, 
 Willem de Bruijn <willemb@google.com>, netdev@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, 
 linux-kernel@vger.kernel.org, Igor Velkov <iav@iav.lv>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=4004; i=iav@iav.lv;
 h=from:subject:message-id;
 bh=5T8+nf89wPlx18SCHTKFaJAQ28VTkZRNTfECV2EJ0qI=;
 b=owGbwMvMwCVmNH1q96v4SmbG02pJDNkKUVnrTPVTSzw/Hw+4rXI7pJeZxSd5fv5ducpF9eeOz
 oisbPzUUcrCIMbFICumyDLhkMatjCVX//p7mD+AmcPKBDKEgYtTACYyL4+R4e3TOoGql6YuwQHq
 PM49nbZPNEy/ejU9zlT6uPOBsXr8LYb/vqGsRZ5ruKxiX2yzvV2VoXoheOv56yVz32Xf1Dhe+52
 bBQA=
X-Developer-Key: i=iav@iav.lv; a=openpgp;
 fpr=90C228DA68A4D5FD4F4837E03297958BEA5F7903
X-Endpoint-Received: by B4 Relay for iav@iav.lv/default with auth_id=1060
X-Original-From: Igor Velkov <iav@iav.lv>
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Reply-To: iav@iav.lv
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-15.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When the MAC driver manages PHY PM, phylib does not postpone PHY
interrupts during a sleep transition, and the PHY driver's handler can
read the MDIO bus while the MAC has it powered down. On Helios64
(dwmac-rk, RTL8211F) s2idle without Wake-on-LAN hung or reset the board
10 of 10 times:

  watchdog: CPU0: Watchdog detected hard LOCKUP on cpu 1

Patches 1-4 fix the existing postponing: a lost flag update, three
paths that unbalance the line, a failed phy_suspend(), and a lost rerun
behind a nested threaded irqchip. They come from code inspection and
Sashiko review; none was reproduced. Patch 5 postpones the interrupts
of MAC-managed PHYs and keeps a wake line that a postponed interrupt
disabled usable in the noirq phase.

Thomas, patch 5 reads irqd_irq_disabled() and irqd_is_wakeup_armed()
from phylib. Would you rather have a helper in the irq core?

Tested with v11 on net-next d61ae230f2f0; v10 on 7.4-rc5 gave the same
results in longer series:
- Helios64: without Wake-on-LAN, 5 of 5 s2idle cycles suspended and
  resumed; with it, a magic packet woke the board 2 of 2, and under a
  flood of magic packets a postponed packet aborted the suspend 5 of 5,
  2 of them after the interface went down and up.
- ODROID-HC4 (dwmac-meson8b, RTL8211F behind mdio-mux-meson-g12a):
  under the flood a postponed packet aborted the suspend and was
  replayed after stmmac_resume() 5 of 5, 2 of them after down and up;
  without packets 2 of 2 slept until the RTC alarm. Hibernation: under
  the flood 1 of 1 aborted, without it 1 of 1 restored.
- Without the series, Helios64 hung or reset 10 of 10, and ODROID-HC4
  slept through the packets 5 of 5.
Haoning Cheng tested v5 on i.MX6 (fec).

Not covered: closing or opening the interface while the MDIO bus is
powered down; races with other users requesting or freeing a shared
line; a MAC-managed PHY behind a nested threaded irqchip cannot wake
the system after a postponed interrupt. On a level-triggered wake line,
a PHY that keeps a link interrupt asserted aborts every suspend unless
its driver masks it in its suspend callback; on an edge-triggered line,
a magic packet during the transition does not abort it.

Changes in v12:
- patch 5 commit message: phy_interrupt() reports no wakeup only while
  it postpones; a level-triggered wake line still asserted wakes the
  system, an edge consumed during the transition may not; a shared line
  gives its other users no interrupts until the complete callback
  (Sashiko on v11)
- patch 5 comments: the noirq wake line "can" wake the system
- rebased on net-next 5522001ea087: PM ops in the style of
  f1c42c4dd54f ("net: phy: convert mdio_bus_phy_pm_ops to
  DEFINE_SIMPLE_DEV_PM_OPS()"), without __maybe_unused (patches 2, 5)
- Link to v11: https://lore.kernel.org/r/20261207-b4-phylib-mac-pm-irq-v3-v11-0-599e85d37092@iav.lv

Changes in v11:
- net-next instead of net (Maxime)
- shorter commit messages, with how each bug was found and tested
- comments on irq_pm_lock, the direct handler call and MAC-managed
  postponing (Sashiko on v10)
- Link to v10: https://lore.kernel.org/r/20261202-b4-phylib-mac-pm-irq-v3-v10-0-2f938d473f17@iav.lv

---
Igor Velkov (5):
      net: phy: move irq_suspended and irq_rerun out of the bitfield
      net: phy: fix three paths that unbalance a postponed PHY interrupt line
      net: phy: stop postponing PHY interrupts when phy_suspend() fails
      net: phy: run a postponed PHY interrupt handler directly on resume
      net: phy: postpone PHY interrupts during sleep with MAC-managed PM

 drivers/net/phy/phy.c        |  38 +++++++++--
 drivers/net/phy/phy_device.c | 150 ++++++++++++++++++++++++++++++++++++-------
 include/linux/phy.h          |  33 ++++++++--
 3 files changed, 187 insertions(+), 34 deletions(-)
---
base-commit: 5522001ea087422dccd05018e1b7ec9dc1060cd7
change-id: 20261029-b4-phylib-mac-pm-irq-v3-f656d4e1c64f

Best regards,
-- 
Igor Velkov <iav@iav.lv>




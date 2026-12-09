Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE0A4606A33E
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 12:20:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=DJW6xAYe;
	dkim=pass (2048-bit key) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=PmPrX5v5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=OXFIW1zOfGvBDeizwlfN9/WWii23YuYgg2xftrlrN4o=; b=DJW6xAYe6GR3lJrPH7SiDQKN6T
	FllqJYVZ1RGVDWFfP5aPrmbTk6CmzhgQk2A869Z+lJQYhfjSA9locM1STDxFOhPIzdhQz36sSy9Q1
	hQtnyFetz/iJw964gZMxaGZGf7+eJI2soMYha8MjAlWq/Xw6kFwi2/0ZEpHyDVSjWqWRvm9T3NXND
	+ggaqGl3LW3VK4fqtkOQRnIkBMUA9O6yYhliXeXGwSkKSlIjWvBUd1avloZF54bfgZu9NTZq/hOcf
	uoqnE+xx/qOsqar091oaaBtIyfijkigGf6nDgcVDv+lbCALmB2eIs/laovi5N41uEAzgjekbpiwMr
	ls9aXQPQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbGeT-0000000By6t-2FXK;
	Wed, 09 Dec 2026 12:20:05 +0000
Received: from mail-wr1-x433.google.com ([2a00:1450:4864:20::433])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbGeL-0000000By2i-2o8X
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 12:19:58 +0000
Received: by mail-wr1-x433.google.com with SMTP id ffacd0b85a97d-4a34ffd3e39so596249f8f.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 04:19:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1796818786; x=1797423586; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=OXFIW1zOfGvBDeizwlfN9/WWii23YuYgg2xftrlrN4o=;
        b=PmPrX5v5lMuWJSlODbjcLPNZG3RuR0RQzi0NctXYbNIVKMg/9dngprdq/E3wTPQjQC
         ZUc4cWVK55ysB/8OrA2lf8vtczJ31cXo0NF8T5yvhdnGsd456DX3kt02rIQfz6pp2VQ0
         W8PwO0TrgHwCmNr2m6R1U7Av3No/YVfiVYn4jdS4Wnv1FNIh93UkCRp0XJXHHvnBoK+F
         dv780RNJoSUSSeLm6aSa3BbCPQYdqOMBY4enUzBUKG8piJGLnb8YRJp9cWJ5VOcirgfW
         5DLD1kOlsez4Vk12nsqaexkmUktkiewwkPA4GSus1QatS0GXipAssuWbmybd5QT4NbQS
         R7OQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796818786; x=1797423586;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=OXFIW1zOfGvBDeizwlfN9/WWii23YuYgg2xftrlrN4o=;
        b=1fPMRN6vWCGO9pwjKlWq/nMd3WewN0JoUarbghTRpocE2T8uw48mtbzuHGkUVCvhrL
         2itwrnHYng2q3HYIAIED3z8iJ3zQLWZZnz2X9ovKsSl6W1x6kOR15jR90O9YJZhxZqc6
         qLTlvQB4clHZTp0yN2vVutvjLhjkVq/yp3hLNyOHjHxLOogW79fLiYmnM4VxfFin6Mfp
         GOkxVU1XUd0ZmK1tFOqW0/WCJD+23EHoALI92zzWxpwZmI/VDuDnRCZjYC4ljCd6Mg5y
         JueX5lcQT0jAmasPx4yBQGXvsmITA4hUIO4x7o0Da143l+3xLYVQ+0bqEWsESIEvZzg7
         D6WA==
X-Forwarded-Encrypted: i=1; AL+hErF0vygZrel0IMbN8Kc3Udru3XEv2r96w1uQAiGpoD1h0XjFObxa5TwVvaP0ehfYN02ccG28q6Rbaj1q8RKk6fsL@lists.infradead.org
X-Gm-Message-State: AB4q+uGrCZSH4fGz2sTNqLKrmGT640XhTKypmgfrZWfFsca231rGEdDh
	aYd0iYB5EdbQWb7kmeuQUcosIA+lHHc6/D1TO2I4fAMQ6uU50Cnm7WJhMWStqCqYwbM=
X-Gm-Gg: AZFdTZe97hWfNuw2G/7VhueT7GBYOM5NzrzV4zVs/T/MHAoatHeQ2ug6DRFVci16sF0
	/Od602HI1mPtIIKotpkCwl8GspipPwLRb3B3augugIKv2PfNIYz7VDbzC3HuqHwVMO8NHbAxVrR
	VZ0CqBScuAV0SWee2FVQ9b+6UaX+UcJ997a+xI1YC/WwttaVJbd6RLV4wAyi+UsM92eyoeDEP8x
	UC5dcyPuTW/NWTi0FxYJeZ2sjmzhu8t7s8YL03O0UCwwG49FrMwBW8qtTXg8XbMcNzNk1zApcRl
	SqeLVMTSnHaauo6qH+Pp8ImiOXjcmEmB8kFsJksMU9wkQo2o34UFqrtb02Y/mLMh34LH2K105Zo
	lLyMgP4GXu6aaKpgoooY/NG/7lMaSK2lDZu/zoJ/wdSJAHyuOs6kz3TH8DvXfbZN4dTqOPiJoq2
	Pp+zH3p9JNWyCA8qaEYjmkKEAoFA30q3+78hbUNBH3Hm9ILO9PgXhPefGx1gztj8H+S6HxpQigh
	+QQhCtraYBVUxO86a8zpuWasifg0r8kZqpKQMDGemtkk3bIfa96p2DJpHC1j2F3OimVAanDOzs5
	RvxOm/myR2a4ZMDDSxXTPZZGr/HqkhnxAIa3y0ZrHNeqdSFCvCzqYa5rXMeQRrlaWbXj1HXmCBA
	QyFrsXQdbiQucp43wS0cCr2kDouc20cWYWdXo4MgRgPI92+KRkeSBPsRyaonhRUxpEO950AtiYJ
	mM/1yaf5j/n+fAsQ==
X-Received: by 2002:a05:6000:2382:b0:4b4:510c:519e with SMTP id ffacd0b85a97d-4e0467009demr5336916f8f.27.1796818785963;
        Wed, 09 Dec 2026 04:19:45 -0800 (PST)
Received: from aspen.lan (aztw-33-b2-v4wan-169864-cust3247.vm26.cable.virginm.net. [92.239.204.176])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e167dce64dsm436587f8f.15.2026.12.09.04.19.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 04:19:45 -0800 (PST)
From: Daniel Thompson <daniel@riscstar.com>
Subject: [PATCH net-next 0/8] net: stmmac: Add support for the dcbnl
 interface
Date: Wed, 09 Dec 2026 12:18:05 +0000
Message-Id: <20261209-stmmac-xgmac3-dcbnl-v1-0-f3b1ba984b65@riscstar.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAP5GGWsC/x2MywqEMAwAf0VyNtDWJ/srsofaRg1oXNqyFMR/t
 3gZmMPMBZECU4RPdUGgP0c+pYiuK3CblZWQfXEwyvTaqBFjOg7rMK+FDXo3y46t9oPtlGm1VVD
 KX6CF83udQCihUE7wve8HYzelxG8AAAA=
X-Change-ID: 20261208-stmmac-xgmac3-dcbnl-41d7a50241a0
To: Maxime Chevallier <maxime.chevallier@bootlin.com>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Maxime Coquelin <mcoquelin.stm32@gmail.com>, 
 Alexandre Torgue <alexandre.torgue@foss.st.com>, 
 James Hilliard <james.hilliard1@gmail.com>, 
 Russell King <linux@armlinux.org.uk>
Cc: netdev@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Daniel Thompson <daniel@riscstar.com>, Alex Elder <elder@kernel.org>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=3494; i=daniel@riscstar.com;
 h=from:subject:message-id; bh=rETtrcUuMstu6QFiUK3ddPJKTVId1gDwu4i0Odkp55A=;
 b=owEBbQKS/ZANAwAKAXzjJV0594ihAcsmYgBrGUcAVWmPLKlezW0OnMd/btgYUbvM3UjWnTeI1
 PE6XbEHkXmJAjMEAAEKAB0WIQQvNUFTUPeVarpwrPB84yVdOfeIoQUCaxlHAAAKCRB84yVdOfeI
 oSHvD/0arRJvtmkZbInlMDkZLd2ownDRS2sUDD8VoqDBx3dXcHEidVuzMbK6JBy6KBQCVYLAaI7
 XY3VAMk6P/2+zk+DvYSJ6lpe5tAYkT9nL2q3fpK4uY/biUdfQtE6x1T0HKiQenvuIdyo37m0cA2
 KiCey6HPgI102/BT4ABqZytkn4kFYuUhHFYYfYfEcneLeqhaZDXDw2jYuOH9dsP6jVdth4b9cae
 jegm3t3IUGU8lAFJJJ1SKdwF5C772zLGoprOpUxR2mWFmB7ic+1ffr1iAZEvpALEgjpayZV/zJ5
 gMHVBBk/YwMrBTkFbTXi7CFAuE2dGOQALLznDDII30HTzmwHjoHOdQquakvopnHd3nd068hoAe5
 6BMANDCiYdy+QxkKFK/kuaoW2B0j3X11E5S/O9PYzvhsK3SNLyFYsWmh/BtYu3MdRqOxhKWwXvM
 kiciBNJgSn67K2ys6WuvaCLFiPJCI0kmFZQslTDg+tLErSCVXQ13k4zViaJUWz1bsBlGW2/BMz0
 lUQKXfNy21ML+nnmL5xM/op+MuYU4A027DUSOvR0HR8AUV2/0mugf+yyUw3C1LRrRl5YltIzt2c
 V8FvEWDp8Dau0eCB+ptWrFeXJ9F7kwbxgKqVn5nCiBSGCuX+d42ycerHud5XKvyRx1P2MMTDU14
 sQ7r0/OKISQlR2w==
X-Developer-Key: i=daniel@riscstar.com; a=openpgp;
 fpr=E38BE19861669213F6E2661AA8A4E3BC5B7B28BE
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_041957_785890_1BF9F266 
X-CRM114-Status: GOOD (  18.23  )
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series provides support for the dcbnl interface. It is motivated
by PFC. However since the PFC interfaces are not standalone a lot of
additional infrastructure had to be added.

As a result this patchset is larger than I'd like but I've arrange
it to introduce things gradually. In fact I think it could be partially
applied anywhere in the patchset and still offer some improvements
(especially patch #1 which is bug fix for something queued for the next
kernel).

The first three patches are foundational fixes, although admitedly
these fixes also make it easier to add dcbnl support on top. For
these patches I hope the individual commit messages are sufficient
to justify each change even if it was not laying foundations for
the dcbnl code.

The final five patches fill out the dcbnl interface:

4. Is a minimal implementation of dcbnl::ieee_set/get_ets that limits
   support to strictly prioritized traffic only. Whilst not especially
   useful on its own is a minimal way to show how dcbnl ops interact
   with the rest of the system. On that basis #7 is the most important
   patch to understand how I have integrated dcbnl ops.
5. Adds support for ETS
6. Adds support for mixed ETS/strict-priority traffic. This is
   separated from patch #8 because it is XGMAC specific and supporting
   it requires changes to the hwif. It also marks the point in the
   series where we start adding capabilities that we could not emulate
   with offloaded qdiscs.
7. Adds PFC support (yay)
8. Adds stats counters that can (and have) been used to verify the PFC
    packets are being issued for the right priorities when the RX
    queues are overwhelmed.

All testing has been on XGMAC 3.01a cell found on the Toshiba TC9564
(which Alex Elder has been sending patches for separately). However
this series is independent of the device support code. Other than
providing a test platform there should be no other dependencies on the
Toshiba hardware.

Signed-off-by: Daniel Thompson <daniel@riscstar.com>
---
Daniel Thompson (8):
      net: stmmac: reset priority when a VLAN flow is deleted
      net: stmmac: reapply the VLAN flow filters during open
      net: stmmac: refuse to reinit queues when taprio is offloaded
      net: stmmac: add strict priority dcbnl support
      net: stmmac: add TSA ETS support to dcbnl
      net: stmmac: add support for mixing strict and ETS in dcbnl
      net: stmmac: add support for PFC in dcbnl ops
      net: stmmac: add PFC per-priority counter reporting

 drivers/net/ethernet/stmicro/stmmac/Makefile       |   2 +
 drivers/net/ethernet/stmicro/stmmac/dwmac4_core.c  |   7 +
 drivers/net/ethernet/stmicro/stmmac/dwxgmac2.h     |   1 +
 .../net/ethernet/stmicro/stmmac/dwxgmac2_core.c    |  66 ++++-
 drivers/net/ethernet/stmicro/stmmac/hwif.h         |  17 ++
 drivers/net/ethernet/stmicro/stmmac/mmc.h          |  11 +
 drivers/net/ethernet/stmicro/stmmac/mmc_core.c     |  27 ++
 drivers/net/ethernet/stmicro/stmmac/stmmac.h       |  35 ++-
 drivers/net/ethernet/stmicro/stmmac/stmmac_dcb.c   | 294 +++++++++++++++++++++
 drivers/net/ethernet/stmicro/stmmac/stmmac_main.c  | 192 +++++++++++---
 drivers/net/ethernet/stmicro/stmmac/stmmac_tc.c    |  49 +---
 11 files changed, 612 insertions(+), 89 deletions(-)
---
base-commit: 32f501970f1d0449b2f30e037de77afc8adc0689
change-id: 20261208-stmmac-xgmac3-dcbnl-41d7a50241a0

Best regards,
-- 
Daniel Thompson <daniel@riscstar.com>



Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A218D606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 11:15:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bUCzDI4c;
	dkim=pass (2048-bit key) header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=LbrQ8CvO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=SA5VG82Px9eIaxruXsYIUXX7vlbZqmPMtG+ldDS0deU=; b=bUCzDI4cnQh7ZL7/wJQ5G8mBpJ
	Fmm1burWrdg3TnqX/oSHLbT5P0rayZRDtj712A28FqmqvyyYRcIxhhz+A4tIplLbDkzsSfnsJw3C7
	SIbRzkRMksAM819EkPq0Owf81vFBmyXDnbIqG38PDhQoQyY4GmFjsCuyDFd00VL9d/QB44xq5bFgH
	Bo35KD8C7/CaTzUv73AHp2OlLydAKjT31BAAQSZLSj2OoICB333td8RxXx6V2C9fIJipJpNmM7jRZ
	1uBEiLt+DJufJHiItqqElCeeMqpcuL9iAAhYXsksFJ4RHAkSK5HApF2Bq3EnzA+DLH0hQD2jdmdAp
	XRgbSuew==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe9Ry-0000000GWn2-1vCE;
	Thu, 17 Dec 2026 11:15:06 +0000
Received: from mail-pl1-x631.google.com ([2607:f8b0:4864:20::631])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe9Ru-0000000GWlz-3lxw
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 11:15:04 +0000
Received: by mail-pl1-x631.google.com with SMTP id d9443c01a7336-2f533bc59c2so4060355ad.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 03:15:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=jclark-com.20260707.gappssmtp.com; s=20260707; t=1797506102; x=1798110902; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=SA5VG82Px9eIaxruXsYIUXX7vlbZqmPMtG+ldDS0deU=;
        b=LbrQ8CvONH8X6KsTGkQmPXliI3VNeJx6jaXtpSaSFL+xdx3c1wcQAueKEiat5hVBfD
         T6zEwBLP+y5kh7fbQCDYKaMzxhzA6AbCeHa2NYSZaxxZPu3RkCkFBOZH/629g7w1WvK5
         xKluDsKiaQsoiqp0sChf9pCvjf3nceP/YYR1n9Guqk5jZMG87mzueTdb7Q/c01ZEBDr4
         C7wLLiXKfEX3Sz+TW2bROzQIuX9oIpFMKU+7R6K6SzwPSPNmA9lzwr2V2yUozrgIgt0w
         g9cZc5Wmuzuo1hQnqDw2/YI4xUvoO34PGpGonsVOya2JctpJXchwfkrGvwqy2U0Aa+fM
         Yx7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797506102; x=1798110902;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SA5VG82Px9eIaxruXsYIUXX7vlbZqmPMtG+ldDS0deU=;
        b=gPbK0oSONggs0HC6mUeb/JLKQY8WPdYOLKOtHwrlShpUlH/IFDZXNjyIqR/3g93qLM
         vfNEpJ9gC/895l/tVZhyKUXhL38pQJDLK6c4jFUBXPL/4gCvt1XszzYkqSqQZk5eot3R
         feIC8bUkse6DKG8+UaMd3zJSOFjH26+3jq5UfWv9UAXyh2KPzhZ4Yiu5LjnEEqpI+PUT
         1VILmTLC1+oZa6tFquaNPKmG3+xz+CP6KQo6ZB8v6p5fagJR0KRA3MJIJ6V0WnzU1Drv
         uEfukl21A99zU0SIxRbkfaBDGmxGqOtroGBYSxd0T1pD9sv3rxhGfjXKGTPUXrHzJ9rP
         1ovg==
X-Forwarded-Encrypted: i=1; AL+hErFml3fcbj2OUxM6q+YyjLGxJ9ddel8HeH0LJEjnxG3J1Nhmg3/U76hcL9D3KEB+TdUZUJcfwt641p70yITdKFJm@lists.infradead.org
X-Gm-Message-State: AB4q+uHMwtvVVTitotvRGvTrah7zYrPKN2JNS3Xp/DirLlPnbKd4pLdi
	sIWAyhCYt7IjmOIUIH+oKse8wugyoqW/qsLmR+L0G/cBaXrKhd/OgQTILUOAZunjEg==
X-Gm-Gg: AZFdTZek9WNPIHctI1b81+KaaHs2GDSzZDea+hmSVSGXT9vXG/U1Sb/2ZN6BXy8ni1x
	TZO/5RX88THXZPm4kwT1nuNN/+vp6UR++TOYpIcA2XmemK6QfXxf3bpS8ahtHZ6Llx8xbx1kt0x
	L/9zvB0O5q8PjViuEyFo9U3sGXn2+FbSfF8KJRtZgifPmRr2t2XDpeKWRghI8YuhFEbY7lSY92S
	aJTycMXmibxZp0o/7NdIdCeGEztMvGQ3h5OiKZ51vEdBlbDRMrS/cno3I4C1yo4wOmNzfagpQKX
	pCpTCY1Lkhqf8FhuWZzIN5z17pPP8TCRZumTpD5HJGPJKm5gz7sgJ4uAyY3rXrafyfY94lUB5xD
	m1yekzrUbTLRfXu0Pck7rA/4zaMkDE0BWG2FVSBH8l5fYi/e2NX9LhIQptmOEdQ8SeW6h2fLSbV
	zWS57dEKTF0w6MWngz8wEPpOOPDyaA/FiC2/XPUY8Yupx7DYCtFP5cR8QLbhUiB++Bn81dcYQQV
	mY/3sS7rnHQKeYEOYHR0XsDSww/BMzklNJL5gBuP0E/WlAoigicg5ryWhXIw+Fz0ux5v3bZmoZI
	s8hq1rmZWYxi6mJur6fvE1LXacxWw6/yOryIp/Qfz4hbAlQ04R1Kj+yoqRdBV93zHRaZU8GN7k6
	vhxPhCaiz/ReVnqgU0So6ukBkprfIn1WwSReQ++4E
X-Received: by 2002:a17:902:e5c5:b0:2dd:c053:82f1 with SMTP id d9443c01a7336-2f548b5167amr14444265ad.40.1797506101673;
        Thu, 17 Dec 2026 03:15:01 -0800 (PST)
Received: from cantal.lan ([58.136.231.126])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f54a95032asm13898865ad.54.2026.12.17.03.14.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 03:15:01 -0800 (PST)
From: James Clark <jjc@jclark.com>
To: Maxime Chevallier <maxime.chevallier@bootlin.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	Richard Cochran <richardcochran@gmail.com>
Cc: Zxyan Zhu <zxyan0222@gmail.com>,
	Nazim Amirul <muhammad.nazim.amirul.nazle.asmade@altera.com>,
	Rohan G Thomas <rohan.g.thomas@altera.com>,
	netdev@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH net-next v2 0/3] net: stmmac: xgmac: deliver external timestamp events
Date: Thu, 17 Dec 2026 18:14:52 +0700
Message-ID: <cover.1797505982.git.jjc@jclark.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_031502_981558_D0718433 
X-CRM114-Status: GOOD (  16.15  )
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
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On an XGMAC core, external timestamp events are not delivered after
being enabled with the PTP_EXTTS_REQUEST ioctl. There are two causes.
The interrupt handler reads the timestamp status register at the GMAC4
address, and the timestamp interrupt is never enabled. Patch 1 fixes
the first, and patch 3 fixes the second.

But a local Sashiko review of the fix for the second revealed a further
problem, which was confirmed by testing. With patches 1 and 3 alone,
with ptp4l transmitting and an external timestamping channel enabled,
the XGMAC timestamp interrupt fired continuously, a CPU stalled for
about 20 seconds, and the TX watchdog reset the adapter. This is
because a TX timestamp waiting in the MAC holds the interrupt asserted
until it is read. So patch 2 makes the interrupt handler collect TX
timestamps and hold them for the TX path.

This is joint work with Zxyan Zhu. This patch fixes the critical bugs
that completely prevent external timestamping from working on XGMAC; it
replaces patch 3/3 of his v10 series:

https://lore.kernel.org/netdev/20261109134506.2794160-1-zxyan0222@gmail.com/

The other two patches in his v10 series fix other less critical bugs,
and these patches will be sent separately. In this series, patch 1 is
based on patch 1/2 in his v4 series; patch 2 is new; and patch 3 is
similar to part of his v10 3/3.

Tested by Zxyan Zhu on a non-Agilex DWXGMAC2 board. Tested by me on a
Terasic DE25-Nano; this board needs an FPGA design that connects a
header pin to the EMAC's auxiliary snapshot trigger input, and a patch
that makes dwmac-socfpga take that input from the FPGA instead of from
an HPS pin:

https://lore.kernel.org/netdev/cover.1797033254.git.jjc@jclark.com/

A suitable FPGA design is at:

https://github.com/jclark/de25-nano-debian

I used an LLM coding assistant to help prepare these patches.

Changes in v2:
- Patch 1: added Fixes and Cc stable+noautosel; the message says how
  the bug was found and tested; reworded a comment in the interrupt
  handler.
- Patch 2: when the queue of held TX timestamps is full, drop the new
  one instead of the oldest (netdev Sashiko review); reworded two
  comments on the new lock.
- Patch 3: added Fixes and Cc stable+noautosel; the message says how
  the bug was found.
- Added Zxyan Zhu's Tested-by from v1.
- Rebased onto net-next.
- Link to v1: https://lore.kernel.org/netdev/cover.1796744156.git.jjc@jclark.com/

James Clark (2):
  net: stmmac: xgmac: collect TX timestamps in the timestamp interrupt
    handler
  net: stmmac: xgmac: enable the timestamp interrupt for external
    timestamps

Zxyan Zhu (1):
  net: stmmac: xgmac: read the timestamp status register at the XGMAC
    address

 drivers/net/ethernet/stmicro/stmmac/common.h  |  10 ++
 .../ethernet/stmicro/stmmac/dwxgmac2_core.c   | 110 +++++++++++++++++-
 drivers/net/ethernet/stmicro/stmmac/hwif.c    |   6 +-
 drivers/net/ethernet/stmicro/stmmac/hwif.h    |   5 +-
 .../ethernet/stmicro/stmmac/stmmac_hwtstamp.c |  12 ++
 .../net/ethernet/stmicro/stmmac/stmmac_main.c |   4 +-
 .../net/ethernet/stmicro/stmmac/stmmac_ptp.c  |  10 +-
 .../net/ethernet/stmicro/stmmac/stmmac_ptp.h  |   2 +
 8 files changed, 146 insertions(+), 13 deletions(-)


base-commit: e88a6476165f448f65b13e6a849fe1ff71779c40
-- 
2.56.1



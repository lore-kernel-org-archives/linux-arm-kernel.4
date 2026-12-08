Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6626F606A336
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 15:36:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=aR+ivb0N;
	dkim=pass (2048-bit key) header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=m5ut0YnS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=xNcpJNHLNNlB3lou7HZd1w5d3Ui27qyqCh4xI/jn56M=; b=aR+ivb0N0XmMMSUPczR74iSk9O
	eLIdOeDqC6Dg3+VBqS5XXprui7Mph7+oZi1/wq+fxBXukz+3BIuxVXH0Q7t4al3PkaMKjyLrxbmXg
	dmSLhiAUCB5ZsGrMCGhiOo1vLe02QvhJwv7AZPLl/A/mGl9BXTBJSrdIgx7ABa8PdX7VMrs8LSJid
	io4C4u500FcDeEcA8LsnZQQ/hQci4afj0mtytfnnGqDHo4IULqvZRofjHIYqGcjcdn0gYWzfnud9o
	DrvhiFpA/CJALgqApyuKsKIH/iOZhSvzF31/JYqOBxWR8S/LisF2PJ7w04XATrGAVsITHlBwIa97j
	oy3os/rQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaxEt-00000009RPl-11PM;
	Tue, 08 Dec 2026 15:36:23 +0000
Received: from mail-pi2-x08.google.com ([2607:f8b0:4864:3a::8])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaxEp-00000009ROc-2Qhz
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 15:36:21 +0000
Received: by mail-pi2-x08.google.com with SMTP id 41be03b00d2f7-ce15b1436b3so200248a12.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 08 Dec 2026 07:36:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=jclark-com.20260707.gappssmtp.com; s=20260707; t=1796744178; x=1797348978; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=xNcpJNHLNNlB3lou7HZd1w5d3Ui27qyqCh4xI/jn56M=;
        b=m5ut0YnSdso7KNfG3EkUyXFeZJfNRszobWPp80xZAIiWCSMAr0FG+9JThSA9aPOKq3
         +rfyL6Xi4fnpWcOZKZxNKzfay6ALi1NXcbZKgOdRJgeBXx5tmgQvhXmI4OiBR4/446Wr
         8L8UadBbOAQ1n8h2BH4asAy8YrZN284gCY/Is9WKbsPKKMaMa0mVMn9DL5OuoEuGcaN4
         3Xia66UgeVlNdSZjQUj4N4MPM0zipG/xEkUBtEtstbcNAECtdL3ovdeNvZwjIREORdOW
         AC8IMakQprMcAIxr9p/3Big3jZG+ep14D1y0glYLiCQL3QjLpMkjBIoVgWd94s1J0rUe
         BHAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796744178; x=1797348978;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xNcpJNHLNNlB3lou7HZd1w5d3Ui27qyqCh4xI/jn56M=;
        b=ILIIlRiE2gx3sps0RHtC2Um7OJ0voQ9NfIKVFX/r+Tous/aq8Mxs3GZCAmYzRHpIrp
         FZLEhNovUwb+YQxDQs1TWj88ILF3xxhj4Pj8LUTsW2xaN4O5Ss+VHj93uPjLp+BVvH9f
         5KdLa+NvcOXVbmGVYr8M+HOY8Q7zG34XIIo6oh5I9NRFfWXumqHmiqD9DUTvxjyilAid
         G1L/ZZJ15pNvf8VQbpnuICcoBYPCNonta8f5Ur3zBjgkBri52RWDV5FAV7lI8g07C/F7
         41AC0PvGF9x9mjdfm2XzrnEQdU77YBwZhYD/nKtIIcNW4FvEhy3BRR9frmG4HwYKQL8f
         MMaA==
X-Forwarded-Encrypted: i=1; AL+hErH4AeSMANYLo78kgEM1CJJap31O/l15gUzFzChxvoaYFep8Kl2x9YArB8Bz3Sy0n8QKZ8k/nc5p9yLx89n939nD@lists.infradead.org
X-Gm-Message-State: APuU4Z9Zi/L7OELBttPT8AoyGJkwT8m7qg2TfkPyF8CFuF9mXjSpFf9x
	tQ939NHCLZyqREkdmpc9ls5EpxsA7GwwkuPaiT6LhHW2GEI9TJTZufma3ItGcUTBuw==
X-Gm-Gg: AZFdTZc3TLkKenROq26lKKQZnFZx4bigXOdIzATGUPf7IwpqKbs+wBQbSmumb5PPLaq
	/W33XgneDaMKpU48FLE+yXSBCu2FEtmOkHGqUmyPK+AbINsntkJQdqdJHA/5QDlbWdgncrfVd4P
	dQmOT6XAoHv5wgIsDpmDMMEbynVuQXe8fXJQZ+PVAXhhOrsAlC7A1hNXXEz8OyluDn/xMP8vI7S
	mrPYmhV2F6v4WyWSH1avFZ0+iVr7BkeoGmPpM2EpPQ3EY0vGAwcY3XnpWaUhxKe9FkWIb3SCq01
	XitBPFzwmiEFnObuRElqRAXDtC3fZMINguWZaayvkLpI7KPUwmMow9X6vCEZA/hhBd3ekGIdprD
	tzXbv/mDA//TQHjYpYKvafRgLf5pCQPriM6fzH2St0P4/w6urM80mFm7YVTxP9iS9Aet4tC9Qh9
	t5Vak5xShY2RIU2ZdE3MMusqTF1AAgqMAnBkRpR7PchE2yQ9LgVJwkaM21PNWDEx4O3jhRyhl3w
	GNYEWw3QEamCrtI5bUliUyrYGD5fRIMiqDMbhWy4E5sG4gIENLP097hg647xp/2XrRdDh+TkkRa
	gVV8AEOtUuRnOKHzvjfwH2J7+Irgd9q+JS1PRf4yK7NZbDUqPoZQ2EhBso4YWSTuFirXTTK8vBs
	qra/0lRpEKN4pk/5W+Es=
X-Received: by 2002:a05:6a00:e15:b0:8a3:23c1:c0e3 with SMTP id d2e1a72fcca58-8de2f38d09dmr12286049b3a.59.1796744178081;
        Tue, 08 Dec 2026 07:36:18 -0800 (PST)
Received: from cantal.lan ([58.136.231.126])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e00458ce9esm5393874b3a.56.2026.12.08.07.36.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 07:36:17 -0800 (PST)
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
Subject: [PATCH net-next 0/3] net: stmmac: xgmac: deliver external timestamp events
Date: Tue,  8 Dec 2026 22:36:09 +0700
Message-ID: <cover.1796744156.git.jjc@jclark.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_073619_975661_9F7CCD81 
X-CRM114-Status: GOOD (  14.68  )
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

https://lore.kernel.org/netdev/cover.1796460469.git.jjc@jclark.com/

A suitable FPGA design is at:

https://github.com/jclark/de25-nano-debian

I used an LLM coding assistant to help prepare these patches.

James Clark (2):
  net: stmmac: xgmac: collect TX timestamps in the timestamp interrupt
    handler
  net: stmmac: xgmac: enable the timestamp interrupt for external
    timestamps

Zxyan Zhu (1):
  net: stmmac: xgmac: read the timestamp status register at the XGMAC
    address

 drivers/net/ethernet/stmicro/stmmac/common.h  |  10 ++
 .../ethernet/stmicro/stmmac/dwxgmac2_core.c   | 111 +++++++++++++++++-
 drivers/net/ethernet/stmicro/stmmac/hwif.c    |   6 +-
 drivers/net/ethernet/stmicro/stmmac/hwif.h    |   5 +-
 .../ethernet/stmicro/stmmac/stmmac_hwtstamp.c |  12 ++
 .../net/ethernet/stmicro/stmmac/stmmac_main.c |   4 +-
 .../net/ethernet/stmicro/stmmac/stmmac_ptp.c  |  11 +-
 .../net/ethernet/stmicro/stmmac/stmmac_ptp.h  |   2 +
 8 files changed, 148 insertions(+), 13 deletions(-)


base-commit: 05827910a89999b962ed9ac21026b881b3f11c24
-- 
2.56.1



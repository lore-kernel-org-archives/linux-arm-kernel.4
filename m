Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEBF4606A68F
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 19:14:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=XtFGGhWy;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Lso2MOkU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=dgZh3RtqF9IvobmypQEFKyeUj7i1nuXwx+zNCHlRUFI=; b=XtFGGhWy19rpnkOiYeaMtITNDo
	9YrR2GLqqEPubZdrq3jzVKiT3hQGYWFBeZuSgelOfrKPvW7JRBPJ6Mr7eh8bWNXqUXjZ7yEY6vftt
	vtK0UpbnVfkzc3R/1jmmxh4sI0FBhoEj0OTSTfTo0YWxaktAAzp9mSsjAntAr+OdgSg6stn0SnOk0
	vCh92AfiNDkDXVYjLH2GFM2J3VYMfBLaAFfO6ZjZJTBvCjpHttDFMuG3Q1wztKeMLtlgjH0Rj2pDB
	MSPtBeuppDhx+D0mDyTF73jtlgFaFlo2XC5GUf4KNWL8OD2U0dNz1GwUAm2tyiSkqtCvzHk/z4lZN
	uLQSmrbw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xae9w-00000007206-1H73;
	Mon, 07 Dec 2026 19:14:00 +0000
Received: from mail-oi1-x233.google.com ([2607:f8b0:4864:20::233])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xae9u-000000071zB-0zso
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 19:13:59 +0000
Received: by mail-oi1-x233.google.com with SMTP id 5614622812f47-53ec92375d2so1657418b6e.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 11:13:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796670837; x=1797275637; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=dgZh3RtqF9IvobmypQEFKyeUj7i1nuXwx+zNCHlRUFI=;
        b=Lso2MOkUp5yCHQfy+VCCwei3zPQAscS3Eluav30oN+BM70C/j2yEb4WZhHai8E5Cdv
         OPScQoM6ALCjBDMxKM8UKKm8j8ADa7GDtf4tI7fMSDd8GFy7oZI0T3SRkGvl/I+MgQNZ
         PRM/Rxf0XXvd743vN/D8+Y9lpxMUILi+m9MwjJTbAvpu8pGVOo/fWMqxrn1VQ2wiqL1i
         7LPbPtY4CtM/cOPXVmNNAF12tTZVUnZoiR9NiXDlV0FKPTwOdtCZBDLuJzPI64WUf221
         mjl0oMa6eec8ZVtzIYmwMwba4vhSm+yGEanB+nHExozuMteRieakVAWvb75e8QOOq8ys
         iA6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796670837; x=1797275637;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=dgZh3RtqF9IvobmypQEFKyeUj7i1nuXwx+zNCHlRUFI=;
        b=VX19iL6MhXZs8Ku69T977NB5LBjEw6fNKXOkYh9dp172AewDGk4MnX56HTaEOd4NFx
         uxoW89yrI/6RJ9wAQ6ZkPBoTzarotzwDi/9O2TERKySejMpaeGVTnu9NWicl1vJGdTX3
         2FoqaMKHnKsLESK8CPUWGea08eCVinmTvx/Zmq9rJ5GY9W7uR5UMc+83MoYNf3lnuCJZ
         wmYchwk/+Xv1O5ORwhXhNUHQCtRdV6vLuQiy+84rOIkO0ObWwGPhc90bncYmtHgph1wH
         8b2uqZnvTO972mkLD40yLqE9VTF+1XacpDvvQkHI/sLUzf/w+wPKZY/P7Gm8Jg02EJS3
         JiPQ==
X-Forwarded-Encrypted: i=1; AL+hErHm1wAQ7CNsA4avEkf+XOh+64M2SGMYee7jrNh08WDurL09DJJw+9qmcFkQHA6JFvoMUCT6/ALnvxCIPf0wXFuD@lists.infradead.org
X-Gm-Message-State: APuU4Z//oH8fTnBpGx2eheeS4B07qQam5XoFCuSy+J7OTNnFSbEfK8HI
	WjQVl1iJd795PnxMus/sG/wNLsTY1RmgtKnJ4BdOTht3/Co5ahbyuVdf
X-Gm-Gg: AZFdTZeiApWILZwKtj7ju0n3MsQXEkeOKjz2whKaCbCaENrJIKBoVLpL58jb6uET/qb
	3UyR0lpylK/jaqd8mnCz61fN9rw1oqhPNxf6Dt3tfAeItgXIVxsV7ZzlwZR+a3Vw0NVxVszDL4o
	7vdYczR4WSE0ydaZoILQRYnlZwDm8Az5Paryne2qX49RrFH+5OnByUsoqQ8is8P7QbfTAMw6JtW
	AQuDRiRvlmuY6X1aHVG4xqZUS4xpCEIYbNuIZD7vvLIiJVsUyUUx2YDBKGigE1XPpdHaAnmRU+V
	TQtQ9cHCLFbFs5iQLSDrY8WOr6uBx+5Xk5klhHeVJ3kEI7G4Jlu3Ng4/q+lAivVC778rD9TAy4C
	Pl9MJIkpceKBI1eUGNj7Zi6+8JiIupUTYVyJGrsOObKNxXPW6GiWrlXOAyGI/txCLkTWlYhlvCt
	WDPqePEjBLG2Ooig1vW1QADMgT8is+rzTZLP6ZvcQ8qQX/Pljbp0EZNyrCLE5roV4do5l6JQxc0
	KHxTNLv+UH/fpPJ9zMS5kjvbbT+wmC7Izh2MOY1x/lVT/YVYb96Y/S5SjZQ2RClEDe0esSeH41x
	I6CQUAF5jH2misuGUekMtyfz/kOXTAOu+gV+f97Jqdoxq3TxC3higieIjmHz4ZtvPcjvv8bxNqW
	cGdovXA5RkCbxsA3n+hELtWI2IqdA1S132uyG4YZeqacRnEEPV5rmFzupH0XDM2dWQkn/5BrO+x
	y/n5ee2vmDTsGUBRorR91zeRvaUNPHpuIzUBDJY14MqtK6mG77ZWJlYyh8PH/0XM7/WyuoOGuQP
	OCg
X-Received: by 2002:a05:6808:198d:b0:567:f627:67f9 with SMTP id 5614622812f47-57f203ec470mr12019641b6e.5.1796670836805;
        Mon, 07 Dec 2026 11:13:56 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57f1f6ae158sm7791944b6e.10.2026.12.07.11.13.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 11:13:56 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Subject: [PATCH net-next v5 0/6] net: stmmac: support ethtool rx-all on
 sun8i
Date: Mon, 07 Dec 2026 12:12:24 -0700
Message-Id: <20261207-submit-sun8i-rxall-v1-v5-0-218cf8d99913@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/4XP22rDMAwG4Fcpvp6HLMeH9mrvMXbhOHLrkcOWp
 CGj5N2nZYWFQhgYGyHr++2bGKjPNIjT4SZ6mvKQu5YL83QQ8RLaM8lccS0Q0CqFKIdr2eSRj9Z
 n2c+hruWkJFprY0wYAEHw7EdPKc+r+ypaGmVL8yjefjtMvFMcf9j73Z4+rxw93gfKMJCMXcNBp
 0NlVSDUkDBBKJMrDHptnU0I9miAPJnClMmv+iUPY9d/rd+Z1Ir983JeIC0454/OYTT25dyEXD9
 z/CpOuFXMnoKsFBWBTiXv3j0q+k9BUHuKZgVUCBY9kA30qBRbRe8pBSshIQaKbCi9VZZl+Qb8V
 r4G9AEAAA==
X-Change-ID: 20261122-submit-sun8i-rxall-v1-2666ccf2a020
To: netdev@vger.kernel.org, 
 Maxime Chevallier <maxime.chevallier@bootlin.com>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Paolo Abeni <pabeni@redhat.com>, 
 Maxime Coquelin <mcoquelin.stm32@gmail.com>, 
 Alexandre Torgue <alexandre.torgue@foss.st.com>, 
 Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, 
 LABBE Corentin <clabbe.montjoie@gmail.com>, 
 Willem de Bruijn <willemb@google.com>, Nicolai Buchwitz <nbb@tipi-net.de>, 
 Ong Boon Leong <boon.leong.ong@intel.com>
Cc: Jakub Kicinski <kuba@kernel.org>, 
 Oleksij Rempel <o.rempel@pengutronix.de>, 
 linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev, 
 James Hilliard <james.hilliard1@gmail.com>, stable+noautosel@kernel.org
X-Mailer: b4 0.17-dev
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_111358_299256_1DDAE0EF 
X-CRM114-Status: GOOD (  14.75  )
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
X-Spam-Status: No, score=-21.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On H616 the PHY can count a bad-FCS frame even when it does not appear
in a packet capture. Enabling rx-all lets a capture see the complete
errored frames the MAC can forward. On this hardware, a 64-byte frame
with a bad FCS reaches DMA, but a 63-byte one does not, even with runt
forwarding enabled. Both lengths include the FCS.

Patch 1 supersedes the standalone sun8i RX checksum-delivery fix [0]
and can be applied on its own. Including it here lets all six patches
apply directly to net-next.

The checksum drops were observed on H616. The register races between
phylink, RX queue reconfiguration and the rx-all switch were identified
in the driver and checked with forced callback interleavings on the
host. I have not observed those races on the board.

[0] https://lore.kernel.org/r/20261125-submit-sun8i-rx-features-v1-v3-1-79273f18a028@gmail.com/

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>

---
Changes in v5:
- Count short complete frames as length errors and keep frames too
  short for an Ethernet header out of both receive paths.
- Opt the checksum fix out of AUTOSEL and document the checksum and
  split-frame handling that older RX paths need.
- Pass the MAC context to set_mac() and also serialize RX_CTL0 updates
  between phylink and XDP reconfiguration.
- Make either skb path use software checksum verification for a frame
  marked with a wire error. Document RXALL register ownership on reset
  and at runtime. Route live RXALL updates through the standard stmmac
  callback wrapper with the RX clock held.
- Link to v4: https://patch.msgid.link/20261203-submit-sun8i-rxall-v1-v4-0-af22aec6ae13@gmail.com

Changes in v4:
- Serialize live RX_CTL1 updates, including phylink pause configuration
  and RX DMA start/stop, before using the register for rx-all. Sashiko
  reported the ethtool/phylink race [1]; Codex helped implement and
  check the locking change.
- Record the H616 checksum status encoding and the two stmmac checksum
  fixes needed for backports in patch 1.
- Link to v3: https://patch.msgid.link/20261201-submit-sun8i-rxall-v1-v3-0-01aa6280e6ae@gmail.com

[1] https://lore.kernel.org/r/sashiko-outbox-247233@kernel.org/

Changes in v3:
- Carry the checksum-delivery fix as patch 1 against net-next, superseding
  its separate net submission and removing the external prerequisite.
- Rebase onto net-next at 0a837a30e55b, following Willem's review.
- Link to v2: https://patch.msgid.link/20261125-submit-sun8i-rxall-v1-v2-0-4de03fbde087@gmail.com

Changes in v2:
- Drop the RX_CTL1 lock and leave DMA start, stop and mode setup unchanged.
- Align the EMAC_RX_MD definition in a separate patch, as Andrew requested.
- Apply rx-all alongside the other receive filters, independently of RX checksum reporting.
- Link to v1: https://patch.msgid.link/20261122-submit-sun8i-rxall-v1-v1-0-607789772c56@gmail.com

---
James Hilliard (6):
      net: stmmac: dwmac-sun8i: deliver RX checksum errors to the stack
      net: stmmac: dwmac-sun8i: align EMAC_RX_MD with tabs
      net: stmmac: pass the MAC context to set_mac()
      net: stmmac: dwmac-sun8i: serialize receive control updates
      net: stmmac: add common RXALL handling
      net: stmmac: dwmac-sun8i: support ethtool rx-all

 drivers/net/ethernet/stmicro/stmmac/common.h       |  14 +-
 drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c  | 196 +++++++++++++++------
 .../net/ethernet/stmicro/stmmac/dwmac1000_core.c   |   4 +-
 drivers/net/ethernet/stmicro/stmmac/dwmac4_core.c  |   4 +-
 drivers/net/ethernet/stmicro/stmmac/dwmac4_lib.c   |   3 +-
 drivers/net/ethernet/stmicro/stmmac/dwmac_lib.c    |   3 +-
 .../net/ethernet/stmicro/stmmac/dwxgmac2_core.c    |   7 +-
 drivers/net/ethernet/stmicro/stmmac/hwif.c         |   2 +-
 drivers/net/ethernet/stmicro/stmmac/hwif.h         |  10 +-
 drivers/net/ethernet/stmicro/stmmac/stmmac_fpe.c   |   4 +-
 drivers/net/ethernet/stmicro/stmmac/stmmac_main.c  |  77 +++++---
 11 files changed, 222 insertions(+), 102 deletions(-)
---
base-commit: d61ae230f2f0abf745283676f206950e8e545bf8
base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/netdev/net-next.git main
change-id: 20261122-submit-sun8i-rxall-v1-2666ccf2a020

Best regards,
--  
James Hilliard <james.hilliard1@gmail.com>



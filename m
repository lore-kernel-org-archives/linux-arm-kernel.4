Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E6E4606A32C
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 02:38:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=l0xU0l/O;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EaDiHOsI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=KZ168Z4UQYB0S5tMoGtobWPahXm42E3kmwK4uvGXGV8=; b=l0xU0l/OTaTYLHEs/tb7HYk3b0
	yMEhYZc20qNDcd1+lTbWYTfmudyj//GN7sutO+YywfI5OjJ3CdCdjSKZ/TRNyf16MysxrjZ7Jl5EZ
	iq+j2wBJ5AqvuWwP5jidNdbNEJOlj8sTfv1Ahzmm1XsIsHh0MW78pFguYKzsTvafJ00WkFRDrUpjo
	i8hOrHLlfW47vYOfZQll24V5JYO09HznNjOFy7Okk0rIhAZDLevLdm8HXS/s+iv3By74xcbf8Qk2f
	LghpLU01EWjEqBL8abak3zX3B/nyukEby+34y3t9GVjqkfhnmQ0+BsN5sCnRYgYo++XBAWHD4/H7v
	MQWXEGEw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZJBY-0000000GRKB-1arc;
	Fri, 04 Dec 2026 02:38:13 +0000
Received: from mail-ot1-x330.google.com ([2607:f8b0:4864:20::330])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZJBM-0000000GRGW-3UWG
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 02:38:06 +0000
Received: by mail-ot1-x330.google.com with SMTP id 46e09a7af769-8451a619da7so362017a34.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 03 Dec 2026 18:37:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796351876; x=1796956676; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=KZ168Z4UQYB0S5tMoGtobWPahXm42E3kmwK4uvGXGV8=;
        b=EaDiHOsInj2Qsjq8K01yJ7VnEQaOaTp2/iF/CCupoLkZ9WfWCA3nLR+YFPCN45bv9H
         SFTr9QgbxPNiDQioy50/HbEeV/Y0wE79d48R/6vlMCLdwVxhDpjfqDfRGB5gZ5CD8/Sg
         VYDge1rN5+ypRADHjvPbBEoeXhZEPcGZsqVUedc9U3DPz5cRSrQX3khwp/oZqlScPoCO
         E10HqUSIaknukWjebQjmNJYh5z3FOQs3GoUTVjHZM3RJgtHFjRoEZftmZdQHNlUDBArw
         eFLRJtBpL58q/FVM5DaMKlm5/K/G0dnOWC6D3UP3xBfQCuAS30U/8YH9k4FhsPIqnd5D
         2/Kg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796351876; x=1796956676;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=KZ168Z4UQYB0S5tMoGtobWPahXm42E3kmwK4uvGXGV8=;
        b=bdjkYGNV5s3nFCrObhAZ2ZiX49Uqs44Rmv5WLMEeFBum+f3xZndwtB1Vk2Kk1OONGV
         cMc6Q5EUVi/HVh0af0NPKoL2ItXsh6lt7MPh+h9SIlvu9m15q/L0N0uguCWHZohWiuT2
         s7nfuu+rvIhZXGa7YlVIE1GRbJgngDJLHriA5giD7bNF3GL5EWnPttbFJzcLwTOOQ60P
         8uYizRVz0HZt7rIhTVIU9JC6QtVedlAzPn9MiKHKQ1TqwWwwv0L0MpOVz7GgO5DMWeKW
         Pw4F1XUMEEkDDoRM13BNBbgiUCHkcFq+iCWXapDZBlTxNhkrysJS864M3lHH5j3hlncB
         aAvg==
X-Forwarded-Encrypted: i=1; AL+hErE6AqeAB9wuu6cCYsAkBnH3Uxv0s9laFXTl46k5Tm3JKxmeogLE2F1W13GSPATfohZd4TQyXocVuO8a+UlsaB+F@lists.infradead.org
X-Gm-Message-State: APuU4Z+fFCRYwMbJHhHwFYgwZ4Nst49G+74rDZTU8l+GnvQp9PABaJwI
	Z2/iBRnysTTsdTKms6kWh2bhGe5gu8a01AV/F8yZbu3RP+GYXEbvHF4b
X-Gm-Gg: AZFdTZc9DXhp+pryXkx/xELpVQoQQQuM1PuYvpahpk20aBvg0Rk3TV7gI3I/HTgBFVh
	4p5wzc+HZrFqJjSmTxT/Um61lWu9saRZcXWACk4xWoh+C+oRNTwjnGVEqZAYbtgmLP5QZCUk/b3
	WDDDHEMcw61/sKvCGaq4XP6xKF8XBwf5U+MS9VwDk1XQesQfm6tR2Sfkh+wD0NNxs3z4lSTcMfl
	5R3H0UF+8AqklqS1stBZEggK2zUFPSan2nQmCPFsLWer+BoL7ZYbhD7WGMypOWhlxTv56zKyntc
	AY8MWeuF+xSZlysyuJHKTvDH91Ag9fyPzLGN4j5mdxMLijvsO61ljjlstarP3ujVVz5KIlKlHrF
	FsLT7pTe9iochQMkNr3TdjZqfUavpFXZEpXiCSIV+JQQOEezL5DlXHOczcvBpISQOplpbfsNDL/
	bUz+gLvBDNNsFLalHnNu7yzqELsOyjuXVfoMSkWdSLyO/2kF7KhmUJxTW+iVpB2lo9B0vwkKnVE
	L+ZqIsy8Xt8pmgb59ZIXaf5XSno41tgMeP5yNLwTV9bB4gKMvOAiBAI8rl0x0W+mgtX2zK3FnPe
	H15l4Lxpc/OoZu+/RN+pW05LInB5KbIOfxLX8hYqKzwQuZzfnyau+l0pG+k8fVdopmTT7MCgJ7r
	tZm85F3AsFo35IDRqtEEfThfEUV5vb38JvvoNSZIhEdca2ctnreacV4rDbp6Bs4xq3d/Ds+lbMY
	ntpja458rvN9qWeUhi+BANY30MBUoEEeJb9F+80H9kEmBGleiYTMOOR5I=
X-Received: by 2002:a05:6830:449e:b0:806:ab05:c1dd with SMTP id 46e09a7af769-863f890b916mr961322a34.4.1796351875600;
        Thu, 03 Dec 2026 18:37:55 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f8331ff6sm876971a34.22.2026.12.03.18.37.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 18:37:54 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Subject: [PATCH net-next v4 0/5] net: stmmac: support ethtool rx-all on
 sun8i
Date: Thu, 03 Dec 2026 19:37:43 -0700
Message-Id: <20261203-submit-sun8i-rxall-v1-v4-0-af22aec6ae13@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/4XP22rEIBAG4FcJXteikzgme9X3KL1QM9m15LCNb
 khZ8u6dpgtdCktBlFHn+/UqEs2RkjgUVzHTElOcRi6qp0KEkxuPJGPLtQAFqDWATBc/xMzLWEc
 5r67v5aIlIGIIHTgFSnDveaYurrv7KkbKcqQ1i7efEybeKeRv9nZ3po8LR+dbg3eJZJgGDjoUQ
 Ws0nrwypUMD0DReG1V6aFuLtgrUKt5ocNdPMeVp/ty/s+gd++flPJREZW3dWAvB4MtxcLF/5vh
 dXOBeMY8UYKVqSZWd57m2f5XyVwGlHyklK0o7h1ArQkf3yrZtX3tjbuauAQAA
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
 Willem de Bruijn <willemb@google.com>, Nicolai Buchwitz <nbb@tipi-net.de>
Cc: Jakub Kicinski <kuba@kernel.org>, 
 Oleksij Rempel <o.rempel@pengutronix.de>, 
 linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev, 
 James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_183757_509068_A82D012B 
X-CRM114-Status: GOOD (  11.64  )
X-Spam-Score: -1.8 (-)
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

Patch 1 supersedes the standalone sun8i RX checksum-delivery fix [0].
The series also serializes changes to the register shared by RX DMA,
pause thresholds and runt forwarding before adding the rx-all switch.

[0] https://lore.kernel.org/r/20261125-submit-sun8i-rx-features-v1-v3-1-79273f18a028@gmail.com/

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>

---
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
James Hilliard (5):
      net: stmmac: dwmac-sun8i: deliver RX checksum errors to the stack
      net: stmmac: dwmac-sun8i: align EMAC_RX_MD with tabs
      net: stmmac: dwmac-sun8i: serialize RX_CTL1 updates
      net: stmmac: add common RXALL handling
      net: stmmac: dwmac-sun8i: support ethtool rx-all

 drivers/net/ethernet/stmicro/stmmac/common.h       |  10 +-
 drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c  | 185 +++++++++++++++------
 .../net/ethernet/stmicro/stmmac/dwmac1000_core.c   |   4 +-
 drivers/net/ethernet/stmicro/stmmac/dwmac4_core.c  |   4 +-
 .../net/ethernet/stmicro/stmmac/dwxgmac2_core.c    |   4 +-
 drivers/net/ethernet/stmicro/stmmac/hwif.c         |   2 +-
 drivers/net/ethernet/stmicro/stmmac/hwif.h         |   4 +-
 drivers/net/ethernet/stmicro/stmmac/stmmac_fpe.c   |   4 +-
 drivers/net/ethernet/stmicro/stmmac/stmmac_main.c  |  59 +++++--
 9 files changed, 191 insertions(+), 85 deletions(-)
---
base-commit: c1165beb053a652299b1503b2dd7674ced0b1596
base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/netdev/net-next.git main
change-id: 20261122-submit-sun8i-rxall-v1-2666ccf2a020

Best regards,
--  
James Hilliard <james.hilliard1@gmail.com>



Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 996C4606A324
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 19:04:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=pbngZxq9;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DjxIhXcD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=1xX7kQCtUkrN+9T0sPFLiyKMkeo6ZU9EGPvJ5YOB/Sc=; b=pbngZxq9CaUv/fTfobXFKEfxWH
	/HjBql6Xqk8q4JHzaLe+kd4hPX0nuvmdseDaBniIEZkbuhL4zzmhenSjn+fPsNTGWHq0kNq8gOJuL
	Z6NTsInW4Nb5j2yqgqTcIduUNVJLINiy4l6EPfSni0phdktSWcA5qnGYtKsddEok1GUarYjKqvzD4
	nuaeV0g13lKRFWMokF5dx8vEbHlTVeysKs12oO8R4Rc569MjGh42XnMoMG7faUoHLLZKaoOE4aDcq
	+nrXRiv+G5N85U+MjmDDZRNpT4h7U6flphQCX8uFGgAD2z2JbJW9GQk5qA+FsYrKKGGjttIFjrw6Z
	W5sYnDXQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdXpK-0000000BPtU-2F95;
	Tue, 15 Dec 2026 19:04:42 +0000
Received: from mail-ot1-x331.google.com ([2607:f8b0:4864:20::331])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdXpG-0000000BPs8-0BTE
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 19:04:42 +0000
Received: by mail-ot1-x331.google.com with SMTP id 46e09a7af769-84a248254f4so553768a34.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 11:04:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797361477; x=1797966277; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=1xX7kQCtUkrN+9T0sPFLiyKMkeo6ZU9EGPvJ5YOB/Sc=;
        b=DjxIhXcDuj9C/ywzbOHL5/SFihIDnUtnbianpZeCWwPi+K0OeQwI+LOCJTndGMbIh/
         KfJkgXRO67tRQBH0uPOH1sPMiG1cphO4IgMgG4Kth+Th79cD39Rr7iGMWpOPOlsK6tSN
         E8iTerAPKWj9sz9sBYOaY3hEidUBEXJmTirOWdCszX/7IiwJ6cbcIqBnUdp5kuJd/nMf
         YkmAtrj28aEEVemEzZyfDh46AWj2is8CR2Za1rW1JnFvtUQn5C09Lgsxp+BBK+YhlYbX
         u1YHXpGpTLmZsX8tfRgP2fTPebqCfNcQOIds93CsgcjjP7ok4XKCqa87tJKG0470EUKQ
         SbkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797361477; x=1797966277;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=1xX7kQCtUkrN+9T0sPFLiyKMkeo6ZU9EGPvJ5YOB/Sc=;
        b=EcHQxVrRlvoS3GnjIXsK3AA8OzIsxVQXI2XKlDD7Sdv13zk4IxVKGXrdQN2BkBLiL1
         g7oC6UrPWxifTuu8K6QB9/hn/+/g/jJq7AqXAN0tML2tQbmJYVTxSEjgprI9+OFxaxaA
         v8IszA7ll1fy5JueuR0WC7YGDjXgRaKKghsO6GTFISjRodrvYpISADnScYEBmpAdwwqD
         rNQbEEQDLlurH6YFcJri6OsT3dr6l2zL/7gxA9zjL5s1J5Qzab2rBUvtEziPLr+8MZVp
         8X35g+pCXAXx98A5j9t7FZ4YHW1/o0vjRnptXdHDQGm+9Cyz6JdEUEZKi1o2G4VNO1xr
         vw7Q==
X-Forwarded-Encrypted: i=1; AL+hErHoeRBI2DD6ky6RsU/uxUegdqwOwKdRl3S0Bx1qNykUrjElOgJpZl4bFB8JVsJkWm8JtPQHsB7EhTzQDNwddDw7@lists.infradead.org
X-Gm-Message-State: AB4q+uF7icBrNJ0fZCEyhwzdVA2hYtPNaRyyRov/uSThUJHKpuzGHLeF
	lDBm46g7fnvwm8Jheucn29ok3epnFKtDNcN6obRv+CAorPkmplufz4mm
X-Gm-Gg: AZFdTZeuwuw5Lze+xn8SFj+ZFnBSKrZtTnYt3KvgyC2Z72L0ABvzBjS4lc+/PC2dqIh
	Nt/uKP96SsBF7DRZllu3XBg5OGJUotY93jD5XtiggWAuosGXxa81pIiu0jY0A4hc+bgQA0unCz0
	fL+z31eh4Hz4Cl6tS4e+fAeEfE64c7QIJ79AOXJ0UiBPjpvtrm08b4Xl7tRVuRCLn585MRlYSPe
	4+5unS8Jqyeot2lMJNSXApyM4P4rggfcNQL/RhldU0Ew2rIn/mWD3gNt0o6FJavP/tAds/CCoip
	eAUoIgCuTIUVUX0Ds3Y1FNS1V/JPpmUKfBNEsum8aEcVfjM7a+yp3YFQjqmKJyqbBXFkrUvKlfv
	NzE9iJ4yCFq3+M6kB7+SI52pyBd4Xb+6GuqyjVkKkyBKnH3XA+1jZRdm0vmidTK+VksNlKvHrWW
	CQuX83XmgNzBvsbpKJKJudM9jcSiS4SzXO4Do0gvDEA3HTnH/UxEygQjeUHtuN38GsPRDcTJI6p
	pXuGPJCusAbFUpsnZHsNwWoH9N/eGHv/HfYEGKhs8Yn/JxD8waEeO/HTT92cYEdDc9slFVgL8Db
	7PYzYxNYIMR6LNSIOQmQMksue1OscwTJwmR0KfcJ1CroEsTg/VEHZbdVMugXDfyI/oX9w67bt51
	Fm84UBuf3Q4CAipBUtShDZh/+zoZWEkXcdHPssbtPUXjMUAxHUsHQ1O0oPGD9cqIRqO8e50Yx+V
	T9z6ECjhS+k4tgyAHeHiEZh8UoTBl4zMM3mFuKu9/Pdt58WQWxpibR4vn/UIstFP1KIdSnoFtnl
	uh6
X-Received: by 2002:a05:6830:910:b0:834:b015:ae9e with SMTP id 46e09a7af769-866196e3ec5mr251954a34.12.1797361476905;
        Tue, 15 Dec 2026 11:04:36 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86596200ed8sm2800746a34.24.2026.12.15.11.04.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 11:04:35 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Subject: [PATCH net-next v6 0/7] net: stmmac: support ethtool rx-all on
 sun8i
Date: Tue, 15 Dec 2026 12:04:28 -0700
Message-Id: <20261215-submit-sun8i-rxall-v1-v6-0-784f50f01fcb@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/4XP22rEIBAG4FcJXteik8TDXvU9Si/UjLuWHLZJN
 qQsefdO04WmgVAQZRjn+/XOBuwTDuyU3VmPUxpS11KhnjIWLq49I08V1QwEKCkB+HDzTRrpaE3
 i/ezqmk+Sg1IqhAhOgGA0e+0xpnl1X1mLI29xHtnbT4eIdwzjN/u42+PHjaLHx4B3A/LQNRR0y
 oyPGH0wTpXKqhhMQPDoS2+N9CH30YM1TvtVv6Rh7PrP9TuTXLF/Xk5LcCW0NlZrCKV6OTcu1c8
 Uv4oTbJXySAFSigpFHj3tRu+V/FcBIY+UnBQhnVNgBCqHe6XYKvmRUpDiIoDDQIbM90q5VfSRU
 pIC0oRoKmvtX2VZli8u1stsOgIAAA==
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
Cc: Jakub Kicinski <kuba@kernel.org>, Sam Edwards <cfsworks@gmail.com>, 
 Oleksij Rempel <o.rempel@pengutronix.de>, 
 linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev, 
 James Hilliard <james.hilliard1@gmail.com>, stable+noautosel@kernel.org
X-Mailer: b4 0.17-dev
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_110439_377550_1A756AE3 
X-CRM114-Status: GOOD (  17.48  )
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

Patch 1 prevents both receive paths from counting an error again when
a poll leaves a descriptor for the next poll. Patch 2 relies on this
to count a split frame once, even when its last descriptor is deferred.
It supersedes the standalone sun8i RX checksum-delivery fix [0]. All
seven patches apply directly to net-next.

The checksum drops were observed on H616. The race between phylink
and XDP reconfiguration was identified by inspecting the driver and
checked with forced callback interleavings on the host. I have not
observed that race on the board.

[0] https://lore.kernel.org/r/20261125-submit-sun8i-rx-features-v1-v3-1-79273f18a028@gmail.com/

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>

---
Changes in v6:
- Check RX ring space before decoding the descriptor in both receive
  paths so a deferred descriptor cannot update error counters twice.
- Preserve the error counters from the last descriptor of a split
  frame while counting the length error once.
- Rebase onto net-next after the RX FIFO pause thresholds moved to
  DMA setup. Rely on RTNL for rx-all and RX queue reconfiguration.
  Keep the per-MAC lock for RX_CTL0, which phylink still updates.
- Link to v5: https://patch.msgid.link/20261207-submit-sun8i-rxall-v1-v5-0-218cf8d99913@gmail.com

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
James Hilliard (7):
      net: stmmac: check RX ring space before accounting descriptor errors
      net: stmmac: dwmac-sun8i: deliver RX checksum errors to the stack
      net: stmmac: dwmac-sun8i: align EMAC_RX_MD with tabs
      net: stmmac: pass the MAC context to set_mac()
      net: stmmac: dwmac-sun8i: serialize receive control updates
      net: stmmac: add common RXALL handling
      net: stmmac: dwmac-sun8i: support ethtool rx-all

 drivers/net/ethernet/stmicro/stmmac/common.h       |  14 ++-
 drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c  | 136 ++++++++++++++++++---
 .../net/ethernet/stmicro/stmmac/dwmac1000_core.c   |   4 +-
 drivers/net/ethernet/stmicro/stmmac/dwmac4_core.c  |   4 +-
 drivers/net/ethernet/stmicro/stmmac/dwmac4_lib.c   |   3 +-
 drivers/net/ethernet/stmicro/stmmac/dwmac_lib.c    |   3 +-
 .../net/ethernet/stmicro/stmmac/dwxgmac2_core.c    |   7 +-
 drivers/net/ethernet/stmicro/stmmac/hwif.c         |   2 +-
 drivers/net/ethernet/stmicro/stmmac/hwif.h         |  10 +-
 drivers/net/ethernet/stmicro/stmmac/stmmac_fpe.c   |   4 +-
 drivers/net/ethernet/stmicro/stmmac/stmmac_main.c  |  96 +++++++++------
 11 files changed, 205 insertions(+), 78 deletions(-)
---
base-commit: 8bfefbc8a65696fc8ce2beb5b981bc3bfb298a7b
base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/netdev/net-next.git main
change-id: 20261122-submit-sun8i-rxall-v1-2666ccf2a020

Best regards,
--  
James Hilliard <james.hilliard1@gmail.com>



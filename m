Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC487606A334
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 20 Dec 2026 02:59:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OIUY7HvA;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0bbfyUUi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=XC5wUgbo/NyERJj7MnM2B07BBokP4HxAnHzZrPkOllE=; b=OIUY7HvAJ3fobvmKbnvjjhzguW
	p4IOeoeb5nK0EO3dxYprHKveGjQdkXCUtVEtHcQHwvKl2T/MiG1Si4KAtrwRrjUjUuAEvavySOwQD
	EPa8Sq9rdaPpQyJczpa8kSggNn1CZiT+4B0zJSko9AkfBh4n1USYlri+kK6A4zNUftVFDuXADtQsq
	bbIil85KKrvedYfzOAPx/dUg5EHToDyMXR6YrPg5OKFpoA1DKNrH7C+A0Vlxwtf/QtOhR80RtUTBE
	1p/rv1PkkwUIiEmLkAvaQPB53NvVFMNj3ZPA40qWebJEP0Ikd1BZEd9WnCKqB6RSDH39UaYPyz5nn
	fM95OD6g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xf78h-00000005dVG-2C3a;
	Sun, 20 Dec 2026 02:59:11 +0000
Received: from mail-ot1-x331.google.com ([2607:f8b0:4864:20::331])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xf78f-00000005dUc-04BK
	for linux-arm-kernel@lists.infradead.org;
	Sun, 20 Dec 2026 02:59:10 +0000
Received: by mail-ot1-x331.google.com with SMTP id 46e09a7af769-8643d4fae53so1213846a34.2
        for <linux-arm-kernel@lists.infradead.org>; Sat, 19 Dec 2026 18:59:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797735548; x=1798340348; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=XC5wUgbo/NyERJj7MnM2B07BBokP4HxAnHzZrPkOllE=;
        b=0bbfyUUiIyzAB1PjGfsLhJzgYE/PRSa76OetQAXP9/bzyQQPUXCnT2ut4miZdbcdvf
         X8wBD+w2wL91X6ACNEvEv2VdnTiSkrH6w9aOz/GaI7hzJ61upl3CMUHzQMlhF3loTxSW
         P7wt/5Z998XcWO1qJj2A/ST7y5I5lNTl4kxXlQpjXYb+EOm7DWki75aBhGMXqlqyH4BM
         zx6cnPdy0XLT+oZVOYK/UC8XPmUZf5P0Zxx29aLQ+GvZyMtqctR2hpB06MnJCErOZ7WO
         gt5iiCDbjO5NLtaNzcmuQnGSWj7S6a/Db7LMYt6oJc/HgLttZSrj4DwRIn5i2NWKPYij
         3iAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797735548; x=1798340348;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=XC5wUgbo/NyERJj7MnM2B07BBokP4HxAnHzZrPkOllE=;
        b=HSHsx4gzWmgV5rSMqU6dSGRkIxsJ7eCNt3xO9Tt8+IP0YrOeO0sF0uh3VMEOHKYE0z
         BFrf5lUhIN7L7OZqiGFjZT3DkW3WbzCJRvH24BaPFqlvlKyOoAj4S16diIlTVmfYpTDX
         sc2oTUi6I+evX4Sq4WXzYO8fEvBZ2EnmsbM3OQD5vL0WHQ+CYa8vjmuAf9w9D4WMOz7i
         z9krlC4zACKwF3/RPMmhI8bUbD+ZHvSVPX2+OQ4RNg9qggKfyGeA2IH+6BpyWOqQQBik
         En0J17bTy1IXFr7miBJQsG5wRCp+Q4avhe8vbUsyLGiEuXvabGaijUYaEiwTft6QaqD9
         DtXQ==
X-Forwarded-Encrypted: i=1; AL+hErEBShV8LvZZyVeDzETYBQ6plaAsExfBYMUNfvPnudL+LDCMe16K7e29/KRriWmj+DhfpLaAgTi/ITPw6eSqikxS@lists.infradead.org
X-Gm-Message-State: AB4q+uEBSEv08rdJ/M4t8DlatFIyky3PihhdW2YT0BMVGx6JoUw6Ur8w
	fEG24CsHa0bJE+Wn8iUC7DRlWs7Z8oWWJf6wG52WDRnwaDlZYgFqvUQY
X-Gm-Gg: AZFdTZdXBbR90rmlCtb4FLZmWgplS5AezCQB+eyMN1NaT5pJCpRwgM6cOlL20mG5NKr
	kYh0IFHFKKMGmQC+604oaWpqo4cxEzQ6zLRBERKiqs6QSg3Wry6c0aCCDmnV15L7Kf7otXzJMF9
	TEuG4RxZGwwi5GQ6A8ZddS/prbIwiNw3tyzRj7CtnreHNfWQPqOm6MiT8uqSOYfuio1mdfIHkNW
	unwFUIsAKXc8kpWQkvH5WcwDDpXNrES8a6uycnqLV+wqbVdKm0KG/+BsOS2iMDAEZpEsrX5PAWe
	Z2rqiktWNQBe+GhS2v7TI2ELMmn3hidwBsj69tvH75SViSKg1oHKXdhbuSafy6xZaX8Y2LXthx3
	5mVxHEmlUkUc/ZPomJ2L0hESZGEMROS7AJhIGr1RpPCi76vtGhTNqo7zP58jCnexl3BpzpmZ1UN
	dR3F8Uv4fNb37BhJRbrGP4iftKOxK10B9rYlyJqDWk8fr1apTFrfktzJ05snCe371xUniLCDFjL
	qwkfVZL7m5plgfNCGcbssDceoG6QQCTnL4GloiktzLSZYpQWccgge8n0zlcaxAP6+0KLdHW3WdW
	MTvfUQKsjgOeMx2dnBESUs6DzzFef3mLp+D9R1kxIZ0XHG633JW37uLP5mOHXq2Nw/c815IXpmJ
	9IyaH8t9uzYl3pj+C3bnTFuCN4uyzlCr+o1rxkG+c4g+ZRU0WX57NTAMrE2HlJxLGo5gpwlqedQ
	1DPl80PYMhF2jMh71e1wAmHHUjZqGPYLmlxUMkZL20+JiQ5fEuvnR38X4rdYdI27s5ZNwnrEHBu
	uo=
X-Received: by 2002:a05:6830:411c:b0:829:8a9b:de79 with SMTP id 46e09a7af769-8664e5350fcmr2138806a34.4.1797735547660;
        Sat, 19 Dec 2026 18:59:07 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8664d1e1fabsm3751305a34.18.2026.12.19.18.59.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 18:59:07 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Subject: [PATCH net-next v7 0/7] net: stmmac: support ethtool rx-all on
 sun8i
Date: Sat, 19 Dec 2026 19:58:55 -0700
Message-Id: <20261219-submit-sun8i-rxall-v1-v7-0-7caa457267d8@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/4XQ3WrDIBQH8FcpXs+hJ/GrV3uPsYujObaONumSN
 HSUvvvOssJCRxiIctDz+6tXMVBfaBDbzVX0NJWhdC0X7mkj0h7bHcnScC1AgdUaQA7neCwjL60
 vsr/g4SAnLcFam1IGVKAE9556yuUyu6+ipVG2dBnF288OE++Uxm/2franjzNHj/eGiAPJ1B05a
 LvxPgXjfLRgKGQXQLuIsULKOqG1wTWmUT77Wd+XYez6z/k5k56xf27OQ0mrnPPBOUjGvuyOWA7
 PHD+LEywVs6YAK3VDqsqRZ+8elepXAaXXlIoVpREteEUW6VGpl0q1ptSsYAZASmzo6lExS8WtK
 YYV0D5l34QQ/ip2oejVf7GsOF9no7LSOcWlcrvdvgBT36X+gAIAAA==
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
 Willem de Bruijn <willemb@google.com>, 
 Ong Boon Leong <boon.leong.ong@intel.com>
Cc: Jakub Kicinski <kuba@kernel.org>, Sam Edwards <cfsworks@gmail.com>, 
 Oleksij Rempel <o.rempel@pengutronix.de>, 
 linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev, 
 James Hilliard <james.hilliard1@gmail.com>, stable+noautosel@kernel.org
X-Mailer: b4 0.17-dev
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261219_185909_105993_1CCD2BE3 
X-CRM114-Status: GOOD (  19.20  )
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
Changes in v7:
- Document why address-filter status on accepted frames is not a
  receive-error drop condition.
- Rebase onto current net-next after asynchronous RX-mode filtering was
  added, retaining its updated set_filter() callback signature.
- Put the sun8i RX status override in the existing MAC operations table
  rather than as a standalone mac_device_info callback.
- Count a runt once even if the MAC reports an unexplained error
  summary without setting the length-error bit.
- Narrow the reg_lock comment to the registers it actually protects.
- Link to v6: https://patch.msgid.link/20261215-submit-sun8i-rxall-v1-v6-0-784f50f01fcb@gmail.com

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

Standalone checksum-delivery revision notes:

Changes in v3:
- Explain how both RX paths select their decoder and why the default
  is installed after descriptor selection.
- Clarify that moving the checker enable preserves its behavior.
- Document the checksum-status requirements for stable backports.
- Link to v2: https://patch.msgid.link/20261122-submit-sun8i-rx-features-v1-v2-1-24a2564f6edf@gmail.com

Changes in v2:
- Submit the checksum-delivery fix alone for net, following Maxime's
  review. The RXALL feature will be submitted separately for net-next.
- Link to v1: https://patch.msgid.link/20261120-submit-sun8i-rx-features-v1-v1-0-5058fecba6b3@gmail.com

---
James Hilliard (7):
      net: stmmac: check RX ring space before accounting descriptor errors
      net: stmmac: dwmac-sun8i: deliver RX checksum errors to the stack
      net: stmmac: dwmac-sun8i: align EMAC_RX_MD with tabs
      net: stmmac: pass the MAC context to set_mac()
      net: stmmac: dwmac-sun8i: serialize receive control updates
      net: stmmac: add common RXALL handling
      net: stmmac: dwmac-sun8i: support ethtool rx-all

 drivers/net/ethernet/stmicro/stmmac/common.h       |  12 +-
 drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c  | 145 ++++++++++++++++++---
 .../net/ethernet/stmicro/stmmac/dwmac1000_core.c   |   4 +-
 drivers/net/ethernet/stmicro/stmmac/dwmac4_core.c  |   4 +-
 drivers/net/ethernet/stmicro/stmmac/dwmac4_lib.c   |   3 +-
 drivers/net/ethernet/stmicro/stmmac/dwmac_lib.c    |   3 +-
 .../net/ethernet/stmicro/stmmac/dwxgmac2_core.c    |   7 +-
 drivers/net/ethernet/stmicro/stmmac/hwif.c         |   2 +-
 drivers/net/ethernet/stmicro/stmmac/hwif.h         |  10 +-
 drivers/net/ethernet/stmicro/stmmac/stmmac_fpe.c   |   4 +-
 drivers/net/ethernet/stmicro/stmmac/stmmac_main.c  | 101 ++++++++------
 11 files changed, 219 insertions(+), 76 deletions(-)
---
base-commit: 88c9578b625e9f79217bab3aef1ca6697d5d08f8
base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/netdev/net-next.git main
change-id: 20261122-submit-sun8i-rxall-v1-2666ccf2a020

Best regards,
--  
James Hilliard <james.hilliard1@gmail.com>



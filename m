Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EEAD60A2619
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 01:05:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LGjMn0ls;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NkpzQGIp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=xUzfDz5LAw8Q2fta8H2NStNgp6LDWQ5tIQhEBiHqQDo=; b=LGjMn0lsmnmW5aUdwa8VGfllhY
	R/hENXm4PCaygK1g4+9ejvAByQUySjgjIfz6td06OGAjCHxWJAVp1D3UFba41zzZYiqPdqGR9Il1M
	SBLCQ3W/F6Ju7t7h2Ej3D+rJ18yCrazZQmJi3aObSLI2QF9cp5qB/Vzwi3dzgn4AJrCbZlOv59dlg
	jq6dIMsrIlR7jd58poXH73t9/bTcf1mxWGiEX1uQTR+6oKqc04eQpxrGAFp++ePLA3ObtKELpl9TH
	FLBd+zuuFvYb8PbJHMhox7hrUY9CCZDMy9sEvwvy63V5a8y5uqjMV7s4q5DTT379CwwdIyIUxvbTq
	JvLf/p5A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbp4U-0000000GxXp-22Zl;
	Fri, 11 Dec 2026 01:05:14 +0000
Received: from mail-pg1-x536.google.com ([2607:f8b0:4864:20::536])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbp4S-0000000GxWc-1IyN
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 01:05:13 +0000
Received: by mail-pg1-x536.google.com with SMTP id 41be03b00d2f7-cdece95eca4so53180a12.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 17:05:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796951111; x=1797555911; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=xUzfDz5LAw8Q2fta8H2NStNgp6LDWQ5tIQhEBiHqQDo=;
        b=NkpzQGIpifs955pkfYNRTHrPSo2TThm/Wmq793j7PVmGQ2TrswM80jieITXGslM20l
         yUFY2bfKpDsXYvwWwxU+DC9F1CnZWxTkoqIgN+6B38OSq/W2AMXPFSH54xysdMrd9V9N
         R6qPiNGAQhQMh+Mm1kLpp+mnlJV5ffBqp5CO7Ei1GK2VXygpGb2YCF4JgphOMHiL4TtG
         KXosF8jbjqqqWBUaQEdDra0MBFwN0Tlbo2WWfDcHHQV/QSNV6CPyRc3PFKO3wF1UAr1w
         3XL60WkfyH/p86e3Iw1176BLZHv9L+nh0s5K3w2dKpZD+OIWHT0G207VtLVfJGYqpYeW
         FcGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796951111; x=1797555911;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xUzfDz5LAw8Q2fta8H2NStNgp6LDWQ5tIQhEBiHqQDo=;
        b=YQ5Pko7IVdV9glYWntOIWwFXz3KQyXkunlw/oPDPwPlmFyCzerIs+NnQWdJudNGdd5
         xbDEXpVKzw/j4C04b3STetJEy6j22lFVesy8HaTpE56CMMJNQ9E/0CAeTKQkyYIn1cYP
         NzW6UO2+NskNyWgr+BynnlaTriZDKXUrpmeMV9Mh/b+neMtB2SSz7nN95OVOdLrxSu7O
         X6fDMZzaxFCsSpkscSUmURR16lmh/KTMuBAVwEu0eTs7L5yZmOjR7BAaOAKqd2iN21rk
         YFIAw8ZkPa2V9uKIlrRcfMobqGx6bWbLLMs4U1YLiHmg4qKkp469Nj8VMRZvjkQa2HX/
         bBVQ==
X-Forwarded-Encrypted: i=1; AL+hErGoyHN1knU4Zx29Ej/H4GMEcHvU2vLuad0nDoHkRmqj3ArV1hMBXQUN7q0aOqImfl9YiD3LSTSerEAyc4Or5m3P@lists.infradead.org
X-Gm-Message-State: APuU4Z/W9igT1gSlfphoe3YJOY45KXz7RmmzZN1ahanSUrNairuIvX5M
	WewE1QXm04mbupwFZlCgVD9U7x1sBYUGzJC4jv1q31IOev+EVg6ssk20
X-Gm-Gg: AZFdTZcx3H0/dDiAdOodB1hrZeVBNCraJ9pHjR3/iBG8qWJaE78ZVC8LFtYaP8mPs1b
	oo9YZNZMbOLcfvD07HkRN7QTVJ9yqH301s+CTLYkytWHqPw8cYv1vfDkJisbvaa6k/byJVSRMEC
	Zk8Fyg6JuHgcoyr3FXIJRYA0qtZCkd2FpAUVHYnUlQLCCvv1y2NFlrKqSpxoW/+m1objG4mH2xy
	YYJxg51Br8eGdHluM25XNX8yUD2x6OwPGbx2K8VcN5dx0gRVA3ryd5RLPxGkHs7oYrNY2A3Ta3V
	x55HwXF0DQhbICe4Mq/reLfHkXEPs6KRKJdKWgF3e90cnl1gXDsyaXkEZZzRNlIHnRUK/fZmEF6
	2+VzwDn3o+TuXxPmJnPMMBZdpneoRQUVrvCfH+gsGnp+PXsCuvtMBvX53gebEryPRt6Tu6aQ1Gx
	3e4Gf6ff8fdZ/ZhZPKJQFeLionm/6iUgP1TywbhGD1agUWEVvg6cKYhNu+BtLLF7Kx19SQqVLTZ
	1RhByFjpaFhT4YMzoyN3Hd0E9UzLP4uKdMHGS82lzYW2HKVt0UvChFSMdugyq4FKIlXQ2yu84s4
	RESQd+9bgEv0RDmf8F+dHYhi0d04We2P6vkmkmPlue9gPkUostRxeA0dkmgy0kf2LBB6ZLb1wfZ
	WHWzFRLiTVqnRAZbYprW1g3zv7PaurSJEQOtrCywMQk8lDRz2rZgsIh5kuiQeKoC2jrft58tPm9
	+/hzdFGn1VktkbURrXqWpQRWLSwZMAKyTUMg8mag==
X-Received: by 2002:a05:6a20:7348:b0:41d:6ec4:cfdd with SMTP id adf61e73a8af0-41f2ec85839mr907492637.7.1796951111139;
        Thu, 10 Dec 2026 17:05:11 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce195ca9578sm331872a12.23.2026.12.10.17.05.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 17:05:10 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Felix Fietkau <nbd@nbd.name>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Ryder Lee <ryder.lee@mediatek.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Kalle Valo <kvalo@kernel.org>,
	Stanislaw Gruszka <sgruszka@redhat.com>
Cc: Shayne Chen <shayne.chen@mediatek.com>,
	Sean Wang <sean.wang@mediatek.com>,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Subject: [PATCH mt76-fixes v2 0/8] wifi: mt76: mt76x02 fixes
Date: Thu, 10 Dec 2026 17:04:57 -0800
Message-ID: <20261211010505.625785-1-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_170512_378332_F10808A7 
X-CRM114-Status: GOOD (  16.80  )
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Fixes for mt76x02 (mostly the MT7612U), plus one for the mt76 core tx
scheduling, for mt76-fixes. They are independent of each other. The
series is based on mt76-fixes: patch 3 and the A-MSDU fix already in
mt76-fixes touch the same part of mt76x2/usb.c.

1-2: bad-FCS frames no longer go through the station's block ack
     reordering, and TKIP MIC failures are reported, with a station's
     stale hardware group keys cleared so that they can't cause false
     MIC failures.
3:   reset an MT76x2U/MT76x0U whose control requests time out, instead
     of hanging the wiphy.
4-6: off-channel scans no longer stall TX for seconds: skipped txqs
     stay scheduled, mac_stop no longer waits on TX pages, and the
     calibration work leaves the scan channel alone.
7:   a failed resume no longer leaves freed USB queues behind (oops).
8:   the MT7632U ROM patch semaphore is released on every exit, so warm
     reboots no longer break the probe.

Each patch says how it was tested. 3 was tested with an injected
timeout and 7 with an injected init failure, 8 is build-tested only,
and the mt76x0u and PCIe parts are untested.

An AI coding assistant (Claude Code) helped analyze the problems and
draft the code and commit messages. I reviewed and tested every patch
as described in it.

v1: https://lore.kernel.org/linux-wireless/20261210001619.110708-1-rosenp@gmail.com/

Changes in v2, mostly from the review of v1:
- Dropped "wifi: mt76: mt76x02: don't send rate probes ahead of the
  queued frames". Air captures showed that on the EDCA queue, most rate
  probes still go out inside the A-MPDU before them, at its rate, even
  with a block ack window of 0, and clearing their A-MPDU flag instead
  breaks up aggregation. It needs a different approach and will be
  sent separately.
- 1/8: also clear status->wcid for bad-FCS frames: on PCIe, skb->cb
  still holds the DMA descriptor info there. Fixes: tag corrected.
- 2/8: no longer clear hardware keys when a key falls back to software
  crypto, which could send queued frames unencrypted and could clear
  the group key of an AP interface sharing the WCID. Instead, clear a
  station interface's shared key slot when its group key is removed:
  a station never transmits with it. Fixes: tag corrected.
- 3/8: also switch the register accesses to ones that read 0 and write
  nothing once the bus is hung, like mt792x, so the tx status worker
  can't spin on a FIFO that reads as ~0; set the timeout handler under
  usb_ctrl_mtx.
- 4/8: return the skipped txqs once the scheduling round is over, so
  that one put back at the head of the airtime schedule can't end the
  round before the txqs of other radios.
- 6/8: don't queue the calibration work again while scanning, so the
  run queued at scan completion isn't delayed. Fixes: tag corrected.
- 7/8: set needs_binding instead of queuing a USB reset from the
  resume callback, which could deadlock against the resume of the
  wiphy device. Fixes: tags corrected; subject changed from "reset the
  device when resume fails".

Rosen Penev (8):
  wifi: mt76: mt76x02: keep frames with a bad FCS away from the station
  wifi: mt76: mt76x02: report TKIP MIC failures
  wifi: mt76: mt76x02u: stop USB register access after bus hang
  wifi: mt76: keep skipped txqs scheduled while off-channel
  wifi: mt76: mt76x2u: don't wait for TX pages when draining RX in
    mac_stop
  wifi: mt76: mt76x2u: don't calibrate the channel being scanned
  wifi: mt76: mt76x2u, mt76x0u: rebind the driver when resume fails
  wifi: mt76: mt76x2u: release the ROM patch semaphore on every exit

 drivers/net/wireless/mediatek/mt76/mt76.h     |  1 +
 .../net/wireless/mediatek/mt76/mt76x0/usb.c   | 14 ++-
 .../net/wireless/mediatek/mt76/mt76x02_mac.c  | 27 +++++-
 .../net/wireless/mediatek/mt76/mt76x02_usb.h  |  1 +
 .../wireless/mediatek/mt76/mt76x02_usb_core.c | 86 +++++++++++++++++++
 .../wireless/mediatek/mt76/mt76x02_usb_mcu.c  |  5 ++
 .../net/wireless/mediatek/mt76/mt76x02_util.c | 10 +++
 .../net/wireless/mediatek/mt76/mt76x2/usb.c   | 14 ++-
 .../wireless/mediatek/mt76/mt76x2/usb_mac.c   | 10 ++-
 .../wireless/mediatek/mt76/mt76x2/usb_mcu.c   |  8 +-
 .../wireless/mediatek/mt76/mt76x2/usb_phy.c   |  8 ++
 drivers/net/wireless/mediatek/mt76/tx.c       | 33 +++++--
 12 files changed, 196 insertions(+), 21 deletions(-)


base-commit: 7ec7ce74c41551aa39e0c1d6a69c4a2c66377c32
-- 
2.56.1



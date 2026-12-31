Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE12A606A691
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 31 Dec 2026 16:12:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=BIGiTc+L;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cBepl1tP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=r0Z1HFGrF4kewz86hSeyBZ4D96rdqO7ehmQCI34vsW8=; b=BIGiTc+LeTeU38TPL2pllGbUZT
	ZgnLLdAckY47vsrc2jdv1vqJLbJcL1+TOR0KVBhMOktCHVd3sxVGhJbjiWSuFgiifWwmz/vtoDcOJ
	/8FHxs9vJMiz+LbRMyeBRT1fERKpNJfCxJCmRgKqicnLlaN79dG3xwBtu862OUpv2/KGPsrleW+3Y
	AxL3w4bSVUWzfR8TUg1Sx8UZbz954E8UzmVEhJBmQg+m55ugfhSMvg8lUq0TJ5pt3fK6sUPu7tWHn
	OB58x7L6gQICOoj0bpioXfaKONf/uqZ6apkVCZY749OEjFjc5uQ/eqZei/nDFbPjhPDonqbt8K769
	tnhevsdQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjIlf-00000000HwV-2I2x;
	Thu, 31 Dec 2026 16:12:43 +0000
Received: from mail-oo1-xc34.google.com ([2607:f8b0:4864:20::c34])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjIlc-00000000HvK-2tlh
	for linux-arm-kernel@lists.infradead.org;
	Thu, 31 Dec 2026 16:12:42 +0000
Received: by mail-oo1-xc34.google.com with SMTP id 006d021491bc7-71e0105c82aso4136832eaf.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 31 Dec 2026 08:12:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798733559; x=1799338359; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=r0Z1HFGrF4kewz86hSeyBZ4D96rdqO7ehmQCI34vsW8=;
        b=cBepl1tPosHDzXrBSfuNPz5r1Fq5f2HXi/Vbj1VSWzTOFZDTf8zhpoCg4OuRHUmT/4
         4sjoVA/HfuWtpHDtVJzxPG7/J7mKgsWYNn2E8dm371O/OuN85EqAupLl0N5IdvAVQSoF
         46/55NNVgbaNtdT+hrv++yKioeTj9Ar+N7p/cFzjVtpMQfGS/g19XKwMHIW33QL84Rup
         IyyWT8snJGe+F8vGwAOdLPmyURiy/k3SV2/8LFgbah7sGTBkW6IcFA5gshD9Q2P82uiQ
         w6U2uunp8FwOUbheSh5975WwsLAtNSPGcuelfUNy5gm1rVR+Nan9XHh9TrwsCNoxS8+/
         BC2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798733559; x=1799338359;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=r0Z1HFGrF4kewz86hSeyBZ4D96rdqO7ehmQCI34vsW8=;
        b=boTIWy0NQCKbB7QD6v3zYs2FjG7cO3auHXseXK5yfJPAvOffdKiTWIktDXbb4tnLlJ
         TrGmjDtYIytqUUms4O4f4+LuDKPdlLlaCvps6PSFHM2UO8YC2oxsuQrvoTh3lvLTZtCs
         K4tGqzmBSK40bFg1+l6jQFR/lWWgVmyk1RiB5ISE17RV0Fioqmq5EaTNrz2rGg6oKdye
         5qfDmVyAT7We2JTTIC3qPc1YTF7TWoFlC7f/77aM69/OsgAiOOuHE5rwPJ3csT7Wn49a
         SNx7rnm2EPUkaF2PcqQKMczObrHrqhabpVWf11DB1DG52HSjVkn8oBHrvuDzm77kyrcw
         mFfQ==
X-Forwarded-Encrypted: i=1; AL+hErFrlRX7KN/XhAWZwQOYPk1bQyu3d1YQcQpW0Sk0yM3qSjp7Yu3CtCBJ+FkABtEBSwRyX8heFb7prl3BSG+TfTnM@lists.infradead.org
X-Gm-Message-State: AB4q+uGN3vvrSnKqdydZoIQ6loBFRTlxP5Qvtp7mTuQn/Wlx1M95Do9m
	+6tpyWl1URjwrF0hlKR6EVDUBPUzXFGqc2goQa/0KQas+1HrpGOJXFKq
X-Gm-Gg: AZFdTZe2W0eqlrsAxS0q9IE+81wptsEJXaKCxrSik4haEw6jFxIUqHs/+RON+G+rEUw
	EQcC7pElq3axLQj10GN47xxMXKP4bSgBo8UvmrW1BGear7QLXux8aSbr+GLGy8eDw6jGhymqlNG
	Op5bm3TBFZyZNAqsUGcZub7htRc0vwkI7BbbLQpMNW7x7q4PiWOXmBKhO3bknQ+mt8ZVCWhUdEC
	DOu/Ej2w87IfCIWcAMgFF3C+e1qe8kIe+Phst3YvOXrH4KxGEreGZFppe53LqUD14YFjTz6+Ddj
	ORX5Is+qP259T9fE3+MWLnOrT0++21iGMvmWd1v48D5qVrxAQelSk9iLhT3IO6/rmlJLP3kT2Wo
	Zmf1sodDSWdREInDMrbbfeyv1roYHbGqDc7LFMs/NOHytzGEPf9ZgsBxQFXBGTigb1qujAM9o3d
	SoJ44HBKw3F0kaf8bzdspO6XQsr0/zy9tUMs9mmh7Ht4RjWYbgztVnTf0KPfswCdhznfkX+QZ5j
	zRekfBZxHpgXYderRSGcGItVpv9pVQ6BUcLUufAsEPFTkO8zC+i0W3BP2CQ2owPGf6BFui+7sKj
	PIeaiiytb5f/4w32d2dm9QsEfMfrKcSmuJj4DItVplisXDwqIu4hqWKLNYxKxWbssDYz9zPO82R
	L2z9eO/9fGJxI/QzX/N4BWN/pKrLVsi/dq4jJVDiAFcXh4/brYvqu/Y1CYWbJCIpJyeP8SSpQbv
	APYRQEAjATUi4e2nOfZM6BKuIgP15HRAkA5GJJdw7MFkJp1bBWqPD3uNKYtPuHUBZwZNLLai+gf
	/TfSazuPuD2/linc93cU/9eWw==
X-Received: by 2002:a05:6820:1509:b0:73c:4ac4:7f05 with SMTP id 006d021491bc7-73c4ac48017mr20023047eaf.27.1798733559302;
        Thu, 31 Dec 2026 08:12:39 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8665440a4desm35151550a34.19.2026.12.31.08.12.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 08:12:38 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Subject: [PATCH v7 0/8] dmaengine: sun4i: fix callback lifetime and IRQ
 ownership
Date: Thu, 31 Dec 2026 09:12:29 -0700
Message-Id: <20261231-submit-sun4i-dma-callback-lifetime-v1-v7-0-3f2a538ef0fa@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/5XOy0rEMBQG4FcZsjaS28llVr6HuMjlZCbai7S1K
 EPf3XRcWOqmQiD8cPj+/0ZGHAqO5Hy6kQHnMpa+q8E8nEi8+u6CtKSaiWBCc84kHT9CW6b6dar
 Q1HoafdMEH99oUzJOpUU6cxo0d4JpFozOpFrvA+byee95fvnJFXrFOK34enEt49QPX/chM1/v/
 ttZH6cqgmcaJGcqP11aX5rH2Ldk7ZzFRuVwVBWU0RxMEmANE9nuVblV3VFVVlU6CR4z2BTcXlW
 /qji+VVUVDfeA4K1zaq/CVj28FapqsjbJOS0U+7NVb1Rhj6q6qjyBRWVNkMxv1WVZvgHID7S9m
 gIAAA==
X-Change-ID: 20261103-submit-sun4i-dma-callback-lifetime-v1-b6192060b76f
To: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>, 
 Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, Hans de Goede <hansg@kernel.org>, 
 =?utf-8?q?Emilio_L=C3=B3pez?= <emilio@elopez.com.ar>, 
 Maxime Ripard <mripard@kernel.org>
Cc: dmaengine@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261231_081240_751647_321B418D 
X-CRM114-Status: GOOD (  11.00  )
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
X-Spam-Status: No, score=-21.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Allwinner sun4i DMA controllers, a cyclic callback can still be
running when the driver frees its descriptor. Reusing a physical
channel can let an interrupt from the previous transfer complete a new
one or disable its interrupts. Queued-transfer residue can also include
the active transfer's hardware byte count. Terminating one transfer can
leave another virtual channel waiting for a physical channel idle.

Patch 1 adds a virt-dma helper for callback-safe descriptor retirement.
Patch 2 marks the lockless physical-channel owner lookup. Patches 3
and 4 correct queued-transfer residue and keep cyclic position queries
short under the channel lock. Patch 5 serializes interrupt handling with
termination. Patch 6 drains cyclic callbacks before reclaiming their
descriptors. Patch 7 retires interrupt state before channel reuse.
Patch 8 limits IRQ redispatch and wakes waiters after termination.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>

---
Changes in v7:
- Retain cyclic descriptors in the sun4i caller with vchan_terminate_vdesc(),
  leaving descriptor collection to the shared virt-dma helper.
- Add the Fixes tag for the termination waiter-stall fix.
- Stop waiter redispatch when the matching physical-channel pool is full,
  retaining unvisited waiters while still completing retired cookies.
- Preserve ascending channel order between waiters and completed owners.
- Remove canceled waiters from both pools, including on resource release,
  and recheck snapshot entries across cancellation and pool reassignment.
- Serialize OF endpoint and pool assignment with snapshot dispatch.
- Skip shared waiter cleanup when no issued descriptor remains, including
  termination after a completed transfer and idle resource release.
- Snapshot waiters in the retirement critical section, avoiding additional
  device-lock acquisitions when no waiter needs service.
- Skip the mitigation enable-register read when no IRQ status is pending.
- Explain the shared-IRQ latency cost of half-transfer locking.
- Link to v6: https://patch.msgid.link/20261228-submit-sun4i-dma-callback-lifetime-v1-v6-0-1d58e487b30a@gmail.com

Changes in v6:
- Ignore stale half-transfer status for contracts without half interrupts.
- Dispatch channels waiting on a physical slot freed by termination.
- Link to v5: https://patch.msgid.link/20261219-submit-sun4i-dma-callback-lifetime-v1-v5-0-7f67d9962409@gmail.com

Changes in v5:
- Document the retained descriptor's list requirement.
- Ignore masked IRQ status on both interrupt passes.
- Retry waiters only after a channel in their pool becomes available.
- Link to v4: https://patch.msgid.link/20261215-submit-sun4i-dma-callback-lifetime-v1-v4-0-e71a5e5a8994@gmail.com

Changes in v4:
- Correct queued-transfer residue and cache cyclic residue before
  adding the interrupt-side virtual-channel lock.
- Batch completed-channel retirement and avoid claiming idle channels
  during redispatch.
- Track waiting channels so the IRQ handler can skip unrelated virtual
  channel locks.
- Reclaim non-cyclic descriptors at termination; defer only the active
  cyclic descriptor to avoid accumulation across repeated aborts.
- Rename the helper to vchan_terminate_engine_owned_descriptors()
  to describe which descriptors it retires (Frank Li).
- Split the READ_ONCE()/WRITE_ONCE() changes and the IRQ locking
  changes into separate patches (Frank Li).
- Rebase on dmaengine/fixes.
- Link to v3: https://patch.msgid.link/20261119-submit-sun4i-dma-callback-lifetime-v1-v3-0-3935aef58db9@gmail.com

Changes in v3:
- Leave prepared descriptors with the client during termination so they
  can still be submitted after synchronization, following Frank's review:
  https://lore.kernel.org/r/av8mu_ZFxNKSgFTK@SMW015318/
- Link to v2: https://patch.msgid.link/20261115-submit-sun4i-dma-callback-lifetime-v1-v2-0-fb7d258702f8@gmail.com

Changes in v2:
- Add a shared virt-dma descriptor-retirement helper before the sun4i
  fix, following Frank's review.
- Retain all collected descriptors until synchronization, avoiding
  provider-specific cyclic checks and preserving repeated termination.
- Retire pending IRQ state before physical-channel reuse and acknowledge
  events under the owning virtual channel's lock in a separate fix.
- Link to v1: https://patch.msgid.link/20261103-submit-sun4i-dma-callback-lifetime-v1-v1-1-4c5a0653104f@gmail.com

---
James Hilliard (8):
      dmaengine: virt-dma: share callback-safe descriptor retirement
      dmaengine: sun4i: mark lockless accesses to the physical channel owner
      dmaengine: sun4i: keep active byte count out of queued residue
      dmaengine: sun4i: cache cyclic residue outside the channel lock
      dmaengine: sun4i: serialize IRQ handling with channel termination
      dmaengine: sun4i: retain cyclic descriptors until callbacks drain
      dmaengine: sun4i: retire interrupt state before channel reuse
      dmaengine: sun4i: limit IRQ redispatch to channels needing service

 drivers/dma/sun4i-dma.c | 353 +++++++++++++++++++++++++++++++-----------------
 drivers/dma/virt-dma.h  |  28 +++-
 2 files changed, 257 insertions(+), 124 deletions(-)
---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/vkoul/dmaengine.git fixes
change-id: 20261103-submit-sun4i-dma-callback-lifetime-v1-b6192060b76f

Best regards,
--  
James Hilliard <james.hilliard1@gmail.com>



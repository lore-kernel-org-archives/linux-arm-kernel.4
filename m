Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E154260A2600
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 22:56:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xJ/6XNjA;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jDe2ImSB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=5DsPJa1Rvk5MI5vTADMuznCu8ghRj6RdQWtEPG+baas=; b=xJ/6XNjAuLUwAjY9gOZ/QSXKGS
	9X1r/HPjzvPzSorXxuRdHlZibDRhnmNn4hVsPBhVS8ewFbD7BKggm/RnmMU8ERVppyW0JBx1YiGju
	AU2QHXSEkyVNX7i2s3Qdg6CQTBto4SYs2qXZCPX2NQwDLPAiddGG0gHWyB5aBz/RBHG43QK6BvD8t
	nayxDZwhbEI6HQOcRiCBwaQDhzWJfeEArl62PKd50azJJIEwlg2xWGMuegYJWTqXJ+U39CwoJmSx+
	8ornvDwPzB1FdozITItGGbE9BqKspzTi1qxVyRrpPR70HOpnfDTwy1QrgWYUd9gcqokLl7ip3PuNt
	Yhj1wpmw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdbR4-0000000Blsm-34On;
	Tue, 15 Dec 2026 22:55:54 +0000
Received: from mail-oi1-x232.google.com ([2607:f8b0:4864:20::232])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdbR1-0000000Blrd-1l4P
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 22:55:53 +0000
Received: by mail-oi1-x232.google.com with SMTP id 5614622812f47-4ed6d69bdfaso894344b6e.3
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 14:55:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797375350; x=1797980150; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=5DsPJa1Rvk5MI5vTADMuznCu8ghRj6RdQWtEPG+baas=;
        b=jDe2ImSBJ70DWXbYcM+qyGK3rKHBV9+koBEmvuVCumfvB7FwE334ZizOORRHoRWfg7
         Ghy1sO1eTIwX8NmACMaaqAzjY9240IIqbHUrWzf/AMn5wZxT4w+cyF+iO+a2Q78FHrRv
         gmvHDgjarNObQrAEk7r97b2VoL75pgYWyIZGJ1ckgFZ32Tgds+cFoyQYZcRZcCs1lmJd
         OQWWw51S2UqXv0A/JQNR2ZqSR1LQLRY34DtMqpsmTp2qfa2MIyIwlaHHYjUEjkrbYUgZ
         Ii+VxegjHp6rb/yx/AW8fEDjt6fKdNmpmDTSwor6YR0RyZULyZXLx2VaKuqjDv9l05e7
         iouA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797375350; x=1797980150;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=5DsPJa1Rvk5MI5vTADMuznCu8ghRj6RdQWtEPG+baas=;
        b=pWE6Jw1f5KlyBctlVdiAwHXorr3Yq+FJmtpc1fni8nB7GDBkwiiwFZHFUCnIXZ6WPx
         Q/2gGwg14xvru48LE/uNyrIDsLrJ/xS6HSoyntYb5tepp7sOz5QCLr85LE0ch6TG9R8J
         1xR5mgbOIysU1oMWtGjN0U0OoyHnRxoJr5zK9CprUOLC/s716ZTDgHwDQTnp5TI9ST71
         +Yq3p7b9UvB+UR8M11Lkfog1yXrX63dpC/acEsP9wfYsk0/x42QP6LnK4rlaXfd6bPkT
         K93N5oWerQD7D0FnC/PjGs95Emh6D5bdUydHlu9+Knr2+iCiNIR77oDX8XV6kDfwxAB/
         i7Gg==
X-Forwarded-Encrypted: i=1; AL+hErFa+gIPNvtSLmsoi5NRlL1C6T1EVoG+rGaHVd6sSvDI4/BmNCMCXcS1n/QBz6ucc5FYRYb4cXHDUknof2P79FtV@lists.infradead.org
X-Gm-Message-State: AB4q+uEsaqZlPzz5d/EqOYeKyjNfMbniW2WBfElYxa+iyYqHIVPlMvfG
	SXNkW+HikjgGK1XcFJ2mxuiaRDZBoRgNRRC138STz5mpAct9FFTzxYDw/7bgMd+G
X-Gm-Gg: AZFdTZfYwkSQtamZsnHzALx7Nxvu0e/rbfjW/QU8825lUjJMvgL5vsDJbdTbvrHGaad
	vy3hk1Pg58i5+t3QVK7zEY0JSkmGJE8x4he9LM4T1teVdsbu5aaVVr6Sd7jO6uQpyx29EVX598p
	JdUd/REGh5l1hdt+da5Mr4r1XDB7plA/l/GCzJEo+9U05JR3J1KG6Pniiira5Kr9Z3Xltgd7Ntb
	tqE0L6lMUxi5bUHlKZFHDh5AYDTLeurYvSaTlqMPkmQ069PYhmil+dW3W32aWrOef13U3GZxENQ
	Cb0MIEpJHAvpneJzmTUzDAtBlEkf4vlYfwDaMTqKG6Mvb9ysZcU61LxNGO5hD24KRQ33MY+sMK+
	VUwFdB9HIE4i2aYVCGY1xamhVkZFkhAGYFzTNTt4Kdx+IKbCYAFC1iFwVcrUgSd1CKua2BpuwfX
	p4lupYZiUAJ8lEO+wziJQAWIsySNrn2GLoL8QAZSOVICGfbCvErCjdq6wzWk2+3bdjfAYRyUamD
	bJh8MrTiLwm2e/n0fA3iKWc0Obvot0MtPPP2eCfA8kktbresGmhTYUNKXgXugKJ4KikFwcEQuPh
	MYU0WpZzTEaNusmEE9+hOsbIDk50y+cQGjvpA6DhFLYddlRQH++BKcfJG+2etBX+NU6GwmmO7yS
	bL2+kP18NfgOeI8iaHQ8C38HxMVmdxj0eOZiCysMwMnCnb4HZGUDWxwyeTtUCqYghrPYi0KnA+a
	psesebR2cmoXoDSH6Z88X9EJ4jgsr+wZx/HB1SjXRpOqi9bqkTQZXBqbPU3r/tzwUi7U9F+B1iF
	1ma8g==
X-Received: by 2002:a05:6808:150a:b0:4c4:c7cc:f8ee with SMTP id 5614622812f47-5824257400dmr258752b6e.13.1797375349717;
        Tue, 15 Dec 2026 14:55:49 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-58043e8e067sm2411302b6e.11.2026.12.15.14.55.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:55:49 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Subject: [PATCH v4 0/8] dmaengine: sun4i: fix callback lifetime and IRQ
 ownership
Date: Tue, 15 Dec 2026 15:55:39 -0700
Message-Id: <20261215-submit-sun4i-dma-callback-lifetime-v1-v4-0-e71a5e5a8994@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/5XOz4qDMBAG8FeRnDtL/pioe+p7lB6SOKmzNboYK
 y3Fd9/YvcieujAwfDD8vnmyhBNhYp/Fk024UKJxyKE8FMx3drggUJszk1waIbiCdHOR5ryGkqC
 NFrzte2f9FXoKOFNEWAQ4IxrJDXeVCSxb3xMGur96TuffnKEv9POGbxcdpXmcHq9HFrHd/bczj
 4DSa8uNVoKX4XiJlvoPP0a2dS5ypwr9riqBQ3BVK3VdcRnqv6raq827qsqqapS2GHTdumavruv
 6A9eknpyYAQAA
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
X-CRM114-CacheID: sfid-20261215_145551_500041_D2A57BB6 
X-CRM114-Status: GOOD (  10.90  )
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

On Allwinner sun4i DMA controllers, a cyclic callback can still be
running when the driver frees its descriptor. Reusing a physical
channel can let an interrupt from the previous transfer complete a new
one or disable its interrupts. Queued-transfer residue can also include
the active transfer's hardware byte count.

Patch 1 adds a virt-dma helper for callback-safe descriptor retirement.
Patch 2 marks the lockless physical-channel owner lookup. Patches 3
and 4 correct queued-transfer residue and keep cyclic position queries
short under the channel lock. Patch 5 serializes interrupt handling with
termination. Patch 6 drains cyclic callbacks before reclaiming their
descriptors. Patch 7 retires interrupt state before channel reuse.
Patch 8 limits IRQ redispatch to completed channels and those waiting
for a physical channel.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>

---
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

 drivers/dma/sun4i-dma.c | 241 +++++++++++++++++++++++++-----------------------
 drivers/dma/virt-dma.h  |  28 +++++-
 2 files changed, 153 insertions(+), 116 deletions(-)
---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/vkoul/dmaengine.git fixes
change-id: 20261103-submit-sun4i-dma-callback-lifetime-v1-b6192060b76f

Best regards,
--  
James Hilliard <james.hilliard1@gmail.com>



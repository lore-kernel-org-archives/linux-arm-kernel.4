Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAE3B606A6A9
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 19 Dec 2026 07:23:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=RGyaPVh7;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CM5Olf+r
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=6aixAiZSl9+YHAbfI5qaNyhKedF6DZQRLOllJ6yb1vw=; b=RGyaPVh71AyFhB4HzZBOP7Knyj
	0CejTKKbHMTuPAaABVMJ/jf/Y2m6Msn7hFyKyMwGIqyaOGxY0uK27V6QTi618syf/H22Sjd0cIBjv
	yLJqBcY8Xny0xycfu3Jsb2wNjJ/NZ33kZZfBIlA0r5FHRO0mgZD6ZLYoMGl0s/nMq9EoAML53kEkT
	66AsovwEfjqrEdrpHf73Ql5kEndXApmnVJtx9MGdzRws/4kv3yiuKplrGzPptqyYy4CCkzjjvXYuD
	0u7Qxos2FvxVDZAyoN2vNK990bc2bTIUs+msLwzaYFTvagoEPEtDoPTSKvoNvVqlQtoo1wHf8sGJ3
	e/GyO3sQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeomn-00000004GhO-0aFS;
	Sat, 19 Dec 2026 07:23:21 +0000
Received: from mail-ot1-x32f.google.com ([2607:f8b0:4864:20::32f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeomj-00000004Gg8-3hEM
	for linux-arm-kernel@lists.infradead.org;
	Sat, 19 Dec 2026 07:23:19 +0000
Received: by mail-ot1-x32f.google.com with SMTP id 46e09a7af769-86473d9d91eso1221700a34.3
        for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 23:23:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797664997; x=1798269797; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=6aixAiZSl9+YHAbfI5qaNyhKedF6DZQRLOllJ6yb1vw=;
        b=CM5Olf+rexi9GXYmtULZkC/s4BAokjA7REM824bAu8IaF8+RHr63ZHP/E4Vevvc7hC
         eaJAoS4oljvUiwYvdMw79yEEhXR1cvSjwf/GZrjl9BoEEU1UzDg4oVsbwIoVa+I7cYu2
         bfYmsH4T8xnoJXjGhI12KIkRQndsf2crFRw1yOD/ZCJLSxRhnEwNqSFJUhecVFEDWJyQ
         4SU6Ig5rYPrOUn51BDQN9g9HPmT+ZobfGhxFhD8D3X++i8gxFGJmDfABIgG4M2Rp9QMb
         UGt0GWHFg8ZZAPn8xO+t8ANTkh/XD/SN8Arm1IxyBw2Gh29IPlWPqy2VDuiC5dN4eFwe
         6xRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797664997; x=1798269797;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=6aixAiZSl9+YHAbfI5qaNyhKedF6DZQRLOllJ6yb1vw=;
        b=d2rXxxgIXjuR/RrAeiogMtRQWwPX4B71NObx7nUUVugLLzV5Y6T7MfhrJx03bxV/bb
         0fmx99HMdGYMEc6AvkRXRcOy1okFmTmlFqDKdTloqzNowyFjahgHauBcw/hoTTFZbz8t
         gBtnj3U/JFKCJ8BtoBZgedsxEmYChLXcLdw+sfsoQlNr6HLrR7Sj3M84lEGu41pJdHov
         n/+9tDGn9khAVjl+A7JYRHeDLhnc1PK6SleF71azbl4zFWIqAdR5J/1OBAXYZ2gMXEcZ
         85U1YnlppvzjtL6jH4kWjVupy10Fjm99ZUejrP6bVaqnw6AfHJBBETciI1NIiMgKyuLP
         MYfw==
X-Forwarded-Encrypted: i=1; AL+hErEyZAHRdTtGEZmtHI1Xu4fWuHWsd2q+5kGAqbcXeg9Lf70/Dhlrlsdic3Cf7bJ4cb2Ri0BDm0zW9L9tmgqmXw4+@lists.infradead.org
X-Gm-Message-State: AB4q+uHGyR3QbExYFGP6wF4n+34GpwRW2Ttd8Ih+JVWA6xVr1bMjX2zg
	GT9HGoy8pA/ySFYBFVR0FGvDeE6GSKcrMl96CjsmY276ygQ3eM8GFwaN
X-Gm-Gg: AZFdTZcgu5npwypGeWbt//6U72DM41mXwoWqGnlbLE4hk1E1F5XgPSSxsBA+/IOGfeS
	/2Agx2J8wxeDX3x3RLJ+jHorlkI91UXn729DcbmT7SYJCbmpiFiS4sGJhi+xkBEUhqGcMGWwm7n
	PvYtQOOKY+qf48+3JnVPDDfg0JYLUq8EXu0U2bGS/V6SkL/iU5HvfwAW7oBRtWbXFU9rbHbNDPI
	KHjX8CAmuYhOYc7RpPG3/76BKYGIV3CmNmTvKGuOLtEaW5ghmiY/7ulW8bMTvjvrioGxYkjJJm0
	7xjbEGFTt3bW2PuNyQqqZySxhGtZhPyK/++2KUh36Mvgz1IO06UhkrYrDy36nxZqNy7CS2NLEmL
	+gmnO+qfrYFpZktFFUmVOiUx9QWNE1lm3nhy6/u0Q8QOoSk1L+8HBEFjCiJOYkqSaG0Wh0FXOU5
	Ro8IIAloDgDpj+Fjr3sOKkj+maJRzxx8AvV2E+LTQr6Zpk8iT8g+xjk/D6HubkPM/Tz3UFjlC8f
	ZmeUgRu8Qnq8qc3/o5ZXm5mocXJA0+w/X6DuPKL6kMqMpzacsU3Eav+ARiR31cYJxqTakFOYISc
	NOkUqK+f+RdjUlLDdMU4dCsVji13jRRp7LbfDJNxE4h7frk29H4tBScjjRZfMt3POwT1MMS2nf3
	XHdDr61DicUxmo07cfAOEpScusJf3VKI03hfWNg2BuEFS9/Wae8pT2XNOKiZnv93sxRPhP8ayQG
	sHoowPjx9Jihz7XRpsWspw9uMci0PqmOPEtU8+nuXh56uqcLRaN2xY1D82EYeS1dY5iEXs+ZnvY
	KA=
X-Received: by 2002:a05:6830:3149:b0:864:5046:a412 with SMTP id 46e09a7af769-8664e5a36dcmr373500a34.10.1797664996682;
        Fri, 18 Dec 2026 23:23:16 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8664cfffe60sm1055416a34.2.2026.12.18.23.23.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 23:23:16 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Subject: [PATCH v5 0/8] dmaengine: sun4i: fix callback lifetime and IRQ
 ownership
Date: Sat, 19 Dec 2026 00:23:05 -0700
Message-Id: <20261219-submit-sun4i-dma-callback-lifetime-v1-v5-0-7f67d9962409@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/5XOz0rEMBAG8FdZcnYk/9t48j3EQ5JOdkebVppal
 KXvbroeLHuqMDB8MPy+ubKCE2FhT6crm3ChQuNQg3k4sXjxwxmBupqZ5NIKwRWUz5BprmvQBF3
 2EH3fBx/foaeEM2WERUCwwklueWhsYtX6mDDR163n5fU3V+gN47zh28WFyjxO37dHFrHd/bezj
 gAdjefWKMF1ej5nT/1jHDPbOhe5U4U5qkrgkELTSdM2XKb2XlV71R1VVVWVU8ZjMm0X3L2q/1R
 5/FddVWyEN2h865zeq+u6/gBe3lyF7gEAAA==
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
X-CRM114-CacheID: sfid-20261218_232318_064529_8B49B9D9 
X-CRM114-Status: GOOD (  10.70  )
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

 drivers/dma/sun4i-dma.c | 256 ++++++++++++++++++++++++++----------------------
 drivers/dma/virt-dma.h  |  30 +++++-
 2 files changed, 170 insertions(+), 116 deletions(-)
---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/vkoul/dmaengine.git fixes
change-id: 20261103-submit-sun4i-dma-callback-lifetime-v1-b6192060b76f

Best regards,
--  
James Hilliard <james.hilliard1@gmail.com>



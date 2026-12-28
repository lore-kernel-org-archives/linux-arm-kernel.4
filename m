Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A98C606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 28 Dec 2026 21:01:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=IGEQ2cka;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P8pdJOfk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=OtSS8/QQGiN8MC+D5LAE+MJ7YdSbPY/tolophoGQzBg=; b=IGEQ2ckaSJpiN1piX85siP7S5G
	yzMpqh+xRGVum2+ujTCv1D6dLRLjg++kULLnGifZmgQ6rat6HF5CGF/1NYDbdvzThmcPAtdxxyw0F
	JWA+jD5XFF6p2fHF5xpkQI2nwpUb712zLO33jjLSzPjYlxw3+WykMl8WLKzYjZ+0OgTAZ7fiDdCki
	zTcy9W+BlDDAMc/Kx1wiRN35ymDJ0Aq7MT4qBXcaR5SQ+VBt8M7QuN7YsOMWaqSsBRw+OoJnZRiHi
	VFh5UJa/6GkINPIWlxJin/UcFf3gfZuABitXz4R5yuQQgjAMEErCnKfoBRp8xM3bfOEHv9EfvJyN5
	ShOE9+bg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiHqV-00000002s4z-1mIG;
	Mon, 28 Dec 2026 21:01:31 +0000
Received: from mail-oo1-xc2c.google.com ([2607:f8b0:4864:20::c2c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiHqS-00000002s3a-0lHf
	for linux-arm-kernel@lists.infradead.org;
	Mon, 28 Dec 2026 21:01:29 +0000
Received: by mail-oo1-xc2c.google.com with SMTP id 006d021491bc7-732d3364b75so3148199eaf.3
        for <linux-arm-kernel@lists.infradead.org>; Mon, 28 Dec 2026 13:01:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798491686; x=1799096486; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=OtSS8/QQGiN8MC+D5LAE+MJ7YdSbPY/tolophoGQzBg=;
        b=P8pdJOfklOS+47mRqShaYiIYjGdeq3yqosHW1mC0ZbyoUlirstV7r4pHy9lSOfIqmJ
         fObr6PzpOuzS5A2FB8aDvxtz5Ex3DvwbUO+ZtB1GwEMtznU5w8oGZwacWGsdZaHYytnK
         ZPlCI7+iE5nab8YUjZB4su6Bpy/uZ/rVam9s8VcJYDvoEvuOixWcVmzB5hmDMBPg6Hpr
         iaNb4D940MC/Nfxbxh3b/4ga/9vNtsgp4aLIOMcX2p1NqbgGxHW6CrRL4qHY5Tete8D/
         I6myst0S8bWLtA9t0v5qOQK0DO6bCM2PDoWa4vZejcY8/bWRs3EUlJqS+gUlg4nSsQDp
         zzJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798491686; x=1799096486;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=OtSS8/QQGiN8MC+D5LAE+MJ7YdSbPY/tolophoGQzBg=;
        b=j0XJ6RzwqcBTdYtJGs0oPCELR2hNB+HNKtWjg7C4rictBGPewdukuB7/8Mw4Ua22kx
         khXmr8672gnyzCM1xv4lNZs6GWMAW8KX0Cukc/DryWDE1d7DJk+o/Tt9XWo88IPRRbCq
         ojpVGimIGOSQ+2fEwowf2urDFZbliwwHbs4idN7DTaF7DpDRJm1bPg/Vfkg/wV6R1tR7
         oAmOrthvakGmxGWb14nJnKe7b1NQG0meFlh1jj8g3aBGzJt/7ANTr3bLVAAJzTVHL6lp
         XGwDIqqA9DN/g6rLGmN73ky1aLsNxOub/EaxmwnQyIG9Vi/GE6k5Q3+2KaEKWVFs3LZB
         vrrg==
X-Forwarded-Encrypted: i=1; AL+hErGVRcon4RHUgKYBsyKZTWYw56zfhZc9WnNiIp1G8ZA0GkhtUNvm79qonEnPu6ZU9ATmWclUWoEtDO30PUX84j6u@lists.infradead.org
X-Gm-Message-State: AB4q+uEYSfJ1WMogdwlflT/cw8apYcAuGcE6IBVuK7jkg8llcM899xnI
	86smz094+0SBj6vEAvHPRMIGw/bxd0q7yplg/QjOGIASK2pnrkkR/Ali
X-Gm-Gg: AZFdTZfzxy8cHg9x3MVOO2ldcIGR5tdjdg1eAblNQcNDzu0xUFsEemzjfEQKDpouU6Q
	+xfFQNHZZdzmLAbinbBS+pCJCyqfnMc6bq4cknqbppUQz7tq6BGwLrWm9tGiABucqmDviTVFv/3
	52NKAwVKUrLpFoC0DfTh4oh5CslkRdJJ5gcxXrZhRd7EjAGA3bn5ZjNucQTVAsx6q9N6o7vkwTZ
	Ov1ri0gQ018rB0slIJzf/1h++xPZpGYHx/QdwXimjt0zx7OSLExKRIK/KG9y+/CeJRI9TmZ5SMI
	3SNslrZVqBxBTPZ5eWxzOi9CIqc+iXIRya5wB+MvHlBwqdggCj/ZhHGxdSLYEO5xnoEIGzONkyA
	k9Ocd5qFebQmBheaInCri8mqg37Th/YX2r6RwSL3xkInoIZlASfWUT7O2tOHc7fhrYiRZlrKZk9
	ZAKNlTxbPrBj3W4b74g63yJEsTSpWySr0/OcmXPv1FX7LX9HrZOrqgOqng0V19PV27p8vYsEjDG
	BOjCEgFrPrwObHLu3b1BShbn9UZIoJTO/WyYPebdNdAWobNbJj1BATeVW2kouFHmTKrciS+x/dk
	sVrtjKcWt1HgoxGNqcrw86K2P7mEWCq1Zcnp2IAh93ILPZwGSZYpq6yMOge4Np59t2R1J7lfbk6
	24QRgO39NIhHr/jKr2p3/f37sK7jpyQJvwthgm3Ntno8dkzIaXXLSFfisbrKZdNaArobyY8tZ9m
	p2wSfIg93ayFHzZYKtwLTloGgArlmwD/8m+R+J0/x+6WcqYtQSnyoeuNCvOOvllxL9VjMtAM5ZO
	kq3
X-Received: by 2002:a05:6820:809:b0:71b:bfdc:456e with SMTP id 006d021491bc7-73ac8738cf9mr15792112eaf.85.1798491686350;
        Mon, 28 Dec 2026 13:01:26 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-732d3ee8ac4sm18888364eaf.8.2026.12.28.13.01.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:01:25 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Subject: [PATCH v6 0/8] dmaengine: sun4i: fix callback lifetime and IRQ
 ownership
Date: Mon, 28 Dec 2026 14:00:56 -0700
Message-Id: <20261228-submit-sun4i-dma-callback-lifetime-v1-v6-0-1d58e487b30a@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/5XOzUrEMBQF4FcZsjaS/zSz8j3ERX5uZq42rbS1K
 EPf3XRcWLuqEAgHLt85NzLCgDCS8+lGBphxxL6rwTycSLz67gIUU81EMGE4Z5KOH6HgVL9OIU3
 F0+jbNvj4RlvMMGEBOnMaDHeCGRasyaRa7wNk/Lz3PL/85Aq9QpxWfL244jj1w9d9yMzXu/921
 sepitozoyVnKj9disf2MfaFrJ2z2KhcH1UFZTQHm4RuLBO52atyq7qjqqyqdFJ7yLpJwe1V9au
 K41tVVcFyr0H7xjm1V/VWPbxVV9VmY5NzRij2Z+uyLN/Afb7jRAIAAA==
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
X-CRM114-CacheID: sfid-20261228_130128_239173_0CA5518C 
X-CRM114-Status: GOOD (  10.52  )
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

 drivers/dma/sun4i-dma.c | 274 ++++++++++++++++++++++++++++--------------------
 drivers/dma/virt-dma.h  |  30 +++++-
 2 files changed, 187 insertions(+), 117 deletions(-)
---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/vkoul/dmaengine.git fixes
change-id: 20261103-submit-sun4i-dma-callback-lifetime-v1-b6192060b76f

Best regards,
--  
James Hilliard <james.hilliard1@gmail.com>



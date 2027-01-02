Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A32A606A68D
	for <linux-arm-kernel@archiver.kernel.org>; Sat,  2 Jan 2027 18:17:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GpSulSMS;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rggqMr0D
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=hX4nQ3uSRVlMtv+bhqzeC364F6BJ1TwWxNcQpx7s4iY=; b=GpSulSMSoY4RKGIjhpvKlmRjDq
	BDq9x/3aUYAbxPNm9Zb8cuUcNy8v6LrBkh75btm7BUXgMYx9WVDdZB0/YrJjde4px4AQiFqC1DAkv
	D2XNNo9ARexdUeb7WT1bXk0ujERH7dLkTz7MLyfQidWErulFnsT2wM5I8sfELFLDM/4W+43Oqwtrf
	O8KTK7fMZVsS6vIwngvdE8jTOloeWBzQWpRuNiedaZb7QCEyHVZd140cQylYS+HPvzMDTxrWB9gg6
	0Px2t7VhKb4997zylB76SRfVhTTXAxRKFllNniMAb2Yg3caybhwXVAX4DBalQUu2EhMLNkx1VeZ+5
	fsHNj2Gw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xk3f8-00000002mLx-3FBK;
	Sat, 02 Jan 2027 18:17:06 +0000
Received: from mail-oi1-x229.google.com ([2607:f8b0:4864:20::229])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xk3f5-00000002mKX-2f7G
	for linux-arm-kernel@lists.infradead.org;
	Sat, 02 Jan 2027 18:17:05 +0000
Received: by mail-oi1-x229.google.com with SMTP id 5614622812f47-592db0bd7ddso2879117b6e.2
        for <linux-arm-kernel@lists.infradead.org>; Sat, 02 Jan 2027 10:17:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798913822; x=1799518622; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=hX4nQ3uSRVlMtv+bhqzeC364F6BJ1TwWxNcQpx7s4iY=;
        b=rggqMr0D04zJElGa+JAgHh6DM8Ox4fX9kdemgr6DN2xTK1SP2UycqJGJZ9gaAwzEf/
         TTqa+IcoQkhTOXiCa1LhD1TQns5QOdFFc+oGUTGF5hpIZkbqz3NgHBr7yQcOPMWSz0Xu
         a7EXsjY07PDnfl3aJvc18un2qVXJNFea5cBzaew4EndQtPnNCNEowtyy6XVC3gDgCEZd
         1i0KgVF3O/W2DZwT0hTpxsjnFq4c3JlbDnOvet1FF/P7znL7VRsf3fHlTajpKr7FSeCJ
         egWqpycT+njWKm6QyKVCqs4ntng84PsMFZx6+Y6hfJv0w6In5eKe8SlZfRXFphqbC42i
         ZXUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798913822; x=1799518622;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=hX4nQ3uSRVlMtv+bhqzeC364F6BJ1TwWxNcQpx7s4iY=;
        b=EEFEBCu6bXN2pwU7Q5Qu6mYQfOLZCJdyvQJG9ug2hopC1tYRG47hVV9bLXdYMlsk94
         nrpEzA8JeZ7b4Zy/44KFXqndljEXxiR5ED3/XSNaVsTj9dqbeuwUMe9grRY+4Ht7gyqi
         sp6MC6C6eAb3g4V2zEMinsIYrby5Gr+LfTc2uTDvTRb1qFjNURrtn7+r/MIJ+0Tz8eHG
         wM/jX/HtIEulreIC/ybS9HER3as/AxAmF25+9dDbaj+u+1Kn1FdIRHYWPH3KK0QefcxN
         ARP1j4wAyquS5/U4K6vLJrR4M+MM03lLuQAaiYn/LSVnmmx4ySzj/uloHV0wossRGEYr
         hQrw==
X-Forwarded-Encrypted: i=1; AL+hErHuuEaRe/x7Nauwn+UPcU3V/Bu3WVcKPDS74F/JJ9RfaYXoHd8iSbt4E+whpxH4Pj50Ff1Uz1l+8+z4EkBrRo67@lists.infradead.org
X-Gm-Message-State: AB4q+uGfhWMVNPRwFT00CRCdpCmFKbbnE6BRAtR823/rBEFOb75ceRvU
	fh3BO5OgXeuU/O0M0Vh8wE9AS0MfrgRqUg2x8PknWTDN0DebUQ0iK2//
X-Gm-Gg: AZFdTZe2psVJTHFavCNSgpDN/+xIIafGS7UbsLxWzNVAUkYlVgHDmB98bE1aHPh7Qsj
	qAL3Rampnp/ew3Dmb2w3GAmvJAhLb4QI/c90sC1ZGhjTJRfO3WI66368r0rj14XbWfA5WuZiflr
	rd8yQj0zcCi9djIARN0Bwi8p0h4t2lOZZy/scnhkrFfiWWOpjOGRJsOyUpDNyH0lMFAj5OhNZDb
	3Z+AfBNO+gYkVrNb62GTJmJyWjMS8OzDPV1uVjdRUmw/CMlfcMiH83TJ3rGUhYNrip0HjsCySPH
	Pme/1gmR0dKHvZgRQCYZkuGqAeWNrSPaUDZ/WaYeJjF6rTx/poaCzYr5EicVEyIDeBJMTTOJqCt
	3fIHomC+Koti+cLxVbQ0kt6OsbvmXgT4YeBqfjmbEhzECj6XBt7FLICl1YJtxdR1tUvk0RCg12c
	14dBOZSI3u0tTIvHc6Ue1OAXG4fHTKNwSj7VQi2Dn7lGgpzg2r/bSFUVwucj6+g0glQFHqGW666
	FX65V2GrDw8/GJOZWFPUgEhD5T1PXck9G2XXSVP1bnJbkU7OoyM/Ti5fAHyatgWMP5GtcGeFJGk
	EgqysFu4Om6oacPiPEm9kJPwuGZ4Kn6g710jEg/cQIeKW/DjmWfpl+1fXKBad0QQvhALcvHnaWK
	hQWJ2wjOCcY0dwTn7fKganwXBIAyvair6p5TJjw0OTK/yM97to/AF4SqRRjudVWkImOKckef03d
	0jRY6gNeZbOhkAxP3/HfktzOGCnKkWXfNxMfOTJjFBoQePqnwbvXz+9ce+lXKtbMkgRO+zNg/xs
	wM=
X-Received: by 2002:a05:6808:c232:b0:53a:9d3c:caad with SMTP id 5614622812f47-5899cdb9638mr32575431b6e.25.1798913822045;
        Sat, 02 Jan 2027 10:17:02 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-519b4a6e261sm31883681fac.11.2027.01.02.10.17.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 10:17:01 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Subject: [PATCH v8 0/8] dmaengine: sun4i: fix callback lifetime and IRQ
 ownership
Date: Sat, 02 Jan 2027 11:16:44 -0700
Message-Id: <20270102-submit-sun4i-dma-callback-lifetime-v1-v8-0-cb3b152491ad@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/5XQy0rFMBAG4Fc5ZG0kt8nFle8hLnKZnBPtRdpal
 EPf3fS4sNZNhUD4YfjmZ65kxKHgSB5OVzLgXMbSdzXYuxOJF9+dkZZUMxFMaM6ZpON7aMtUv04
 VmlpPo2+a4OMrbUrGqbRIZ06D5k4wzYLRmVTrbcBcPm57np6/c4VeME4rvk5cyjj1w+etyMzXu
 f/urI9TFcEzDZIzlR/PrS/Nfexbsu6cxUblcFQVlNEcTBJgDRPZ7lW5Vd1RVVZVOgkeM9gU3F5
 VP6o43lVVFQ33gOCtc2qvwlY93BWqarI2yTktFPvTVW9UYY+quqo8gUVlTZDM71WzUSU/qpr1r
 ll4kBYzy7/UZVm+AKF393/wAgAA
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
X-CRM114-CacheID: sfid-20270102_101703_725662_959DADD8 
X-CRM114-Status: GOOD (  12.40  )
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
Changes in v8:
- Keep waiter removal and descriptor detachment under one channel-lock
  hold during resource release, so an already-selected dispatcher cannot
  restore stale waiting membership.
- Link to v7: https://patch.msgid.link/20261231-submit-sun4i-dma-callback-lifetime-v1-v7-0-3f2a538ef0fa@gmail.com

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

 drivers/dma/sun4i-dma.c | 361 +++++++++++++++++++++++++++++++-----------------
 drivers/dma/virt-dma.h  |  28 +++-
 2 files changed, 264 insertions(+), 125 deletions(-)
---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/vkoul/dmaengine.git fixes
change-id: 20261103-submit-sun4i-dma-callback-lifetime-v1-b6192060b76f

Best regards,
--  
James Hilliard <james.hilliard1@gmail.com>



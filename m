Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9AF9606A327
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 13 Dec 2026 01:03:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZyPINW23;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=YFqzE+x+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=HkfLnPxcSVkk8koBgQLft/YZH9vb/uYMBiK1P1uu7BU=; b=ZyPINW23T4rqKHhRMpVC2qKiym
	CGXBt2JgHmI2RYR+4+jtdBjNzMB7J7bWzKBbq3eSExKdOwxQlEbYPem/RlAp1p1OBkKA7+uMedhQU
	kGOFgfPaZdC6wvHqfXzp/xt9aMmVE2eQl/uP1tmeyhgUCh4R/x+O3Y4fm+EGLi0XQsBxF2eQ1H2oU
	rsAWORuJ6OWjh1z1PphtC8xyoKiiwVysAWpAu0u6Dzb9T2bEf5sq9M4OhWdUqtdy6sEBmjZmXIYm0
	OAdK4v9gGGnjmhu49Cc4uDS46QQzTYzUScC1diKZ4SB2ByGYxUVe0EzhAmAKp/WHKfX5fdjsS5doC
	POlP6jvw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcXza-00000003od9-2XlF;
	Sun, 13 Dec 2026 01:03:10 +0000
Received: from mail-pl1-x62c.google.com ([2607:f8b0:4864:20::62c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcXzX-00000003obu-23UA
	for linux-arm-kernel@lists.infradead.org;
	Sun, 13 Dec 2026 01:03:08 +0000
Received: by mail-pl1-x62c.google.com with SMTP id d9443c01a7336-2f046b0adc0so12575915ad.1
        for <linux-arm-kernel@lists.infradead.org>; Sat, 12 Dec 2026 17:03:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797123786; x=1797728586; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=HkfLnPxcSVkk8koBgQLft/YZH9vb/uYMBiK1P1uu7BU=;
        b=YFqzE+x+lOJKwWaYWB2bQ/LzPBZYnhIAfPxoMa7Xt4CYXOhjfncC2D/oRIOCJMzXwL
         gNWc2VhgKuxW86bcyeWe8y4JQfil9x8JSFO2WFNHC7/CH1ePqovHkVFH3IdiQgNNJplW
         OWVqdsMiEtGPOGxPl0MOeuiTZ7itps1QElEL6WTEmbaj6fvWKMPHS1VZmIMMdydc9CDQ
         2ZK/Suka9D4xjudW72+Lxwg7jRVCT3mXlBTp3NF6UFwaiOQUY8WxCATlLlgl1ez/E0ky
         M8H4o0NnOGC+lxTATf5CpXgtVIwty7VxBKe/chVNdsVCAjK99UwdXW3tThMuz0jp386t
         5YUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797123786; x=1797728586;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HkfLnPxcSVkk8koBgQLft/YZH9vb/uYMBiK1P1uu7BU=;
        b=TojJtxeGOnmovJtKfAL7V7p+EcK5Zvvnbxvx2VOtgXyXz+eNHWZoRdDAmJy89sx0hh
         hQvegAWDUAHgTzf0dYI/YhnwWV5NrXpKnjcWO+/wZ3XPH1TGx0jpA8HKigFnugCTpan6
         msCI9EbyjzIayBemlIi8OFQ/T3/H4VPZxpOvL5amjdQ6xy5UUM/LfxRkHaVXi21xHbBC
         q1NF0dYKEbjPQw/88/D6w8ZvZ9UqvsiZwk1krkUx6UQBaVh2OY2arov39BaLJkBuX7Lj
         Ei468f89ByHh8CavZWPs1ECw+c5ep4C3M6A6K5wPDXzwCsPp/K4iaRywbvemLyViaA3w
         vPLg==
X-Forwarded-Encrypted: i=1; AL+hErGjECdLNms6PuPUQa1PWrFR8D/RuSukm5dnly9uD/TqLQg7OLD3zTAimHj4ZE+tHfrAfqh0FsDKQFrH4FkEaS3R@lists.infradead.org
X-Gm-Message-State: AB4q+uFvYS3JKLmdE+dAw0IgHPyXPMBPEJyKckLpr+V8nz3H4YN3vg0d
	jZA7VlR7hu8U3EGIcoJMZ/llYIg6gZqRc/0944XKgt/h9Cj/6vf6hLvJa1KQsH9Uyt0=
X-Gm-Gg: AZFdTZdAMTHvNSpXUYX1LEVbB01dF1lGk4QH2TE+7i2icU7LMmCM5YaUNAQLdjJYxpj
	pycMeSztOd0Rg8e1RErNYAmaJtJCPJyMe7RFuWV5zw76e3jqF42KT5RBR3i9Nubxn44fwjuy5GL
	nn0Y1GcYcO5MJLSDtAacH7JqkEvxuLMM0P1YLSCJVDtmvxn44HtU0O+J/DWd1DhbQxHkVT8cApx
	hsmOOyUTX18ixtCNdZQlNKKN0M8+AInIW9TnCPJETduklw0GVcbYvmPe+wwrnzarGmel2X7dh6e
	N+4dHoQmuhz1+nvY3+OBssyF4eeoy0dJowMSJ5s6wtOUexmPqMXKm1LIUO2/0iHoKGvuY2pMUfe
	6IyFWyR2jzfELS9wzO2e9TZ1ByFev2H5jrMUl5nq2L6BQ+3L8fspPz7lyhdrFRVyc7bnNnn27Nf
	FHA27phiQCL8RM284x9JDB8Y31jncvg9HGeXsmgVymA7I6zDTAIRNajOmRCF/16gj5czIaUUIhu
	cAnBY73igOs0HqMJ4T9g2HJxDIm/Yq9mZRtREHnrd3e9cNNwf4vExD4HaH5t4fIEP/yfsvekM6K
	2ns9myc/igVDxYi3ZkZtobWjxxCgPVWksurZ+IRsyp9Yuz7DG9zAbqLRclpAeQhUzw63TpmHr+J
	cVXGMfiQe7rg13w==
X-Received: by 2002:a17:903:285:b0:2ef:cf88:25e1 with SMTP id d9443c01a7336-2f49f38b217mr20128505ad.5.1797123786359;
        Sat, 12 Dec 2026 17:03:06 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b3079f63sm9830005ad.12.2026.12.12.17.03.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 17:03:05 -0800 (PST)
From: "William A. Kennington III" <william@wkennington.com>
To: Corey Minyard <corey@minyard.net>
Cc: Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	Avi Fishman <avifishman70@gmail.com>,
	Tomer Maimon <tmaimon77@gmail.com>,
	Tali Perry <tali.perry1@gmail.com>,
	Patrick Venture <venture@google.com>,
	Nancy Yuen <yuenn@google.com>,
	Benjamin Fair <benjaminfair@google.com>,
	openipmi-developer@lists.sourceforge.net,
	linux-arm-kernel@lists.infradead.org,
	linux-aspeed@lists.ozlabs.org,
	openbmc@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	"William A. Kennington III" <william@wkennington.com>
Subject: [PATCH v2 0/5] ipmi: kcs_bmc: Fix probe, remove, and unbind handling
Date: Sun, 13 Dec 2026 01:02:59 +0000
Message-ID: <cover.1796936388.git.william@wkennington.com>
X-Mailer: git-send-email 2.56.0.567.gdb80ae8cd5-goog
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261212_170307_536745_198673E8 
X-CRM114-Status: GOOD (  19.14  )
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
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series fixes probe, remove, and unbind handling in the BMC-side KCS
drivers. The problems were found while making it possible to unbind the
NPCM KCS device at runtime and have the hardware stay quiet afterwards.

Patches 1 and 2 fix the kcs_bmc core. Both device drivers request their
shared IRQ before kcs_bmc_add_device() initializes kcs_bmc->lock, and a
failed client add_device() leaves the device on kcs_bmc_devices with
earlier clients still registered against memory that devres then frees.

Patch 3 fixes the Aspeed probe ordering, adds the missing unwind when
kcs_bmc_add_device() fails, and keeps the OBE polling timer from being
re-armed after teardown.

Patch 4 makes the NPCM driver quiesce the whole channel (KCSnCTL, KCSnIE,
KCSnIC, KCSnST, and a pending KCSnDI byte) before requesting the IRQ and
on teardown.

Patch 5 fixes a use-after-free in kcs_bmc_cdev_ipmi. remove_device()
frees the client state right after misc_deregister(), which does not
wait for open file descriptors, so a process holding /dev/ipmi-kcsN open
across an unbind keeps operating on freed memory. The state is now
refcounted, and file operations return -ENODEV once the device is gone.

Changes in v2:
- Patch 2: move the unwind out of the loop to an error label after the
  success return, and add the missing newline to the error message.
- Patch 3: drop the explicit devm_free_irq() from the teardown helper
  and let devres free the IRQ. Check obe.remove under obe.lock before
  arming the OBE timer in aspeed_kcs_irq_mask_update(), so a caller that
  arrives after teardown cannot restart it. Reword the commit message,
  which made the IRQ free read like a leak fix.
- Patch 4: drop both explicit devm_free_irq() calls (Corey). Say in the
  KCSnIC comment why SMIPOL is written as 1 instead of preserved.
- Patch 5: mask the device's IBF and OBE events under priv->lock before
  clearing priv->active in release() and remove_device(). In v1 a host
  byte that arrived between dropping priv->lock and
  kcs_bmc_disable_device() left the level-triggered IBF interrupt
  enabled while the event handler no longer read IDR. With the host
  writing the data port continuously and close()/unbind running on the
  CPU that takes the interrupt, the kernel reported "nobody cared" and
  disabled the shared IRQ line.
- Patch 5: rate-limit the oversized read message (Corey), note in
  open() that misc_mtx serializes it against misc_deregister(), and
  reword the dev_mutex comment.
- Patch 1 is unchanged.
- v1: https://lore.kernel.org/r/cover.1796754196.git.william@wkennington.com

Testing: v2 was booted on an arm32 NPCM730G BMC on v7.4-rc6 (base
36727e33dc6a), where KCS channel 1 shares its IRQ with npcm7xx-lpc-bpc:
- Host IPMI traffic over /dev/ipmi-kcs1 works before and after
  unbind/rebind.
- Sysfs unbind clears KCS1CTL IBFIE/OBEIE and KCS1IE, leaves KCS1IC at
  SMIPOL with inactive outputs, puts KCS1ST in ERROR_STATE with SMS_ATN
  cleared, and detaches the shared IRQ handler while npcm7xx-lpc-bpc
  stays registered. A host request while unbound times out with no BMC
  interrupts.
- With the host writing the data port in a loop and the BMC side pinned
  to the CPU that takes the interrupt, 5000 open/close cycles and 50
  open/unbind/close/bind cycles complete with the IRQ line still
  enabled, and host IPMI works afterwards.
- kcs_bmc_cdev_ipmi with the host powered off: -EBUSY on second open,
  -EINTR on a signal-interrupted read(), ioctls, unbind while the device
  is open (blocked read() wakes with -ENODEV, blocked poll() wakes with
  POLLHUP|POLLERR, later read/write/ioctl return -ENODEV, close() and
  rebind work), and 20 concurrent close()/unbind + rebind cycles.
- With a test-only hook that fails the first or the second client
  add_device() call (kcs_bmc_cdev_ipmi and kcs_bmc_serio built in),
  binding the device fails with -ENOMEM, the client that was already
  added is removed again, no chardev or IRQ handler is left behind, the
  KCS registers match their state after an unbind, and the device is no
  longer on kcs_bmc_devices. 50 failed binds in a row report nothing
  with CONFIG_DEBUG_LIST=y, and a normal bind works afterwards.

The v1 failure that the patch 5 change fixes was reproduced on a 5.15
backport of v1 on NPCM730G (arm32) and NPCM845 (arm64) boards. A 5.15
backport of v2 passes the same tests on both.

Patch 3 (kcs_bmc_aspeed) is build-tested only, so testing on Aspeed
hardware would be appreciated.

The lpc_kcs devicetree region problem mentioned in v1 (KCS3IE one byte
past the syscon regmap range on NPCM7xx) was posted separately:
https://lore.kernel.org/r/20261213005230.3679794-1-william@wkennington.com

William A. Kennington III (5):
  ipmi: kcs_bmc: Initialize device state before requesting shared IRQ
  ipmi: kcs_bmc: Roll back registration on kcs_bmc_add_device() failure
  ipmi: kcs_bmc_aspeed: Mask IRQs before request and unwind probe
    failure
  ipmi: kcs_bmc_npcm7xx: Quiesce hardware fully on probe and remove
  ipmi: kcs_bmc_cdev_ipmi: Refcount state across open files on remove

 drivers/char/ipmi/kcs_bmc.c           |  31 +++--
 drivers/char/ipmi/kcs_bmc_aspeed.c    |  49 ++++---
 drivers/char/ipmi/kcs_bmc_cdev_ipmi.c | 180 ++++++++++++++++++++++----
 drivers/char/ipmi/kcs_bmc_device.h    |   1 +
 drivers/char/ipmi/kcs_bmc_npcm7xx.c   |  70 ++++++++--
 5 files changed, 267 insertions(+), 64 deletions(-)


base-commit: 36727e33dc6a7655d52370afb22696a0b418d70c
-- 
2.56.1.987.g2ec0ab4260-goog



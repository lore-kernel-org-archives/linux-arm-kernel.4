Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91DC0606A687
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 08:59:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=krjbsvkG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=RzxSsDFl3mofVlBFIanmSzS3Ufd8XL1yHTZEHbpzgC8=; b=krjbsvkG3omiudgQu4KhKBDR93
	xPa2FkZnmDLN9UtabXSNY8utQZXze6X/WO12FJTGY+GqYbJMESnhTm6EvxPQkqaU/Gr/hjS9gpufd
	uxrJ0wYoKTbB+Rjuh8zbNKKpxRHEoU6S0NWmip6zVXK/toSbElOx6q0shsRw1P0w97vA07r8PdQXX
	zSl2aJpcVpOXKoK+YIUmgJaIybNvdBhakOlrD6yL0Md1HO9aVo7i2qlOgKxJYjPMyMBCu8FX7Gn5t
	mcIfMSqvWyjbmSFcaQknb5ZvD6B3xHDvQOmMhT+uKoPnv19TETBRKRsfcdc1gCwjRdHHLZueCaOWL
	rDfOaNMg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbZzk-0000000EG4H-3stc;
	Thu, 10 Dec 2026 08:59:20 +0000
Received: from out28-49.mail.aliyun.com ([115.124.28.49])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbZzh-0000000EG3H-3xnk;
	Thu, 10 Dec 2026 08:59:20 +0000
X-Alimail-AntiSpam: AC=CONTINUE;BC=0.1003112|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_system_inform|0.00266183-0.000115375-0.997223;FP=16680086441905057505|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033037034184;MF=wangxiaolei01@kaihong.com;NM=1;PH=DS;RN=12;RT=12;SR=0;TI=SMTPD_---.kKe1T7f_1796893150;
Received: from nj-vm-261.pxvirt.local(mailfrom:wangxiaolei01@kaihong.com fp:SMTPD_---.kKe1T7f_1796893150 cluster:ay29)
          by smtp.aliyun-inc.com;
          Thu, 10 Dec 2026 16:59:11 +0800
From: Xiaolei Wang <wangxiaolei01@kaihong.com>
To: linusw@kernel.org,
	florian.fainelli@broadcom.com,
	bcm-kernel-feedback-list@broadcom.com,
	daniel@dragonzap.com,
	wangxiaolei01@kaihong.com,
	andrea.porta@suse.com,
	iivanov@suse.de,
	phil@raspberrypi.com
Cc: linux-gpio@vger.kernel.org,
	linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 0/2] pinctrl: rp1: fix RT sleep and clean up map freeing
Date: Thu, 10 Dec 2026 08:59:03 +0000
Message-Id: <20261210085905.3478639-1-wangxiaolei01@kaihong.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_005918_334810_23E6AE47 
X-CRM114-Status: GOOD (  12.80  )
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
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series contains two independent changes to the RP1 pinctrl driver:
a fix for a real PREEMPT_RT bug, and a cleanup that removes duplicated
code and a small leak.  They do not depend on each other.

Patch 1 makes the gpio and rio regmaps use raw spinlocks.  The gpio
irq_chip callbacks run in atomic context -- irq_set_type() is called with
the irq descriptor's raw spinlock held, and the driver itself disables
preemption and interrupts while touching the registers.  On PREEMPT_RT
the gpio regmap uses the default spinlock_t, which becomes a sleepable
rt_spin_lock, so writing a register field from that context sleeps and
triggers "sleeping function called from invalid context".

The rio regmap needs the same treatment.  The gpio chip is declared
.can_sleep = false, so ->get, ->set and ->get_direction may be called from
atomic context, and none of those paths touch the gpio regmap at all:
they go through rp1_get_value(), rp1_set_value(), rp1_get_dir() and
rp1_set_dir(), which reach the rio registers via regmap_field_read() /
regmap_field_write(), so the same sleepable rt_spin_lock applies.

Patch 2 replaces the open-coded dt_free_map callback with the core
pinctrl_utils_free_map() helper.  The local copy only frees config
arrays of CONFIGS_PIN maps, but the driver may also produce CONFIGS_GROUP
maps through the generic pinconf DT parser; their config arrays would be
leaked.  The core helper handles both types and removes the duplicate
code.

The RT bug was reproduced on a Raspberry Pi 5 with a PREEMPT_RT kernel
by requesting an edge-triggered GPIO line from userspace.  A full read
of the pinctrl debugfs "pins" file (all 54 pins) produces no warnings.

This patch was initially drafted with AI assistance and has been
reviewed and modified by me.

Signed-off-by: Xiaolei Wang <wangxiaolei01@kaihong.com>
---
Changes in v3:
- Patch 1: also switch the rio regmap to a raw spinlock, as Andrea della
  Porta pointed out: the non-sleeping gpio callbacks read and write the
  rio registers, not the gpio ones.  The subject and the commit message
  were updated accordingly, and the commit message now states explicitly
  why the pads regmap is left unchanged.
- Patch 2: unchanged since v2.

Changes in v2:
- Patch 1: unchanged since v1.
- Patch 2: add the missing Fixes tag, which the automated Sashiko
  review flagged as a low severity issue:
  https://sashiko.dev/#/patchset/20261126035420.1836760-1-wangxiaolei01@kaihong.com?part=2
  The CONFIGS_GROUP config arrays are allocated by the generic pinconf
  DT parser, so the leak dates back to the commit that introduced this
  driver's open-coded dt_free_map callback.  No other change.

Link to v1: https://lore.kernel.org/all/20261126035420.1836760-1-wangxiaolei01@kaihong.com/


Xiaolei Wang (2):
  pinctrl: rp1: use raw spinlocks for the GPIO and RIO regmaps
  pinctrl: rp1: use pinctrl_utils_free_map() for map cleanup

 drivers/pinctrl/pinctrl-rp1.c | 18 ++++--------------
 1 file changed, 4 insertions(+), 14 deletions(-)

-- 
2.34.1



Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E166D606A322
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 17:41:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=AhmjJ7uE;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zx+t1bWs
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=2UXhwZiqZl6HcCmpPon+/G41xuXZplPBjeloRUHKQVs=; b=AhmjJ7uEQkYMa9ZRdCB+xWM+sQ
	pVqE9ZrRp5iW1yY8vZnM2ZmO78Dc/HIx/SM6Gvxo+mJs4OnfcN+LaBHLwT5OAYPOzSzFh96OTZsxx
	jhcaHXUyyZOFlCPeF2I6s//hf3bslLMZ8TVVU5UXRnBpR2MgoDfsfDSLePO+l+WXDWTRxrTJNYMzP
	zI4OkHl6yB79WT6kC7+PGQNQE+dpzrUspd7CbDms5xs5YwB8eAjHDURweLLbLMkAFVljDQcEAkvta
	xIBtQtrfuPHv2UwmDMRBZRwZFnPsuWd3lFISylj9W0/q2TRB9i9Ix/fiOH7ZUGBYSFu6daDMITE1c
	pYNbdjZA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZAob-0000000FU0h-3Ux8;
	Thu, 03 Dec 2026 17:41:53 +0000
Received: from mail-pl1-x636.google.com ([2607:f8b0:4864:20::636])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZAoY-0000000FTzd-2Zby
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 17:41:52 +0000
Received: by mail-pl1-x636.google.com with SMTP id d9443c01a7336-2f046b0adc0so1045975ad.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 03 Dec 2026 09:41:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796319709; x=1796924509; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=2UXhwZiqZl6HcCmpPon+/G41xuXZplPBjeloRUHKQVs=;
        b=zx+t1bWsu9BBnBZTS/iX7GkZ2Ba1l3Udhoo0B+fo6ekHd6nVL7OPjR6G3LQ2xLv9++
         O/uBeKk1SeFRFXMIuMf/MLVXB/5KWPzRe5JtxiQFmd8u59FcccsyrLOp2gNlmJRNR0Em
         bFeAsJOuEL/YPeoiXMVDiqnTaq/9GKm3ptsLStw0gz7SQt76PzV3yz6hR8Wri/JxmPpx
         LrwRD3+/3nmUpbhxvTLMSD43le+Abp9uVmjdvQNwK/UxPpeNzRSpU1M4ixbaXkZqvQSj
         25uuOI4LgXAIEOU9UV3sZR0jcqrbb7mr3n13y1lrGl+71atM2pN24w3ZUzB7zTzrrSj+
         iQTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796319709; x=1796924509;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2UXhwZiqZl6HcCmpPon+/G41xuXZplPBjeloRUHKQVs=;
        b=IXNO5fRyoiT64yvKk/kGj7+yRBuFNnQ5vfnKXkwT9UFOQt7KiTZ6trJN3GsrI0G/up
         DdFW8yYa5eZk/iYCrGrgZJIX0zeVATXL2G6jLb6oGtn97qav7eCkY0u0iqq+roBhArJb
         XHbbfjXJsjxc7YTFK3b4lI9rvwuZcNm50kIsOA+MmOwz0rIGfoe4wz/5KMco4e334KXV
         QRWXv5P6nQrZirgf8moUeu2/minLJUJ3GHZMl8FTWJzEWsVLolqzwbmVrDifX5qAAd9A
         LpA9QKAlgr3yZy5wZcUtTlUMov6jj+lar3b1L34GOGh81njbClEVYQhG2CylNqmqnH4d
         rNrQ==
X-Forwarded-Encrypted: i=1; AL+hErEjqGixckK+iUVgcEW7zQ2RxyE86OPw9TNEX+KM9RVPi3vOIeR996JmxMjx82WU0lq7/aKhpqXtYNEg5ATFop3+@lists.infradead.org
X-Gm-Message-State: APuU4Z9ZdXvk1Zn8wfjZE8noqGS86kM3p9rUnLHO/XIUSmQRMgm4qMkh
	J51OevlxrAm4r8SO695zsBqrLQMafJIzI6/ywzApvQOn8bj1KeBNfAOm
X-Gm-Gg: AZFdTZeS30VFVH/byM+CvYhlr1VYPUsj9JzJn24s0m8P/oqJqwNZ2hRMiXTFIXoF1lr
	3uuXg/L5NBBgio1EbYdW0S6ZpR5bzy5H2/CcwR1cjLqs0JmAUglFF+8PmA0+fXdC9VYhkaVfUK1
	3nbgQCNe9MRqKQVw+RWs5Te9rlqwhPurdpy3kAIZ06r+vygV3qyLd1gSO4pExiSzcedkI96myiW
	k3I+8q2G8/cuBlATS4g/J7bOmU8xa4jhc1O8+tDoE+2IsDNwEpjbh4X5i40lPsSSjg3z/vYbJRB
	7f9TSTPVWZUCU6UbkAf+VWU8Npt6k31ox1FhV5ShMLFfNH7mriKGw+hQ/HflFllm2it9LIRFTYn
	ebTKhL6SSwWSRZmZYJ2kBop2sVScJnoVxlXfg7rwHieuxtnxu5kq45AcaW+QKwULGCZGmX0BPHQ
	1jekATA1zGK0n7hqJax+BtK8xoB2ub3HB9QqDAdYF4yhk4eLp7/SSlJnhM6qirXvDOkvkqURLbO
	Kv018CRM4DRNMl8A2Aokd/PmnDOe5igqzlmC69/SiMAzJI+gRbeYrBLVqi9cdJuq9PDmnWAKNMN
	6BqIJdsa1eb9Y3N2D9sJ0lL1cFplYxFH8ZVGkmMG2EZg3Css
X-Received: by 2002:a17:902:e80b:b0:2e9:9a19:c43 with SMTP id d9443c01a7336-2f03f118277mr465226915ad.15.1796319709313;
        Thu, 03 Dec 2026 09:41:49 -0800 (PST)
Received: from localhost.localdomain ([115.73.20.187])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f07877d6afsm195753145ad.42.2026.12.03.09.41.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 09:41:48 -0800 (PST)
From: Nhat Tran <nhat.tranminhk2@gmail.com>
To: nm@ti.com,
	ssantosh@kernel.org
Cc: afd@ti.com,
	linux-arm-kernel@lists.infradead.org,
	linux-omap@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Nhat Tran <nhat.tranminhk2@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v2] soc: ti: wkup_m3_ipc: Fix NULL dereference when the M3 fails to boot
Date: Fri,  4 Dec 2026 00:41:39 +0700
Message-Id: <20261203174139.55646-1-nhat.tranminhk2@gmail.com>
X-Mailer: git-send-email 2.25.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_094150_667375_58129A0E 
X-CRM114-Status: GOOD (  20.80  )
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

m3_ipc_state is set by the rproc boot thread only once rproc_boot()
succeeds, while probe returns success regardless of the boot result.
The pointer is used both to tell wkup_m3_ipc_get() that the M3 is
available and as the only way remove() and the resume callback reach
the driver state. If the wkup_m3 firmware cannot be loaded, for example
because the driver is built in and probes before the root filesystem
holding am335x-pm-firmware.elf is mounted, m3_ipc_state stays NULL and
both resuming from system sleep and unbinding the driver dereference it.

On a BeagleBone Black (AM335x) with the firmware missing:

  wkup_m3_ipc 44e11324.wkup_m3_ipc: rproc_boot failed
  # echo devices > /sys/power/pm_test
  # echo freeze > /sys/power/state
  Unable to handle kernel NULL pointer dereference at virtual address 00000060 when read
  Internal error: Oops: 5 [#1] SMP ARM
  PC is at wkup_m3_ipc_resume+0xc/0x44 [wkup_m3_ipc]
  LR is at dpm_run_callback+0x4c/0x208
  Call trace:
   wkup_m3_ipc_resume [wkup_m3_ipc] from dpm_run_callback+0x4c/0x208
   dpm_run_callback from device_resume+0xf0/0x298
   device_resume from dpm_resume+0x178/0x2dc
   dpm_resume from dpm_resume_end+0xc/0x1c
   dpm_resume_end from suspend_devices_and_enter+0x25c/0x9d4
   suspend_devices_and_enter from pm_suspend+0x2f8/0x340
   pm_suspend from state_store+0x68/0xc8

Unbinding the driver, directly or through the mailbox it depends on,
oopses the same way in wkup_m3_ipc_remove().

Split the two uses. Set m3_ipc_state at the end of probe so it is valid
for as long as the driver is bound, and add an 'available' flag that the
boot thread sets once the M3 is running and remove() clears.
wkup_m3_ipc_get() checks the flag, so pm33xx still defers its probe
until the M3 has booted. The boot thread sets the flag through its own
pointer because it is started before probe assigns m3_ipc_state.
wkup_m3_ipc_put() keeps checking only the pointer, as it has to drop
the reference taken by wkup_m3_ipc_get() whether or not the M3 is still
running.

Tested on a BeagleBone Black:
 - firmware missing: s2idle with pm_test=devices resumes without an
   oops, and repeated unbind/bind cycles no longer oops
 - firmware present: the M3 boots, pm33xx probes, and s2idle still
   suspends and resumes

Fixes: cdd5de500b2c ("soc: ti: Add wkup_m3_ipc driver")
Cc: stable@vger.kernel.org
Suggested-by: Andrew Davis <afd@ti.com>
Signed-off-by: Nhat Tran <nhat.tranminhk2@gmail.com>
---
v1 -> v2:
- Instead of passing the state to remove() as driver data, keep
  m3_ipc_state set from probe and track whether the M3 is running in a
  separate flag, as suggested by Andrew Davis. This also fixes
  the same NULL dereference in the resume callback, which v1 missed.
- Retitled from "Use the device's own state in remove()".
v1: https://lore.kernel.org/r/20261120141139.55783-1-nhat.tranminhk2@gmail.com
---
 drivers/soc/ti/wkup_m3_ipc.c | 8 ++++++--
 include/linux/wkup_m3_ipc.h  | 1 +
 2 files changed, 7 insertions(+), 2 deletions(-)

diff --git a/drivers/soc/ti/wkup_m3_ipc.c b/drivers/soc/ti/wkup_m3_ipc.c
index eb6074a67ba3..7f9d67115ebf 100644
--- a/drivers/soc/ti/wkup_m3_ipc.c
+++ b/drivers/soc/ti/wkup_m3_ipc.c
@@ -569,7 +569,7 @@ static struct wkup_m3_ipc_ops ipc_ops = {
  */
 struct wkup_m3_ipc *wkup_m3_ipc_get(void)
 {
-	if (m3_ipc_state)
+	if (m3_ipc_state && m3_ipc_state->available)
 		get_device(m3_ipc_state->dev);
 	else
 		return NULL;
@@ -601,7 +601,7 @@ static int wkup_m3_rproc_boot_thread(void *arg)
 	if (ret)
 		dev_err(dev, "rproc_boot failed\n");
 	else
-		m3_ipc_state = m3_ipc;
+		m3_ipc->available = true;
 
 	return 0;
 }
@@ -695,6 +695,8 @@ static int wkup_m3_ipc_probe(struct platform_device *pdev)
 		goto err_put_rproc;
 	}
 
+	m3_ipc_state = m3_ipc;
+
 	wkup_m3_ipc_dbg_init(m3_ipc);
 
 	return 0;
@@ -708,6 +710,8 @@ static int wkup_m3_ipc_probe(struct platform_device *pdev)
 
 static void wkup_m3_ipc_remove(struct platform_device *pdev)
 {
+	m3_ipc_state->available = false;
+
 	wkup_m3_ipc_dbg_destroy(m3_ipc_state);
 
 	mbox_free_channel(m3_ipc_state->mbox);
diff --git a/include/linux/wkup_m3_ipc.h b/include/linux/wkup_m3_ipc.h
index 5e1b26f988e2..f4a8ab45ee30 100644
--- a/include/linux/wkup_m3_ipc.h
+++ b/include/linux/wkup_m3_ipc.h
@@ -29,6 +29,7 @@ struct wkup_m3_ipc {
 	int isolation_conf;
 	int state;
 	u32 halt;
+	bool available;
 
 	unsigned long volt_scale_offsets;
 	const char *sd_fw_name;
-- 
2.25.1



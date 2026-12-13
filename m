Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AE3B606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 13 Dec 2026 10:02:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NrtDfGP5;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=eoaWFoSB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=myakfz6C8NuZlu4iBEvQmlUaDLEY8LKhAe3TNs5j+eo=; b=NrtDfGP5wgA+fB
	Kc4od2Sz8W7tXuY/IK3CerkIXts2tiCP+uBRbsOy0g/3J529iFI914Z853wN98XCu8PDyKUaCEK9+
	DXlk31QgVj7YdUF3gOR4pPp+1DY6d6RQWSCG3qNVERE8kuNaf6Dy3jK0rY/56w2BMjbuD3YwZACAa
	guaBzZhiz4ESGMh8p0lN9kLGAwf4HK6WSj2VE6Tb08S1DIWo4f1D3uQ6syM7LAwNZcXk9CMYMHUk9
	K8WahWEYYXE8mDmUL4/F8WbSPUL1hAZZNrXfGKmJsnQmrRutZY47aG5kDna3sPFsNSUchj5L/GqWO
	NE0jJ2D83RUmaSSfJWwg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcgPE-00000004UvB-1zIs;
	Sun, 13 Dec 2026 10:02:12 +0000
Received: from mail-m49197.qiye.163.com ([45.254.49.197])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcgPB-00000004Utt-1K8g
	for linux-arm-kernel@lists.infradead.org;
	Sun, 13 Dec 2026 10:02:11 +0000
Received: from PKU.. (unknown [61.148.245.227])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70b921a38;
	Sun, 13 Dec 2026 18:01:59 +0800 (GMT+08:00)
From: Hao Jiang <haojiang@stu.pku.edu.cn>
To: Patrice Chotard <patrice.chotard@foss.st.com>,
	Sean Young <sean@mess.org>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Hao Jiang <haojiang@stu.pku.edu.cn>,
	linux-arm-kernel@lists.infradead.org,
	linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>,
	stable@vger.kernel.org
Subject: [PATCH v2] media: st-rc: disable the IRQ before removing the device
Date: Sun, 13 Dec 2026 18:01:56 +0800
Message-Id: <20261213100156.3345355-1-haojiang@stu.pku.edu.cn>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261212092811.2752848-1-haojiang@stu.pku.edu.cn>
References: <20261212092811.2752848-1-haojiang@stu.pku.edu.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa26eda240203a1kunm391d196c15010b
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCGU0eVkMeTkpKH0sfTkIaTFYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlNSlVKT0NVSU9OVUlJTFlXWRYaDxIVHRRZQVlPS0hVSktISk
	9ITFVKS0tVSkJLS1kG
DKIM-Signature: a=rsa-sha256;
	b=eoaWFoSBLG5XyOL9JgtT9sqpkKHw9jYcqTqtUy+FJfr7r04REmNqfqmFY0HTBJ8s7lTOqZWG6Lka1g7NKTdqaicXrJWUmBzDoWBl6jzmYaQ/d8yKhb9soDT+qbjzkX03myaf17uedG4oFRiMkxHX66CNzJTVIPwBOWbkBZ4iogo=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=myakfz6C8NuZlu4iBEvQmlUaDLEY8LKhAe3TNs5j+eo=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_020210_308821_865538D0 
X-CRM114-Status: GOOD (  17.35  )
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

st_rc_remove() unregisters and frees the rc device, but the interrupt
handler requested by devm_request_irq() in st_rc_probe() is still
installed at that point.  The devres entry that releases the IRQ is
only handled by devres_release_all(), which runs after st_rc_remove()
returns, so an interrupt delivered in between runs st_rc_rx_interrupt()
against a freed struct rc_dev: ir_raw_event_handle() reads dev->raw
from the freed object.

The window is only a few instructions wide and the driver has nothing
that serializes the handler against the teardown, so hitting it needs
an interrupt arriving on another CPU at exactly that moment.

A KASAN report in ir_raw_event_handle() is included below.  It was
reproduced on 7.4-rc6 with CONFIG_KASAN=y when the platform device is
unbound; the freed object is the struct rc_dev allocated by
rc_allocate_device() in st_rc_probe(), and the stale field read is
struct rc_dev.raw at offset 0x608.

Stop the interrupt before the rc device is released: disable the IRQ at
the beginning of st_rc_remove(), before dev_pm_clear_wake_irq() and
before rc_unregister_device()/rc_free_device().  The IRQ remains
devres-managed by devm_request_irq(), so devres_release_all() still
releases it after remove() returns.  disable_irq() keeps
st_rc_rx_interrupt() from being invoked and also waits for a handler
that is already running, so the handler can no longer touch the freed
struct rc_dev or the device registers.  No explicit free_irq() is
needed.

Fixes: a2d1e1ed18db ("[media] media: st-rc: remove misuse of IRQF_NO_SUSPEND flag")
Cc: stable@vger.kernel.org
Reported-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Signed-off-by: Hao Jiang <haojiang@stu.pku.edu.cn>
---
Changes in v2:
- Add the "[media] " prefix to the Fixes: commit title.
- Add Cc: stable@vger.kernel.org as flagged by Media CI.
- No functional change.

Tested in QEMU on Linux 7.4-rc6 (CONFIG_KASAN=y, CONFIG_DEBUG_SHIRQ=y,
CONFIG_LOCKDEP=y): without the patch the KASAN report below appears on
3/3 runs; with the patch applied to the same kernel and the same steps
the interrupt is still delivered into the teardown window and no KASAN
report appears in 1/1 run.  The remove() window was widened with a
kretprobe in the test environment only; the driver source and the module
under test were not changed.
The same report reproduces on current mainline (07aa4b02beee).
A reproducer is available privately on request.

[    9.066364] BUG: KASAN: slab-use-after-free in ir_raw_event_handle+0x14/0x40
[    9.066370] Read of size 8 at addr ffff88800be5d608 by task reproducer/80
[    9.066385] Call Trace:
[    9.066386]  <TASK>
[    9.066426]  ir_raw_event_handle+0x14/0x40
[    9.066430]  st_rc_rx_interrupt+0x22c/0x310 [st_rc]
[    9.066449]  __handle_irq_event_percpu+0x110/0x430
[    9.066466]  handle_irq_event+0x54/0xc0
[    9.066470]  handle_simple_irq+0xda/0x100
[    9.066474]  handle_irq_desc+0x5b/0x70
[    9.066527] Allocated by task 82:
[    9.066543]  rc_allocate_device+0x2c/0x200
[    9.066546]  st_rc_probe+0xaf/0x4f0 [st_rc]
[    9.066604] Freed by task 94:
[    9.066618]  kfree+0x31f/0x500
[    9.066622]  device_release+0x70/0x100
[    9.066626]  kobject_put+0xad/0x120
[    9.066630]  rc_free_device+0x68/0x80
[    9.066632]  device_release_driver_internal+0x21b/0x2e0
[    9.066636]  unbind_store+0xac/0xb0
[    9.066660] The buggy address belongs to the object at ffff88800be5d000
[    9.066660]  which belongs to the cache kmalloc-2k of size 2048
[    9.066662] The buggy address is located 1544 bytes inside of
[    9.066662]  freed 2048-byte region [ffff88800be5d000, ffff88800be5d800)

 drivers/media/rc/st_rc.c |    3 +++
 1 file changed, 3 insertions(+)
diff --git a/drivers/media/rc/st_rc.c b/drivers/media/rc/st_rc.c
index 211e06e74..ffefcc0c6 100644
--- a/drivers/media/rc/st_rc.c
+++ b/drivers/media/rc/st_rc.c
@@ -199,6 +199,9 @@ static void st_rc_remove(struct platform_device *pdev)
 {
 	struct st_rc_device *rc_dev = platform_get_drvdata(pdev);
 
+	if (rc_dev->irq > 0)
+		disable_irq(rc_dev->irq);
+
 	dev_pm_clear_wake_irq(&pdev->dev);
 	device_init_wakeup(&pdev->dev, false);
 	clk_disable_unprepare(rc_dev->sys_clock);
-- 
2.34.1


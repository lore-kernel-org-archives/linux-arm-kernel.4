Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5771F606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 12 Dec 2026 08:37:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Oe3HTyyO;
	dkim=pass (1024-bit key) header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=f5+mCRsH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Date:Subject:Cc:To:From:Message-ID:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=W+JLi1fWLNvl71ejTuD7bt03j1gj/sp79PCiOozxUCk=; b=Oe3HTyyOCSL+ykK8JMo3vi9xqX
	lM+2uyX54IlqIyclbmE/wTzZoI+Jr5xk2weV900AvOIXw0vQV7PF76kFPqeWfPvo3S0GYLW8bBSCD
	KM9yFrPXPWjHxWje8+RhRyHXdowIdjnKrkcH1Fffl2N+IZIVQTOooVj10WO6PocTm3VLgldo1xL8m
	A5nvj5foY04hwscmLki3/lT1DhReiidIFfVwYlKMvtnKhA+yPmczhvcLC77fDOB8FcrnJH6VYTzdN
	3xq/xhybfLZkNAUhNizePhtv+XQiv5B8ygx1q1KrKKLjDYA22f9FUZf2oDcAb65Vax2RuhGryRl+4
	FSeO/sPw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcIb1-00000002i9L-0cEw;
	Sat, 12 Dec 2026 08:36:47 +0000
Received: from out162-62-57-210.mail.qq.com ([162.62.57.210])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcIay-00000002i8Z-3x1R
	for linux-arm-kernel@lists.infradead.org;
	Sat, 12 Dec 2026 08:36:46 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foxmail.com;
	s=s201512; t=1797064600;
	bh=W+JLi1fWLNvl71ejTuD7bt03j1gj/sp79PCiOozxUCk=;
	h=From:To:Cc:Subject:Date;
	b=f5+mCRsHqvpEEaA0XTciNu4zIx8r61/c++aIXix41tfarLNpErwFAQeDchEqZUcp9
	 dsNUPlVvVgZRxIyXsIRrwZFbo37PnoypBc0F+iqFsZLnq+KS5WdCa0rBz0Z+g+Up0L
	 yxoluoi8LtFkL4ENLv8YOxqtq1qahREsmsR3CEjw=
Received: from inspur.tailcf5bc0.ts.net ([58.206.232.74])
	by newxmesmtplogicsvrsza63-0.qq.com (NewEsmtp) with SMTP
	id 92521CE4; Sat, 12 Dec 2026 16:36:37 +0800
X-QQ-mid: xmsmtpt1797064597tjc93y67g
Message-ID: <tencent_E0C0A2744C4441B061783EE3587ED420FD09@qq.com>
X-QQ-XMAILINFO: MZtEYADUG4AgzIvZUFpUiWrv7i2xokZQmjFmUFoIuWKbMwPU0UAj4kauvUQHur
	 X89CQuD7SYPf3VgByoxRIxWE2KQV5rwJ341FOaEDsajHSPpeG9bMFdoninmRPvApnHUEEeKehMo3
	 n95+vgWj5ZK/k2j+Y0c1YI8RVboKzQxHS8rdczuLYneYu9WMGDVVRYyHqoGArEVRgG8pIv7fpJJ5
	 5Sc7vDgoOSDf+lBE1JC/7vYi6SVc8Omv+cCkQVqjiAD+psjVmSyFV8NIk691htLVxjHnbCJU5U91
	 FMQGkUBgGIn9W8qyqTGvXK/iCNPDlPyTRZG+7CFIZdARLw9xyDeFuCaHJv8NzcMBBM3xAsEyMXi2
	 As/7qJRiohxKm740Tw5m/hXftrWQ+vpkBmZO5w/8aZn/x7GQolJVNmUbUgDmpx6o68+P/HarfDqg
	 X3w+ozdgl8XjuqBuNqzLfvFTdtRH/10XWV5zmw/RojYsvcoPxkpSxYJOC8zEGms/GTNGD9sc32L5
	 zXBiCHoeZuDaHl6ck6NVxeweGeOeP0nu72lRe/C6HKbEm19LlzIpkGELRp3VPUXqbbRymNSyFS/t
	 Xb3NW13EmsRwcP3Z6J17zJmP1SeHLfK9mnuj4ZIrEBbLYsWMF93s/ANcggDNV/uF7/tyrR9GIenm
	 qixj1TdNv7JoLc6lP+BZ6HIvVMLbxKedpnNE0Vbw6n4BIUbM1IGBGAaZoz+Xblbo8aOub66RVOIe
	 qve6YIMXhA6K0IA3I0hjCyPcApZZMQenBdWfQ8kgnKhYJmuOA+aNm+6gXLi6HaCqM7UTuyiT+L5v
	 dnvaZqMkT2VexorwVB94+MzyJTc4HA8Wu8iLPtcSu96yMKN/W/0ec8XE5Pnbqabtd8xQgY0oVO27
	 lo1u7Us0pl3aXr6HOfJbJpwDJf7oa1oPi8jVBv4RkEApHxYBuflZzvfVEG1i+7QHhUTwXYLZzFLV
	 UX31HiBRVc436qzyrYL6M4qpZNiDkO9Nsuigd48KKZjYdPD2z+cXLq+Rxj18QB5IXUBRkerq8feY
	 RGcxqoMMlDAeqIgQMyhtebICrf1L1DOzFdBJdnUVWpvpUgANr4yQO4mECFUMShEY4+OLuzmg==
X-QQ-XMRINFO: NI4Ajvh11aEjEMj13RCX7UuhPEoou2bs1g==
From: Lingfei Cheng <chenglingfei@foxmail.com>
To: Neal Liu <neal_liu@aspeedtech.com>,
	Neill Kapron <nkapron@google.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: stable@vger.kernel.org,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	linux-aspeed@lists.ozlabs.org,
	linux-usb@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Subject: [PATCH] usb: gadget: aspeed_udc: free IRQ before releasing the DMA buffer
Date: Sat, 12 Dec 2026 08:36:15 +0000
X-OQ-MSGID: <20261212083629.1113216-1-chenglingfei@foxmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261212_003645_528696_3D674091 
X-CRM114-Status: UNSURE (   8.67  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

ast_udc_remove() calls ast_udc_cleanup() before devres releases the
managed IRQ. As a result, an ep0 setup interrupt can cause
ast_udc_ep0_data_tx() to write to the shared endpoint DMA buffer
after it has been freed.

  BUG: KASAN: use-after-free in ast_udc_ep0_data_tx.constprop.0+0x37/0xc0 [aspeed_udc]
  Write of size 2
  Call Trace:
   <TASK>
   ...
   __asan_memcpy+0x3f/0x80
   ast_udc_ep0_data_tx.constprop.0+0x37/0xc0 [aspeed_udc]
   ast_udc_ep0_handle_setup+0x41b/0x4c0 [aspeed_udc]
   ...
   ast_udc_isr+0x2d9/0xa00 [aspeed_udc]
   ...
   __handle_irq_event_percpu+0x1a7/0x6c0
   handle_irq_event+0x65/0x100
   handle_edge_irq+0x235/0x4c0
   ...
   handle_irq_desc+0xb6/0x100
   generic_handle_irq+0x2b/0x40
   free_pre+0x98/0xc0 [l207_udc_env]
   kprobe_int3_handler+0x2ab/0x340
   ...
   do_int3+0x28/0xc0
   exc_int3+0x1bd/0x3c0
   asm_exc_int3+0x3e/0x80
  RIP: 0010:ast_udc_cleanup+0xcc/0x100 [aspeed_udc]
   ...
   ? ast_udc_cleanup+0xcc/0x100 [aspeed_udc]
   ast_udc_remove+0x8b/0xc0 [aspeed_udc]
   ...
   </TASK>

Call devm_free_irq() before ast_udc_cleanup() to unregister the handler
and wait for any running instance to finish before freeing the buffer.
Do the same if usb_add_gadget_udc() fails during probe.

Fixes: 055276c13205 ("usb: gadget: add Aspeed ast2600 udc driver")
Cc: stable@vger.kernel.org
Reported-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Signed-off-by: Lingfei Cheng <chenglingfei@foxmail.com>
---
Tested on Linux 7.4-rc6 (292ac9b693fa) under QEMU using a simulated
device and interrupt injection. KASAN reported the use-after-free in
all three runs with the unmodified driver.

With the patch applied, the test completed without the use-after-free.

 drivers/usb/gadget/udc/aspeed_udc.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/usb/gadget/udc/aspeed_udc.c b/drivers/usb/gadget/udc/aspeed_udc.c
--- a/drivers/usb/gadget/udc/aspeed_udc.c
+++ b/drivers/usb/gadget/udc/aspeed_udc.c
@@ -1472,6 +1472,7 @@
 		return;
 	}
 
+	devm_free_irq(&pdev->dev, udc->irq, udc);
 	ast_udc_cleanup(pdev);
 }
 
@@ -1573,6 +1574,7 @@
 	rc = usb_add_gadget_udc(&pdev->dev, &udc->gadget);
 	if (rc) {
 		dev_err(&pdev->dev, "Failed to add gadget udc\n");
+		devm_free_irq(&pdev->dev, udc->irq, udc);
 		goto err_cleanup;
 	}
 



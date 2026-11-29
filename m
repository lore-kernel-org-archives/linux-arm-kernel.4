Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F36F7606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 29 Nov 2026 14:14:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=IF6sqJGn;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=Ej+8DY6R
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Cc:To:Subject:Date:From:Message-ID:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=ESpzasmUr/LfCQeiWo0Zx5BDboFVUPWMrVOO7BipXhI=; b=IF6sqJGnrTMJj5cRVOgD5U59bV
	Y+yNIbPkt0jpz0ZnLwQidKByV3TD+NKPhVd1ESsErSuOhBMZgJZTqN5Sx6+Tt9G0FgR3qVa1UJVc7
	xD4KSWkCxiaxs/anrU2dB0KTUOExxzA0qJV/Ii6c1w+tC9lPid/bis37qz5MHd9wGF/e9zVjIfOcp
	B3MIwWYjdJOYc20LxjDQj7zcqEIexkIrCNWycpPlqtmOkv1C1PygO/uahGTFi7VmIC/00vvyUdOlN
	m8O+1nQRvh0AHgq9iBxzC3miQqJ6iXSGkWFDX+U7juQJMOK6o4YVaz3yVMEeL2/AUsal3TOlrz9jf
	BMP5E7yQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXffz-000000026WW-4Azo;
	Sun, 29 Nov 2026 14:14:47 +0000
Received: from out162-62-57-64.mail.qq.com ([162.62.57.64])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXffx-000000026Vz-38VC;
	Sun, 29 Nov 2026 14:14:47 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1795961681; bh=ESpzasmUr/LfCQeiWo0Zx5BDboFVUPWMrVOO7BipXhI=;
	h=From:Date:Subject:To:Cc;
	b=Ej+8DY6RJxolryYFjX8vO/e/xwWtp3wkz1Wbl7sHroYMgBOC0uOj52r+hPV0zdhIk
	 +M6IpcOkaxv4yXtUaMeF6+zTxVVLQKhiqtufAnB33h5s3XKIX4B+NP6zgifKX8wa6/
	 engQBhyP7o0fkLSWAtDvFWhQHpJ9DUozT4PXCB84=
Received: from [127.0.1.1] ([5.195.0.150])
	by newxmesmtplogicsvrsza53-0.qq.com (NewEsmtp) with SMTP
	id 25D96625; Sun, 29 Nov 2026 22:09:29 +0800
X-QQ-mid: xmsmtpt1795961617t53kri8gk
Message-ID: <tencent_552045D590B2BAEB4E668085BFBF950EF508@qq.com>
X-QQ-XMAILINFO: MDbayGdXPuoeZOwKN5FEjzUxPDX6BjBlBlRyQ/hTMU4a6VGE3HynqXvbChGQBM
	 mRjJ7GI8TmQ5a2m/iy1vRDIfGMZhLScQ+LLRpLwFDqW6FKXJ8xVEgM/K/hO+msCHEZb5MkKQ0xzc
	 L1sg8Dpb/O8HLYqLtmqw776AU77zKEbTdmMMR/AaquNkyt5AEnIAIm1iNTWHEZmm+pnLQcT1lu9U
	 qK18e6Dnz9NJVgYnJQZ8tWFrbUiUtwXe+vupP2gf8aURyymdFc0ecYxt+cXeuC0s7IwuiSHACg6C
	 CJCVSKLKA151Wb4tbANz5u9OcG/VOX21nGrVWo4UV185XQYe1rlqAt5Sol7RZcipN6DoJz7Z0KQq
	 PZ8ky3XkXd6YtqbzUTyBk+OBD1FwhIUCarcWsXq0u3SDE+oJnnQndLl/ZINg2b81IDXkl8SJx1Si
	 n3HL4k44kOMXlwWIA/uspQCjrnxrBkyGLkm3M+3+qf0eWRvQKA7XWrOXtykI93IOPqIunHU09oUq
	 8oI+0NhS0fIMiNs+tY3GP4Gj7DyeidXL/N4xxbtQ0RqGR1c1BJQSyOWKwmIXV+y5rk/AKmtt0OKP
	 SggDts4UGwa4m1Y0qS65q0KWI1oOlQZ1TqXHVNz/vg1SikSZIeVJlfsN4QFQsseQ673MhJyn9Ga1
	 IvS2IJ3PX02IL2OMWQo9yuoEWUf+V3VLIr89H+e6IZ3rdywLyAdiB8XeQk49UmkfIMtyJr7Qe4NJ
	 bJI86MNdmvQLcAu4J3x57CMrnQSf6dUdhSyL+NhLK8AOp+K/PGOuB/fhXoYqhN+cFGCDxyvJQH0r
	 GuxlLc5Ms6+EfHRznmDlwl0+wF0OisOnw4cFeMo6jWV23eh3Y8IyBseaZ59Wuvjz4LIfGQ7j444j
	 2p6peaWVbJSH4OyxKzrMlx01ummYkqjOzFM/X2sB99L0yCJcKmhfCcNc5xtn5bTHddeteb5mmzc9
	 3EBHQlctzW3TPLRgfPl6Tw8q0unFyNdqPQjWBT8M68AzvqBsyI7FFx8Vj51fXYMrmLhiEY8h2Q/u
	 RuzyDaS03DdBcm1HZL/KEZu2rCVQRTcEMq/7aKB6Tc+8ksCwY4xrrj3qGf0abVYJmxmEB2vg==
X-QQ-XMRINFO: M/715EihBoGS47X28/vv4NpnfpeBLnr4Qg==
From: Jiawen Liu <1298662399@qq.com>
Date: Sun, 29 Nov 2026 16:29:28 +0400
Subject: [PATCH] i2c: bcm2835: remove clients before releasing resources
To: Andi Shyti <andi.shyti@kernel.org>,
 Florian Fainelli <florian.fainelli@broadcom.com>, Ray Jui <rjui@broadcom.com>,
 Scott Branden <sbranden@broadcom.com>
Cc: Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
 linux-i2c@vger.kernel.org, linux-rpi-kernel@lists.infradead.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-OQ-MSGID: <e3292a74fbb3a80196f0.1.20261129141337475942@1298662399.qq.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_061446_321713_B88602F8 
X-CRM114-Status: UNSURE (   8.95  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

bcm2835_i2c_remove() releases the exclusive clock-rate reservation,
disables the bus clock, and frees the transfer IRQ before removing the
adapter. Adapter deletion synchronously invokes bound client remove
callbacks, and those callbacks may issue I2C transfers. For example,
ina209 restores its configuration and calibration during removal.

The transfer path waits for completion signaled by the IRQ handler that
has already been freed, so cleanup times out and may access the controller
with its bus clock disabled. Remove the adapter first, then release the
resources after all clients have gone away.

Fixes: f3b54b9a066e ("i2c: add bcm2835 driver")
Signed-off-by: Jiawen Liu <1298662399@qq.com>
---
 drivers/i2c/busses/i2c-bcm2835.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/i2c/busses/i2c-bcm2835.c b/drivers/i2c/busses/i2c-bcm2835.c
index 0fea44d4df6e8..a9067390c1f73 100644
--- a/drivers/i2c/busses/i2c-bcm2835.c
+++ b/drivers/i2c/busses/i2c-bcm2835.c
@@ -506,11 +506,12 @@ static void bcm2835_i2c_remove(struct platform_device *pdev)
 {
 	struct bcm2835_i2c_dev *i2c_dev = platform_get_drvdata(pdev);
 
+	i2c_del_adapter(&i2c_dev->adapter);
+
 	clk_rate_exclusive_put(i2c_dev->bus_clk);
 	clk_disable_unprepare(i2c_dev->bus_clk);
 
 	free_irq(i2c_dev->irq, i2c_dev);
-	i2c_del_adapter(&i2c_dev->adapter);
 }
 
 static const struct of_device_id bcm2835_i2c_of_match[] = {
-- 
2.34.1



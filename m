Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6610D606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 19 Dec 2026 04:20:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ga7FzObu;
	dkim=temperror header.d=stu.xidian.edu.cn header.i=@stu.xidian.edu.cn header.a=rsa-sha256 header.s=dkim header.b=ZtqdhJPJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=eZmOSjKuBdAtYqNjeDvB5XXl/WhYD85K9YQM5Z0bRrs=; b=ga7FzObuAfEK7gUBrisDdFW2pg
	fBSwjgUqjIYLfjTrh4082vflIwdWLDiTr04ZUNqRYqR8lSRJXumF8ZHSvwu20tn6GgAK/Xy5tf6eT
	0TJwYaWLPUWpV8+eZtoseWGTMn+6Txc7+89ovqwbsSvsX/P3Mm89zXkuZCQsdW3cRavu6Wt0pz10A
	qnWZqoZF76rH10MhYecZ5R8KBgZ25/QUw/CcndcKd+X8/T1xq1YT+UwqByoUM4WQvvCzH4MPcnSb5
	QrHt5RzQXz0bvYQJmud2LzXa1Zgc1ewA57q0urPEV4MbOiIpHGd5spAPXbve7w8qZOsJJgEkMbPd5
	KJthMCzw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xelqv-000000040VG-1FSF;
	Sat, 19 Dec 2026 04:15:25 +0000
Received: from azure-sdnproxy.icoremail.net ([52.229.205.26])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xelqn-000000040Ua-2HLq
	for linux-arm-kernel@lists.infradead.org;
	Sat, 19 Dec 2026 04:15:22 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=stu.xidian.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-Id:MIME-Version:Content-Transfer-Encoding; bh=eZmOSjKuBd
	AtYqNjeDvB5XXl/WhYD85K9YQM5Z0bRrs=; b=ZtqdhJPJLVhA7DAqVhZJswJBD8
	PcVhNKVC97TLqP5e9Q3ZKrDcqtbJ8BRXS/HFZwFN/wEAs6d6mtdq8jlUvB/Cz+U4
	U/XWWks99mYgfOH7jsJP+tRXGMMKS8IhR+/ZywkL209t9d+REGoHIOSNd2x70aGb
	UaGz+5cCr0lqKHi7I=
Received: from stu.xidian.edu.cn (unknown [113.200.174.75])
	by hzbj-edu-front-2.icoremail.net (Coremail) with UTF8SMTPA id BLQMCkAmbyK3BCZrsEADAA--.13931S2;
	Sat, 19 Dec 2026 12:14:49 +0800 (CST)
From: Xincheng Wang <26031212453@stu.xidian.edu.cn>
To: Mark Brown <broonie@kernel.org>,
	Daniel Mack <daniel@zonque.org>,
	Haojian Zhuang <haojian.zhuang@gmail.com>,
	Robert Jarzmik <robert.jarzmik@free.fr>
Cc: Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	linux-spi@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Bin Yu <byu@xidian.edu.cn>
Subject: [PATCH] spi: pxa2xx-pci: fix clock leak on unregister
Date: Sat, 19 Dec 2026 12:14:47 +0800
Message-Id: <20261219041447.272337-1-26031212453@stu.xidian.edu.cn>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: BLQMCkAmbyK3BCZrsEADAA--.13931S2
X-Coremail-Antispam: 1UD129KBjvJXoWxJr4kZry8uFyDCFW3JFy7Jrb_yoW8XFy3pa
	n3Wa40ya1YqF4j9a1UAa1xWF98K3W7ZFW2ka43t34fWrn5tryFyF4jkFy7tFZ8AFWIkw1U
	Jw4Y9r1Uua4jvF7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUU9qb7Iv0xC_Zr1lb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Jr0_JF4l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVWxJVW8Jr1l84ACjcxK6I
	8E87Iv6xkF7I0E14v26r4UJVWxJr1lnxkEFVAIw20F6cxK64vIFxWle2I262IYc4CY6c8I
	j28IcVAaY2xG8wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_Jr0_Jr
	4lYx0Ex4A2jsIE14v26r1j6r4UMcvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvY0x0EwIxG
	rwCY1x0262kKe7AKxVWUtVW8ZwCY02Avz4vE14v_Gryl42xK82IYc2Ij64vIr41l4I8I3I
	0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWU
	GVWUWwC2zVAF1VAY17CE14v26r1q6r43MIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI
	0_Jr0_JF4lIxAIcVC0I7IYx2IY6xkF7I0E14v26r1j6r4UMIIF0xvE42xK8VAvwI8IcIk0
	rVWUJVWUCwCI42IY6I8E87Iv67AKxVWUJVW8JwCI42IY6I8E87Iv6xkF7I0E14v26r4j6r
	4UJbIYCTnIWIevJa73UjIFyTuYvjxUx89NUUUUU
X-CM-SenderInfo: yswqjiqsrskkut6v33wo0lvxldqovvfxof0/1tbiAgUMBWslSWE3uwABsl
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_201518_529045_7FD851D0 
X-CRM114-Status: GOOD (  12.23  )
X-Spam-Score: -1.7 (-)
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
X-Spam-Status: No, score=-18.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FROM_LOCAL_DIGITS,FROM_LOCAL_HEX,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

pxa2xx_spi_pci_clk_register() registers a fixed-rate clock using
clk_register_fixed_rate(), which allocates a struct clk_fixed_rate.
However, pxa2xx_spi_pci_clk_unregister() calls clk_unregister(), which
unregisters the clock without freeing the allocated struct clk_fixed_rate.

This leaks a 64-byte struct clk_fixed_rate whenever the device is removed
or probe fails after clock registration, as reported by kmemleak during
driver unbind testing in QEMU.

Use clk_unregister_fixed_rate() in pxa2xx_spi_pci_clk_unregister() to
properly free the fixed-rate clock structure.

Compile-tested on x86-64 with W=1 (no physical hardware).

Fixes: afa93c9017fd ("spi/pxa2xx-pci: Add common clock framework support in PCI glue layer")
Co-developed-by: Bin Yu <byu@xidian.edu.cn>
Signed-off-by: Bin Yu <byu@xidian.edu.cn>
Signed-off-by: Xincheng Wang <26031212453@stu.xidian.edu.cn>
---
 drivers/spi/spi-pxa2xx-pci.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/spi/spi-pxa2xx-pci.c b/drivers/spi/spi-pxa2xx-pci.c
index cae77ac18..50e58c679 100644
--- a/drivers/spi/spi-pxa2xx-pci.c
+++ b/drivers/spi/spi-pxa2xx-pci.c
@@ -61,7 +61,7 @@ static struct dw_dma_slave lpt0_rx_param = { .src_id = 3 };
 
 static void pxa2xx_spi_pci_clk_unregister(void *clk)
 {
-	clk_unregister(clk);
+	clk_unregister_fixed_rate(clk);
 }
 
 static int pxa2xx_spi_pci_clk_register(struct pci_dev *dev, struct ssp_device *ssp,
-- 
2.34.1



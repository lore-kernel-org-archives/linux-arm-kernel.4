Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70744606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 24 Dec 2026 05:17:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=UrHkRnGO;
	dkim=pass (2048-bit key) header.d=k-tech.co.jp header.i=@k-tech.co.jp header.a=rsa-sha256 header.s=google header.b=FoBp1aRJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=fWZflkFnwrYDmKpvfkEazhNvmOkahdsc1GBKDY0y6fk=; b=UrHkRnGO+BJVQDZ/OAYvnGE7jm
	jvVj4M199vn8IEE6uuyri1rN3zqpcjwC5XpLWx7ImdB2BPrtoR7bhzW2c4TwADPgytDwBUz5xoTEP
	8mUbqkADBPwsrTmnH72lNPEuX5oS5spFq36AJSlyGjvtBEVzLUiZ2OmpmP0ISUhsKY0C/ntye9FE2
	t75lG2X+pc4MmQf6S9gtyaNUdNxxQO3+9dkeyJhb7eHKS0AEdRakEuaWAAFTVv7k0ymI7cIbY7XbR
	wCNNCkNW4bUZlqnOzAckAv2aG0wZJK/MCa2pS8XlsUZeeLckaUxaU+mnBnb3vL61yLQ6tcb3oGPia
	scdw05Wg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgbCv-0000000EW9z-1BfS;
	Thu, 24 Dec 2026 05:17:41 +0000
Received: from mail-dl1-x1229.google.com ([2607:f8b0:4864:20::1229])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgbCs-0000000EW9b-1usN
	for linux-arm-kernel@lists.infradead.org;
	Thu, 24 Dec 2026 05:17:40 +0000
Received: by mail-dl1-x1229.google.com with SMTP id a92af1059eb24-1b546061d58so238842c88.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 23 Dec 2026 21:17:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=k-tech.co.jp; s=google; t=1798089457; x=1798694257; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=fWZflkFnwrYDmKpvfkEazhNvmOkahdsc1GBKDY0y6fk=;
        b=FoBp1aRJJ/yKOvfoneHutb6kqfpzl2AmlUGe/loFlnpDHlMxULSHE414Rs7qHbaqYy
         BO1o16Hs90e6MH6+YxU5nyQymh8/Yb8ISwUcknTRlDk1hTkLHMWNDK5wsVTqMMnxk/k/
         49jSqrfb0/UraoZuF5FsUJa0byig6EEfSfKaVjBYjE/sxex21SSOqV99OeXURwp9J3TI
         SfZDfhDV+SvnaZdFxWQ+7idmvibc6+ZheTBi2+OUQi9O3Rq/ebIl9bgysYA6EBbpsOgX
         R2qj7Mr1hQkEMqKTeVz1jpHWu1c9jE6NUQ7wxtF/7+GlRZk7HZTFeuyEYeFwyKa+t2B5
         ckWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798089457; x=1798694257;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fWZflkFnwrYDmKpvfkEazhNvmOkahdsc1GBKDY0y6fk=;
        b=y3hdCPOCI7d2zU86sNRL53tXZ6oxcJkOrcHw+9SdkZZx3/v/evPYlSiyrmLcd1zbtk
         Qsj6GEBR4wbmHb8Wx1EqhpRUHCcAZnlYEp/2yeartIMKhDdk+5cf2F0F5Eg0pleadtcN
         davIZXjNUwojypMW3zaOhDudNIJyMgsRDYnI0wQQBqrKQwIOj7s2m+FuIGqpqQauUzRq
         ITL7c7Lc8+cJekCTGUP7rWMhR0nhl1XJ7h0k6d8LogJoYNYB3EKLOangY3jkA6FWoPcZ
         aF6yb9srecVochXGTdhXTpwiIU5puADptOyFhUCYXJUJNgLdz/Up9VRT6yz1wH07VLnd
         U1Hw==
X-Forwarded-Encrypted: i=1; AL+hErFH9zp+Rkwhk3G4zQjZg94xm5k5m5Q32wQkO2Zj6CODx2NCpUeIcKT3xNgRyVFJT8bWFdoHx6T3Tb45sD05bS6d@lists.infradead.org
X-Gm-Message-State: AB4q+uHngOglVM/cKUEGkM0rkIlHrEoQW+NTsMMp8zme3r2nYh59dP4k
	DSCNhI3aFSIH6clE6qKia8BiegtSPOl0FV5tuMb3WYtg53NUHQATaS7n17ymQNrYxwY=
X-Gm-Gg: AZFdTZcbaZPSBWPycga1wYuZf3LubZv1d/lAoap51NH0B7KlbUOKSrYi5RFswx+sZ6r
	ys35UKhlnIeHlNHqbxyPQEFMEi0n/3YZ6e4KYMn0D/k1Fandpammp1hBIz7UpJqJrndhnBXvGzM
	PREHaeOngVW0PnvhA73hT7Fn2+NxquClkZ0O3HwSUoelmOW8UYoIoG10xwZxuRU44/0R3BteHmy
	GPj2jeiZGCuyzXznRadTWkgMhHd3KuN4fHPCIChaijcLAyZK6PdVmHEZIjcbM+MWAXRkmsZ1BSo
	vLohk6yznSE6GlxC1KuJ+wi/nerxpmtZlkn1VoULLRIWR4ioet/ytanyh1xxwugnrZzhHN84AjV
	GRTTghM98GRaGhjvhtxrlvMGUEc2N2Z+i0fleaydEawmymoOi07fALL3eMsPF8e840l+i5iULt4
	WgqvZb6/UKxdoMmNIvAe0weeleZrnWuR3JbKOFydRu8P0TOUNRwujuZJSGEDm0JhJzCWzZK9ghZ
	10iPMJ9SnsRKSxpyDiedwG3uu7yTGT+QBHtFus0z1Q8RlxdVmFeXmICTUaS/SMeGhuptIiTsWPZ
	tElxT+dNKQwbQIUDeqW81K/mehejdwl+Z5hCjDkFmpCIb342wv29tG+LHIAUC4sT3SLyC3/JgMC
	brUY27o5j4e4V2wxQzLsecO0oFwd7Mb2qsmAWEYylSJ5beYwPX0Hu7IgzdePDsrSLloKqH+VHyr
	Jmlkcu6lvx
X-Received: by 2002:a05:7023:c9c8:20b0:1c6:3104:b9df with SMTP id a92af1059eb24-1c9b94db263mr7106341c88.27.1798089456536;
        Wed, 23 Dec 2026 21:17:36 -0800 (PST)
Received: from debian12.localdomain (g153.115-65-212.ppp.wakwak.ne.jp. [115.65.212.153])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb472absm51551461c88.8.2026.12.23.21.17.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 21:17:35 -0800 (PST)
From: Yuichiro Goto <goto@k-tech.co.jp>
To: Mark Brown <broonie@kernel.org>
Cc: Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Christian Gmeiner <christian.gmeiner@gmail.com>,
	linux-spi@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	Yuichiro Goto <goto@k-tech.co.jp>
Subject: [PATCH] spi: imx: Disable interrupts on PIO transfer timeout
Date: Thu, 24 Dec 2026 14:17:18 +0900
Message-Id: <20261224051718.108597-1-goto@k-tech.co.jp>
X-Mailer: git-send-email 2.39.5
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_211738_747919_99856FE2 
X-CRM114-Status: GOOD (  11.65  )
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
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When a PIO transfer times out, spi_imx_pio_transfer() returns with the
controller interrupts still enabled and spi_imx->rx_buf still pointing
to the buffer of the failed transfer. If the transfer had no RX buffer,
this is the dummy_rx buffer, which the SPI core frees once the message
has completed.

If the pending data is shifted out later, e.g. while the next message is
being prepared, the interrupt handler writes the received data to the
freed buffer. This can be reproduced on i.MX6ULL with an SPI_READY
transfer while SPI_RDY is never asserted:

  spidev spi0.0: I/O Error in PIO
  ...
  BUG: KASAN: slab-use-after-free in spi_imx_buf_rx_swap+0x3b8/0x478
  Write of size 1 at addr c71bf100 by task adc-test/140
  Call trace:
   spi_imx_buf_rx_swap from spi_imx_isr+0xac/0x3b4
   spi_imx_isr from __handle_irq_event_percpu+0x154/0x4a4
   ...
   __spi_pump_transfer_message from __spi_sync+0x9f4/0x1090
   __spi_sync from spi_sync+0x114/0x1d0
   spi_sync from spidev_ioctl+0x129c/0x16e8

  Allocated by task 140:
   krealloc_node_align_noprof+0x250/0x33c
   __spi_pump_transfer_message+0xd44/0x1630

  Freed by task 140:
   kfree+0xdc/0x2f8
   __spi_sync+0xae8/0x1090

Disable the interrupts when the transfer times out.

Assisted-by: Claude:claude-opus-5-6
Fixes: ff1ba3dac08e ("spi: imx: wait_for_completion_timeout(..) for PIO transfers")
Cc: stable@vger.kernel.org
Signed-off-by: Yuichiro Goto <goto@k-tech.co.jp>
---
The fix was written by me. Claude was used to analyze the KASAN report,
to review the fix and to write the changelog.

Tested on i.MX6ULL with v7.4 and KASAN enabled. Without this patch the
report shows up right after the first PIO timeout. With it, no report
after more than 400 PIO timeouts.

 drivers/spi/spi-imx.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/spi/spi-imx.c b/drivers/spi/spi-imx.c
index 90d5b635c382..0c2dc05f60bd 100644
--- a/drivers/spi/spi-imx.c
+++ b/drivers/spi/spi-imx.c
@@ -2012,6 +2012,7 @@ static int spi_imx_pio_transfer(struct spi_device *spi,
 						transfer_timeout);
 	if (!time_left) {
 		dev_err(&spi->dev, "I/O Error in PIO\n");
+		spi_imx->devtype_data->intctrl(spi_imx, 0);
 		spi_imx->devtype_data->reset(spi_imx);
 		return -ETIMEDOUT;
 	}
-- 
2.39.5



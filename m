Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E756606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 16:59:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=UOy6/fK2;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e8Eb8s9l
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Bbi4HozOsBQneaaKzlGoHKMGGhWVo+uoAx/MjQES7qM=; b=UOy6/fK2mvvs2Q
	pZkBXKdEDb83SvLhTaiMjbXxNpmglOLNMuF2D+i9fr5SRkgabtAJRpSjj3AxjiXq4+o8swiS47lzk
	kM7E6v494HhzqMYAPsxVA7TPjtVKv2Hzs2wliQ7IYMfvLeYFwg/QfH5bUPf1SFTs0XPlN/dGOiSBt
	eQzr8rTwJL26pMzs/sZuWuS2E7r/qdK5PjEUckZ684TPcpndVTl2/P3eGRpQbedPxBVuiLmaRuuby
	n1HKmMBwcczBaTX/PmFTBK9+78+VNVL1u7PggNf72YWlhRz0nUuT/jkk8UzBLEB97Pg9kECDpQZc2
	dq68JA7cs+pj4KdWLlJg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xac3y-00000006bMm-0ceF;
	Mon, 07 Dec 2026 16:59:42 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xac3w-00000006bLj-2RYj
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 16:59:40 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 49C5B40556;
	Mon,  7 Dec 2026 16:59:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 822A41F00A10;
	Mon,  7 Dec 2026 16:59:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796662780;
	bh=Bbi4HozOsBQneaaKzlGoHKMGGhWVo+uoAx/MjQES7qM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=e8Eb8s9lA2fhIZuU+rtTKAYTVnCKgBsUkhCamBak7ivARqx5EEJAqKhXnjCC45Vtz
	 yhpDTZVyfa2LeVvbyuKGaJiljBICOTMGfUBcy902j6a4MsKCGgpX5T4PLk0AkV7mjI
	 WO5vlnelCAD3Ra1cNWApXh8+ZltRsLv/k3RaENUhvGZIw9ninFCIFZgfcP5k+Zd2cf
	 4kpbo0Mes3/85/JrJmiOb0Co/tL/s42HTyPUl+KgqLiufk4DLyYIlGj02Ld0EkQ3zT
	 9C/cgTS9W1/aoSjvJjN1hdYd9s1ydkkFW1+WI0FSBsIsLjg4Hwk/AHizV5xRFVVhnW
	 5yEh2Y7xvY5og==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Jacky Huang <ychuang3@nuvoton.com>,
	Shan-Chun Hung <schung@nuvoton.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-serial@vger.kernel.org
Cc: stable@vger.kernel.org
Subject: [PATCH 03/10] serial: ma35d1: Hold port lock across IRQ handler and fix sysrq
Date: Mon,  7 Dec 2026 16:58:20 +0000
Message-ID: <20261207165913.619240-4-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
In-Reply-To: <20261207165913.619240-1-lee@kernel.org>
References: <20261207165913.619240-1-lee@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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

ma35d1serial_interrupt() calls receive_chars() and transmit_chars()
without holding up->port.lock, leaving register accesses, TX ring buffer
updates, and RX error handling unsynchronised with concurrent port
callbacks.

Hold uart_port_lock_irqsave() across ma35d1serial_interrupt(), drop the
inner port locking in receive_chars(), and switch from
uart_handle_sysrq_char() to uart_prepare_sysrq_char() paired with
uart_unlock_and_check_sysrq_irqrestore() so sysrq console output does
not deadlock on up->port.lock.

Fixes: 930cbf92db01 ("tty: serial: Add Nuvoton ma35d1 serial driver support")
Closes: https://sashiko.dev/#/bug/linux-2db5033b-fa51-4f7a-8277-003b728abea8
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/tty/serial/ma35d1_serial.c | 19 ++++++++++---------
 1 file changed, 10 insertions(+), 9 deletions(-)

diff --git a/drivers/tty/serial/ma35d1_serial.c b/drivers/tty/serial/ma35d1_serial.c
index 96c3b58d6d0e..b6af75ebe1b5 100644
--- a/drivers/tty/serial/ma35d1_serial.c
+++ b/drivers/tty/serial/ma35d1_serial.c
@@ -266,32 +266,31 @@ static void receive_chars(struct uart_ma35d1_port *up)
 		}
 
 		ch = serial_in(up, MA35_RBR_REG);
-		if (uart_handle_sysrq_char(&up->port, ch))
-			continue;
-
-		uart_port_lock(&up->port);
-		uart_insert_char(&up->port, fsr, MA35_FSR_RX_OVER_IF, ch, flag);
-		uart_port_unlock(&up->port);
+		if (!uart_prepare_sysrq_char(&up->port, ch))
+			uart_insert_char(&up->port, fsr, MA35_FSR_RX_OVER_IF, ch, flag);
 
 		fsr = serial_in(up, MA35_FSR_REG);
 	} while (!(fsr & MA35_FSR_RX_EMPTY) && (max_count-- > 0));
 
-	uart_port_lock(&up->port);
 	tty_flip_buffer_push(&up->port.state->port);
-	uart_port_unlock(&up->port);
 }
 
 static irqreturn_t ma35d1serial_interrupt(int irq, void *dev_id)
 {
 	struct uart_port *port = dev_id;
 	struct uart_ma35d1_port *up = to_ma35d1_uart_port(port);
+	unsigned long flags;
 	u32 isr, fsr;
 
+	uart_port_lock_irqsave(&up->port, &flags);
+
 	isr = serial_in(up, MA35_ISR_REG);
 	fsr = serial_in(up, MA35_FSR_REG);
 
-	if (!(isr & MA35_ISR_IF_CHECK))
+	if (!(isr & MA35_ISR_IF_CHECK)) {
+		uart_port_unlock_irqrestore(&up->port, flags);
 		return IRQ_NONE;
+	}
 
 	if (isr & (MA35_ISR_RDA_IF | MA35_ISR_RXTO_IF))
 		receive_chars(up);
@@ -300,6 +299,8 @@ static irqreturn_t ma35d1serial_interrupt(int irq, void *dev_id)
 	if (fsr & MA35_FSR_TX_OVER_IF)
 		serial_out(up, MA35_FSR_REG, MA35_FSR_TX_OVER_IF);
 
+	uart_unlock_and_check_sysrq_irqrestore(&up->port, flags);
+
 	return IRQ_HANDLED;
 }
 
-- 
2.56.1.915.g69d5ec7298-goog



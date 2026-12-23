Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE78F606A682
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 03:40:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=z1g/nE/2;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=RsfJ8axv;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C8kY5ZNG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=KqMEpiX6AgkWdva+CW8Tazw72tU72BsDI4tM1nDLCNE=; b=z1g/nE/2OOakd/
	V2y6SySuvxJSyDSYHdPcf2h9b1YC0TuQIbMq9UazFRaYH6VmuD7OcjghMY+lsp3FdJTY7rYkW0usR
	T5jnctD7J391TVxQUNJyFrfYUedFleMCaDpjhURWFRc8H/BXy7xC2R0DF4rWy5GHV96wXxfgNLajQ
	DLi6ddmHHh/qQLNAz4O1luJIYzduE5/+0LkFeCGD1kcFBX9MTXh/WK4oXfLXyv+rOkyzawY1NVUuP
	V8sbqIdlKuMBYUIfEfBmyCZFdpyqfPoFpdcFAbVrMGMbO267bGU1Eob//uMBRDWM9DRy6dZcdY7xl
	KTLXYfn1KT77YImEWOPA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgDCv-0000000CAsv-2ofY;
	Wed, 23 Dec 2026 03:40:05 +0000
Received: from casper.infradead.org ([2001:8b0:10b:1236::1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgD5l-0000000C6Sn-3IbD
	for linux-arm-kernel@bombadil.infradead.org;
	Wed, 23 Dec 2026 03:32:43 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=Cc:To:In-Reply-To:References:Message-Id
	:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:From:Sender
	:Reply-To:Content-ID:Content-Description;
	bh=KqMEpiX6AgkWdva+CW8Tazw72tU72BsDI4tM1nDLCNE=; b=RsfJ8axvrLUSfKHLy3aAZ2h1oG
	CY3J3l4W32ldTpNp8MZTYB7MthSYob4KG0QT8B4QJsR9Uy+PzUG9N9m3wVyu8dWerel1pmwrbuco8
	FIACeHjLOwNvslV7kZk/QHgkeik1Qqr0dKZnn/xmmb3etzzOrRrJG7jNh/rKgVVi6FhF0VJONrDrX
	evtfiwQXBbog28hkpaZ/XA0wiNYFIDs7AGrqw6K8HaiyKZwasGyyT8NsbD4LLMncodnYp8WPW5R5Z
	CrVMazEVd58HUdP9GJEXlziNhvSBy01AJuKM/Trxvri5XjkdTcHxlkKTe0wNpXnFkbEI9dcLRdZub
	uNLmehxQ==;
Received: from mail-ot1-x334.google.com ([2607:f8b0:4864:20::334])
	by casper.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgD5g-000000073FR-0czX
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 03:32:39 +0000
Received: by mail-ot1-x334.google.com with SMTP id 46e09a7af769-866709790c8so783689a34.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 19:32:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797996754; x=1798601554; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KqMEpiX6AgkWdva+CW8Tazw72tU72BsDI4tM1nDLCNE=;
        b=C8kY5ZNGaQqOH8vxan6sv19d7L41iUKwzj7KOI2LZNPFWfVXYnE/h9Cng7RaZSXU57
         dTtcQBvfHvHmEP8pt2D93gY7ViqGCpLBMIoLr1hOzSenUREmuCtVg/9FYPUf8pv/R72v
         0XtUkVHkeqH9Wb9Mm83SZAeUviPrG6cuv9cFKPHasfdOM72Quz9A6LcCftYFs6qVJkxO
         Ixv4d7fOncARoRFgQu8GLttmqe2Cs8ihO9qsCceX80c3YHt8tit/l5sxVKyTp0dlbH5i
         CxlLIQe2XpdBmsEwtdzn2F9igjHtdgNhi7y13kWJ3Ph53ndE894rWGDGSv4GSxxN/cZI
         KFjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797996754; x=1798601554;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KqMEpiX6AgkWdva+CW8Tazw72tU72BsDI4tM1nDLCNE=;
        b=Hl+Fsm6OyeUQv+4vEuUh1K1RNYFhUVSb+O6KTPJ8EyIcRSo5tE5KUxUawpIFFVM8+n
         FjOcN1qR879p0nrLjoDpJptbubdfrxBRdV4dam1qYlLgxv+wMoavYqNj+9YPyoo3C7Qu
         zoele1o7EncBJ3KsS6k9PHZPPpGDXyanvDKCTHEpCGOffnsHaz0MQ5XGnOvv+wbks84r
         TdB7Ppwo/aNBjYHOStQLj6wjylMnThck8RKS7uqqaSMes8vQ63ii9qDMUb6CtF+Oa2/n
         XiELxbiGs2Ham1UymOyP5mm4T2qoi8sNm1zPndp0kTUrB7s58tXdUuFdByunzztk7mj1
         Q7AQ==
X-Forwarded-Encrypted: i=1; AL+hErGzJrgBwrt309qJSB6x2dO60RoW8s/AFOWZ92w7CReL3eA1L007KzKhgEMFT5YK7iCzsaSaorT+RducHHT2Jdoj@lists.infradead.org
X-Gm-Message-State: AB4q+uElsJQaCNLZo/fuQUREzg2opJLwarbiGxJZgLbcMM4uGUX7TAUc
	snEfPUzhrW4M6FGexrxpxzT6PmnGL64yLl7CFvw146W4uPvdBzYA/jhI
X-Gm-Gg: AZFdTZfJZnGgI0+E1NISKin6xiU7ip6lJl8j3Ss70sDgtMsjwHvUy6XUW7szdpDz8/2
	O5Bbh8T3/l5SumAbqOCVXQ1djmubUOdrjh35eGNhFt0QQQFV/pNa47/y+DUGoLntKdJG80CvquT
	rrrCkxgIMGf1hYVvTyEHT91BfavuL3zNp2qLKcYD0c6eyPzXuv6g5nqTpWkz5n4+gx8guQQu/So
	Ic3w8lrXSWGaFVYwJX0r+YTexwMjOI7JCI8q/CNiUPccCrFiuE0OJ3mJfnczlyovPa7uZusyFtP
	xdxFVHoTqIOim0k3N9WYgvhRcJ5vmBAcg+s960jD4XHEyGJw64bJ5oSbMLWPRRDd7r5GrqMGFL3
	/c+GcVf5KLNrD9R3sKCKu9lVqvyWI9GZxFr5JhsgyTyLra+9Ocf6T0jjewpsbLhFcdj4JthQjaO
	wdszRbfKNzGaTlmupDQRCIXoSFYercJ6hGViipQqQX65hGDZejbT7JSKHIDdceC05qireRTEEYL
	BDUhNjbQl0I6f3Iota0LxsAK7ulVAHMUqt8/NjVx7iWjw7yl3LC8gEXvPhCJGUiF+TGx1v3dImI
	4DONe5USVMyOqxIADSlQ1iC7NqTCDnqZ0kwL7iQHwsLykkR+kF1OG8OEKr0NwZw9oU0+hNAq26w
	VRRHYOJ5MvB4HJA5UkFT4myE/jpgvmBehkkgY9817fmt3LSTyXX1hEeRy+5w1SMw633AWQponZ/
	+boTZMVoE3o/XBHxtpB0pZ6jpyhaIpYSmsZbKV8XiSY3ZuiURPAj7lRCqv8/e2ydQ/DPsBz+hSN
	b+8
X-Received: by 2002:a05:6830:a213:10b0:866:70d1:b937 with SMTP id 46e09a7af769-8668407a074mr2424827a34.31.1797996753868;
        Tue, 22 Dec 2026 19:32:33 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8664d1ab624sm12978470a34.4.2026.12.22.19.32.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 19:32:33 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 22 Dec 2026 20:32:05 -0700
Subject: [PATCH v19 23/26] serial: 8250_mtk: compact retained TX FIFO bytes
 on startup
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261222-submit-serial-8250-dma-cancel-v1-v19-23-40097e38d7bc@gmail.com>
References: <20261222-submit-serial-8250-dma-cancel-v1-v19-0-40097e38d7bc@gmail.com>
In-Reply-To: <20261222-submit-serial-8250-dma-cancel-v1-v19-0-40097e38d7bc@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>
Cc: linux-serial@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org
X-Mailer: b4 0.17-dev
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_033236_188284_AD88CF7F 
X-CRM114-Status: GOOD (  14.95  )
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

mtk8250_startup() resets xmit_fifo unconditionally so APDMA sees
offset zero as the first TX address. On resume or in-place restart
that silently discards unsent bytes retained in xmit_fifo and races
with concurrent writers if done without port.lock.

Take port.lock in mtk8250_startup() and compact any retained TX bytes
to offset zero in place (using memmove() when contiguous or three
reversals when wrapped) via public kfifo helpers while resetting empty
FIFOs to offset zero.

Fixes: 85b5c1dd0456 ("serial: 8250-mtk: add uart DMA support")
Cc: Matthias Brugger <matthias.bgg@gmail.com>
Cc: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: linux-arm-kernel@lists.infradead.org
Cc: linux-mediatek@lists.infradead.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_mtk.c | 39 ++++++++++++++++++++++++++++++++++----
 1 file changed, 35 insertions(+), 4 deletions(-)

diff --git a/drivers/tty/serial/8250/8250_mtk.c b/drivers/tty/serial/8250/8250_mtk.c
index 83dc1db1b602..3997af4eecfd 100644
--- a/drivers/tty/serial/8250/8250_mtk.c
+++ b/drivers/tty/serial/8250/8250_mtk.c
@@ -295,6 +295,12 @@ static void mtk8250_dma_enable(struct uart_8250_port *up)
 	data->retry_armed = false;
 	data->retry_ms = 0;
 }
+
+static void mtk8250_reverse(u8 *buf, unsigned int start, unsigned int end)
+{
+	for (; start < end; start++, end--)
+		swap(buf[start], buf[end]);
+}
 #endif
 
 static int mtk8250_startup(struct uart_port *port)
@@ -308,10 +314,35 @@ static int mtk8250_startup(struct uart_port *port)
 		up->dma = NULL;
 
 	if (up->dma) {
-		up->dma->rx_ring = false;
-		up->dma->rx_ier_mask = 0;
-		data->rx_status = DMA_RX_START;
-		kfifo_reset(&port->state->port.xmit_fifo);
+		struct tty_port *tport = &port->state->port;
+
+		scoped_guard(uart_port_lock_irqsave, port) {
+			unsigned int count = kfifo_len(&tport->xmit_fifo);
+			unsigned int off = 0;
+			unsigned int linear = count ?
+				kfifo_out_linear(&tport->xmit_fifo, &off, count) : 0;
+
+			up->dma->rx_ring = false;
+			up->dma->rx_ier_mask = 0;
+			data->rx_status = DMA_RX_START;
+			/* APDMA anchors VFF_ADDR at the first TX address; start at offset 0. */
+			if (!count) {
+				kfifo_reset(&tport->xmit_fifo);
+			} else if (off) {
+				unsigned int size = kfifo_size(&tport->xmit_fifo);
+				u8 *buf = tport->xmit_buf;
+
+				if (linear == count) {
+					memmove(buf, buf + off, count);
+				} else {
+					mtk8250_reverse(buf, 0, off - 1);
+					mtk8250_reverse(buf, off, size - 1);
+					mtk8250_reverse(buf, 0, size - 1);
+				}
+				kfifo_reset(&tport->xmit_fifo);
+				kfifo_dma_in_finish(&tport->xmit_fifo, count);
+			}
+		}
 	}
 #endif
 	memset(&port->icount, 0, sizeof(port->icount));

-- 
2.53.0



Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FD6A606EB0B
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 18:13:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=pzHbiqFC;
	dkim=pass (1024-bit key) header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b=aeDrZ7pv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=Xu5bgbFJwxKjQ2bZlB4cDSnfoek6kMq4P+B66gc6KxA=; b=pzHbiqFCT14dHsoank7iAc8OHC
	LnI20/xoSGQ+1Uz7WUcTHVW8pmchHuyjeFeTtIPxn5F3F/ha7tCOP5acWc9rQayksfhFlShAJ0b1T
	5cOol+AsY48CA0OcBKk2H9Pcb3BIdDIn0qg/ekyKkN+JtLXM7BJnO16/4HgJFtxNMetS/TQ0fTFnV
	t7K8dZ5v7Z+RnBHEcJe3fp1JuZ/Cs+2/ge2D62t/FSdDxewRLs/QHr98xOmYnADN+4vuehQtfcHb2
	Y8fNIHRuAomvauHtC0p5Z55PexnRYmri/K06GrGoDMk77qDLoGOTHKtttq3G+ZkF9G8lfOya1msAS
	bFvxbVKA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfhsq-00000008uiS-28ZY;
	Mon, 21 Dec 2026 18:13:16 +0000
Received: from azure-sdnproxy.icoremail.net ([52.187.6.220])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfhsm-00000008uhT-3AUT
	for linux-arm-kernel@lists.infradead.org;
	Mon, 21 Dec 2026 18:13:15 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=whu.edu.cn; s=dkim; h=Received:Received:From:To:Cc:Subject:
	Date:Message-ID:Content-Type:Content-Transfer-Encoding:
	MIME-Version; bh=Xu5bgbFJwxKjQ2bZlB4cDSnfoek6kMq4P+B66gc6KxA=;
	b=aeDrZ7pvhCAE4VdAOFbGft3ECaWskivCj1vq+9cLew5lV/rBw7ePi9j/+Hj/if
	tQyTtT5OKO1qzEt5AVqSiCbTjtZ+iVaIxIT8kLrFmKTuASC5Fzsuo0Mb6pm0E3ws
	j5HXuXE6xGqLfL6nz96EZQAip6OjJ3imt3YI6AALv1TQo=
Received: from whu.edu.cn (unknown [10.1.14.9])
	by app1 (Coremail) with UTF8SMTP id Bg4BCgAnGSEvbClr2BW_AA--.64502S2;
	Tue, 22 Dec 2026 02:13:03 +0800 (CST)
Received: from [127.0.0.1] (unknown [111.183.82.25])
	by mtasvr (Coremail) with SMTP id _____wBXQuorbClrV4MyAQ--.49238S2;
	Tue, 22 Dec 2026 02:13:01 +0800 (CST)
From: Keqin Zhang <2024302183046@whu.edu.cn>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Jiri Slaby <jirislaby@kernel.org>,
 Maxime Coquelin <mcoquelin.stm32@gmail.com>,
 Alexandre Torgue <alexandre.torgue@foss.st.com>
Cc: linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org,
 linux-stm32@st-md-mailman.stormreply.com,
 linux-arm-kernel@lists.infradead.org
Subject: [PATCH] serial: stm32: use async DMA termination in rx_dma_start_or_resume()
Date: Tue, 22 Dec 2026 02:13:00 +0800
Message-ID: <179787678030.243262.12253524350443819310@whu.edu.cn>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CM-TRANSID: Bg4BCgAnGSEvbClr2BW_AA--.64502S2
Authentication-Results: app1; spf=neutral smtp.mail=2024302183046@whu.
	edu.cn;
X-Coremail-Antispam: 1UD129KBjvJXoW7ury3Wry8XrW8Ww4kWr1rZwb_yoW8ury5pa
	1xtwnIya10vayrCw1DCF4jvFWv93yrJr9rW3yDXasa9F1YqF10ka45t3Z0vr4UAwn7t3s2
	vr4qyrWrCrnFkFJanT9S1TB71UUUUjUqnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUU92b7Iv0xC_KF4lb4IE77IF4wAFc2x0x2IEx4CE42xK8VAvwI8I
	cIk0rVWrJVCq3wA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK021l84ACjcxK6xIIjx
	v20xvE14v26r1I6r4UM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26r4j6F4UM28EF7xvwVC2
	z280aVAFwI0_Gr1j6F4UJwA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_Gr1j6F4UJwAaw2AFwI
	0_Jrv_JF1lnxkEFVAIw20F6cxK64vIFxWle2I262IYc4CY6c8Ij28IcVAaY2xG8wAqjxCE
	c2xF0cIa020Ex4CE44I27wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E74AGY7Cv6cx26r
	4xMcvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvEwIxGrwCY02Avz4vE-syl42xK82IYc2Ij
	64vIr41l42xK82IY6x8ErcxFaVAv8VW8CwCFx2IqxVCFs4IE7xkEbVWUJVW8JwCFI7km07
	C267AKxVWUXVWUAwC20s026c02F40E14v26r1j6r18MI8I3I0E7480Y4vE14v26r106r1r
	MI8E67AF67kF1VAFwI0_Jw0_GFylIxkGc2Ij64vIr41lIxAIcVC0I7IYx2IY67AKxVWUJV
	WUCwCI42IY6xIIjxv20xvEc7CjxVAFwI0_Jr0_Gr1lIxAIcVCF04k26cxKx2IYs7xG6r1j
	6r1xMIIF0xvEx4A2jsIE14v26r4j6F4UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Gr0_Gr1UYx
	BIdaVFxhVjvjDU0xZFpf9x07Ur73kUUUUU=
X-CM-SenderInfo: qsqskjqqsrmjqquwq4lkxovvfxof0/1tbiAgYICGspRzUDxwAAsw
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_101313_128164_C55E1483 
X-CRM114-Status: GOOD (  12.40  )
X-Spam-Score: -2.8 (--)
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FROM_LOCAL_DIGITS,
	FROM_LOCAL_HEX,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

stm32_usart_unthrottle() acquires port->lock via uart_port_lock_irqsave()
and calls stm32_usart_rx_dma_start_or_resume(). On dmaengine_submit()
error, stm32_usart_rx_dma_start_or_resume() calls
dmaengine_terminate_sync(), which may sleep and waits for any running
DMA completion callback to finish.

If stm32_usart_rx_dma_complete() is executing concurrently, it attempts
to acquire port->lock via uart_port_lock_irqsave(), causing both a
deadlock on port->lock and sleeping in atomic context.

Use stm32_usart_rx_dma_terminate(), which calls
dmaengine_terminate_async() and clears rx_dma_busy, matching the error
handling already used earlier in stm32_usart_rx_dma_start_or_resume()
and in stm32_usart_transmit_chars_dma().

Fixes: a01ae50d7eae ("serial: stm32: replace access to DMAR bit by dmaengine_pause/resume")
Cc: stable@vger.kernel.org
Signed-off-by: Keqin Zhang <2024302183046@whu.edu.cn>
---
Hi maintainers,

I noticed this potential deadlock while reviewing the code paths on
v7.4-rc4 and would appreciate your review on this minimal fix.  Please
let me know if you prefer a different locking order or any adjustments
to the commit message or Fixes tag.

Thank you very much for your time and review.

Best regards,
Keqin Zhang

 drivers/tty/serial/stm32-usart.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/drivers/tty/serial/stm32-usart.c b/drivers/tty/serial/stm32-usart.c
index ad06b760cfca..70f45eac2bd5 100644
--- a/drivers/tty/serial/stm32-usart.c
+++ b/drivers/tty/serial/stm32-usart.c
@@ -591,8 +591,7 @@ static int stm32_usart_rx_dma_start_or_resume(struct uart_port *port)
 	/* Push current DMA transaction in the pending queue */
 	ret = dma_submit_error(dmaengine_submit(desc));
 	if (ret) {
-		dmaengine_terminate_sync(stm32_port->rx_ch);
-		stm32_port->rx_dma_busy = false;
+		stm32_usart_rx_dma_terminate(stm32_port);
 		return ret;
 	}
 

base-commit: 7cd8495c0f16275c4f9abe1cef09a7b5fcd6d046
-- 
2.43.0



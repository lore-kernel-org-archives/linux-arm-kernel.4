Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39174606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 07:24:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=P2aSuO2q
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=aT93svAQyA3yO9gGdUIh5z4SgkEX/pst+TeAQkw+/fA=; b=P2aSuO2qWQkqQs8Ixay2N9tiVR
	paxsEP4GiU34jcyY+C7f85fXKSUu8vKslPYrwvDeZozGa4s0NGtPhvt2B9dwjcDfWP9R2sZ+zhaQq
	VKKELobJyqWO90QsTyeApAsP1JyQM4dZG05b/shCdsAoAqDIIvdK4zVaXtNxzdGWHZmj78kQ2a7pS
	fx6crbTR9fdED5Myb4gQC3P4oel+Kg0mBOdknDApjeH9veGkJBIjJBFxlwyy3IrToUpy7HNa3Uw0I
	ZlrLYHGirPnS5Krj6hVfYS4T7ilDbbszhPxgUqPJKtF6iwfqsuxOxp+N0w64kxkaENCf9YHlPi4Cf
	Z1/yEJEg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfXkr-00000007KrA-35uh;
	Mon, 21 Dec 2026 07:24:21 +0000
Received: from azure-sdnproxy.icoremail.net ([13.76.78.106])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfXkm-00000007Kqh-0JVR
	for linux-arm-kernel@lists.infradead.org;
	Mon, 21 Dec 2026 07:24:20 +0000
Received: from hust.edu.cn (unknown [172.16.0.50])
	by app1 (Coremail) with UTF8SMTP id IAEQrMCGbUcX1Chr0HEzAA--.5073S2;
	Mon, 21 Dec 2026 15:24:07 +0800 (CST)
Received: from hust.edu.cn (unknown [10.12.191.55])
	by gateway (Coremail) with SMTP id _____wAn01QW1ChrgMYUAA--.4263S2;
	Mon, 21 Dec 2026 15:24:06 +0800 (CST)
From: Lei Guo <M202572300@hust.edu.cn>
To: Herbert Xu <herbert@gondor.apana.org.au>,
	"David S . Miller" <davem@davemloft.net>
Cc: Nicolas Ferre <nicolas.ferre@microchip.com>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Claudiu Beznea <claudiu.beznea@tuxon.dev>,
	Cyrille Pitchen <cyrille.pitchen@atmel.com>,
	Karl Mehltretter <kmehltretter@gmail.com>,
	linux-crypto@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	Lei Guo <M202572300@hust.edu.cn>
Subject: [PATCH] crypto: atmel-sha - clear SHA_FLAGS_BUSY after completing request
Date: Mon, 21 Dec 2026 15:24:05 +0800
Message-ID: <20261221072405.2210965-1-M202572300@hust.edu.cn>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: IAEQrMCGbUcX1Chr0HEzAA--.5073S2
Authentication-Results: app1; spf=neutral smtp.mail=m202572300@hust.ed
	u.cn;
X-Coremail-Antispam: 1UD129KBjvJXoW3WrWxAr1xXF4UGF4rCryxuFg_yoW7Xw17pF
	WftrZFyrs5XF4vqrs7JFW8ZFy3X3ykAFy3Ar4ft393Z3s8Ar18trWSyryfXFWDZas2yF9x
	KF4UJr4UWF1rKrDanT9S1TB71UUUUjJqnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUQKb7Iv0xC_Kw4lb4IE77IF4wAFc2x0x2IEx4CE42xK8VAvwI8I
	cIk0rVWrJVCq3wA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK021l84ACjcxK6xIIjx
	v20xvE14v26w1j6s0DM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26r4UJVWxJr1l84ACjcxK
	6I8E87Iv67AKxVW0oVCq3wA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_GcCE3s1ln4kS14v26r
	126r1DM2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq07x20xvEncxIr21l57IF6xkI
	12xvs2x26I8E6xACxx1l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj64x0Y40En7xvr7AKxV
	WxJVW8Jr1lYx0E74AGY7Cv6cx26r4fZr1UJr1lYx0Ec7CjxVAajcxG14v26F4j6r4UJwAm
	72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vIr41lc7CjxVAaw2AFwI0_JF0_Jw1lc2
	xSY4AK6svPMxAIw28IcxkI7VAKI48JMxAIw28IcVCjz48v1sIEY20_GFW3Jr1UJwCFx2Iq
	xVCFs4IE7xkEbVWUJVW8JwCFI7km07C267AKxVWUAVWUtwC20s026c02F40E14v26r1j6r
	18MI8I3I0E7480Y4vE14v26r106r1rMI8E67AF67kF1VAFwI0_Jw0_GFylIxkGc2Ij64vI
	r41lIxAIcVC0I7IYx2IY67AKxVWUCVW8JwCI42IY6xIIjxv20xvEc7CjxVAFwI0_Jr0_Gr
	1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE14v26r1j6r4UMIIF0xvE
	x4A2jsIEc7CjxVAFwI0_Jr0_GrUvcSsGvfC2KfnxnUUI43ZEXa7IU57wIPUUUUU==
X-CM-SenderInfo: rpsqjkaxstiio6kx23oohg3hdfq/
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_232416_300018_5F85498F 
X-CRM114-Status: GOOD (  10.97  )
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
X-Spam-Status: No, score=-18.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

atmel_sha_complete() clears SHA_FLAGS_BUSY and calls clk_disable()
without holding dd->lock, and only afterwards reads dd->is_async and
dd->force_complete to decide whether to invoke ahash_request_complete().

As soon as SHA_FLAGS_BUSY is cleared, another CPU running
atmel_sha_handle_queue() can acquire dd->lock, observe the device idle,
dequeue the next queued request, re-enable dd->iclk, and overwrite
dd->is_async = true (and reset dd->force_complete = false) before the
completing CPU reads them:

  CPU 0 (synchronous completion)       CPU 1 (queued request)
  ------------------------------       ----------------------
  atmel_sha_authenc_final_done()
    dd->force_complete = false;
    atmel_sha_complete(dd, 0)
      dd->flags &= ~(SHA_FLAGS_BUSY | ...);
      clk_disable(dd->iclk);
                                       atmel_sha_handle_queue()
                                         spin_lock_irqsave(&dd->lock)
                                         /* sees SHA_FLAGS_BUSY == 0 */
                                         crypto_dequeue_request()
                                         dd->flags |= SHA_FLAGS_BUSY
                                         spin_unlock_irqrestore(&dd->lock)
                                         dd->is_async = true;
      if (dd->is_async || ...)         /* now unexpectedly true */
        ahash_request_complete()
          -> atmel_sha_authenc_complete()
          -> atmel_aes_authenc_final() /* frees req, disables AES clk */
    cb(aes_dev, 0, false)
      -> atmel_aes_authenc_final()     /* second call on freed req */

On the synchronous path added by commit ccbd95b3efbc ("crypto: atmel -
handle authenc requests without plaintext"), this causes a double call
to atmel_aes_authenc_final(), leading to a slab-use-after-free, an
unbalanced clk_disable() warning, and a NULL pointer dereference in
esp6_input_done2():

  BUG: KASAN: slab-use-after-free in atmel_aes_authenc_final+0xa9a/0xd20
  Read of size 8 at addr ffff88810844c080 by task case_11190_poc/75
  CPU: 0 UID: 0 PID: 75 Comm: case_11190_poc Not tainted 7.4.0-rc5+ #1
  Call Trace:
   <IRQ>
   atmel_aes_authenc_final (drivers/crypto/atmel-aes.c:1877)
   ? atmel_sha_authenc_final_done (drivers/crypto/atmel-sha.c:2404)
   atmel_aes_authenc_transfer (drivers/crypto/atmel-aes.c:1830)
   atmel_sha_handle_queue (drivers/crypto/atmel-sha.c:1088)
   atmel_aes_handle_queue (drivers/crypto/atmel-aes.c:929)
   esp6_input (net/ipv6/esp6.c:976)

  Freed by task 75:
   esp6_input_done2 (net/ipv6/esp6.c:761)
   esp_input_done (net/ipv6/esp6.c:857)
   atmel_aes_authenc_final (drivers/crypto/atmel-aes.c:1898)
   atmel_sha_authenc_final_done (drivers/crypto/atmel-sha.c:2404)
   atmel_aes_authenc_transfer (drivers/crypto/atmel-aes.c:1830)
   atmel_sha_handle_queue (drivers/crypto/atmel-sha.c:1088)
   atmel_aes_handle_queue (drivers/crypto/atmel-aes.c:929)
   esp6_input (net/ipv6/esp6.c:976)

The same race also affects atmel_sha_authenc_abort(), which clears
dd->is_async and dd->force_complete to suppress the callback before
calling atmel_sha_complete(), and atmel_sha_authenc_complete(), which
reads authctx->base.dd->is_async inside ahash_request_complete().

Fix this by keeping SHA_FLAGS_BUSY set across clk_disable() and
ahash_request_complete(), and then clearing SHA_FLAGS_BUSY and the other
per-request flags under dd->lock before scheduling queue_task.  No
caller of atmel_sha_complete() holds dd->lock, and dd->lock is not held
during ahash_request_complete(), so synchronous re-submission from the
completion callback simply queues the request and lets queue_task drain
it without deadlocking.

Verified on 7.4.0-rc5+ with KASAN: the unpatched kernel reproduces the
use-after-free, clk warning, and esp6_input_done2() panic under
concurrent authenc and hmac(sha256) traffic; with this fix, extended
stress runs complete with zero errors and drivers/crypto/atmel-sha.o
builds cleanly with W=1.

Fixes: a29af939b24d ("crypto: atmel-sha - update request queue management to make it more generic")
Cc: stable@vger.kernel.org
Signed-off-by: Lei Guo <M202572300@hust.edu.cn>
---
 drivers/crypto/atmel-sha.c | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/drivers/crypto/atmel-sha.c b/drivers/crypto/atmel-sha.c
index d0216e3c5c76c..8bd3b5026c43b 100644
--- a/drivers/crypto/atmel-sha.c
+++ b/drivers/crypto/atmel-sha.c
@@ -283,16 +283,19 @@ static inline void atmel_sha_write(struct atmel_sha_dev *dd,
 static inline int atmel_sha_complete(struct atmel_sha_dev *dd, int err)
 {
 	struct ahash_request *req = dd->req;
-
-	dd->flags &= ~(SHA_FLAGS_BUSY | SHA_FLAGS_FINAL | SHA_FLAGS_CPU |
-		       SHA_FLAGS_DMA_READY | SHA_FLAGS_OUTPUT_READY |
-		       SHA_FLAGS_DUMP_REG);
+	unsigned long flags;
 
 	clk_disable(dd->iclk);
 
 	if ((dd->is_async || dd->force_complete) && req->base.complete)
 		ahash_request_complete(req, err);
 
+	spin_lock_irqsave(&dd->lock, flags);
+	dd->flags &= ~(SHA_FLAGS_BUSY | SHA_FLAGS_FINAL | SHA_FLAGS_CPU |
+		       SHA_FLAGS_DMA_READY | SHA_FLAGS_OUTPUT_READY |
+		       SHA_FLAGS_DUMP_REG);
+	spin_unlock_irqrestore(&dd->lock, flags);
+
 	/* handle new request */
 	tasklet_schedule(&dd->queue_task);
 

base-commit: d06ce6f1eb5eeffd4ebcfde345dc34a98131d106
-- 
2.43.0



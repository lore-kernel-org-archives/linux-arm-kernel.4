Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB288606A6AE
	for <linux-arm-kernel@archiver.kernel.org>; Sat,  2 Jan 2027 18:17:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=CN8VudvS;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yvfC3hsC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=4to5WHdxJ8KUefh1sNQoRqA0FvtAYyRW+ciHxNB3fw0=; b=CN8VudvSbqm/7s
	eRE2C8WatmvT7JLlE7IA0RvfubuT7rVIG/dPa4bjU1Ub1BJsp7jex6Fn8C0dVmQQPJGTOApug2KDC
	zjh4fHf/nLrZ9FE+M/ApjLj8Nn/TuNpix8hZK2z4Uajqa7IruBncnFpWswpc1PV15m9P5edR+6vMg
	eYyDm/10piBJS7fzC4hd+WYPZfCGYdAncrQUXtQoWusO1BtacLEZv+eG6QiLPzx6TwcyXXEp5lkOL
	zssTNo4fxUkGaeoMkTMsy9/Qo2sjxQjTDbl+BCG7q+6Y3RHtq3GZRGHvfsQEf7j7rE/xJR33c2z2p
	Bo5TuVq+8OFS2s91CK4w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xk3f8-00000002mLZ-2p5r;
	Sat, 02 Jan 2027 18:17:06 +0000
Received: from mail-ot1-x329.google.com ([2607:f8b0:4864:20::329])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xk3f6-00000002mKZ-0eZu
	for linux-arm-kernel@lists.infradead.org;
	Sat, 02 Jan 2027 18:17:05 +0000
Received: by mail-ot1-x329.google.com with SMTP id 46e09a7af769-8665653f0b6so6830940a34.1
        for <linux-arm-kernel@lists.infradead.org>; Sat, 02 Jan 2027 10:17:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798913823; x=1799518623; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4to5WHdxJ8KUefh1sNQoRqA0FvtAYyRW+ciHxNB3fw0=;
        b=yvfC3hsCAV/EIpUPs/aXF/j4z4d0eDd3EsU0IdOOZtXwZ8qfit/YF12/GgD+/bgKdz
         9+sHJ5fgrX198cvEZEdW1YiJZtEGFMPVE6t8/I4sqJtIWixK1atNwl58mFP4xFIzzNND
         nrxa3uUJcRVXM6sZ+ng7ucM3ACNvir7YumYgCk9ftwJusJfgDiLOcDyHbSazwxBjb5bh
         vO2zy983tfM2iisfA1k0/MAyPnYGNPcsO5Rt7RfLjhI+sMM1glAwP7IOleP9yI4O4ta6
         Y3RGm7ivQNmFNrJ8CWLCHjEVHDqUIrK0x9HOVup74N1yMVeiG3/12MuDTXcWsoLFenbu
         y7uQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798913823; x=1799518623;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4to5WHdxJ8KUefh1sNQoRqA0FvtAYyRW+ciHxNB3fw0=;
        b=PPNKE9wxNnzfv614HR1NwldtmiTzYh2x8zdGRFv59YqxOzmAuep1yRwZxu2uf40kjM
         V/AV6ywds9WZ87UBrrbLyqpN0Z4pfaG50ywMVF3yg7NjWyZa8zXvn6oofTEXviFF9/Sc
         FMV52H6h8gOsQCnqXDvMQBDf0336ODvoBpNskpZKZkWrs8tPp9kAN3yfp2Axh+1Pr3cu
         SZXerstXhxgJgD8F7oReESeOhrrXbbSfp6sXR8SS21ZtB/vZITln5C8d8WJbLxPuKuGo
         LBYnopGHs7HRojHJKIpl3uDyEp0nZmv5g26gvbclLj5EjErwaBaSvrt/ea6DypfXT7LB
         WFCw==
X-Forwarded-Encrypted: i=1; AL+hErFitXF257OfUzzPmp9O4vNaiAO3MFOd8z3gqSmFMVm8Z5xy/ggwVEVbZwPHUW+iAr9MI/jpENwizIrnGoNCzRvC@lists.infradead.org
X-Gm-Message-State: AB4q+uFecd3Oluv/ppvJ4oJG3HeA/YaVWHG8VvdfdeyFJBvXQ6f06auG
	p1+A3zNDbqpA8HsXD7X9bsCOKMOuEtRRA1qQcj62ZmM3hdONoJxiMJVg
X-Gm-Gg: AZFdTZeJGaepeuxCbZFkgcilgt7UXir1HfRhE2z2I3HrE0erLrEjydq9tdzO1s41mcH
	9NPJUgs+OWVNw5Bjeu7Ji2Z826R8ptpWgxWc2m3LRxPCK2oD6yq5S9FdyybeqE9dC/qJYAdddat
	xJ2Y5ARPc9O0C6ty37PUFDMMKpkjjPhhY7v22hEycDN4swOq+G46oFjsv4wPP3q3iek3fIh3r6b
	Cpz1dKRlFUD2N1LH388qN7iCNCDIGMTb4ElV4MLMXtFfQtZebYWAhFbyLFKmB9gDD15yc9uZCQk
	KeVl1Nq9pH+BVO0QVenQl2cnI41MQ2w0o9771wC21rFPHTPnf3AM4yjpLWHn74cp1MQTPrX46VA
	T/wxDcspU6m+yXeSyngt/jgwQykvCinKuKLyVLYHosXYRvwLXnqbEzGSKcBhaenoDqoK12wWsX3
	HAjU0ewGK5TBKGXQRkWZe2ocIycs/5OkbHdhxzeXhLCTe1dG3RKKIO/Vc79HjdyTwxtAzsUSHSF
	vZi3wWTrgVGG7CGSwlpTcVo05u4x7uFLr1BdvrDkQo8ozoyBbsV1MC0SRJMMAHS7NGjuZB2MnUg
	fHiWpvA86TZolqVCYcpMeKEvv/H2euEeess5tdM6kmajw3UqKGx+2SFMpS8RAXbDw80Fa00QmlI
	6pwI6Vh6QDfrtqpIIeoxswrhlhooW34UR04fgDdvuWI5dXal0rdhH5m1cJ3laLq+eydJE5vAAGa
	BIZPkBjHiYvwBqJEeeWbLBACD1N//6VJoAxHlU3m4MCUmRTMpQ5I2PR/WlMP0ecgDCwdqrjkTRH
	+U=
X-Received: by 2002:a05:6820:55da:10b0:724:59ff:1d50 with SMTP id 006d021491bc7-73ac8922186mr20753807eaf.81.1798913822921;
        Sat, 02 Jan 2027 10:17:02 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-519b4a6e261sm31883681fac.11.2027.01.02.10.17.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 10:17:02 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sat, 02 Jan 2027 11:16:45 -0700
Subject: [PATCH v8 1/8] dmaengine: virt-dma: share callback-safe descriptor
 retirement
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20270102-submit-sun4i-dma-callback-lifetime-v1-v8-1-cb3b152491ad@gmail.com>
References: <20270102-submit-sun4i-dma-callback-lifetime-v1-v8-0-cb3b152491ad@gmail.com>
In-Reply-To: <20270102-submit-sun4i-dma-callback-lifetime-v1-v8-0-cb3b152491ad@gmail.com>
To: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>, 
 Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, Hans de Goede <hansg@kernel.org>, 
 =?utf-8?q?Emilio_L=C3=B3pez?= <emilio@elopez.com.ar>, 
 Maxime Ripard <mripard@kernel.org>
Cc: dmaengine@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20270102_101704_196062_A650515D 
X-CRM114-Status: GOOD (  15.16  )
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A cyclic callback can retain its descriptor after the tasklet drops the
virtual-channel lock. Collecting and freeing that descriptor during
atomic termination does not wait for the callback, and clearing
vc->cyclic alone only cancels a callback which has not started.

Add vchan_terminate_engine_owned_descriptors() to clear a pending
cyclic callback and collect submitted, issued and completed descriptors
for immediate reclamation. Drivers first put descriptors still needed
by callbacks on desc_terminated with vchan_terminate_vdesc(). Leave that
list for vchan_synchronize() to reclaim after callbacks drain. The tasklet
remains responsible for descriptors it has already detached.

Leave prepared descriptors on desc_allocated: the client still owns
them and may submit them after terminating earlier work. Freeing
channel resources, unlike termination, still releases these
descriptors.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/dma/virt-dma.h | 28 +++++++++++++++++++++++++++-
 1 file changed, 27 insertions(+), 1 deletion(-)

diff --git a/drivers/dma/virt-dma.h b/drivers/dma/virt-dma.h
index abf2ae737c30..41d7ab557f5c 100644
--- a/drivers/dma/virt-dma.h
+++ b/drivers/dma/virt-dma.h
@@ -163,6 +163,32 @@ static inline void vchan_terminate_vdesc(struct virt_dma_desc *vd)
 		vc->cyclic = NULL;
 }
 
+/**
+ * vchan_terminate_engine_owned_descriptors - retire work until callbacks drain
+ * @vc: virtual channel to terminate
+ * @head: receives descriptors which can be freed immediately
+ *
+ * The caller must hold vc.lock and prevent further callback publication.
+ * Before calling, detach any descriptors still needed by callbacks and retain
+ * them with vchan_terminate_vdesc(). They stay on desc_terminated until
+ * vchan_synchronize() drains callbacks.
+ *
+ * Clear any pending cyclic callback and move submitted, issued and completed
+ * descriptors to @head. The caller may free @head after dropping vc.lock.
+ * Prepared descriptors remain available for submission. The completion tasklet
+ * owns descriptors it already detached.
+ */
+static inline void vchan_terminate_engine_owned_descriptors(struct virt_dma_chan *vc,
+		struct list_head *head)
+{
+	lockdep_assert_held(&vc->lock);
+
+	vc->cyclic = NULL;
+	list_splice_tail_init(&vc->desc_submitted, head);
+	list_splice_tail_init(&vc->desc_issued, head);
+	list_splice_tail_init(&vc->desc_completed, head);
+}
+
 /**
  * vchan_next_desc - peek at the next descriptor to be processed
  * @vc: virtual channel to obtain descriptor from
@@ -232,7 +258,7 @@ static inline const char *vchan_chan_name(struct virt_dma_chan *vc)
  * Makes sure that all scheduled or active callbacks have finished running. For
  * proper operation the caller has to ensure that no new callbacks are scheduled
  * after the invocation of this function started.
- * Free up the terminated cyclic descriptor to prevent memory leakage.
+ * Free or recycle terminated descriptors after their callbacks have drained.
  */
 static inline void vchan_synchronize(struct virt_dma_chan *vc)
 {

-- 
2.53.0



Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4A2A606A692
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 31 Dec 2026 16:13:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=crB+FR3v;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nRhUNAct
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=4to5WHdxJ8KUefh1sNQoRqA0FvtAYyRW+ciHxNB3fw0=; b=crB+FR3v0I4S0N
	pPMgBlqHPbrzXkX5yA++Hy8geVi+CqjWUA8xv+LQMjKZy1HBCeZTxIlVIbT1HfneMb28imhKFrND2
	fGEyc5MjjhCh4cIZNRZxH/0+ob7VJ4a6OnGeAIb4+Pkg9tPzT5FU6+hsi4It4Jhf8v7MAyjhqkFlx
	BiWRdNPboHSBdE6CUbg+UFMZgP5VNb5b0CwshsAeD9Z9/ya7iCq46ZAdhDkH3BWa/p16K04e02GPw
	S3pSmWZx/UOwIw6X1tmIPTcehW7NBCoaUGteZM+NwGSyWh0FmZzHzJDcU9OxIA64pmp8ocUmcM4C4
	wkSseAex/CWYJyN0afSQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjIln-00000000Hze-2hYm;
	Thu, 31 Dec 2026 16:12:51 +0000
Received: from mail-oo1-xc2b.google.com ([2607:f8b0:4864:20::c2b])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjIld-00000000HvZ-1uDO
	for linux-arm-kernel@lists.infradead.org;
	Thu, 31 Dec 2026 16:12:42 +0000
Received: by mail-oo1-xc2b.google.com with SMTP id 006d021491bc7-716b58a4365so4396106eaf.3
        for <linux-arm-kernel@lists.infradead.org>; Thu, 31 Dec 2026 08:12:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798733560; x=1799338360; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4to5WHdxJ8KUefh1sNQoRqA0FvtAYyRW+ciHxNB3fw0=;
        b=nRhUNActlLeHdLTy8YUp9SFN67pK9fN6X7j7NFraxD5WXml1YRTrBjh6drdb0Vipfz
         LaXSoiMGuzzF3pkyTKzQL9joDLvDHH59rVVYN64SxaiSX7EqU96a/aTYNhKpliH09NAx
         vrDQQ5PG8d5dFxx/bIcvZ/QkIx26MXCdG35LVOcvKOpeeQlHK7qzJaUqCkgBFtK7rUhm
         pqI6OE0wp6llJ/l5LlWEFinN/7JQYJaxqvdYcEiSfAX1+owuRkdG3yTg6iEfXk1HzPlh
         hKNfwCl9FRKnn+R4Kc91ZqvD7qBeLMlJ0l9AfJcx5xZyPiNWts5ii0KPONhjpW00/xjl
         vDVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798733560; x=1799338360;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4to5WHdxJ8KUefh1sNQoRqA0FvtAYyRW+ciHxNB3fw0=;
        b=Uq/1R8CANsF7Od7RxG6DlfTkoIPWNzz0QJsA5tXigtJbPa4lYtglIYqR9LYZI+801+
         4KesM65RZQ03yluw74sQ4rCI3TUT6kF4ZutsO7FX2Ymex4/B5rh3JrEdpLO2AYqttlkA
         AMSCW/9JTJrjkwd4y/fkd8A8pFaGVtoDiH7RriZo6Aj++IQW52hnJr7GVB8cmxo9fpGO
         iroq9M1cwZxLfyo50QjbLot70MBpK8LMIZpFisAuMNBHoFrM3jBHQvDL8iYOLjTagFJW
         M0PMYxu+1QJbPHtHEUpup9ODU6NJ3qxhMHS9T9B7oGQ5sRMQFiKZD57DvM0CKG4auoKj
         cstQ==
X-Forwarded-Encrypted: i=1; AL+hErEqotn2qG8oVbvO1mp5S5D52ApxpIKCHa7QPj7rzTovbqgfwJ/Yk28ExMEOo9kf4ZKOVhcX0smKjraHhEwLnDs/@lists.infradead.org
X-Gm-Message-State: AB4q+uGhZrFi1xj2R4umN8NVTAiYPm33pbh1xIkuXmo+H1Y055HxNs3i
	xwg18Bxq0yiEQCgLiH5NmmcV9C1UZ/gwBEwKFaCi8hz8XztOPcFQ/2Ss
X-Gm-Gg: AZFdTZdD3EPIy/k0CZb9sWa8aR9evlmUmB6yBxMv+04Aaehg6tTv4gkzmRUVL0YaB/K
	HvwGtyO9gv1ROB6pChpvjpaT86vswYqg54B+V8FIo/SIk5NFN5BjaQPdMp1c40v3q8QjiPmZ0vS
	cOXp+bBT/ia4MnBvb+fWJ8g01ERTHVpjbzFch8m2vNfZLzyE9gIP2upZNvOYTkzM5913xvQQXm6
	fei6FQ413QeduY0pQzeFTgkb2lw1Xa9ibA0rf/sGsIg8DnnBxWio4GD+9Mp//ISEo+wK1JAn7gO
	qgqRZWry2R/AHh7DumpKfZsq/xsdcvYtWiZYcsy/H4ZK3NPznlzBsWO3LGbLiLv/I+H/8iCedV7
	oJdqGCFn/1brE564fvDUujYyL8hNoQHRKin894roAUf/UToXMBoa5zPDBJIgJQ7n5LjWtba6iV9
	inyIT3XrhyfBn/skhyOZRIma2s7M1d5nHxK8Tihorqc83l4I8w3y7jOmaJFX7UnH7Sj00Vh7Oun
	A1RgYsO+Vc/zN8YVc9AEij8ojh0MCoW/zZcLKdk5hyZd70ewulW9wBjMHAyfcw2Cz5bjSi/InIe
	YGTEpTEL2BoJ3nzovmK7F95MyT+0QwTcDkFXljTHPafeKEc6sS8SfGIzRsSetZukRChdiWNbDLm
	SUMVnTxHsVSZopGhJsr/L6DlEhDj90pZp4A+5Th0Xl6TU2HJqQ6AY9PjvJHxCiE/9cxDGw94dLx
	E4I/uCoyOpc7wxmKN4AQbb3ActUPdOO16zQF0nhTVhSY/8X0XFRbGMjKmzANlZdIQDaQCitRz+/
	8ar
X-Received: by 2002:a05:6820:c0d1:20b0:71d:fe7a:6240 with SMTP id 006d021491bc7-73ac78c409emr17121026eaf.65.1798733560347;
        Thu, 31 Dec 2026 08:12:40 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8665440a4desm35151550a34.19.2026.12.31.08.12.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 08:12:39 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 31 Dec 2026 09:12:30 -0700
Subject: [PATCH v7 1/8] dmaengine: virt-dma: share callback-safe descriptor
 retirement
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261231-submit-sun4i-dma-callback-lifetime-v1-v7-1-3f2a538ef0fa@gmail.com>
References: <20261231-submit-sun4i-dma-callback-lifetime-v1-v7-0-3f2a538ef0fa@gmail.com>
In-Reply-To: <20261231-submit-sun4i-dma-callback-lifetime-v1-v7-0-3f2a538ef0fa@gmail.com>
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
X-CRM114-CacheID: sfid-20261231_081241_505829_E6AA569B 
X-CRM114-Status: GOOD (  13.76  )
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



Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C7A6606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 31 Dec 2026 07:36:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=uBr12VtU;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jXx0spos
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=5DQBDvtxVCTE3Qoerrbim/Z9KQv37gg3RS5B+E59kpA=; b=uBr12VtU6TgWOh
	viBl9quqWFujBCNzGcg54U4FAX3mozfbf5/+k380kbfAq/Pw2Ex54Qd3VhMq/lQDQpnBVBf92K4RN
	Ky+OLBq+lRs+gJQ3L3pTVUjR+wyti2M0wVBjCY3N2XW0kBgutfKb0NsW0NAog7HBvC5o8ByWTs7/f
	aE+qgf/MkmcXkbb8iiKL9kImHzCauYjEOPgKqC+6uCMpn87p6ChG/whGhlEZH7NFR7477v2xH9dbp
	MkMcczvYSCdYCCpm1VgbFaxdMoNhLMQHpATbmm7C5lIdGXkMg+d4gUDKeufUOGo2Hn6SFPlWaF/ok
	4SSwueMBxtped7wF7vdw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xjAiS-000000070oY-3w4A;
	Thu, 31 Dec 2026 07:36:52 +0000
Received: from mail-pg1-x52a.google.com ([2607:f8b0:4864:20::52a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xjAiQ-000000070o1-1F65
	for linux-arm-kernel@lists.infradead.org;
	Thu, 31 Dec 2026 07:36:51 +0000
Received: by mail-pg1-x52a.google.com with SMTP id 41be03b00d2f7-ce23d98e37cso2795083a12.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 30 Dec 2026 23:36:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798702609; x=1799307409; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5DQBDvtxVCTE3Qoerrbim/Z9KQv37gg3RS5B+E59kpA=;
        b=jXx0sposf53o0rxyUJyFX6f1uvCdyXhp16X8v0XV8fjshQtivzOlutG6dqQx+DSdTj
         ch0HCtKF0ITI3S1gNKPeJoUa5ZT2LjBj/iEhb+t2akhCG5NsRqVx0nD3Zv6K/FESoCqH
         beCclhf3RHrX3JF1gP+ZBn3pMOY2arfBRkjZB6a90P/ZlYS1fy7g5Z7/BM/M4BKR2DST
         o4GFl8l32cGjmI65WmYbmqaOwIhCUN29uSEGHDENFrJQTzALaPAxC2yDsXM3zbCG3e9U
         3Eo+rjk4FCDCBP71Cni7CzcdtMd2uxBpij6Y9xfef9KrYolbfoEn6Ook6E5hH8l8Btla
         hRtg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798702609; x=1799307409;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5DQBDvtxVCTE3Qoerrbim/Z9KQv37gg3RS5B+E59kpA=;
        b=K5ThFS4ZebX4SK4HsD8LSTbBS86+A+mdJbELGMnvqk88+B5QqsDYRXJ2pPNLOg9PQB
         OYK3ZAVEvhQfC0ppZiXqUIuS2WMPLzHOpUnLBYGAEYGP3e/wT/r/FyXseHC4G5RL+BOj
         dCeLLS9k7KuLJ4draLJdkwUUjED23l5SEtZbBKUR6CgvHD0IRKaKAUvUlcJzC7f6RQ2F
         5hCNEAHDJB853Y/NqiF+NqoAW8d6s2mfUr5F+bLfTNdokFBetEym6bBhRfymoEUqXTvY
         xDchQGvvuAbSvzraPaFGOXrUByhIyYX3ooItWzuSxMD4fKC6Onc9/ex6fjeL718GnkIS
         99uA==
X-Forwarded-Encrypted: i=1; AL+hErHKlzDbSUhGuaXTjlHkkzeLu/sFhsR9mv19XXyzFHB9+XDLa+d3Zf04fx4eD7/quK2HQFVQlL5HGwKtsyzY6qrP@lists.infradead.org
X-Gm-Message-State: AB4q+uHAUeLOaAvxJW4qChEp1M966DegAvwpTXp6xCo4INV/abGM7STC
	0OfuCqq9JqP8xYV4btog3QFZ0j2t3ENN2GtrMXJ+atmgmFHETiyIa6Px+5ex1df/Csk=
X-Gm-Gg: AZFdTZcex06cMAGgkd7iTR51rjGmUf8sj6Sst4PkVTnfndyTxJsWuAZbU8RkP5sSkNF
	T+4SLIhvy7qrTTJR7p7yIRD0K7BQFlDd9mReAq0m3Nt+K6A4do9jcnasSwwaV8iXdZ7Qj2XFOZF
	cQ6btzrIJyexO9yDz+NBfeXvPL0UrqO7GlREHozkHrtOVFzTt3CyUjYhTSVdl0pmkz6Ap6nFF+s
	q6tjUw1SbqYvUkj/lNV3+bh/PdH7MAYRGMNrL9symrdF4k+68RUGNdN8N2cNq2RszOcN1izqQ+x
	sIoYrORa34uQgsBod8yuzuRU6mq++bSk5IOUnwfM4Ogi6Mm8qRq7ZMUd3IVyPRDk+Jf2GoH66KB
	s+UUeWpBDP42xNtq/WbTjilyGI3mkQ9QaWGD2YCWdbhRr03bej8Ki4BMFYFo0po4CCFeqh/hKbd
	9s0Sgw83LEJ99OONNT7BcVTZZu2nHciIJ2uePxlvRt0B94rVwZUuQZHSKb+W03N9mnnPheaEI+/
	+4j1+gEo8uVKncOFMKVhQi/vRmnioOzfgyopH40n4BDcGTh23PkxNYinJ3ykNmFWipgjaTvbVBN
	z4LFCazvCBwGwdDTCK77B5OUkPMu+svEDMo=
X-Received: by 2002:a17:90b:44:b0:3b8:af5a:a9e5 with SMTP id 98e67ed59e1d1-3bbbb22701amr20841395a91.10.1798702608959;
        Wed, 30 Dec 2026 23:36:48 -0800 (PST)
Received: from dell ([82.117.226.23])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbd1ef9af6sm25885463a91.1.2026.12.30.23.36.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 23:36:48 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	Nicolas Ferre <nicolas.ferre@microchip.com>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Claudiu Beznea <claudiu.beznea@tuxon.dev>,
	Corentin Labbe <clabbe.montjoie@gmail.com>,
	linux-crypto@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v2] crypto: atmel - quiesce hardware and free IRQ on remove and probe error
Date: Thu, 31 Dec 2026 15:36:42 +0800
Message-ID: <20261231073642.2235982-1-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <sashiko-outbox-293623@kernel.org>
References: <20261231055319.2177693-1-0xbeac@gmail.com> <sashiko-outbox-293623@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_233650_343468_5F83725A 
X-CRM114-Status: UNSURE (   7.14  )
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

Thanks for the detailed review. All 11 findings are valid and point to
real problems with v2's late stopping and forced timeout-abort design:

- [High] crypto: atmel-sha - -ESHUTDOWN on stopping wedges atmel-aes
  authenc
- [Medium] crypto: atmel: authenc_schedule() ignores -ESHUTDOWN and
  wedges AES

Agreed. In v3, __atmel_sha_handle_queue() reports pre-enqueue rejection
(-ESHUTDOWN / -ENOSPC) via an explicit rejected flag so
atmel_sha_authenc_schedule() invokes cb(aes_dev, err, false), letting
atmel_aes_authenc_init() clean up AES_FLAGS_BUSY and aes_dd->iclk via
atmel_aes_complete() without double-calling the callback on synchronous
paths.

- [Medium] crypto: atmel: quiesce() polling loop and late stopping
  starve remove
- [Medium] crypto: atmel: early -ESHUTDOWN in dma_start() bypasses
  complete()
- [Medium] crypto: atmel: lockless stopping check races with
  terminate_sync()
- [Medium] crypto: atmel: quiesce() timeout abandons requests and DMA
  maps
- [Medium] crypto: atmel - missing stopping guards in SHA/TDES DMA and
  PDC paths

Agreed. Rather than polling with msleep(20) while open tfms can keep
enqueuing and then forcibly aborting mid-transfer on timeout, v3 sets
dd->stopping = true immediately under dd->lock to reject new external
submissions while allowing active and already-queued requests to drain
through their normal completion paths, waiting on a completion. Because
in-flight transfers complete normally, the early -ESHUTDOWN returns in
atmel_{aes,sha}_dma_start(), scattered mid-transfer stopping checks,
and mid-transfer dmaengine_terminate_sync() are dropped, avoiding
leaked DMA mappings, unrestored sg->length values, abandoned requests,
and TOCTOU races on multi-fragment transfers.

- [Medium] crypto: atmel: post-unlock tasklet_schedule() races with
  quiesce()
- [Medium] crypto: atmel: quiesce() misses in-flight handle_queue()
  callers
- [Medium] crypto: atmel: dmaengine_terminate_sync() is unsynced on
  at_xdmac/hdmac

Agreed. Verified that neither at_xdmac nor at_hdmac implements
.device_synchronize. In v3:
1. atmel_aes_complete(), atmel_sha_complete(), and
   atmel_tdes_finish_req() move tasklet_schedule(&dd->queue_task) under
   dd->lock and only schedule it when dd->queue is non-empty.
2. dd->active tracks in-flight handle_queue() callers across
   ctx->start(), async completion callbacks, and submitted DMA
   callbacks (incremented before dmaengine_submit() and decremented at
   the end of atmel_{aes,sha,tdes}_dma_callback() and
   atmel_sha_dma_callback2()). quiesce() waits until stopping is set,
   *_FLAGS_BUSY is clear, dd->queue is empty, and dd->active reaches 0
   (with complete(&dd->quiesce_done) called outside dd->lock), so DMA
   callbacks and process callers are fully synchronized without relying
   on dmaengine_synchronize().

- [Medium] crypto: atmel: quiesce() *_FLAGS_BUSY check can underflow
  iclk

Agreed. v3 drops the *_FLAGS_BUSY-based clock disable in quiesce(),
tracks the active request's clock enable state explicitly with
dd->clk_enabled, and releases SHA_FLAGS_BUSY via atmel_sha_complete()
if atmel_sha_hw_init() fails in atmel_sha_authenc_start().

I will send v3 with these changes shortly.

Thanks,
Yuansheng


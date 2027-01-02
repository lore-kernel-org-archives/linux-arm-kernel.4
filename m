Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EC2E606A6AE
	for <linux-arm-kernel@archiver.kernel.org>; Sat,  2 Jan 2027 18:17:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=c7wJzH7g;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OIrBAYAr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=5mW1LZ2L/2D7pBmoyJTekhmeKvz0QAzC6iLf7kElu9A=; b=c7wJzH7gLuBudV
	SfFf/ymeHiqdzNu6ft3lOoK7PxUwlwPKrViM78LoUIlDjJwzfiUfiVM04jbS6eWVr9q4SxBOF55Yz
	YXnoyfBfsWqpbcsBzQC3KUnGdf6cr9xIQN8poCLElmVuyjDhkRzuwM/2WOo1Fy9j8VnX8nPYQI2vu
	UI+MFGe991TlABibO7losVdypqML9Vt09iQmIAEwnCHegMG/YMd5d0Mmnl1Xr7/HhrKtBb2PmR1SO
	K12pyFxuBbv0+63+iYUF98335s6dCL0KppuIpCAWkXKMQYN52YCaGMCtR0HGXY9c33h4AiUG8oHVH
	ZidSWyvCWA1TfBv7IjRw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xk3fC-00000002mNl-0dRU;
	Sat, 02 Jan 2027 18:17:10 +0000
Received: from mail-oi1-x231.google.com ([2607:f8b0:4864:20::231])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xk3f8-00000002mLW-2eSp
	for linux-arm-kernel@lists.infradead.org;
	Sat, 02 Jan 2027 18:17:08 +0000
Received: by mail-oi1-x231.google.com with SMTP id 5614622812f47-592db0bd7ddso2879142b6e.2
        for <linux-arm-kernel@lists.infradead.org>; Sat, 02 Jan 2027 10:17:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798913825; x=1799518625; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5mW1LZ2L/2D7pBmoyJTekhmeKvz0QAzC6iLf7kElu9A=;
        b=OIrBAYArsHn9L4gR0Qbke3PE7GI+fmxzyEJS+SIAtWoFCrq6Voy/Zi5dcAMosYrsZM
         NMmrjt1zhHwC6sUDg3fvcz+2tTERZXWFAWsyv3ny2axwKWxsU0O4y65XmF1zis7R9rjs
         G9vMpsfUyevGjYrIVPT77bWDtHGTYMsZL8wke4rpSRWOj0756iqKBGly6hukZNrFFKyM
         6srXkDRtdFDRqw7stSynbI4Y1TXdrRUnVvC2GtdJ6Te7EsJBjNXpgHCvK0nXfho10w4t
         CInfTawLKhvdRnOKVC9RbXBHGK3C9b8Nh3qniZGALOyFpq5dTfuG/AM8REkYsCHbVPfu
         6euA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798913825; x=1799518625;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5mW1LZ2L/2D7pBmoyJTekhmeKvz0QAzC6iLf7kElu9A=;
        b=b72EDM8togaCe0hYn21Kd5mh0OKPfWoQGN2Hlih4qzb888Aa6AiWlxkk0os45JPw8n
         UplcgslVLqwrRhxwpJr2+Dc1vC7Y7tlUhxJVPaj9thXYKP3Uyvc2a8RWzQhGkic6E5T9
         5+Elbjul0VSdSlenOzPNiA+kjUaluSy9V6JdWjL8d0GThXbHp8oSlL7KMRKWkBpYQ1oE
         UHGxS3iFuxYgNrEHr7MxQLIqNJo1pV9jwpkn0QEBQVBUUYC8wWgQWHt9bvHrSM5wk9Ls
         L4EV6Ih1olWVQByJHvZApX1ZFgOVtHFpKrbH6q9DEIkL9QqAp2U3OaZOOuVlN/9mLTRM
         r+Jw==
X-Forwarded-Encrypted: i=1; AL+hErHM4K75p4CAJpN6vPn79FFvXjpZr4cV6yvbUAta/mFtS827o5fzWnjo4gBZHT5cOWthsqx8kfTH+WTjCLBLjCek@lists.infradead.org
X-Gm-Message-State: AB4q+uEDuy7xvu9zQCXQXQHfIg74m8KqWKqS5NKDjjBUfSY5R4IovjMb
	6ROBGK5SVkrvtacnHCnKcrju7QB7ccsY463wAJRmTgGbOyjE7A1TvfPg
X-Gm-Gg: AZFdTZee6RhwqeBMkQ+gGHhf7R5hhXwL/pjaS8Vxb71l79E3NrMEjCMyTw2J/ZGcTQr
	i4SYVHpSCCmLwMCrrxXggueOt9eaHJC5MHS19NjNaq5fCHHMgIa2mJBY8W24aOqXR9uRL4SWLyL
	qzoT76RbOR0yVaZaSSJK+LbLKrCXjRDjr0GPcs+v4FpuZlbapCeLy2xxoUPo++zpTR6s0OUfMAT
	AmFslRDc8sgfFkh06K8BPJjoUVoHFIDh1KGXYXHamqBuDjzh9a8R+o79qt1zhudnOahL7hur7uA
	Gl18oW2TZh7eijnqVSoP8qQd/u0G0t2uaf/WJ/dXQaGB2gHrA0UVrdOHJdrmmmCQ/jbxgNWxrIh
	IczEJq/jZ+T7KpB8B15fAbdr6OuUVUm+E/qesvejnJmIGxnBfVkTswvL9NGVxbEa1jvkMBcYx6M
	XZy8GV8wHqqNo1FrZetcI4quCeImHAfg0lpLcSK40v1WMdW5a/DDf8Hrvd3S7z1Q/1nDMWOsZWB
	b1MsyU/BEUZyvF4ExwB3cdB82ChX90KnmLZTDDNVVKSFIeUqAy4Lm6GdseoVqkNIIFzkJVm3S2E
	vXe1Zmh+KLM487Uygyex+pAi7HFLB5y32f46kCNaPJgOkmanzZ5L1Oo1XZ/l8t1yWTN8jb9tKKS
	Jsijz34CsxBI3zCBeYIZHKXm2tnJnu1jr/YWBobtsUoLXBwY00Aw3ElcBSKDKpyyLcjWr7mXE5n
	CqA8QSPWoAvnaPY7MMn6iFi6HqXeRO1HIwDgbeYEPGGIwWeQaepuG7l6Xjen66JkNNC8yUkwdnL
	Cw=
X-Received: by 2002:a05:6808:1713:b0:4e9:df3c:c45c with SMTP id 5614622812f47-5899c7ba78amr29623396b6e.19.1798913825530;
        Sat, 02 Jan 2027 10:17:05 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-519b4a6e261sm31883681fac.11.2027.01.02.10.17.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 10:17:05 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sat, 02 Jan 2027 11:16:47 -0700
Subject: [PATCH v8 3/8] dmaengine: sun4i: keep active byte count out of
 queued residue
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20270102-submit-sun4i-dma-callback-lifetime-v1-v8-3-cb3b152491ad@gmail.com>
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
X-CRM114-CacheID: sfid-20270102_101706_674027_02809954 
X-CRM114-Status: GOOD (  15.39  )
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

When a second transfer is queued on a virtual channel, querying its
residue can include the remaining byte count of the transfer already
running on the physical channel. That hardware count does not belong to
the queued cookie, so the reported residue can be wrong. The physical
channel pointer is also sampled before taking the virtual channel lock,
racing with completion and termination.

Read the physical channel pointer under the virtual channel lock and
use its byte count only when the queried descriptor's first promise is
the promise currently running. A queued descriptor then reports its
full remaining length.

Fixes: b096c1377d1e ("dmaengine: sun4i: Add support for the DMA engine on sun[457]i SoCs")
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/dma/sun4i-dma.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/dma/sun4i-dma.c b/drivers/dma/sun4i-dma.c
index 776b3951ea1c..94f17ad15ba6 100644
--- a/drivers/dma/sun4i-dma.c
+++ b/drivers/dma/sun4i-dma.c
@@ -1047,7 +1047,7 @@ static enum dma_status sun4i_dma_tx_status(struct dma_chan *chan,
 					   struct dma_tx_state *state)
 {
 	struct sun4i_dma_vchan *vchan = to_sun4i_dma_vchan(chan);
-	struct sun4i_dma_pchan *pchan = vchan->pchan;
+	struct sun4i_dma_pchan *pchan;
 	struct sun4i_dma_contract *contract;
 	struct sun4i_dma_promise *promise;
 	struct virt_dma_desc *vd;
@@ -1075,7 +1075,8 @@ static enum dma_status sun4i_dma_tx_status(struct dma_chan *chan,
 	 */
 	promise = list_first_entry_or_null(&contract->demands,
 					   struct sun4i_dma_promise, list);
-	if (promise && pchan) {
+	pchan = vchan->pchan;
+	if (promise && pchan && promise == vchan->processing) {
 		bytes -= promise->len;
 		if (pchan->is_dedicated)
 			bytes += readl(pchan->base + SUN4I_DDMA_BYTE_COUNT_REG);

-- 
2.53.0



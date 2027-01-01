Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD11B606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  1 Jan 2027 08:02:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Yn6eb92o;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VTOMpZdg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=kQmm2AFzMYXBWunwBC95oCknMqSNncsBUorg1shWFZc=; b=Yn6eb92ofx4HeGCyqK9i1cugR/
	djCAu/nAHr7Xd79GjoR5PKm7DvT49Ua6gXfabqdC1rt6HvePYqUUOres7fhbnXDPztN+TKsozvOqp
	ka2vr5IpjR6KsW7kF4hnYLLrmPD59ZjkPGiPkNDpsZ3ZBT/jbg5DFNHAt/a2u5f7UyK6uLnLID8vO
	3WE3DMcfYY8TE+UkrFc6a3mn1No1DzoPa6TsZTVC1tgk8XQOsMRHIceuhhzEd/DHofk9i3GJd+M58
	ul1bdOEnQTOCXhr2XjlwiP+nMXrr230QwIC3nROyEeMy405MQ9Pb9yjENh6UxQkotXDvqqxdfDqK7
	e4kfrj1A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjXai-00000000yrJ-1aM4;
	Fri, 01 Jan 2027 08:02:24 +0000
Received: from mail-lj1-x230.google.com ([2a00:1450:4864:20::230])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjXaf-00000000yqj-1GgG
	for linux-arm-kernel@lists.infradead.org;
	Fri, 01 Jan 2027 08:02:22 +0000
Received: by mail-lj1-x230.google.com with SMTP id 38308e7fff4ca-3be058bbc73so58128031fa.1
        for <linux-arm-kernel@lists.infradead.org>; Fri, 01 Jan 2027 00:02:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798790539; x=1799395339; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=kQmm2AFzMYXBWunwBC95oCknMqSNncsBUorg1shWFZc=;
        b=VTOMpZdgwuDfACNIMGN778peu4rPa/YMWlvPKu/dY4X0oSpNe3tAwzu9es+qESHnhy
         5lshHkBr01W9VQ24iOvCvkrk9lYVHvYtHFYrZ/dN3I3i57qykTCIugJq33l9LOOnnLwC
         9VnveMdiA2tNZkSDiwkTP7Oi3+jMyv2mIIqUYYfOZ8G3vnVE/+JMMjVzuxYCDu4HF46g
         cM5bOzKZh5GgXX3DWFev7ZiH9a5KRdTy0XLgwxWanWxKLCd52vCeniTAmRjOuRosFT9S
         t6ib6Q0FRLeSkW77RcgA1NkqsORfhTvVMls3YflMgNZYArLylR3XgNor8Av0fMtwtM1o
         F4oQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798790539; x=1799395339;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kQmm2AFzMYXBWunwBC95oCknMqSNncsBUorg1shWFZc=;
        b=DiXoxIpM+5nWTaccX8zLD4kG9XeTrZ8VbRRSD+EpHd7vJJNNBG+0gVDJ/czRVnz7fm
         sxogc/g6OVsXksqYTs/5tzP2EjovqxyQbl22P5zuNQyYqpTxRqQ8YZxn+bQAqv7ITlux
         iNACjTJF7eo1y2tjzZZg1rEmVYRy6m8CLZv0cJTRuUJyB55KPxyzSVs17/ndwYwxAnub
         paTa+HJH2NwyVXPyD4H4ehOAVhpE2yfr2ZEF0VdzJq/Y1stamyeM/iivbEYnaTmyTBEi
         bT543rw/tZr+P6hPUWOt5/p2Cs49xXzLWnmRlzwvL5dzT/ifr1+yyYwgkV0F7OX4K0gi
         oPpg==
X-Forwarded-Encrypted: i=1; AL+hErHdVDWKjbOabjBVvp95KOtJbbSfi/G/0dCd3tTk7figfrHgqMZZStFITEFmp3X5gvSrVGyaG2tHtHIC8epYgpAQ@lists.infradead.org
X-Gm-Message-State: AB4q+uGWe5ALWjfaxN8lbLDfnqNhSO+Drl9CinDLZ63SUdf/n9U0INFY
	yRL+5GXDlL5i20wNeOfgi4GMjeaZEcwFnyZJLAH8Iz279tGFrilICTRP
X-Gm-Gg: AZFdTZdvkvvl8TI9ugLtHNwM/G/XOOXAREBY3aQCFffrGTmF+lLEtlKX+Q3gT+UA/AL
	HiNFPNQmBmbdQH28dRDswyCrx7xEpTtau5iVpH3FWXDeoWbNQdldAf4XM0PT/WLFFaGNvwddAIR
	D0s0ZsWrOEATB0DPKeUn5fw7n7EKvkA4Swu2XIWZ5SrcpM6PHrcT2pTF/Gswmd1gr1q2iuuF3Es
	mv3KvNtPdWEGt6+pj9nVxjQ68ZlFcSZwOI6ucPa/HA4QUDs57ZO157Z+CLARY9CYZYJ2T0rhe5k
	vQi72pzhGj0kqxZ+S/nUOvpvcTYS7eYhCHJdOBAy2aatuXGfV0Fm89Jwky8yJbuT/JdB4rXYFIm
	7KKcesRXGyctC8LctJGWBl8rHxZ0gTBI0HWGVjntR/fkM29q0DTFnYtNYXfn/rG887wM2z2kGIz
	SlQsPkksUwXWTIU4ULuXbnlhGMD/cTG29pVPJ8htkg51OGQNIJrp9ajRZDycXAMD9iZT3kPjJIm
	lGxDl64DpjbrX/FD4oxHgwENe78ZVtT2Y84vwHV3/AmsaPuF34M+evKwV0cKieFp+2S+8FMqPyU
	lXSKmEuTKQ/vumWbiGcyeaJiLjGHENb8se05WeYVPEveXJaE3MY=
X-Received: by 2002:a2e:be05:0:b0:3b0:2d2f:19bf with SMTP id 38308e7fff4ca-3c254333274mr67784001fa.21.1798790539083;
        Fri, 01 Jan 2027 00:02:19 -0800 (PST)
Received: from [127.0.1.1] ([5.195.0.145])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3c7ea2cdb19sm43817291fa.23.2027.01.01.00.02.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 00:02:18 -0800 (PST)
From: Jiawen Liu <liu1298662399@gmail.com>
To: Herbert Xu <herbert@gondor.apana.org.au>
Cc: davem@davemloft.net,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	maxime.mere@foss.st.com,
	linux-crypto@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH] crypto: stm32/hash: finish requests when DMA preparation fails
Date: Fri,  1 Jan 2027 11:45:57 +0400
Message-Id: <20270101074557.520-1-liu1298662399@gmail.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20270101_000221_357123_58A07700 
X-CRM114-Status: GOOD (  13.23  )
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
X-Spam-Status: No, score=-15.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FORGED_GMAIL_RCVD,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

stm32_hash_prepare_request() can fail when allocation of an aligned DMA
scatterlist buffer fails. By then stm32_hash_one_request() has taken a
runtime PM reference. Returning the error directly skips the driver's
unprepare path, so that reference remains held.

The crypto engine also retains cur_req when this callback returns an
error. Since the STM32 hash engine does not enable retry support, later
queued requests cannot be pumped. On preparation failure, clear the
device flags and use the normal finish path. It releases any temporary
scatterlist pages, balances the PM reference, and finalizes the request
once. Leave the current-request assignment after successful preparation.

AI helped review and draft the changes. QEMU/KUnit exercised two queued
requests with an injected DMA buffer allocation failure. No STM32 hash
hardware was tested.

Fixes: 3525fe475245 ("crypto: stm32/hash - add full DMA support for stm32mpx")
Signed-off-by: Jiawen Liu <liu1298662399@gmail.com>
---
 drivers/crypto/stm32/stm32-hash.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/drivers/crypto/stm32/stm32-hash.c b/drivers/crypto/stm32/stm32-hash.c
index e142bfad6643..15ad14afb62c 100644
--- a/drivers/crypto/stm32/stm32-hash.c
+++ b/drivers/crypto/stm32/stm32-hash.c
@@ -1035,8 +1035,11 @@ static int stm32_hash_one_request(struct crypto_engine *engine, void *areq)
 	pm_runtime_get_sync(hdev->dev);
 
 	err = stm32_hash_prepare_request(req);
-	if (err)
-		return err;
+	if (err) {
+		hdev->flags = 0;
+		stm32_hash_finish_req(req, err);
+		return 0;
+	}
 
 	hdev->req = req;
 	hdev->flags = 0;



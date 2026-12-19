Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90579606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 19 Dec 2026 07:23:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=rwgOZotU;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NuukFCvy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=5mW1LZ2L/2D7pBmoyJTekhmeKvz0QAzC6iLf7kElu9A=; b=rwgOZotUDxyS0U
	LfDGcI26SyijxTU9wSxqP8N5YTewFpsXB1t1j8w6ImbXuXr9Z2SQkCqSVXvVKahJcoZvkuw7dwRcR
	CCfaFdj7wjBqVmVVoCkJy8c6O0N0HiI8Zv0eRdmBYv5DSC/QH01WPLCAqGEz8gdCO+gJX8SVVJJQo
	8w+532rmf6zVpm4yVaaHV8cu240dBPFPHjcguUjR2eZ0Aq5NbwXLPbQQLFCjQud2E5h3pt3XvAnp7
	lTU58eVkAWjsWDYt3fqG2+bGYZ8RgeB076vWkyceFJWEXaVReUtXnXSKq9GMyKhL2Wb1wD3zawPUY
	P5GHlv5VtnnatRuKiu7Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeomw-00000004GmA-0iWT;
	Sat, 19 Dec 2026 07:23:30 +0000
Received: from mail-oo1-xc2d.google.com ([2607:f8b0:4864:20::c2d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeomn-00000004GhK-1nOl
	for linux-arm-kernel@lists.infradead.org;
	Sat, 19 Dec 2026 07:23:22 +0000
Received: by mail-oo1-xc2d.google.com with SMTP id 006d021491bc7-702fd86d674so2436842eaf.2
        for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 23:23:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797665000; x=1798269800; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5mW1LZ2L/2D7pBmoyJTekhmeKvz0QAzC6iLf7kElu9A=;
        b=NuukFCvy3iK0VQV+MKJO2UW5YwK97VUS+NsY1J0yuVi+59gwk044OZRETUfx4J5HwY
         NO2xo47nGVX/qC1O4pHcLVw370yY54R3P3E/1DCE7UZkiFRjyYGDGmUvYN2cPDPcV3Q2
         5g7pjKUpzfjTageUKjJ7cBrafnCnd0NTmbrY57bfg6ptFZx0ac/I2L8AUgpc2Pk/qBti
         8+ZyQwV3eEZevoQIgCOcDwlAGgBStHQ8EK/r4GVfZXBddC8ladZboMAGUjzNkZpxzQco
         VhyYpBnogySwsPOFZLVXO7krgeXw6wqI184NhG+T23mM+vlJWQ5rglDuotU3YYQ8SdPr
         aaLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797665000; x=1798269800;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5mW1LZ2L/2D7pBmoyJTekhmeKvz0QAzC6iLf7kElu9A=;
        b=r/DIm/Ns/c4BZgqkOQXRPwvv/jEtuB6mtM/IdRTkG3mUOy5vSYTAPMMuwFhI1ZEdR5
         TiV4kaLLfGX1wCqgXxaqiQ9DRJ0JMROGAnYvdEpWM5yAkfC2CoeI+CoTZPLQ+chZaXN3
         8QBKUnQlLLTEmh/eOIUSVVypS3QFSTenOnesxokW8uV+i5T5neHHtEFEMX0/NSGEVLH2
         y/wvbalsYdXGXhbesvR8+sistDxk6NjrUqeRFEqeD9xRUlN4j3iS7q3UTkD7vTXYTzui
         xUm8GAYppRsuyER0x3KBCE2qCGG3goCrKd7RHGWNWAi46+aDpBYWjhVxTOUqu8vruqgy
         5JZg==
X-Forwarded-Encrypted: i=1; AL+hErFI2t1/vQreM/999UywJMU0jcDqiU4VdpyQzhjcuTLFGm5S9JRSoI0XlTDh1AadJiKUGxJogg0POOaDT6Qd1a6u@lists.infradead.org
X-Gm-Message-State: AB4q+uF/A/PFZyAowiqBV5/kyVSFkKFV3jdufospw9ws5YndeqetdO8D
	OitShgh2pEkQ2jHv3sbsPdANvLhivIg2nDI014rzGfMQEnvP9+hEKkVZ
X-Gm-Gg: AZFdTZce5pJUzARfpmjJ/0lk0lYlcV22hAlDokoyZUvSC9XL4rCbWt61mgCZRinKUWl
	dxpDZ22TXgyKeJCwLG73kMD6GM45b1uxEJuBc6N4a2j58SJ6kFoxdlI5Pdo7e9MXQQYiZfRnTUl
	cvyrXtObNaQ8LgYdlPcnDrTz6eI4flixietslwgr5ncx+eCvXsr6Eek2mz+7MjAdgF6kx9CuXMl
	M+LOVdkAWorOPb9okIcuoe2SMjPRtKXf4GsV90kN4fJ1GPvBZ51M6bRxZPHL0WVkVEL031lyNYZ
	x3SVRxjAiKn7Pvb7hmAkxqE8VDEY4MF3NZhlMYjS5g+70XIZ/gV1LoK/qlcvXWur/29rXzpPsFs
	02Nx3Jk/Dez6JApK6EUpvCNz2PjWUEeR6yWdWAQkRi/7FKmmIy9MGWjnbTGqzVLlNNb31K+dhpb
	KjUoPX0pjkoC7n4m7LtxKNtkrYyTaBJR+FGIrtMQlTT1tUyjwNwvzAlGMhTgkpbBce1KqIyOR4R
	63ZeyjRGmNDzIF1mURVeFE9mw9vRqFhr8PTHMb+lInaqyo8bPLFQxU5lIGIKidCBDITqra57RpC
	6Vn89peJgxYLiLyvkkJ8KOuY9l58RY8eIgBo2g0oi87u68jqV1Tr7P7JYJUc/HBacECSWoMXlkA
	JBkWMP0IMuBllbljbVtdfJZJ/irw4B6vXbwda6q18/Z5DYyWAyxemSyVALCXPbwKgJYOf/bsKum
	LF4BghoO8fj/9VgfVYoFvJr0/ohpNXc9vxIYy3KRdjfp3RgEXpXlg90IWyGhYQhUYGMNkK01lk2
	Ig=
X-Received: by 2002:a05:6820:1382:b0:71d:fb1f:be3f with SMTP id 006d021491bc7-72eca5584e3mr452873eaf.79.1797665000334;
        Fri, 18 Dec 2026 23:23:20 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8664cfffe60sm1055416a34.2.2026.12.18.23.23.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 23:23:19 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sat, 19 Dec 2026 00:23:08 -0700
Subject: [PATCH v5 3/8] dmaengine: sun4i: keep active byte count out of
 queued residue
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261219-submit-sun4i-dma-callback-lifetime-v1-v5-3-7f67d9962409@gmail.com>
References: <20261219-submit-sun4i-dma-callback-lifetime-v1-v5-0-7f67d9962409@gmail.com>
In-Reply-To: <20261219-submit-sun4i-dma-callback-lifetime-v1-v5-0-7f67d9962409@gmail.com>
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
X-CRM114-CacheID: sfid-20261218_232321_530111_279129BC 
X-CRM114-Status: GOOD (  14.72  )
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



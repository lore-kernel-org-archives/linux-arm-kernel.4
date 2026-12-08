Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 518BD606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 18:11:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vVwm5m6U;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aZBnpI6N
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=skdMSLKGDi224oi7mBmbWFlCLbNz4HRt1pJxWwOCRj0=; b=vVwm5m6U1bgoei
	bEfOIYVEeVVAOuFdgfKQHAEU1O3sN/VXXjgN1KQ4sa6y3pwpA18NyrF+iauQKw9qgEsTft9P8AF/N
	9fd7vwokm/C27eC9OdLbWH8fR/FUCXXMYR8zfU8lAgNmuqjoHZegMvQ7GxOqERHtvHkMu4kePKmqM
	pkhphNgJM0eaR9a8ZwV8zmMf/f/mSKp0Ef7CB29C+QLYCkh6yJfkhC8SULIIrMqR+/x1FRKc2yoXn
	3O4h662brMgZXbK9E3ML6kB5am9aLvtOh4tMU/MS2W/g9I+nRwJ3PEt649hjs8bQVEE46soYKAFGf
	ZVyFC4zdDmIW1MumjORw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xazeR-00000009w14-0Ryl;
	Tue, 08 Dec 2026 18:10:55 +0000
Received: from mail-wr1-x429.google.com ([2a00:1450:4864:20::429])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xazeH-00000009vvP-1gtd
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 18:10:53 +0000
Received: by mail-wr1-x429.google.com with SMTP id ffacd0b85a97d-4acb44dcd7bso157992f8f.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 08 Dec 2026 10:10:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796753443; x=1797358243; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=skdMSLKGDi224oi7mBmbWFlCLbNz4HRt1pJxWwOCRj0=;
        b=aZBnpI6NwONswdDYPtHvV3S1cCkEJUjv0Y/JjoziorWLncxTA5qB+ZnVumDggASkBg
         le7mbYOt3BV23O0/CUlo3xQcQQ8KsaQVECgayXXMzj3zGVfhErJe+ZQ+GEAA+I9qbJ/k
         IM+r2iFEUZUDrVOrKN6fBGzupqQKu893tjisog3eMygKov2z40lxe4Feu7BUiwxVrOSX
         QrOhOdQzCxFdk7Ox2S+hllgi7SSFRfOHz/XOnTqfYxCCCRPOt1/lOx5Y7z95SvuhwKBy
         6ZbMGtGuC+0H0K5LyWgwox44RZ/NdV5EbATj2scccr5MEGWn7+5bfEPYYSe9BN6ynJxT
         IwwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796753443; x=1797358243;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=skdMSLKGDi224oi7mBmbWFlCLbNz4HRt1pJxWwOCRj0=;
        b=grkWclUHW+8XPj6GjLTgd0xCZ58b/yzhClN90msYN+zPNMdX+FaPhBMV4zufkpkOMF
         Aam6wIpDrU4/j8qKqo/5N9/mgPaidFVbWflNQu5c3G7MR+MoNjUTmHagioLAvFvgjaa/
         6JFCedmWfZHuoNBujUbApgjg00WDdoTRWavNyvCkT7VwmmjjnoczQnT7T/zk5gVlCliU
         GwAgo6GMX/ZVph9LZHOoEfDSAq84MtVPCymyHOaoDFx/qd/tAXIKv40nkA7HfS1BGvDx
         ZaTh6wLmwDHOH5DGFRCxo89XHpO7cSW4garUtRBa5pEfz9DhZPO94WcTrfyaIdVDTZD5
         b8rg==
X-Forwarded-Encrypted: i=1; AL+hErH4te0KT0Ad8ReFzh36kk0rt5S8CDhzj3sy1vmjmPZDuaWcCLcxK1tfIx5G1bUpirEFJ1WTKIskKuNobmoTXjUI@lists.infradead.org
X-Gm-Message-State: APuU4Z8ufRgScVvQF4bS/blm6BfTYw7Z4ldoz6wc1niNq8OjXRKPNQpf
	MG5zu79QHHexpwy2tFlfCfOFFdXzxMVGTmxLAOztE95I/96EWchEM/Q8
X-Gm-Gg: AZFdTZdE3CPUhmcZUaSOl+s+220sK1xRAeiekvwutRkeKpDRPoKRcw0TZLM5AR4pLuh
	F1sO+Lu4Vo3cSYIpONO0LzEQKvACjO/c4vz19eLkwUnVl27/Qedu31R/XbLPo8CzgxeihLrsUi5
	/K1jsgy+X+rzta/uMNhzQxGLwWY9niw82wQ5M97GQ/Nv3XDXStRJwB4Yd2NsGUew0FSEe/Ti6Wi
	0LNaAPvwySkpsz6oPFKEyJ0xbiH34iH8RhXlPF4LAh8Uz2TYxLuCfTvokQ/4woN/1E8By1+ZkyP
	Ur95e3vTV14oJ2V2kBz7iLjQSZPkzCSnwKNzKAPWrA1xWYheqkpmyD/WWVSxEdaHS/VcWq0vaOi
	9SAwLNQa/0VaBxvGKZ5HbHXY7Q4fBPci5/bvi11jORpH6LTch/yr4BvFJ073l/EdwdsHiWuDyAN
	/7EE3hDXaPzkHr1H1X8IVqbepn6ysnZcCrRmRpbsd5HjF97T0VcpjGgWXeQo0N0pLN3UDbEf9fn
	PotxGV4WAw+jXfZMwxeaqBtyfk4PV9zmAfipDFnVAyZIjz3km4hN1bv80+6OZTUyGEYokGsAAfE
	D0fmO35+AWY7spE8BKx2QzpO6UQtn9Y6n7Y+hjhA0euNgofjA/p91jHW
X-Received: by 2002:a05:600c:138d:b0:4a1:777b:8a12 with SMTP id 5b1f17b1804b1-4bc0ed34bf1mr3091215e9.14.1796753443380;
        Tue, 08 Dec 2026 10:10:43 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc0ecb97a8sm2446845e9.12.2026.12.08.10.10.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 10:10:42 -0800 (PST)
From: Mehmet Fide <mehmet.fide@gmail.com>
To: Andi Shyti <andi.shyti@kernel.org>,
	Oleksij Rempel <o.rempel@pengutronix.de>
Cc: Pengutronix Kernel Team <kernel@pengutronix.de>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Stefan Eichenberger <eichest@gmail.com>,
	Yao Yuan <yao.yuan@freescale.com>,
	Wolfram Sang <wsa@kernel.org>,
	linux-i2c@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	mehmet.fide@screeningeagle.com
Subject: [PATCH v4 3/4] i2c: imx: unmap the DMA buffer when a transfer is terminated
Date: Tue,  8 Dec 2026 19:10:35 +0100
Message-ID: <20261208181036.1795541-4-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261208181036.1795541-1-mehmet.fide@gmail.com>
References: <20261208181036.1795541-1-mehmet.fide@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_101046_645783_FEE4B02A 
X-CRM114-Status: GOOD (  13.49  )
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Mehmet Fide <mehmet.fide@screeningeagle.com>

The buffer of a DMA transfer is unmapped in the DMA completion callback
only. When the wait for the completion times out the transfer is
terminated, the callback does not run and the mapping is never released.

Unmap the buffer in i2c_imx_dma_wait(), after the transfer has completed
or has been terminated.

Fixes: ce1a78840ff7 ("i2c: imx: add DMA support for freescale i2c driver")
Cc: stable@vger.kernel.org
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: Mehmet Fide <mehmet.fide@screeningeagle.com>
---
 drivers/i2c/busses/i2c-imx.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/i2c/busses/i2c-imx.c b/drivers/i2c/busses/i2c-imx.c
index d8b4b1df2fa8..fbfabceb29ac 100644
--- a/drivers/i2c/busses/i2c-imx.c
+++ b/drivers/i2c/busses/i2c-imx.c
@@ -469,8 +469,6 @@ static void i2c_imx_dma_callback(void *arg)
 	struct imx_i2c_struct *i2c_imx = (struct imx_i2c_struct *)arg;
 	struct imx_i2c_dma *dma = i2c_imx->dma;
 
-	dma_unmap_single(dma->chan_using->device->dev, dma->dma_buf,
-			dma->dma_len, dma->dma_data_dir);
 	complete(&dma->cmd_complete);
 }
 
@@ -485,6 +483,8 @@ static int i2c_imx_dma_wait(struct imx_i2c_struct *i2c_imx)
 
 	if (result)
 		dmaengine_terminate_sync(dma->chan_using);
+	dma_unmap_single(dma->chan_using->device->dev, dma->dma_buf,
+			 dma->dma_len, dma->dma_data_dir);
 
 	return result;
 }
-- 
2.56.0



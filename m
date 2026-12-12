Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADC6F606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 12 Dec 2026 00:44:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=P7xuB0Oz;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AAgQmiCO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ASfsRMFqvdoyAzo2npxC68u35Zb3tJUIg1nTDmWIczU=; b=P7xuB0Oz2G5mXs
	ngS1X8zLHtP00CyEfDLN3UtAzLi6gXjQ+9eL1oMUz7NfEwM89gbi80LVHyBwdyDB07lVSVnh1XnQ2
	XR+yNW0OuYIAcq7SdO350Et2Uwi5/AXhef+5uEyCLOuaJL0DKuobsm59dREVMCbn1P+MNB9mbmChP
	bri26mUTohUuMr29hvAu/UO8SP58GtpsVyyAYizC486LH722JWBmKDfbcfs8j8Bs/vQGNNF8RLu67
	UjRLJMvfqiIucwyvieQqXfxGFSEXPYVGH7w8bOnCliNCZMzCLuP6gvLGPGYIAEffHAAdYibyAd8Sk
	fcBR7LDMZbujnI/AB9Nw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcBEE-00000002Gec-2FqZ;
	Sat, 12 Dec 2026 00:44:46 +0000
Received: from mail-wr1-x42b.google.com ([2a00:1450:4864:20::42b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcBEB-00000002GdY-2KXs
	for linux-arm-kernel@lists.infradead.org;
	Sat, 12 Dec 2026 00:44:44 +0000
Received: by mail-wr1-x42b.google.com with SMTP id ffacd0b85a97d-4ac109a8a12so838543f8f.3
        for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 16:44:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797036281; x=1797641081; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ASfsRMFqvdoyAzo2npxC68u35Zb3tJUIg1nTDmWIczU=;
        b=AAgQmiCO4CPxqz/4tAzEpI2z3npX2zLh/cVytVXTnK5fL+zELxGZEgTHMrlEFk3hMC
         G/xwXCe2nwyf7HiVyz1IPKaQSsR78WlA/nD9sSC5ow667Q/Mrm5NNJDgpuCQcMSvc+69
         X5wKXekNHfTidWXlv3Lghwq9NdeINh63v4WT6O2qUb1yt8iSwRm8pvhyUHfL2YvS+lPa
         NkaeYOEvf6NZ3EUHdpGs8c/JCueqOGqb9ExIk5XY72N79WTE1EtBhLDBG5BpN9Q6cn7L
         E5DsPNmy7ab9Owkvsy8w1Trpr+Lho/Ln1/slAyR+mfCDyWJOsWOUwJclkc2BssVKYSJq
         Sfwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797036281; x=1797641081;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ASfsRMFqvdoyAzo2npxC68u35Zb3tJUIg1nTDmWIczU=;
        b=aV9q047/ysurH+1pk1yMboKDYMStkMbz/qSVZ5G5vGMz+xcuKXXG7eJASB8cFc+Das
         lEopf5gxOipkvGns6y16f0pR9A2hBG5GpOsDh+wulPAyykrF6aKOArFSosJPSRUrTXBP
         85az1H1wTnlXK/AcpOsRc4ys06ZkrGMNnIUDRF5ngUTHUoJHLrTRpyenPiXwWCA4RDVB
         HodnX0vRFI/EGwwTJZB9Qa7WPaCVoEhobmPngYuu659+QlU+lv63a4ba1zCUKfuiu/ov
         t4l07ssC/Y/IpbqT0uNF4JbKKQ/+hGYGyA1tnqBFAUcuPXxdveqIuW/FD89yX2O7kXx6
         rrWg==
X-Forwarded-Encrypted: i=1; AL+hErGQnrNnIQf/Da8r5K0eVH9RqzRLIISYzsgxvNG8RTmKVTEOW6rbV5u9nHTfOQjFvJBp6iwpn3BMzQdzWOmjCJlY@lists.infradead.org
X-Gm-Message-State: AB4q+uGWnsSYqtpqIixLr/4I0AObh7mFEIqe6fznqXqPpgNtukcyTdhw
	4LObcezVxeeZgmEnWZfX66qsZHTMKIjbiq7pV8jZMxYL69DAEajo5tM=
X-Gm-Gg: AZFdTZcBepgNb3gEcSoCJKel3PoFQVDn+an09KN6fGH9IFphW3S2XPVz0ii906wXNHI
	7kl6KNhTLI9ZZorpW0V2fmoWXDGj9le0CY7pdFIQNkC10iN4bas1abIOu+WngnoyJS2KgAr3Sv5
	bFFifwCM9r0/G/XQTfgFs3/eLPQVvmkcLdUKqmSGH94qZPy0XfdmM8tiVeeGk0untx83CE7poe1
	+ML6Uk70tqnpIcEGmjqG+86gKLaZ2XjtZ0aHurEvx9FwaQVWXyVHgvPCQqp4BWb4pe6ZttwlW83
	JwHngNtUFHl5j7luw9nuNe2GY/uqGWyak+SkL8u2jotJsAIs/GlxjJ0g/eYL8EIXXQJkJp2UTfw
	khjxZoBfQ4x5LJcnFK4BOf3WDlAxlkFSDtP2/CKLuDGZUNvw4duTFz4I4IM3G2nrIFHfkEZXQbz
	B9fEELyE+HzvX+9aFqjnzm53uTrJ4KLjDIbVLrl4x7oL12dJQ1GWn6VqaNUqzwStXWaBZCVaOch
	40Ko5guorW/bJskgOjiKL3FX8bpOmhp/pJ/T2duKvZxpNilfK2KWeuNHDpgE8/1CKxI7ZaxT//q
	3UU/F70t0nn2Sv2uBHbwkUEMtGO3AS0cwDvEOWv0/z6Nhls2W0reI4FAWKxUVl27uaIZQ9s=
X-Received: by 2002:a05:6000:40cd:b0:4a7:150e:cfe5 with SMTP id ffacd0b85a97d-4e4e81934cdmr571359f8f.42.1797036281128;
        Fri, 11 Dec 2026 16:44:41 -0800 (PST)
Received: from gm-5411 ([193.207.133.9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e341e7ab52sm9159988f8f.28.2026.12.11.16.44.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 16:44:40 -0800 (PST)
From: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
To: Andi Shyti <andi.shyti@kernel.org>
Cc: Wolfram Sang <wsa+renesas@sang-engineering.com>,
	Qii Wang <qii.wang@mediatek.com>,
	Oleksij Rempel <o.rempel@pengutronix.de>,
	linux-i2c@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Marek Vasut <marex@denx.de>,
	Wolfram Sang <wsa@kernel.org>,
	Matthias Schiffer <matthias.schiffer@ew.tq-group.com>,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH 2/4] i2c: mxs: terminate and unmap DMA before releasing bounce buffer
Date: Sat, 12 Dec 2026 01:44:14 +0100
Message-ID: <20261212004418.25588-3-gianfranco.mariotti94@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261212004418.25588-1-gianfranco.mariotti94@gmail.com>
References: <20261212004418.25588-1-gianfranco.mariotti94@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_164443_607324_FA57BFEB 
X-CRM114-Status: GOOD (  12.66  )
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

Fix three DMA buffer lifetime issues in mxs_i2c_xfer_msg() and
mxs_i2c_dma_irq_callback():

1. On transfer timeout, i2c_put_dma_safe_msg_buf() freed dma_buf before
   the timeout path unmapped sg_io or stopped the DMA channel, causing a
   use-after-free during DMA teardown/unmap.
2. mxs_i2c_dma_irq_callback() called complete() before
   mxs_i2c_dma_finish(), racing dma_unmap_sg() against
   i2c_put_dma_safe_msg_buf() on SMP and risking a double unmap if the
   callback raced with wait_for_completion_timeout().
3. i2c_put_dma_safe_msg_buf() was unconditionally passed xferred = true,
   overwriting msg->buf on timeout or controller error.

Leave only complete() in mxs_i2c_dma_irq_callback(), terminate the DMA
channel with dmaengine_terminate_sync() on timeout, unmap sg_io in
mxs_i2c_xfer_msg() before calling i2c_put_dma_safe_msg_buf(), and only
sync back to msg->buf when the transfer succeeded.

Fixes: 62885f59a261 ("MXS: Implement DMA support into mxs-i2c")
Fixes: 5190417bdf72 ("i2c: mxs: ensure that DMA buffers are safe for DMA")
Cc: stable@vger.kernel.org
Signed-off-by: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
---
 drivers/i2c/busses/i2c-mxs.c | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/drivers/i2c/busses/i2c-mxs.c b/drivers/i2c/busses/i2c-mxs.c
index 0e634c23919b3..4bfd90e4383d2 100644
--- a/drivers/i2c/busses/i2c-mxs.c
+++ b/drivers/i2c/busses/i2c-mxs.c
@@ -174,7 +174,6 @@ static void mxs_i2c_dma_irq_callback(void *param)
 	struct mxs_i2c_dev *i2c = param;
 
 	complete(&i2c->cmd_complete);
-	mxs_i2c_dma_finish(i2c);
 }
 
 static int mxs_i2c_dma_setup_xfer(struct i2c_adapter *adap,
@@ -609,11 +608,14 @@ static int mxs_i2c_xfer_msg(struct i2c_adapter *adap, struct i2c_msg *msg,
 
 		time_left = wait_for_completion_timeout(&i2c->cmd_complete,
 						msecs_to_jiffies(1000));
-		i2c_put_dma_safe_msg_buf(dma_buf, msg, true);
 		if (!time_left)
-			goto timeout;
+			dmaengine_terminate_sync(i2c->dmach);
 
+		mxs_i2c_dma_finish(i2c);
 		ret = i2c->cmd_err;
+		i2c_put_dma_safe_msg_buf(dma_buf, msg, time_left && !ret);
+		if (!time_left)
+			goto timeout;
 	}
 
 	if (ret == -ENXIO) {
@@ -645,7 +647,6 @@ static int mxs_i2c_xfer_msg(struct i2c_adapter *adap, struct i2c_msg *msg,
 
 timeout:
 	dev_dbg(i2c->dev, "Timeout!\n");
-	mxs_i2c_dma_finish(i2c);
 	ret = mxs_i2c_reset(i2c);
 	if (ret)
 		return ret;
-- 
2.25.1



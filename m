Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF5F4606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Sat,  2 Jan 2027 17:33:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=e4dSMm3/;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XDXtbMLT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=fwxpqqrmxXJbSQVE9sCzlUiL3m/qOOfOwtPMph1pbiY=; b=e4dSMm3//WnbP4CvSNxWSWnJoE
	wARoWqcKdS9Qzsc+o8bWNOKAoQPNDEDSl+Z5s9+R7ITjla3IrSGFFW7DkUHH2SCVxbubrsEK6ZR1x
	AhD/vD+KZ9KdcrjMGGMfWJutTMiHGelA5aD38xj8/KbjDlDo0szxZYRdzcYG97bWberbdmXx98QdD
	7cYRA5WI0lqRxMnHDE8QDdmxHlTuYZEGe9wM2M1h942Fzwt2/+DYTwU8uX4Jr77KlpFW46z6/0/ON
	NAy7ZDvgV9my7UHm/EykQET4WJooul3rCVUNel4WfVaItwG6FW07axuuDSLIDc15bBVIHeo7p9cyu
	BGRyPgAw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xk2yO-00000002kga-1t1n;
	Sat, 02 Jan 2027 17:32:56 +0000
Received: from mail-wr1-x431.google.com ([2a00:1450:4864:20::431])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xk2yM-00000002kft-24xU
	for linux-arm-kernel@lists.infradead.org;
	Sat, 02 Jan 2027 17:32:55 +0000
Received: by mail-wr1-x431.google.com with SMTP id ffacd0b85a97d-4efc9afdbe8so5507679f8f.1
        for <linux-arm-kernel@lists.infradead.org>; Sat, 02 Jan 2027 09:32:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798911172; x=1799515972; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fwxpqqrmxXJbSQVE9sCzlUiL3m/qOOfOwtPMph1pbiY=;
        b=XDXtbMLTMU0LzkzMA/giV6LO17bd6bS4RJLN9u/hxNOWrjdXF6Y9mvwbbm0XCu9arg
         pV56ei5IJpGUYJeJE4y+gja4VCVi7cWQciGmXm9XmDcD4B26V1J/0lqHg2LUqpmFBv7i
         TD1c2ayZkVwR5X7LpUQ3+GOFRy54XFYElE6o7gzs7y2UBxgHnRSZPR4U0fHhsrt3pExL
         JU/rM5DFx+Bd1FTFKqHUhO13VMPAAhTeM50eOCPsNJDn+NBtv4tIPbba9NVDWrJBV1To
         kvr1RWTzX3GAXQrVvQ16/YQBDx+9fny8AxC2nZnOPiRJ8Ng0LklTVYVZQVC4le6a0AIc
         KNBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798911172; x=1799515972;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fwxpqqrmxXJbSQVE9sCzlUiL3m/qOOfOwtPMph1pbiY=;
        b=VZjl0FNkD03+nsIeYMdPjzA6oleTKITI7wfkaCegjM2zvuTenkTPNc1UA3PwUYQsTb
         6zaIuq/MYiDMFk6fj6YrhAVw049pKybct/ep7YGKstZRMEVQoRUeWpr2eXFGgp9V9Eg+
         1BPLbhEBjxNzjbepbLPXTJcZcajFZfgKu4knt3CMEOej7v+DTH9Qp+4ARrzmF9gsaIaw
         U/FBpbro9kJ0RRtcGZ/RF9kcxT1Pr0zGsbKRbeiv8G4U6SNncT6TJdMrIVTtideXKZpf
         /V1T6so1QlvoSnHqNg8j+fwTiwEv3NXlnqSeu0goZ+UozRdfuYivUxGsxlF//2yNUmOI
         K80A==
X-Forwarded-Encrypted: i=1; AL+hErHfpv2rCs8UcQai+cJedAT9oxXIcthE+zFioTlkVGzQLCMMyrD6UyaiQhOHRCim6q9TqCF5M+ihiybyhH116xN0@lists.infradead.org
X-Gm-Message-State: AB4q+uF2OOqajeGI8g4jtns+NM/XYeEo9YMoBeYOvYAGLfyVP0xeSt0M
	nVtVqoPWyBeJdlosPfKeJIDqidn/rOJAtr5dhFmEW/NcTEY5XtULsqWX
X-Gm-Gg: AZFdTZejYDQj9jAbAOVMQaL1XooF5+udYd+wO8guerJDLLhYEVEGM2mPUpGHeYB2R4Y
	3898nb70fETvYba/V+eeiYQVkkKsuxwodjuZTiZwEhXN/v9r3Dn8Bbsbw0BJfAdr7s8gsK3R7Mx
	eKYmcIQNrYqUJc21VKwKoR/m0Xp7uvo4Lt3XohbxR7IhmgQl5jQZ1JHRJcy2j6J3yzLUa+uR40t
	YW/CRCEHe6632sjes07YfPRPhYTs4B5w0+eXTo1PmINb050DtQLNyAwu56i5dqSKpM2YAKr4Cws
	8DpWHqU0a87O1wm/vS4X4rFZbmGARApPSdNs90ChDVGtZT7qsm6iWKdy8Asdh5ZsivbZfA3iuzE
	md4jNtGt/FBFu+OioaDpxG27wh22zwh4gqqIRTmPUoYhzeNzcepYOun7XxH1XBu9nDIPdn7LTUc
	GDRxQnG+1vM/s/l625V/g8Ec1fBgsT3F33P1vyWHUYYzxGeyMvx180ftfrjuoIGbKSuDUefrV4L
	eGLIH9Vu9uyE+IE06cJe9yL3zCb1yOhyu7hcpwhcR7j7ux1B3Y2uOYe0LClCt9qAYh0Zr3l23Xl
	O30KGmtEYVtdnPsiOoaz2M1eK1xAO/mO6rDdbqOW9KofctCkDbxPwV6cc66SAJpn0wjA4MXdML0
	vYNHnGUThfpDJwUcqeXkONVeqG+r5R30FcDclazD20CbECefGM9wyk/YdW2CTPibastdWty01s9
	2pnu6Cvj5hK2+TI5TKU4B/uCPRERIs1VA9wTuL47cDTz5NDCM=
X-Received: by 2002:a5d:59c1:0:b0:4bc:38c7:aad6 with SMTP id ffacd0b85a97d-4effbcc9eb6mr52766365f8f.36.1798911172281;
        Sat, 02 Jan 2027 09:32:52 -0800 (PST)
Received: from localhost.localdomain (89-92-160-192.hfc.dyn.abo.bbox.fr. [89.92.160.192])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff4c22bf5sm78760222f8f.54.2027.01.02.09.32.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 09:32:51 -0800 (PST)
From: =?UTF-8?q?C=C3=A9dric=20Nisio?= <cedric.nis@gmail.com>
To: Felix Fietkau <nbd@nbd.name>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Ryder Lee <ryder.lee@mediatek.com>
Cc: Shayne Chen <shayne.chen@mediatek.com>,
	Sean Wang <sean.wang@mediatek.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	cedric.nis@gmail.com
Subject: [PATCH mt76] wifi: mt76: mt792x: flush the interrupt ack before the RX poll
Date: Sat,  2 Jan 2027 18:32:33 +0100
Message-ID: <20270102173234.767-1-cedric.nis@gmail.com>
X-Mailer: git-send-email 2.45.2.windows.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20270102_093254_562756_94BCA796 
X-CRM114-Status: GOOD (  18.05  )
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
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FORGED_GMAIL_RCVD,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On MT7902 the last packets of a burst are often delivered only when the
next packet arrives, for example 9 ms late with a burst every 11 ms.

The IRQ tasklet acks HOST_INT_STA with a posted write. If it takes effect
late, it also clears the bit of a packet that arrived after the last look
at the RX ring. Read the register back so the ack is done before the ring
is polled. The read usually takes 2 to 5 us.

Tested on 7.3.6 by sending bursts of 80 packets to an MT7902. Without
this change, the last packets came late in 39 of 1631 bursts. With it, in
none of 1584. The late ack is inferred from these tests.

Found, written and tested with an AI assistant (Claude Opus 5.6).

Fixes: 5c14a5f944b9 ("mt76: mt7921: introduce mt7921e support")
Signed-off-by: Cédric Nisio <cedric.nis@gmail.com>
---

More about the tests, for the review:

- Setup: MT7902 (14c3:7902, mt7921e), 6 GHz, 80 MHz. Bursts of 80 UDP
  packets every 11 ms. The readback was switched on and off in turns of
  2 s by a test module that replaces the tasklet, on a CachyOS 7.3.6
  kernel.
- Throughput is the same: UDP 514 Mbit/s with and without, TCP 473
  without and 478 with.
- Cost at about 80 Mbit/s: the read runs about 3800 times per second,
  which is about 0.9 % of one core. The poll starts 3 to 7 us later on
  average. Power use was not measured.
- This exact tree was only built (x86_64, gcc, W=1), not run.
- Other chips that share this tasklet (MT7921, MT7922, MT7925, MT7927),
  driver unload and suspend/resume were not tested.

I did not see the late ack on the bus. Can someone at MediaTek confirm
that a late write to HOST_INT_STA can clear a newer RX bit?

An alternative is to look at the next RX descriptor after each poll and
poll again if a packet is there. It left no late burst either (0 of 881)
and needs no extra read, but it is about 7 lines and covers only the RX
data ring. I can send that instead if you prefer it.

The same change is proposed to CachyOS:
https://github.com/CachyOS/linux/pull/32

 drivers/net/wireless/mediatek/mt76/mt792x_dma.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/net/wireless/mediatek/mt76/mt792x_dma.c b/drivers/net/wireless/mediatek/mt76/mt792x_dma.c
index ab9091e..fc03766 100644
--- a/drivers/net/wireless/mediatek/mt76/mt792x_dma.c
+++ b/drivers/net/wireless/mediatek/mt76/mt792x_dma.c
@@ -39,6 +39,8 @@ void mt792x_irq_tasklet(unsigned long data)
 	intr = mt76_rr(dev, MT_WFDMA0_HOST_INT_STA);
 	intr &= dev->mt76.mmio.irqmask;
 	mt76_wr(dev, MT_WFDMA0_HOST_INT_STA, intr);
+	/* flush the write */
+	mt76_rr(dev, MT_WFDMA0_HOST_INT_STA);
 
 	trace_dev_irq(&dev->mt76, intr, dev->mt76.mmio.irqmask);
 

base-commit: 238127baf88779c7d6c4656baca0882affd8276d
-- 
2.45.2.windows.1



Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5A69606A695
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 17:35:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fsMHIb2t;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CGpGXbjS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=J9ctcuRWM9CeJOwHrPRYmvfhLOdulAoA1eAmdEJJM1U=; b=fsMHIb2tYlGseo
	PufxbwaP0Fe670unE2GkXo1GnULysoKmW7rtb9fjC8+2IXDnui6G8kOgNQ8TCEl+PQ1GlsNt7Zn9L
	2fMEv3lP+r1qReBgtpB5MyTSgMqvjoU9GKwIgjxCiusmRGFFdkwRaoUh/uBracZ5dmzqHkb8Jsdtz
	j8OGU3+HaGsNrEAyV860zTcSWL0oRia6tlRr0wC4XpcNJu0rLHD6tuqOPjsfkNdKR+0dkAgjZ3eBz
	0482J/b4+YtoGmdgLSnpS1QsOfMIsBZrL4jRi3qjCnK37z2HAwo3mK+lOipjhLByYiv/JKX5opa8J
	VKF92+IddT9+yHXY2G3Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY5HG-00000005U0T-27k6;
	Mon, 30 Nov 2026 17:34:58 +0000
Received: from mail-oo2-x08.google.com ([2607:f8b0:4864:31::8])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY5Gg-00000005Tj3-40V3
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 17:34:24 +0000
Received: by mail-oo2-x08.google.com with SMTP id 46e09a7af769-860f8b7b943so3896890a34.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 09:34:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796060062; x=1796664862; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=J9ctcuRWM9CeJOwHrPRYmvfhLOdulAoA1eAmdEJJM1U=;
        b=CGpGXbjSH8KBNsy7MEu18xujfGOagUbV0yDMiVmN5krWPBXt7RCrxUPcIMM85kN3xH
         jr6wOd9niLbKgg14pFrY++ClWngC6IlNBn4mrNa/MsYC9xxcgSX5tZ9IZdoY0dmglMMR
         O8vWEdCipSsJWl1za67PubUnvluaIn5cN/50VwDto1WcD8rQ7txFAZlx7Fj2vSTX01pK
         N8PS8DdUltfHKB/DBWi+M7IBCEAxeBG96XmqDS6NRBx4K59paO/0ubsXjJdjysx4j8MU
         EhGYS0a/P4xZxUy7Y+wslQYReO8GDg4HF1SbVA611yneD/jds9sZc/EWfp9tcCjysApE
         ob1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796060062; x=1796664862;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=J9ctcuRWM9CeJOwHrPRYmvfhLOdulAoA1eAmdEJJM1U=;
        b=A71BADci+C4tO1txgw13Lb+Z4ce4aAS+3L3udOi0mWuBocNWzg6CJk5WF8tVXou2os
         c42acP+C/XChXY2Krwnc+/ZeBgPOKWjzpHDAyTvbxxIlE5XMNGyYVZElO2fibPaMTx4u
         ixQWPLwMXCk+nNb4d52ZJquq3QZs29mM9LaAxN49RnGgt1u8cdQtUbMl1CuFrY6rvegE
         e3TFgaH8lWiD1nfpU07zNH1L1I04sTKtXcxfluoXxGJvsOherDlmUtAwLMdqmO90LQ9k
         aGsAs8pCM4JAciR/W/Z2NZoSTX+Ke/KiF4KqZoSTVuoVxitiYt+xndwymmIgvl0n5EId
         bKcQ==
X-Forwarded-Encrypted: i=1; AL+hErFe4GraThTuqnEL9so/h9Hpzphr0Vz/2J+jpawDucSq/9rJ0RzFvIddtnmCkXk745IwUSx6BXwi1pZ/fDMe/IJZ@lists.infradead.org
X-Gm-Message-State: APuU4Z+RfXOAz9zU1CvOrvI9KH7Y0BRP5HfQoWQtGicDxYq5LuuJa42H
	89hHzzAM7z+cVPHuYmizKYbYFILGQYlVDx8EErYytGVkYna9IvVVKdAdacx6aToX1Xkt8g==
X-Gm-Gg: AZFdTZcWisEjGYRRsqMhSrbI0niY6QrvPmuMUJNHm3QO3QRJYRL7s9v1QhLWpIlrCt5
	iJ3q4q7qZJLWSweBcly6XCUSCM8vrky/cxLYvCqt+FyB3ecYfBedUtqBQnbfW2D8zQFGZeqo+hF
	j7tRgkuSnVIWSA0DhiiRP1zYIG+dCZz4+tVf/48PDao/Cg7IhGHEFWhUw4xkTOUagcHzwHQFUuj
	RqFUHYeyjt7ny4QLzVsugrcJbPclaIcLnd0qc7GBUXBdD2+PRvUws3LB+eG5Wr+UyzD67/yGBu5
	RDDvg74m7sIfF0tb4aS8tmh9wLmYKss4PijVb5ezE3lGA1yxDTCqcQLtDEgs1twrUWfKnABaAlc
	GtLOOEqt9NkulD2haSwAe565LaYxfe1o/rKM/0mXcqazhQRDlicpuc/UbfvStS9Tz1bW3OqncM5
	loHIi4Hp6eSzMTc5j3ABmWo+S6LgNay5on84iHMQ1CwNiS4J6UYBXRzsdlyy9WnGnVZo0i5rNbE
	J1Gjkur3d9UXQOmb7ziSMqoYRIeqgbu+NaupJa2bJ0sTlhp0qcxPa7UjGSDPmsD61x58F702CzS
	HSXKji1l5SKSUoCdqLjtgd10s0VIEiVKSwtPEoHyL4kFKmFAxNHi9M2Ko5NsNKJgUSeRRZ/G5uW
	wNmjWohwI6VKTgiqkqk8=
X-Received: by 2002:a05:6830:2705:b0:862:9f06:8663 with SMTP id 46e09a7af769-86315646d1bmr36652004a34.10.1796060061856;
        Mon, 30 Nov 2026 09:34:21 -0800 (PST)
Received: from [10.10.18.223] (wsip-64-207-253-118.tu.ok.cox.net. [64.207.253.118])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863168bdc75sm26121126a34.8.2026.11.30.09.34.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 09:34:21 -0800 (PST)
From: Ryan Brue <ryanbrue.dev@gmail.com>
Date: Mon, 30 Nov 2026 11:34:15 -0600
Subject: [PATCH 3/4] wifi: mt76: sdio: wake the status worker only for
 completed entries
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-rbrue-sheldon-upstreaming-mt76-sdio-idle-v1-3-a3eab86bbd8c@gmail.com>
References: <20261130-rbrue-sheldon-upstreaming-mt76-sdio-idle-v1-0-a3eab86bbd8c@gmail.com>
In-Reply-To: <20261130-rbrue-sheldon-upstreaming-mt76-sdio-idle-v1-0-a3eab86bbd8c@gmail.com>
To: Felix Fietkau <nbd@nbd.name>, Lorenzo Bianconi <lorenzo@kernel.org>, 
 Ryder Lee <ryder.lee@mediatek.com>, Shayne Chen <shayne.chen@mediatek.com>, 
 Sean Wang <sean.wang@mediatek.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: linux-wireless@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 Ryan Brue <ryanbrue.dev@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796060056; l=2436;
 i=ryanbrue.dev@gmail.com; s=20260906; h=from:subject:message-id;
 bh=P9Myz755tjTtw8v/zG38fnU7F0IZEgbeFt+mmiQhezg=;
 b=cBjWKb0ircF8IksVph3wFNbKj0GSgM44wwm5hUy7mk6dtH+AXN+1tBH95G5gJe96FKcoPIInI
 CbZfCJMh0QeDAVpaRwYIYYC6qU8JOlIJehzZvjpwHWFKmhghn8WGino
X-Developer-Key: i=ryanbrue.dev@gmail.com; a=ed25519;
 pk=KsUvVaP//v/2q+ZBuacc7cLbsyEYn+AD71Sn28oZWKo=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_093423_016361_703EDC25 
X-CRM114-Status: GOOD (  15.81  )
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

mt76s_tx_run_queue() schedules the status worker at its end whether or
not it took anything off the queue. The txrx worker calls it for every
data queue and the MCU queue on each pass, and makes a pass for every
interrupt, so the status worker is woken on every pass and, on an idle
link, almost always finds nothing to do.

Schedule it only if the queue's first pointer moved, i.e. this call
marked entries done, also when the SDIO write fails afterwards. Entries
completed by an earlier call already scheduled it then. The loop stops
at q->head, so it can't move first by a whole ring and leave it
unchanged.

On an MT7663 SDIO module (mt7663s) on an idle link, the status worker
woke about 1100 times a second before and about 200 after.

Signed-off-by: Ryan Brue <ryanbrue.dev@gmail.com>
---
 drivers/net/wireless/mediatek/mt76/sdio_txrx.c | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/drivers/net/wireless/mediatek/mt76/sdio_txrx.c b/drivers/net/wireless/mediatek/mt76/sdio_txrx.c
index 3f314e8e1e69..896d5060a558 100644
--- a/drivers/net/wireless/mediatek/mt76/sdio_txrx.c
+++ b/drivers/net/wireless/mediatek/mt76/sdio_txrx.c
@@ -247,6 +247,7 @@ static int mt76s_tx_run_queue(struct mt76_dev *dev, struct mt76_queue *q)
 	int err, nframes = 0, len = 0, pse_sz = 0, ple_sz = 0;
 	bool mcu = q == dev->q_mcu[MT_MCUQ_WM];
 	struct mt76_sdio *sdio = &dev->sdio;
+	u16 first = q->first;
 	u8 pad;
 
 	while (q->first != q->head) {
@@ -263,11 +264,11 @@ static int mt76s_tx_run_queue(struct mt76_dev *dev, struct mt76_queue *q)
 			err = __skb_grow(e->skb, roundup(e->skb->len,
 							 sdio->func->cur_blksize));
 			if (err)
-				return err;
+				goto out;
 			err = __mt76s_xmit_queue(dev, e->skb->data,
 						 e->skb->len);
 			if (err)
-				return err;
+				goto out;
 
 			goto next;
 		}
@@ -303,13 +304,16 @@ static int mt76s_tx_run_queue(struct mt76_dev *dev, struct mt76_queue *q)
 		memset(sdio->xmit_buf + len, 0, 4);
 		err = __mt76s_xmit_queue(dev, sdio->xmit_buf, len + 4);
 		if (err)
-			return err;
+			goto out;
 	}
 	mt76s_tx_update_quota(sdio, mcu, pse_sz, ple_sz);
+	err = nframes;
 
-	mt76_worker_schedule(&sdio->status_worker);
+out:
+	if (q->first != first)
+		mt76_worker_schedule(&sdio->status_worker);
 
-	return nframes;
+	return err;
 }
 
 void mt76s_txrx_worker(struct mt76_sdio *sdio)

-- 
2.56.1



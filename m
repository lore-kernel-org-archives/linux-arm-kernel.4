Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDC1A606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 01:05:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Gw5mxEvw;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dIdq6Rzf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=+oyq9nO7soiapw2Q/N9V+TuWxFFA4c4jPnCrocIS2qE=; b=Gw5mxEvwcPvoT5
	NQmqHVBGjmxuqx4AB7q9HHh+irpjvVxChur6n9FmKCPCkTDJHbLjgE7u+RhidZr2haWM143kt/AAy
	mLYFcxKKMEj5GVBStDZo/CCtQpNnkN4ck05qZ2/cGNDD2Lrq/bkRukP6YBd5QUXdGHr+BNvdkAfef
	LhwaP2X3IRqddg3mDcroCZ9cE6UYblQcTpTIKKiVezyon60/DELKfIW/Swadl98fdhRa75JwqfckH
	/flmyYyXzlPMxq0aLtlNtVfnVZjry9uxmUsljNF6GQ/xJV7BhHE15WPgdj1USRtBluVrRsSSYFmYZ
	A4Os5TeG8PG7/i2Um0CQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbp4b-0000000Gxht-4Bzj;
	Fri, 11 Dec 2026 01:05:22 +0000
Received: from mail-pg1-x52d.google.com ([2607:f8b0:4864:20::52d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbp4X-0000000Gxam-1i5N
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 01:05:19 +0000
Received: by mail-pg1-x52d.google.com with SMTP id 41be03b00d2f7-cdd9d0c9bbdso317105a12.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 17:05:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796951117; x=1797555917; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+oyq9nO7soiapw2Q/N9V+TuWxFFA4c4jPnCrocIS2qE=;
        b=dIdq6RzfqzzZmVhw0uSNw/EFlz6t+IdQCJcidOPs2h46lxwcloOhmrAkhx+oVyv3XT
         PtKtZZeGVXwFzyCl+LC2Cv04m3KeN/JhMgcNKK8/DvhpmPxxlH0kYAacyE/TnQuG05jk
         yxHWL9yafLrW5/uSu4Wxys3SjJ9543fxeGxleqB5JckLkLLXeHaz+/g3/uj1Z4KQ3ZYn
         wiM3Hgc+C6KnBMSMYPVpmGS4QjsmEhTnooq+1zgtNNV/ru63d6+fnjDOixPNEcGwjYpH
         MeHPBfnm1a2+o/BckSM1b9Km8ooUgdeI8GagBGhazNARPCevoJ/Ea/uryHsyhk8s8RtL
         XnRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796951117; x=1797555917;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+oyq9nO7soiapw2Q/N9V+TuWxFFA4c4jPnCrocIS2qE=;
        b=0Sn6A34P51Jc4t7vq4I3yyGRnMHceNTU3saGSH5Dh7gDQhuvlORXxR1ooA42dk5gaQ
         DDkXxrKAlvx/67fyQ7fYVCIaJhHFH1z3WTi29OIylbUHC0rjNE6B8fSSNb9p9u/ycf+I
         IEyHjrfJ5ZMcDZ5ZyjwsFauHPHIRw6lN8CmOe4sTUO/grdcuge2DpuXhwfWEhdaCdNRL
         ZMnlbTrJPOpaFa9umBVtEDFrVAIdpbTWyUVPSq8n27vDw1T4kmGn2S+1GAoPRcmiIu9g
         J2KsVgWar9a6hGXExTY2gXEIhIqIkBRq0f0VRWJFFu5Rj0yBRdGNJkiEstAyI235FVmt
         gTsw==
X-Forwarded-Encrypted: i=1; AL+hErF2PkoVV0YW9CRhCEL6ilN1FukqIQ9YQIILeTpKVM+Q/hpNlRN0GCCGcSeImGL6//qGrpuLM8RzESy2xu2qSIKu@lists.infradead.org
X-Gm-Message-State: APuU4Z/+yYyd/bNCYNYDYTfVg6U0Sk/4c5LThGUmB7yIv+Q0/Pt8iLaU
	o+FbpHyo+GMFejjNy/7CKypyyJB1DP4ddPuLA1Od33+rtAMxSBFvFdGf
X-Gm-Gg: AZFdTZd6ROF5QcXrXnM+4706wz6+CqbYMyna/1jsEln3ys4SlZvEUSTA0YoLXaj1pa5
	6ROwfw96lTwAFB2SwH02992Le6QMhzRFuEd7a9T28hquLPLu5BAqlX8G/YHNDhtPfxG3+JUpy7l
	7ioJGmbEAkqmz3jrfMk++k84IGYQdqJ4urvqBmtalr22qAT/4VOoOfIrYwfqfH0eiNemaJmXWIJ
	RlW9o2nurt35gl7jGRRO2tjfR969U08wbHqCUgZJ2ydc2sVN4dEooK53oXShtWAtIfDsmuajbd0
	btVzlYl4cgNZAyKglWUqnP26HoYP95wQNbTWbLnjQceDfrJ2b46LkSA1ZUX2Z08HfvXZDzFgRU+
	SIy/aqDQ18pmT9076zmOjwpnGXGnFxWfr3YE0PoFK30pMES2MvtBRSzGsXV+tXQlXwlhy+UB3Dt
	NoAJAelp24vfbuRlSY8zALWDd0KltPp6kpytHaCgsaXuyXgVyGL64oG/4sgnJM1ckcw15a9rF6j
	0Khs4sAtzV8rK8NlDICvLAKbNPHFsv0z1r6DnsGwcZENVnGeyUHgBFsBOkpOUZUWXUFRa+PAONo
	1Wc9zwinctMUxQ66c+DQDEU7+1Y/iNVEyBdMuXcwI9hxUbr6wqySg3sOILO7MASQYREoz8qyTwW
	ArnV2zuP/Lu7Tvz1arCmD0+b3fMoKHaxG4hYMgJIZOVq8r8eySb1VG4xNnOocs7Got72XNZtSNH
	60h2WCtjR6wMISZr/OrvBhRh/i6oPRrXUcNiK/tl2ClingXoa2dO2OqmfvHCg=
X-Received: by 2002:a05:6a21:e113:b0:3fa:ab6:3879 with SMTP id adf61e73a8af0-41f3299cb5cmr1002153637.49.1796951116690;
        Thu, 10 Dec 2026 17:05:16 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce195ca9578sm331872a12.23.2026.12.10.17.05.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 17:05:16 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Felix Fietkau <nbd@nbd.name>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Ryder Lee <ryder.lee@mediatek.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Kalle Valo <kvalo@kernel.org>,
	Stanislaw Gruszka <sgruszka@redhat.com>
Cc: Shayne Chen <shayne.chen@mediatek.com>,
	Sean Wang <sean.wang@mediatek.com>,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Subject: [PATCH mt76-fixes v2 4/8] wifi: mt76: keep skipped txqs scheduled while off-channel
Date: Thu, 10 Dec 2026 17:05:01 -0800
Message-ID: <20261211010505.625785-5-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211010505.625785-1-rosenp@gmail.com>
References: <20261211010505.625785-1-rosenp@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_170517_501578_00734386 
X-CRM114-Status: GOOD (  20.06  )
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
X-Spam-Status: No, score=-21.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

mt76_txq_schedule_list() takes a txq from ieee80211_next_txq() before it
checks whether the phy is off-channel or in reset, and skips it if so.
ieee80211_next_txq() has already taken the txq off mac80211's schedule
list at that point, and only ieee80211_return_txq() or a new frame for
the txq puts it back. The txq is never returned, so the frames it holds
stay queued after the phy is back on its channel, until another frame
is queued to the same txq.

On an MT7612U station, any frame queued during the off-channel part of a
software scan was stuck like this. With a single ping running, that took
the link down for 4 to 27 seconds after every off-channel scan: one
frame sat in the TID 0 txq for the whole stall (mac80211 debugfs aqm
backlog 1), no data frame left the radio (air capture), and ping's
sendto() failed with EAGAIN because the stuck frame held its small send
buffer. mac80211's QoS Null probes, which don't go through the txq, kept
going out meanwhile.

Return the skipped txqs once the scheduling round is over, so that the
tx worker that __mt76_set_channel() schedules after the channel switch
finds them again. They are not returned right away: with airtime
fairness, ieee80211_return_txq() puts a station txq with frames back at
the head of the schedule, where ieee80211_next_txq() would find it again
and end the round. On a device with several radios sharing one wiphy,
the txqs of the radios that are on their channel would then never be
reached.

With this, over six off-channel scans with a 10 Hz ping, the longest
gap went from 27.3 s to under 0.9 s.

Fixes: 716cc146d580 ("wifi: mt76: add multi-radio support to tx scheduling")
Link: https://github.com/openwrt/mt76/issues/1144
Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/net/wireless/mediatek/mt76/mt76.h |  1 +
 drivers/net/wireless/mediatek/mt76/tx.c   | 33 ++++++++++++++++++-----
 2 files changed, 27 insertions(+), 7 deletions(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt76.h b/drivers/net/wireless/mediatek/mt76/mt76.h
index f52a0e2246be..a6c0ffbbea45 100644
--- a/drivers/net/wireless/mediatek/mt76/mt76.h
+++ b/drivers/net/wireless/mediatek/mt76/mt76.h
@@ -424,6 +424,7 @@ struct mt76_wcid {
 };
 
 struct mt76_txq {
+	struct list_head skip_list;
 	u16 wcid;
 
 	u16 agg_ssn;
diff --git a/drivers/net/wireless/mediatek/mt76/tx.c b/drivers/net/wireless/mediatek/mt76/tx.c
index b022d3843473..2fed74fdfb57 100644
--- a/drivers/net/wireless/mediatek/mt76/tx.c
+++ b/drivers/net/wireless/mediatek/mt76/tx.c
@@ -572,17 +572,19 @@ mt76_txq_send_burst(struct mt76_phy *phy, struct mt76_queue *q,
 static int
 mt76_txq_schedule_list(struct mt76_phy *phy, enum mt76_txq_id qid)
 {
+	struct ieee80211_hw *hw = phy->hw;
 	struct mt76_dev *dev = phy->dev;
 	struct ieee80211_txq *txq;
-	struct mt76_txq *mtxq;
+	struct mt76_txq *mtxq, *tmp;
 	struct mt76_wcid *wcid;
 	struct mt76_queue *q;
+	LIST_HEAD(skipped);
 	int ret = 0;
 
 	while (1) {
 		int n_frames = 0;
 
-		txq = ieee80211_next_txq(phy->hw, qid);
+		txq = ieee80211_next_txq(hw, qid);
 		if (!txq)
 			break;
 
@@ -592,8 +594,16 @@ mt76_txq_schedule_list(struct mt76_phy *phy, enum mt76_txq_id qid)
 			continue;
 
 		phy = mt76_dev_phy(dev, wcid->phy_idx);
-		if (test_bit(MT76_RESET, &phy->state) || phy->offchannel)
+		if (test_bit(MT76_RESET, &phy->state) || phy->offchannel) {
+			/* ieee80211_next_txq() took the txq off the schedule,
+			 * and only returning it or a new frame for it puts it
+			 * back. Return it once the round is over: returned
+			 * now, it could go back to the head of the schedule
+			 * and end the round before the txqs of other radios.
+			 */
+			list_add_tail(&mtxq->skip_list, &skipped);
 			continue;
+		}
 
 		q = phy->q_tx[qid];
 
@@ -606,8 +616,10 @@ mt76_txq_schedule_list(struct mt76_phy *phy, enum mt76_txq_id qid)
 
 			ieee80211_return_txq(phy->hw, txq, false);
 
-			if (unlikely(n_frames < 0))
-				return n_frames;
+			if (unlikely(n_frames < 0)) {
+				ret = n_frames;
+				break;
+			}
 			ret += n_frames;
 			continue;
 		}
@@ -636,12 +648,19 @@ mt76_txq_schedule_list(struct mt76_phy *phy, enum mt76_txq_id qid)
 
 		ieee80211_return_txq(phy->hw, txq, false);
 
-		if (unlikely(n_frames < 0))
-			return n_frames;
+		if (unlikely(n_frames < 0)) {
+			ret = n_frames;
+			break;
+		}
 
 		ret += n_frames;
 	}
 
+	list_for_each_entry_safe(mtxq, tmp, &skipped, skip_list) {
+		list_del(&mtxq->skip_list);
+		ieee80211_return_txq(hw, mtxq_to_txq(mtxq), false);
+	}
+
 	return ret;
 }
 
-- 
2.56.1



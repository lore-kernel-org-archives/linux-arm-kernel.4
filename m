Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B895B606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 12 Dec 2026 04:56:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=BWs84k36;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z/7F0nZt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=MU7k/AtFvEx2Dt6vkKlO/Nb7EYwTOLGS7UAyksqsd08=; b=BWs84k36/0c/2V
	LB99gcIs6euTuy6Z5EqcPDQA0ZIxv2bo18YqYupl/JJczMg1ZSmlYURgmg96+Ha6SMPn7f2gd22M0
	0pX8wLcYGk4ZqaRAMIpjVlEzZ7tzfX/EUl+hB7DYRRcEnD4cEo4XSdWSjR4fYwdWZGGFypnbnjmz9
	cGvDpznpsB8j/M3hEzNRR2xYL6x/gMM2alc9yJhDowAwhuPvAd+DgqvRxPrI92EWh217u71/SRSwn
	4Sa5xUcWe5bJapprI//S0rxA/EePxiDYDzND+nGm/XuxaP/9FtyFVr6yzNsphJN6w4Ezj6krPSwwh
	3xPS3+JGCeE7TT3ODaUw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcF9K-00000002VkE-21YE;
	Sat, 12 Dec 2026 04:55:58 +0000
Received: from mail-pl1-x62c.google.com ([2607:f8b0:4864:20::62c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcF95-00000002VX0-1xes
	for linux-arm-kernel@lists.infradead.org;
	Sat, 12 Dec 2026 04:55:45 +0000
Received: by mail-pl1-x62c.google.com with SMTP id d9443c01a7336-2f49818eafcso3781045ad.0
        for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 20:55:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797051342; x=1797656142; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MU7k/AtFvEx2Dt6vkKlO/Nb7EYwTOLGS7UAyksqsd08=;
        b=z/7F0nZtM2pCU8NmpD8aFES7d6E9FjQ3oSKtjFJ+IqCTw111lHnjP2ulmaJ7F0NDm5
         Skt/mmLt4lazfGKULMwiGVRgx5aQdI7DxppElXjGxseRyFbzwcPXd5ugqF4Ip6w4srXU
         BbtOX3DLRKJH7vvjH3LQmc+CbdmaGufeDS2+zSdlZNhttf/teWVvj7km6ab5oNQ9GWaH
         FGPiJhdlY8/d5mZrWmB8r7IRsUqa9GX9QTuHJFhP9n+tzRogwGS9uKr+DgKpv8j3aGpr
         hNDCRW9LiHbaZ4pfqg5M45WraKFig1CNOdVoIsGyXzzh7orv3RyTy7wW1LdVANv0T8BL
         A51A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797051342; x=1797656142;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MU7k/AtFvEx2Dt6vkKlO/Nb7EYwTOLGS7UAyksqsd08=;
        b=La8Ms2zM87xBflCqa1/bpkGVMXkY+mUy0pYGtczT8oEJDFHKXYGJ1W2BIKZf+Meh2Q
         Ij5LYykkgYP/bI3kN6+mvGkkNyUhoeS7LmI/3B2WOeW1GVz7RkuMcTreMwQIf6AW1vPN
         3gYSgqJ0mwRs53FtXnheolAd3Rnzs1hK2cOmPQOZziTQvMQfvj4xsBMuZ0pzZVzWhj5T
         lRaZT6mMRmTlEs4tix4VK1Z8S/brfNaqEkJiYRoluSyXrQNMk3ZADkJYvFINdqlQYMoL
         wxP2Gq2iXv0RPH0ibS2HDF+b9IpImCZfpeFDUrlNio537pKFvUX8IZjDYcJW9vVS3ya1
         8eKA==
X-Forwarded-Encrypted: i=1; AL+hErE+PS7Y4G9XqFumcnsDEjG5dGqEJUjo4lEwKehsPjFrvPRSvziO7BRNQZElNXh9CqsASn5MZG8Ry9v4/x1O0Q7P@lists.infradead.org
X-Gm-Message-State: AB4q+uGUyVeMXkyH0H5XFcOmIvgfav/AKmCwklbP24kpYpdNLDooF0bx
	owQyXfM+YThfpZrdWqnfBjRESOAyzhtWqdc+li7+InVfTwMhWusBfXsv
X-Gm-Gg: AZFdTZd/RqdmlKHPDfa/Iy7Ay/NWMSRhw3Ok71ebfNu79XfgJE6PhFHTfYT+3qcCo4R
	F8ILF/RySa8ippQSuurpSTDdraarEFSP1BQDrlvGOkEKN4roKrenXH7TjuOlSeeZYzbXtVJu9b0
	ZARZRIsw0JXEuN4aAqrT3jXKu5wjo5o+V+fD2XRktpohBZFz1nBrA0LQroCDsKLj4xfY34KLHCi
	+Lbgtfmky973YIQVuznbDmpkopQQqeu8Q18uEIFbVmozci9o9sj46Wlh5w4nmSnb/4EgipmPYLz
	SKZ+pu2EWfqYii0v7gIVjX8nvK6sZtkSvzPo/0o9kURAnyNf+aW8rywCApcDw9z03ktt/iI0AP+
	8Mei9fCWvm8BpXKEomlcjlsbLPO2LuNe84LIeN2ygsHOrbFkDoES8s4LXb6mR4I4GqBlmEQ8BvR
	P3Hqmryy/RpheEFV1f4C5ffHFOO9psszedhBDkzgmNP+SIajOzVqwUSmH0dCz/PgnTr+0EyYuNg
	Rp2aT2qdxGQ+DOSOUpTP5d+r7vOGDv6+TrPIZl9tQI5z9A7HVTbM7h6Bu6SdGcHulduBdM/JaCD
	PEyfUPjmvqP+ScAwC8l97dcuN3McCUCSzptsaJFujG/lxviyGh/BkdKCgUE+ocU1UEpbenUf53u
	Uf5YlYtgaJO/+iF6Tdgbs6CR3DYWkuipfGNUgxP8bf+Cd1mKh9oWYvPBh9e6fFpRarJNCQYhThG
	ZkvtA8VYjJWTSXtnMMbQALWY4PtK0luA1B3RC1c6tjE8TCixCkXUSra79RRiYEhFTmyB1YpqcKy
	X17lyFM
X-Received: by 2002:a17:903:37cc:b0:2ef:fcd8:df75 with SMTP id d9443c01a7336-2f4a92cf805mr58715ad.36.1797051342506;
        Fri, 11 Dec 2026 20:55:42 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d9a364dsm31399105ad.49.2026.12.11.20.55.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 20:55:42 -0800 (PST)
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
Subject: [PATCH mt76-fixes v3 05/10] wifi: mt76: keep skipped txqs scheduled while off-channel
Date: Fri, 11 Dec 2026 20:55:22 -0800
Message-ID: <20261212045527.1437149-6-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261212045527.1437149-1-rosenp@gmail.com>
References: <20261212045527.1437149-1-rosenp@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_205543_523110_4A1AEEB9 
X-CRM114-Status: GOOD (  22.05  )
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
reached. Keep the skipped txqs in an array on the stack rather than on a
list through the txq: the reset paths of mt7615, mt7915 and mt7996 run a
scheduling round while the tx worker can be running one, and both can
get the same txq. If more txqs are skipped than the array holds, the
rest are returned right away.

With this, over six off-channel scans with a 10 Hz ping, the longest
gap went from 27.3 s to under 0.9 s.

Fixes: 716cc146d580 ("wifi: mt76: add multi-radio support to tx scheduling")
Link: https://github.com/openwrt/mt76/issues/1144
Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/net/wireless/mediatek/mt76/tx.c | 37 +++++++++++++++++++++----
 1 file changed, 31 insertions(+), 6 deletions(-)

diff --git a/drivers/net/wireless/mediatek/mt76/tx.c b/drivers/net/wireless/mediatek/mt76/tx.c
index b022d3843473..3af99475671b 100644
--- a/drivers/net/wireless/mediatek/mt76/tx.c
+++ b/drivers/net/wireless/mediatek/mt76/tx.c
@@ -572,17 +572,21 @@ mt76_txq_send_burst(struct mt76_phy *phy, struct mt76_queue *q,
 static int
 mt76_txq_schedule_list(struct mt76_phy *phy, enum mt76_txq_id qid)
 {
+	struct ieee80211_hw *hw = phy->hw;
 	struct mt76_dev *dev = phy->dev;
+	struct ieee80211_txq *skipped[16];
 	struct ieee80211_txq *txq;
 	struct mt76_txq *mtxq;
 	struct mt76_wcid *wcid;
 	struct mt76_queue *q;
+	int n_skipped = 0;
 	int ret = 0;
+	int i;
 
 	while (1) {
 		int n_frames = 0;
 
-		txq = ieee80211_next_txq(phy->hw, qid);
+		txq = ieee80211_next_txq(hw, qid);
 		if (!txq)
 			break;
 
@@ -592,8 +596,22 @@ mt76_txq_schedule_list(struct mt76_phy *phy, enum mt76_txq_id qid)
 			continue;
 
 		phy = mt76_dev_phy(dev, wcid->phy_idx);
-		if (test_bit(MT76_RESET, &phy->state) || phy->offchannel)
+		if (test_bit(MT76_RESET, &phy->state) || phy->offchannel) {
+			/* ieee80211_next_txq() took the txq off the schedule,
+			 * and only returning it or a new frame for it puts it
+			 * back. Return it once the round is over: returned
+			 * now, it could go back to the head of the schedule
+			 * and end the round before the txqs of other radios.
+			 * Keep them on the stack: the reset paths of some
+			 * drivers run a round of their own while the tx worker
+			 * may be running one, and both can get the same txq.
+			 */
+			if (n_skipped < ARRAY_SIZE(skipped))
+				skipped[n_skipped++] = txq;
+			else
+				ieee80211_return_txq(hw, txq, false);
 			continue;
+		}
 
 		q = phy->q_tx[qid];
 
@@ -606,8 +624,10 @@ mt76_txq_schedule_list(struct mt76_phy *phy, enum mt76_txq_id qid)
 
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
@@ -636,12 +656,17 @@ mt76_txq_schedule_list(struct mt76_phy *phy, enum mt76_txq_id qid)
 
 		ieee80211_return_txq(phy->hw, txq, false);
 
-		if (unlikely(n_frames < 0))
-			return n_frames;
+		if (unlikely(n_frames < 0)) {
+			ret = n_frames;
+			break;
+		}
 
 		ret += n_frames;
 	}
 
+	for (i = 0; i < n_skipped; i++)
+		ieee80211_return_txq(hw, skipped[i], false);
+
 	return ret;
 }
 
-- 
2.56.1



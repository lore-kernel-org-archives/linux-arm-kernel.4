Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A39DC606A33F
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 00:17:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QLfr8lBb;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SORwtB3r
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=yC6NoFnVjj5sKxv7n8qfYhHzHPjAuoOKjfCjjXp2TlM=; b=QLfr8lBbIQpCap
	wi7Bi4tBiMJom6KVRxK9zfx9eRZ9xkX8pDONZ87rrmlHSINT+rttN2hl75kQ/mWzOO+MGVklwBEOi
	+iKoH0UmVyHSEZBRCAvDFli4Y3r4wjyCf8o0UQtKvhi++tovrowhTFyN3clrpCXSyOduUXhUA0ltN
	TYDxOjeCC3zpILpvqXiMNBWmSiAPuvVqxk7/bVtfyu64iaD67y+nCgyDgoIwPbXJ79EXTK19F47kB
	KE2s4r94OcWXOk1RMlnEAPOgXEgabIRk7YBj0w9HYlkRonWwnVl+ytItyxa8yF3ywXFdiRSNAEkpc
	tchT5sZZqp1O9MHaItBw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbRqS-0000000DV9A-0CJI;
	Thu, 10 Dec 2026 00:17:12 +0000
Received: from mail-dy1-x1335.google.com ([2607:f8b0:4864:20::1335])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbRq3-0000000DUgS-2bDE
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 00:16:49 +0000
Received: by mail-dy1-x1335.google.com with SMTP id 5a478bee46e88-386d1859e1cso355058eec.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 16:16:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796861807; x=1797466607; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yC6NoFnVjj5sKxv7n8qfYhHzHPjAuoOKjfCjjXp2TlM=;
        b=SORwtB3rq0TNmThanuTaxgNcIU4xPbeoCqw5njjzo6oOSg68EGBDFkeH5ek0IVF7Lg
         a9jnzqVIqQBGRCDPYrH7KI2G3HATMFLB/kqtWwEj+h/a0x7GJZsYuEALhGMzFU13WcTt
         gXxgf7j87JHR8Q4RESrdhSMLtqvkgfpEwoMdLr/xFVB2dKJ/9Zcrx6KNQHNNAXzBH5Fh
         mQuncD+dLUhDBs6y2qma8E+NPaEscA2tvElADjlda1OYPiRsbibu9/IURLTW8UqlivRR
         6CWHjmcKLxHh/0eN/B0lrddSdl8yTVIgZmeFKW1v58yVJ+gAtVhVGw2Hu1Rb99OzximC
         Hh/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796861807; x=1797466607;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yC6NoFnVjj5sKxv7n8qfYhHzHPjAuoOKjfCjjXp2TlM=;
        b=DVWVyHrdmXoILpQzmiCz6aiIQv/689mU0gm9jGU9Rh5D7Y9+0qnZkyaAp/+sLegthK
         Bhnc3D2lKgtDx07ocOPvv+LlTe2nLl/GH5q1GsUn/tlJSgx579ks4gqN+V7hs9Wc5EO9
         PgxcfUz4DfsfcjrfHF/CzFFjNePZHsnUkU+QKysYqr7FDXpe+3JyC7unYgXHVOL1Ak+z
         ZF1NodTmQmhfJ5R/oYrvAlRCmXqaQUrOF76FsCBjnJbDrxqEv8izPSzpEXoDYiZXAftI
         YcZZ64v5nRzv4Jw0MFlty9XPhAXL+L7yuHSin9/WCDDBvOOpj5dDF+aWYWAwmdPrAvEC
         N1XQ==
X-Forwarded-Encrypted: i=1; AL+hErErF1r4K3Q8RjdbiwUzJIfYPjCOHYg84+uv8tZVAUPvYLGc2/6/kwj/7Kj3hf7B7DIp0wXEBuBJQwwOW759NfdF@lists.infradead.org
X-Gm-Message-State: AB4q+uGmIpIqcJqdC7X2FT7kfoGTrJD/W1Eu6hqyU4dJKjQ16RH8ikTY
	BG4sioQcmCOgXNMDme8q2UjVbPKZhNyOIatoqRZTUmSfuTDDUaxWtBF4
X-Gm-Gg: AZFdTZfiCwDGI9UBEHY+A6J9fuxnPrT1qL8YKqtbSQ/oERjAVkIuvIrRMgw2a9oRT2l
	0LGx9UMv0AX+gdWz1iO9HCSuVjEJgXAItfqwUWBvQZ8Xj0870lI1v6B1bRcEOeEgulBv7GIYmZN
	0AQjkKucrlM9lAgyHp6RKFGrjSk+yN1ncS0vsdy8xMUyEQruyHKilrp7N10sAQ374AWND7rf1xV
	Cnc/J3+InlSOR9jJTI0aPLO9bQfQVdatHqnorAm67zV11nQHm3P5mjCz8vxw/Z1k4BOM8dinaeO
	lFkoL+QOjJb80YFzObPY+xJhk0Ms86Bl+NtU5EfegzY7Ndr5Q4ddPNzLHkx81uGEWK61qmCy4ut
	NqrDGQkpnjrQ1vBIFEOSyvuDZhXtrMlfWKTQMEUIbbZB9LVwYX53B5DuDLow13HI65bZo+KHjzG
	txCMMOcaJLe5C9+Ca7slXkCwtg5kNIco38rZGsJaqZa4izvZEQDXbCOCEqAgMbCuTBsCi0UM2S2
	OPW9wZ+OHgzc2DBUzbchNmVz6bKJGe/w0DhIZ7+o1BVqilKozY6dguauOhIG9odketZV1SswN1+
	Qhym4dw+GZ9TTuZ9drgnA/1D1d7rV8d/wNEgd2qs5yEz55rcV6psTAcbs0Oe+aU54u158dRHNUo
	z9kfJpM6wdiGZ0Xf3zvzctH9Ltm+tbWpHKgBS4kGYZ7uTQN5Ub/DZ/0ebh9BXLl/VafZyNs+Rjr
	4KqeEjjT1P35nKjkIcxLLyTGg=
X-Received: by 2002:a05:7300:1899:b0:385:5ea7:73f with SMTP id 5a478bee46e88-389ccaf2674mr1499722eec.7.1796861806509;
        Wed, 09 Dec 2026 16:16:46 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef6b262sm11117161eec.14.2026.12.09.16.16.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 16:16:46 -0800 (PST)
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
Subject: [PATCH mt76-fixes v1 5/9] wifi: mt76: keep skipped txqs scheduled while off-channel
Date: Wed,  9 Dec 2026 16:16:15 -0800
Message-ID: <20261210001619.110708-6-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210001619.110708-1-rosenp@gmail.com>
References: <20261210001619.110708-1-rosenp@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_161647_795514_3DB444BB 
X-CRM114-Status: GOOD (  14.75  )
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

Return the txq when skipping it. ieee80211_next_txq() doesn't hand out
the same txq twice in one scheduling round, so this can't loop, and the
tx worker that __mt76_set_channel() schedules after the channel switch
finds it again.

With this, over six off-channel scans with a 10 Hz ping, the longest
gap went from 27.3 s to 0.88 s.

Fixes: 716cc146d580 ("wifi: mt76: add multi-radio support to tx scheduling")
Link: https://github.com/openwrt/mt76/issues/1144
Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/net/wireless/mediatek/mt76/tx.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/mediatek/mt76/tx.c b/drivers/net/wireless/mediatek/mt76/tx.c
index b022d3843473..306b00d596b9 100644
--- a/drivers/net/wireless/mediatek/mt76/tx.c
+++ b/drivers/net/wireless/mediatek/mt76/tx.c
@@ -592,8 +592,15 @@ mt76_txq_schedule_list(struct mt76_phy *phy, enum mt76_txq_id qid)
 			continue;
 
 		phy = mt76_dev_phy(dev, wcid->phy_idx);
-		if (test_bit(MT76_RESET, &phy->state) || phy->offchannel)
+		if (test_bit(MT76_RESET, &phy->state) || phy->offchannel) {
+			/* ieee80211_next_txq() took the txq off the schedule:
+			 * put it back, or the frames it holds wait for the
+			 * next frame queued to it once the phy is back on its
+			 * channel.
+			 */
+			ieee80211_return_txq(phy->hw, txq, false);
 			continue;
+		}
 
 		q = phy->q_tx[qid];
 
-- 
2.56.1



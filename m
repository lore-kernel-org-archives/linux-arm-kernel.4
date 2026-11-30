Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B8A5606A337
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 13:59:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=rPqUkMdO;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a7zt72B6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=u9JMi/5kycn+VJK2ABrCtvDjK16zuKDKeB+yNXYbDbc=; b=rPqUkMdO+Ie11atANz1lPMI+ir
	z2Jrr+T9sixRLkaCTMEWbrJB1txmmq3NRCcvWVejDEQIghuqqlhqhE+eLCatiCyBRBOa3qNuC7CGL
	ZfxiV53PVK6uGJ0Ms93iRYMETqFFLWLOuRaq/jU8RHTLjcFghQoJtclBlx27JTbvhEpCKsvkzPptQ
	B9OisuFVNeyBL6D1oE6Fz+A3HFfAYKZo6f5eGtXJykIctHU7hSorp4BASpqbB0Y4K4q20IOXCmPiT
	QuzagVzCg9AmkxG0JKac1ABJ1I+iktTkB4FtPF+oCa5LirH9gkmetgvEjRbIKAov0EKgLH/eXgKXy
	SqAHwz+g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY1uA-00000004obk-2gpB;
	Mon, 30 Nov 2026 13:58:54 +0000
Received: from mail-pl1-x62c.google.com ([2607:f8b0:4864:20::62c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY1u6-00000004oaw-49YS
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 13:58:52 +0000
Received: by mail-pl1-x62c.google.com with SMTP id d9443c01a7336-2f05b465cd1so17294855ad.3
        for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 05:58:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796047130; x=1796651930; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=u9JMi/5kycn+VJK2ABrCtvDjK16zuKDKeB+yNXYbDbc=;
        b=a7zt72B6TxAbCFjjXZb6j0mpOVWmeoQYc/S8DCewHVHq14aEa0ZmjKCp2SP77iGKoX
         U4yBF7RTe2V6HPftFeNLMcj5WRA6QiIiRN3mmiyqGKNbPLcMV5IfEeqgeUM0egjPZM8W
         R9hYME1yaPuwMnOtgCz/mRZh14QoDhSvNMxFw9Qy3cQ6M/LPF2OSlXeIoccFvNyrxAKJ
         8CMVIu/TQjxjrp0W+g5a8Y2e5QMQBstyVrx6SYRnU8Oq8FW8/4bDfnyBcz7NPmf7j2s0
         Ef2m1l4xraPOOZHM0+2KeCXmTNNczp+EW2qfkr3/J4+1Nz5zTIX3jXoGMEijokVd2zHH
         +elA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796047130; x=1796651930;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=u9JMi/5kycn+VJK2ABrCtvDjK16zuKDKeB+yNXYbDbc=;
        b=qy7XJeDkh5+7BV1gishh3Ax07MxlL2ZWAWRCQWS7uduKDwFrFsI3gognKMWct3MZWQ
         HrYuDgl3hNbd0fjOQtR07skWbn1a33Z1RxGtlxAho0k0ESizPVvrBDVDXP92Ojhmbg/8
         pR1KKa+qUWOAWv9GrXVbCzOttIYTy16DcXzHeKj1XGjJRCaadIB+EXEKlrTmIxQ/Nbg1
         JXIRgr8r9LKQoPbKbZitL1A8gb1tj9humQgM7kvLL3qNnD7ba5gCV1+SUOAR1Rd+FYjW
         C70t8fpj++oV5109E1m71NgJ0rlG1z6MMtwF6r2bAqeUIkezG/5yeqSaJzhRsraPmxrn
         1yBQ==
X-Forwarded-Encrypted: i=1; AL+hErGS38dl9te86HAKetDVGHM5BtWS0oVNB2VzgR8u6zWJaWB/IRsFuoIi8NoPIOQ85iGChL6t+uxgQ/L2+AWrQk8j@lists.infradead.org
X-Gm-Message-State: APuU4Z9ATMFoyslsRg7SZ8/4FRbl1nJuhxDl9547RMpGnx3hFPVvrBLR
	t9Q7e0uMJWRRypqqsPxVgIjVHUwFqqzm8APt7NtPX9c0Bb6oFSb3UbX0
X-Gm-Gg: AZFdTZeQrCVjsLHLjhLbXcAsR6bqJzHXk5iw3jxb+RxPR38rHdvqvtDrotkVtwUv0Ih
	nTDYTZI+2qDenqqACRra69NA1i38eWjTvYmOZIVF+WfVyor7AmloO9c+jGUVi6ys+cfjxa0bfUb
	VZQEwZHrGMYe2KCWWzO4M79hcmRN0B6kEaoKsbiz49gl4vjT6r+dPAfO0xslT4yUrb6b3swRA89
	MwjNY3lNRpKIXzUNb+Jap95kwKxpz/9A2mjrCho6RAjL4+FMA/4xEiuU3J9VH4RebV5jA2RdE7x
	/bDqA29Js6w8sb42C28LFvU/kVyoein3wQT2rOo5wus5PSfuSVRWVhSj9b/r3cb++kYRTI0xX51
	RRekKGvpQoYwqwSyMl8qQwJULUydQoUSmTFNqcNN0JIuwYS1QKYluPW7VUbrnbC+xgoKfvlhcIZ
	3OKKwwdaCV3azRqo6sc0zsdZ0op/MhYPIhrQz+TzSbnOmIkoqIYvXb639n0BDLLL5njv8Va2a1W
	I6bj8LQWs6nweYB4ZheR+g52hEnmPcbi7z84unZV4jxsX+TNp3JOb205fbgmxa9ElqyI9V8tSXY
	G/ee/Il5L1O0Ff/YH0Fb2wVKfn46TB3Nqji0fWo+PfrVJNhQCbV8xg==
X-Received: by 2002:a17:903:3b8d:b0:2ef:e946:cdd with SMTP id d9443c01a7336-2f03f17f019mr301587155ad.53.1796047129638;
        Mon, 30 Nov 2026 05:58:49 -0800 (PST)
Received: from csl-conti-dell7858.ntu.edu.sg ([155.69.195.57])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f03f1215e2sm167744975ad.63.2026.11.30.05.58.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 05:58:49 -0800 (PST)
From: Maoyi Xie <maoyixie.tju@gmail.com>
To: Felix Fietkau <nbd@nbd.name>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Ryder Lee <ryder.lee@mediatek.com>
Cc: Shayne Chen <shayne.chen@mediatek.com>,
	Sean Wang <sean.wang@mediatek.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	linux-wireless@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Subject: [PATCH mt76] wifi: mt76: mt7603: drop RX frame with a header gap past its end
Date: Mon, 30 Nov 2026 21:58:43 +0800
Message-Id: <20261130135843.2678300-1-maoyixie.tju@gmail.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_055851_047533_DEC6C34D 
X-CRM114-Status: GOOD (  13.11  )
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

mt7603_mac_fill_rx() does not check the header gap against the linear
data of the skb. A frame of several DMA buffers is not linear, and the
hardware sets the length of the first buffer. If the header gap is too
large, skb_pull() hits the BUG() in __skb_pull(), or fails and leaves no
headroom, so the __skb_push() in mt76_insert_ccmp_hdr() writes before
skb->head.

Drop the frame if the header gap is not within the linear data.

Found with a CodeQL-based static analysis tool that we are developing.
Reproduced in a userspace harness under AddressSanitizer. Not tested on
hardware.

Fixes: c8846e101502 ("mt76: add driver for MT7603E and MT7628/7688")
Cc: stable@vger.kernel.org
Signed-off-by: Maoyi Xie <maoyixie.tju@gmail.com>
---
This is the same check as the mt7915 patch at [1], for mt7603.

I used an LLM to help write the harness and this patch.

[1] https://lore.kernel.org/linux-wireless/20261129193131.3367661-13-nbd@nbd.name/

 drivers/net/wireless/mediatek/mt76/mt7603/mac.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/net/wireless/mediatek/mt76/mt7603/mac.c b/drivers/net/wireless/mediatek/mt76/mt7603/mac.c
index c884576c9385..a1a2aa5b47a0 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7603/mac.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7603/mac.c
@@ -692,6 +692,9 @@ mt7603_mac_fill_rx(struct mt7603_dev *dev, struct sk_buff *skb)
 		return -EINVAL;
 	}
 
+	if ((u8 *)rxd - skb->data + 2 * remove_pad >= skb_headlen(skb))
+		return -EINVAL;
+
 	skb_pull(skb, (u8 *)rxd - skb->data + 2 * remove_pad);
 
 	if (insert_ccmp_hdr) {

base-commit: 87868333220b542ff6237c93abdca84c71337f59
-- 
2.34.1



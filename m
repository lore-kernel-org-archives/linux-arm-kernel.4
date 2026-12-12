Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4431D606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 12 Dec 2026 04:56:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=gqhwSWhi;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FLPjJEkC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=1/c++dTDoVM/upvX6DXYJu3VxDkZDSvHiXPKEG+1ikg=; b=gqhwSWhinyVDgn
	9IluA5Dy7ybX14r6uKqpsFxIwfhjssKxXO6slUA+D7d4uxz7/XkUsZyy76/E8PnAdHLPAg6twSy3/
	kp4dMffkN24PuQ2GkrDsA3YzT6EIctxDaGUHFEVgVUICKXoa1nyihqt63H3OK44cX5pNFcGaAmfBv
	P6Y32V60ynm1aELL7iBo/jK+GB1W2/hqcWXIfRZ8LAMdTZMHFgVZGKe80TYEwMAFBJLe6VOVsNviY
	SRWkrt29ypvvzFFQVBef1yYbLOZirSMFqrRfZVUXIFP8zJ8ddJbJ8G/43y3+urHS9ZeKX/OGq2FCw
	2Pc2TofPwb9Er46dY40w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcF9L-00000002VlV-00Rk;
	Sat, 12 Dec 2026 04:55:59 +0000
Received: from mail-pl1-x62c.google.com ([2607:f8b0:4864:20::62c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcF96-00000002VYT-1p3l
	for linux-arm-kernel@lists.infradead.org;
	Sat, 12 Dec 2026 04:55:45 +0000
Received: by mail-pl1-x62c.google.com with SMTP id d9443c01a7336-2f47b6d9f93so11221855ad.1
        for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 20:55:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797051344; x=1797656144; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1/c++dTDoVM/upvX6DXYJu3VxDkZDSvHiXPKEG+1ikg=;
        b=FLPjJEkC6FmTLigGUI71I5u0DGSuU6fdLNdoMjWZWZP485BBXuVqIS/TC+vRhgGWDy
         jFj728Mzy9OGIbAAVUda74I+Vo40W7bdqEuBFn/9TUjrZEON8TlCljQJ60zAyEIlr2dm
         dFuAgz+/YVZuVcVSSgEtgzBsE5ly8dDs3QnvwiniJ22MaWUj143kXwkMxdFaUqzB3bpO
         HqnKcBvD/EG2A4YUV7hoHnItos1WKcHnYIeCbLEVhxagZNeqELpd7SWtK89l4pOMThOA
         RtBjnCRCGB0/qOBLMGfDSLiaSS3VkPRD/PGMMYSg17tYc3zaDmqlJuCC6UF34JFzTXQ4
         Ay2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797051344; x=1797656144;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1/c++dTDoVM/upvX6DXYJu3VxDkZDSvHiXPKEG+1ikg=;
        b=gBhlAYlVtAsyNQtTEyIMPIAKjRBkeFXsYy1wC+kvKBvZZLyuA7z3Cm/n7yJWmnS2+s
         runnxqrgIoaosuVSrnpeR0UAXNOvoFHDHynL8vIzUO6YNW0E9bqk7xOHSL7NX5I/38ss
         ibLHi10jZqLeTgSmxU3tB5S5SqQeyPh96FsboVjWbXNHNmfnCt7plWpDfkH+5MtVqt+9
         YEI5OuNIRmPSvMxUwLj5tXqXBOkgUqQNzOAPkVGbp8TaENspfv4s92eN9MnwAydnfHvQ
         jpuiRvVWZxddw7QTFLfOGVqAd4nWffHypAK7kDEOypwCL4OvhJRNgg114XZjYM21l85F
         yuHw==
X-Forwarded-Encrypted: i=1; AL+hErHe0eQFRsdmb+XDWxwxsfsW3IgJ41qPQCPgzG7WgWDj0sqBoQ4A+xw/3c2I/8FHfS0uNOQ+y/e+O2FfJJsc9X0a@lists.infradead.org
X-Gm-Message-State: AB4q+uFBwyh2WRFL0W2mtBuwjXTg0+jjaGn4R4DC79bHIF4pSTTkPUMM
	B/uB+GPgUBNz+Zg/8BdR2WXFIfb5lEJmuYe21nqL+xBS95+OEIz4xYLP
X-Gm-Gg: AZFdTZeCXmZr93mK1NH9+CC+m0bzsMW1stB1PL3scLDkdE6WCZZ/YQxCl92I3wDrv1c
	niY6SX0HBkrfl+9mvplI9pBpJ/5/ko/WGRudoCDRNVOkcCW5fxKGKBipjI5pfLEXqn11xo9z6W9
	/mlSqUyZnBxCkDJAvAVHFoWIR38myOaULbAqT+wUq2RyaBrkbYtcxxH/DWJbm+hdIAi4WHyhRrN
	Y8nkAy1qrA7DaPin7kzrki+Y2uJW/o+qiVRyfukvQkI86aUmV4Xbqp70eT4gaDXkTbIFv00E+q4
	LyMG1mDvZUJSbNE0vb3a1p7BGxxEbHxJCi9/mnCc8xGZTg6Gal/lVT2T0tDjpOi9h5i6pzwxp7x
	+7QQq6juZ+P6b3bmkT9aiDrGdFzolbNtwRXEPkTN+HQwbXqCSNWlHh/36YzRqtw0FIxZzKk3p8s
	kA+xWECqFUiOEayYCRifZe8bplZpPS1TkmqOfDWfcLWdnZ7alqK9XhRowILcQC4R3Vupy1BrAwj
	Lhz66Wgz3/Xa0uIdIYPHVf33JkcbtJUcCaE/PbyNumTZ0jOFrBRsYdnnkkEsaE/9c/KQumHQ6yC
	U/JGpn1bL1mXUb42CiRKrtYAxvizFZJn21X4ZKSMpE66+dgsvTo1FXRqL0b88LhRnoyjTKESas7
	ojF3NZxttXXUEl6aV4F1q/Vz09IabbkNP4le1fth+ISnJoIyld4ixMMw7CdtftExgYGMMyNNV8n
	xvcEsxPZcxvrw4YmTbi1PwwAbp9b790iiZNIAnnAdVr8tFnHQzYHgVseWcgE0=
X-Received: by 2002:a17:903:18e:b0:2ea:e084:332a with SMTP id d9443c01a7336-2f47ba0da36mr47894035ad.56.1797051343812;
        Fri, 11 Dec 2026 20:55:43 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d9a364dsm31399105ad.49.2026.12.11.20.55.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 20:55:43 -0800 (PST)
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
Subject: [PATCH mt76-fixes v3 06/10] wifi: mt76: mt76x2u: don't wait for TX pages when draining RX in mac_stop
Date: Fri, 11 Dec 2026 20:55:23 -0800
Message-ID: <20261212045527.1437149-7-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261212045527.1437149-1-rosenp@gmail.com>
References: <20261212045527.1437149-1-rosenp@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_205544_472521_96E0BCA9 
X-CRM114-Status: GOOD (  15.27  )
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

mt76x2u_mac_stop() disables TX and RX and then waits for the RX page
counts to clear, reading 0x0430, 0x0a30 and 0x0a34 every 50 ms for up to
200 rounds. It checks every bit of 0x0a30 and 0x0a34, but the TX page
counts checked just above live there too (0x0a30 bits 7:0, 0x0a34 bits
31:24 and 15:8, as in the vendor driver). TX is already disabled at this
point, so TX pages still queued never drain, and the loop then always
runs to its limit: 10 seconds with the MAC stopped. A reporter's
MT7612U read 0x0a30 = 0x37 throughout, and stalled for about 14 seconds
after every off-channel scan, as the channel calibration that follows a
scan calls mt76x2u_mac_stop().

Leave the TX counts out of the RX check. Also poll every 1-2 ms instead
of every 50 ms: the loop still needs 11 clean reads before it gives up
waiting, which took at least 550 ms even when nothing was queued, and
the limit drops to well under a second if a count never clears.

On an MT7612U whose counts clear, mt76x2u_mac_stop() now takes 250-290
ms instead of 715 ms. That card never left TX pages behind, so the
masking was not tested against a stuck count.

Fixes: ee676cd5017c ("mt76: add driver code for MT76x2u based devices")
Link: https://github.com/openwrt/mt76/issues/1144
Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/net/wireless/mediatek/mt76/mt76x2/usb_mac.c | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt76x2/usb_mac.c b/drivers/net/wireless/mediatek/mt76/mt76x2/usb_mac.c
index d0cb511ac6a2..740af3a1a834 100644
--- a/drivers/net/wireless/mediatek/mt76/mt76x2/usb_mac.c
+++ b/drivers/net/wireless/mediatek/mt76/mt76x2/usb_mac.c
@@ -147,14 +147,16 @@ int mt76x2u_mac_stop(struct mt76x02_dev *dev)
 		mt76_clear(dev, MT_BBP(CORE, 4), BIT(0));
 	}
 
-	/* page count on RxQ */
+	/* page count on RxQ, without the TxQ counts checked above: TX is
+	 * disabled by now, so TX pages left in the queue never drain.
+	 */
 	for (i = 0; i < 200; i++) {
 		if (!(mt76_rr(dev, 0x0430) & 0x00ff0000) &&
-		    !(mt76_rr(dev, 0x0a30) & 0xffffffff) &&
-		    !(mt76_rr(dev, 0x0a34) & 0xffffffff) &&
+		    !(mt76_rr(dev, 0x0a30) & 0xffffff00) &&
+		    !(mt76_rr(dev, 0x0a34) & 0x00ff00ff) &&
 		    ++count > 10)
 			break;
-		msleep(50);
+		usleep_range(1000, 2000);
 	}
 
 	if (!mt76_poll(dev, MT_MAC_STATUS, MT_MAC_STATUS_RX, 0, 2000))
-- 
2.56.1



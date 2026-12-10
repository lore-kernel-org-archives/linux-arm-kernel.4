Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE629606A329
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 00:17:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=VnU9+Clf;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CnLvAkMT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Jthb4KgOgp5bIKcFmwkgHLx/6PchUlC0CAyjm8b+0D0=; b=VnU9+ClfRcjTWr
	BetPxt/nLWVANZfzceR1hA0wbxenvBhbxqZfZNKu1GBzN14360/Tjc9qQRyCdHJoONZMxYQs8Fp6W
	CP3p1FzcnLTtrDCwSypOgykbg6y3sicV0u85TUouorwAlLldLgKxchbQ2En9GxOlg2S6SkOHcH2Lp
	frTrftS6BCWbRK3Kx7yaxZQexkx8Ux4aHUQYP8X2UZ+GzvvW0A/WEVpy2OKLAEpouwoR1jruKebon
	01LnHXHq7kbvm+/8v2VhTme+3aM34pRBoGlrmK4XYbgDgTBCXKgBZ6c4LeZHK5HwiHQqnnD7DIeUW
	Tn3wzWTlmRORJtXsly9g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbRqS-0000000DVAd-2Fa2;
	Thu, 10 Dec 2026 00:17:12 +0000
Received: from mail-dy1-x132b.google.com ([2607:f8b0:4864:20::132b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbRq6-0000000DUjt-1SQs
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 00:16:51 +0000
Received: by mail-dy1-x132b.google.com with SMTP id 5a478bee46e88-38692f62b22so3123154eec.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 16:16:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796861809; x=1797466609; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Jthb4KgOgp5bIKcFmwkgHLx/6PchUlC0CAyjm8b+0D0=;
        b=CnLvAkMTwimvHioSoVgmECTfL+bbZEDe9IaG0a8AmgrXzid6LDs4BJsqvk6RNAokkD
         pxWQzY5u9mPbtAxtD3Z2zSjrn1nUXljs+9Mazil6sOazngImAS0lAUryUhDE2Kc+1gtf
         EiixoxwKoO8/fnaE/N0lSTusovRUTHduR7Z34bq/nbZ17/EWv7EIBhdSjhs4auFHG34T
         OV99BDZomz5Nm5bZ5uh7Y9YEL9infj/xxDVsNOnwp1l0gtfjsdTFNm1XZidBJUzY6YhN
         6wbo4RWFcv85SHcFNofs8V7VeQrtWse8huf1FpLaw0PrOw1mDjy8b7AAdofqYzKpxsOf
         407w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796861809; x=1797466609;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Jthb4KgOgp5bIKcFmwkgHLx/6PchUlC0CAyjm8b+0D0=;
        b=iTwu5JZrwCvzNDsNYHiMT2+DLAjalXWuvVEjmrIJAHfa4rYwrW2bibpHRL6RcSSojW
         3vn0Y8/QQSZE6DXTsg6KRnXlkckfptpcVYogecK38uO8iC+l/tjy9vlp0PqoGcJ2xeWe
         9MLiAsVEKKhrJGl2Ns3+uwvz1HyfFTbBPzEete7l+IAFI8ucFifGAlBhCMj6oPQgQNtu
         65pJtpLJqezijNIb1tm29Irz3X6gNL3BJYj3u/W/5R+nv8w+2uErVSRhSf/h6FdDoBrI
         DiK2DHwBf/9U2i3/7RcMT2XCcz47EXC+0QzOq1TeFGDc3+Dxa7B+jycVBPj97YJaNN7w
         1S5Q==
X-Forwarded-Encrypted: i=1; AL+hErE1KlGghw1acIHvpLhmiteJP8IhioQhCio6FaT0PYNKY+TRA/fzUGMvPqxgSXrNmZhbieR/qNeJP2Qd79cLqLzo@lists.infradead.org
X-Gm-Message-State: AB4q+uHvBsUhOqx1T0y+t893nX+SOcsI5o3ogXk14WW+EU86QhF+xb49
	BpqKrgYJL4D6EEN+Ka7OX013jznF1k85oX57Hz2NMZ1Ssn6mYe4NDSPW
X-Gm-Gg: AZFdTZcuD354JGKA54uAeMGkhHlZR6vL+YRRbBsim9996n6AS5ZofEDCUcd+qu4mBL2
	KVKi8dqZADAhzonhlYkyifn9LDBmS+bCDQ8/Iqrxk6BhsGVIpcKnUi5fxKacd8RBbbfultl6Oz5
	hQnBoigzrlHHahKzEOQWP5J8tFuY8vjGlznraxqDjWAEEjSyQVAK7EA2Dqv8dzizODobp7FhDX4
	rAoUkPpUCX/32VBVOlERLO0lgjVt1xVAo2vBy60ZczCtaxrRAJhACrBjLnVze2173Eb9oX4OAv8
	VEmqhjF8y62iacVs1U/rd+kJfoGavtVD8rjxg9/FPoCIy4vhnBMVqapwKmc7eL5bGCr6kxVhy7q
	oCRIyss94KJ67iS+pBmQbBFtQvuIgPlBa8j1ZgO1gQWLx3TECkhAxTndq8ZdLvQUvWGVzUjAPfq
	b/xxCyXbokriS8dyPUklpSRxSusGIpj6MiE6sTV2nS9RiU9+qnOcD2GufG5yHRYsq4/xB4zPBHK
	xMYHCU3E4q7FEbAoyfjj+Mue52KFj7cUWDnZzh35wA0Bsrt4pAaLPBiaCcwNlHevPPE8jDpvJOP
	L2GZQrlVx6BkE94N34Y7K+I9Bjad3R7n43SCvC0mKfNti/1mSRXo7x6JtOl04MM2lfL67Q9XtJU
	5UN3Z8QXq7jA5DoE/Orxf2rN0AXu1svkhcwc+ofTWEOcKjdIZte26x2F4P3uYen8A53YW3rfoRp
	Y+FSgR1k2UKY+SP1uUoKxM4vI=
X-Received: by 2002:a05:7301:5403:b0:386:a1ae:6762 with SMTP id 5a478bee46e88-389bc566cd9mr3952236eec.36.1796861809358;
        Wed, 09 Dec 2026 16:16:49 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef6b262sm11117161eec.14.2026.12.09.16.16.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 16:16:48 -0800 (PST)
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
Subject: [PATCH mt76-fixes v1 7/9] wifi: mt76: mt76x2u: don't calibrate the channel being scanned
Date: Wed,  9 Dec 2026 16:16:17 -0800
Message-ID: <20261210001619.110708-8-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210001619.110708-1-rosenp@gmail.com>
References: <20261210001619.110708-1-rosenp@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_161650_443022_526A3E3E 
X-CRM114-Status: GOOD (  12.10  )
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
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

mt76x2u_phy_set_channel() clears channel_cal_done and skips the channel
calibration while scanning. The calibration work runs every second
regardless, finds channel_cal_done clear and calibrates the scan
channel: it stops the MAC with mt76x2u_mac_stop() and runs the MCU
calibrations, about 1.15 s on an MT7612U, on a channel that the scan
leaves again shortly after. A single-channel off-channel scan took 2.8 s
instead of 1.5 s because of it.

Skip the calibration work while scanning. mt76x02_sw_scan_complete()
queues it again once the scan is done.

Fixes: ee676cd5017c ("mt76: add driver code for MT76x2u based devices")
Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/net/wireless/mediatek/mt76/mt76x2/usb_phy.c | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt76x2/usb_phy.c b/drivers/net/wireless/mediatek/mt76/mt76x2/usb_phy.c
index b63dd7f3ee80..b11a11f817d1 100644
--- a/drivers/net/wireless/mediatek/mt76/mt76x2/usb_phy.c
+++ b/drivers/net/wireless/mediatek/mt76/mt76x2/usb_phy.c
@@ -47,9 +47,15 @@ void mt76x2u_phy_calibrate(struct work_struct *work)
 
 	mutex_lock(&dev->mt76.mutex);
 
-	mt76x2u_phy_channel_calibrate(dev, false);
-	mt76x2_phy_tssi_compensate(dev);
-	mt76x2_phy_update_channel_gain(dev);
+	/* Don't calibrate the channel being scanned: it is left again
+	 * shortly, and the calibration stops the MAC for over a second.
+	 * mt76x02_sw_scan_complete() queues this work again.
+	 */
+	if (!test_bit(MT76_SCANNING, &dev->mphy.state)) {
+		mt76x2u_phy_channel_calibrate(dev, false);
+		mt76x2_phy_tssi_compensate(dev);
+		mt76x2_phy_update_channel_gain(dev);
+	}
 
 	mutex_unlock(&dev->mt76.mutex);
 
-- 
2.56.1



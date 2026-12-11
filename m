Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E36C606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 01:05:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FiL4pTuk;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dB5dpFXI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=/lI320cFILZB2i3mzKt0Vn0BX1HctTSVqlMkxLNtGws=; b=FiL4pTuksnBb5/
	gucepHtPuoG1Li3p8x5l1+Oz+IbWkDOI3EC0e0qqiallnKD4zCdy/ZU3pCepajR5xKP1LFxY0Cqgs
	MndnjmVixSoweQEs298c/2fY4903PxB0aAiv2PrPJPJ/8kefJEiNcjxs5CaRXyzXsR9ORmu7vOw+9
	t3Uhd0FhCbZsgJjmgeEZrrUEAaFeLaBG2xEk0lHJqJdhSUn2/1P7NMe8mJOJaTHPvNvY5tKdkA4+a
	C0mIh+hUyeu1NSoh6oOGqd6KjkWdOVdwCHDB67KdaL8WA4wte+i7rl93xHHvRYsuTszPXoN1kz7yY
	cvtKc/mn9vVkWqEsi+mg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbp4q-0000000Gxzj-1l45;
	Fri, 11 Dec 2026 01:05:36 +0000
Received: from mail-pj1-x102a.google.com ([2607:f8b0:4864:20::102a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbp4a-0000000Gxe4-2VNq
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 01:05:21 +0000
Received: by mail-pj1-x102a.google.com with SMTP id 98e67ed59e1d1-3b405d8f1cfso190598a91.3
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 17:05:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796951119; x=1797555919; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/lI320cFILZB2i3mzKt0Vn0BX1HctTSVqlMkxLNtGws=;
        b=dB5dpFXI/o91mAwjvowbkMeAaGEiiTJsltuf4WTQEzQYgCKDUlOilLsbpjfJzaA/AG
         /0nzU9V8ckcARZdzhzIHFsdLvDIAT01J2jk89bjtbybnFlSWdMD26WGQueyfXzJ+nQhe
         f30HN4CDoo2SQKpuoBlECSyY89oLx0dcwMrwIc/vC3fx1mosd8PwLIy1VVnlGxFUniH8
         GbyW1zCBpm0Ua4ix/cejqJUe25lhHMFqm4Llh6a7gnYQCPFANz5GqWhH6HEtw2qyHEjA
         WQoDeonl7kaZfekvJaAsh3T/uMIwD2X+rSY6kgxkwtMUfFVMaPv63vsDPMmOwsdjdQ4w
         zFXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796951119; x=1797555919;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/lI320cFILZB2i3mzKt0Vn0BX1HctTSVqlMkxLNtGws=;
        b=K4XWJwvBswNq14q0WuoH8zbs1vW8vHiAcmprTp/F/RAsgr2O3/qK2G81E6HrbSgeJO
         VGuxIFrQukjd4qgkPuw51gV4aYQOKvH2oyuVA3MSB9SKehQddk4JkyktxXSDLdQt11bI
         6zoVWIhsQpqy0qT22kaQrfPRbH/IzVYiLMs84feD4ad2PbRgQvphd+LsAyeuXwaU+sqg
         T7H7QjvDVpwciWZ7EdJj59meTyEWZ67UrHxTGeMj5URPEz8Yz6ln9hCazdAFWzcPWOpA
         Pk/O9gQIS639EmzUGJSNMxCZ/wJZT1VEWGWGrQ69aEuRuekj7lXJejMfu+DIf0v4YXSj
         9BAA==
X-Forwarded-Encrypted: i=1; AL+hErFDfKSsV4lEvKy1S5PrR2/CrqIrTrQPrF/KJbzEw4Cn32PYdaNumYKxz4ZkHoj9SsR19q3UNCer7HlwEwgQd7jF@lists.infradead.org
X-Gm-Message-State: AB4q+uHLQet91leBF9qKwR5j5ob09lBQUtqRfWtdCqlXbyc9sFjGnpKu
	G0C5LUL6K99lrIsPAwjaxJOA+y2rHGIytAfG2eENTpNTTI+fhkCL3K/5
X-Gm-Gg: AZFdTZceOWw5ALbhb3gI5gcpdhZ6BywtHirwelM/DGqNJCavaYLDU7g/oE8fzRZGzAV
	xO11tQbEpVd672gUtb1HsbPSM1D1jJbV9C9n7ea54cSSBBtCtT1B/58EhTeQrEd1t8vdJVodBLK
	qyk8zbPwrLSTMOhwlvmUPO6mzq2OkD017BguwnXsFuATV/JVYG8EGL5aaAm3jES5WQDKIEcHkjx
	1NKZQVWECEXb2ZGHvpUoDK5NqIDB47LHWcNWmgI00blpPDTA2zxZitY+ay/RhbcH904GLPcmrNy
	g2nN0dtQIwtb/NeZmHJZBX4qEnUcREpXfl4KREY9wKsR0PAMcaC5nnNVWDn9AaCiLF3Ov/Ax7x/
	af2570KKj/rFWzVY4M5X0koVoPPlTKUoaxhBHFLwGwUJve5DXfFJ3grHLYnOH0czyejcOn26ECX
	s+A990exDmNosuOfN99t9Ag6OFMiOcc9hL7pijp5e3fd7ef8YWQZ2K/9IFwtE6xWGqRwKaBInzX
	CHcQQmM5fauGifC0sWduU5b/RIOxvTC6ZEBrlWJPQPx7kDlEExgUcbIJw/EfrnhIvGoE2GNoPJL
	FrbjMR90nqJrvvN+77d0DwvGgPiX7GgFexZMX1z9i4+keczZ3JlBCXRuGdfcBgYT2HAWoQF8eyc
	R05/EUkYLuCRfch+LvOBwh8ojC4zbnXpBaaxJgK8cePvh4To3G5jdcAi5cSf8x3PU2JmNpV2W4C
	xKyT0dNmFXlMOModgDoSUL2RzEse8BvTSsX8WZWTeTxPHl/BKCBzseBBl1pmo=
X-Received: by 2002:a17:90b:568d:b0:3ab:9c73:12e with SMTP id 98e67ed59e1d1-3b8ba1c7245mr651896a91.6.1796951119306;
        Thu, 10 Dec 2026 17:05:19 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce195ca9578sm331872a12.23.2026.12.10.17.05.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 17:05:18 -0800 (PST)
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
Subject: [PATCH mt76-fixes v2 6/8] wifi: mt76: mt76x2u: don't calibrate the channel being scanned
Date: Thu, 10 Dec 2026 17:05:03 -0800
Message-ID: <20261211010505.625785-7-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211010505.625785-1-rosenp@gmail.com>
References: <20261211010505.625785-1-rosenp@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_170520_635983_9D822B1F 
X-CRM114-Status: GOOD (  14.01  )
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
instead of 1.5 s because of it. mt76x2u_set_channel() used to cancel the
work on every channel change, until commit f4fdd7716290 ("wifi: mt76:
partially move channel change code to core") moved the channel change
to the core.

Skip the calibration work while scanning, and don't queue it again
then: mt76x02_sw_scan_complete() queues it to run at once when the scan
is done, which does nothing while the work is still pending.

With this, a single-channel off-channel scan takes 0.77 s, and the
calibration work runs right after mt76x02_sw_scan_complete() (traced on
an MT7612U).

Fixes: f4fdd7716290 ("wifi: mt76: partially move channel change code to core")
Signed-off-by: Rosen Penev <rosenp@gmail.com>
Reviewed-by: Lorenzo Bianconi <lorenzo@kernel.org>
---
 drivers/net/wireless/mediatek/mt76/mt76x2/usb_phy.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/net/wireless/mediatek/mt76/mt76x2/usb_phy.c b/drivers/net/wireless/mediatek/mt76/mt76x2/usb_phy.c
index b63dd7f3ee80..0ff44d8020e2 100644
--- a/drivers/net/wireless/mediatek/mt76/mt76x2/usb_phy.c
+++ b/drivers/net/wireless/mediatek/mt76/mt76x2/usb_phy.c
@@ -45,6 +45,14 @@ void mt76x2u_phy_calibrate(struct work_struct *work)
 
 	dev = container_of(work, struct mt76x02_dev, cal_work.work);
 
+	/* Don't calibrate the channel being scanned: it is left again
+	 * shortly, and the calibration stops the MAC for over a second.
+	 * Don't queue the work again either, or the immediate run that
+	 * mt76x02_sw_scan_complete() queues would wait for it.
+	 */
+	if (test_bit(MT76_SCANNING, &dev->mphy.state))
+		return;
+
 	mutex_lock(&dev->mt76.mutex);
 
 	mt76x2u_phy_channel_calibrate(dev, false);
-- 
2.56.1



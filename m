Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCCDE606A329
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 11:52:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=eNW0exdf;
	dkim=pass (4096-bit key) header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=lTicy0Rx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=3wVcGGhlhStcRL0Du6JRzbauPa0XBn2nuhxm5UOT1fg=; b=eNW0exdfLISb+tpHbxA8xZSswO
	W5YaAfdVxTkPiTP36JnwrJm2OQkcERWUI8bYjBqY8mkpLJoWajYwdU5+ozPxAcyQn2mFC9E9XHgF1
	8F6/RaXcu+IMkijRXpTlQ/akR7vnoeMU26GQsY6vg1T6FDuGdt6690phme6U2nUn+bvd6/Zr037en
	qsJgOWRxpgj0AIrg9pzN21dduo5/+aJ09Z/fzmLmOOuA56+HBKE4xQJ6odT4qx9WEYUSUSBj3whQP
	hDwTBC0ucxKeOWyAhWX2tPXvLE6C25w36/nXruFxDDahogwo5FqClJUxDQuNIAA5K8rgWncvsTUj/
	H9BQ9EFg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeA1w-0000000GebD-1Uk7;
	Thu, 17 Dec 2026 11:52:16 +0000
Received: from smtp-relay-internal-0.canonical.com ([185.125.188.122])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeA1t-0000000GeaU-1qr5
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 11:52:15 +0000
Received: from mail-lj1-f197.google.com (mail-lj1-f197.google.com [209.85.208.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-relay-internal-0.canonical.com (Postfix) with ESMTPS id 535653F2B3
	for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 11:52:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
	s=20251003; t=1797508329;
	bh=3wVcGGhlhStcRL0Du6JRzbauPa0XBn2nuhxm5UOT1fg=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version;
	b=lTicy0RxVKL/fKaeEBMDmAm1GGhLDSRQEIyae4VGehGyioFxry1IfwLtFL5ZwLE1g
	 daNU0NdyrmtGELeXQVGZjDU4ZMtpVo5ryXT1o+StiK8lB4SDR9XJdfPgMK4+8o1eBw
	 tWlZO/uweqJoB1rkDPwXU4p7E65OgHzRKO1tSC84febY1WGIBoN2mgfvvurWrnekfx
	 V1LaqnNbfTTs5za2Eh4fDiQc+bJQo5094qUHAuII8RxsGCtpPlAtDuaqAhGJcdGz8x
	 pQbN9hbXWbf0Od9ai0xdw0lnmaEZEidHO8t2BpTNInrFtrleEIiAVuREFmL8uc8hqU
	 TNAVOd9Da5FGDIpRoXXVlrvun0QJrRroZMszsMZF2zaNy3SXNdBlNA7SpEYR4+tZyB
	 Ep8mXn2cJFzgANXdIpNmpNsZGMoJTc2nZDAZ4pUlm/mR/UWXZZcEQOu9zyZ1AbUdgs
	 uAVYJdLa+V9uO6fX63RzU+BTr204laFY7cc8q/4UTiwrM19QWaG20kOyqb1Wd/IfJ9
	 nk1Dw5gnneFfxKle99mTrzeU/Ws69/17fmd+BWkXcInDpn4RVVIldewcJdmCInGmFQ
	 zL/+qubMvuxCS7+ql9OjrCHhyAwr6tAD5jY3udYB0fVQOx7/zp97LDyczzss5yjRZa
	 BQHNWKQKSbYmX8dy6E32dKYI=
Received: by mail-lj1-f197.google.com with SMTP id 38308e7fff4ca-3b0e5bf7802so3307831fa.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 03:52:09 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797508328; x=1798113128;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3wVcGGhlhStcRL0Du6JRzbauPa0XBn2nuhxm5UOT1fg=;
        b=reI+bH03ZsVZpwZDiYCdtbdE40nbUzAwqDzAFvIIx79e/fD6XlNEhggyt16uExeZIe
         xfWtOq2fhnAF7XBCMHwHZgUfnCuUkMG52Foltc4Z7tQIeV/eiakSG6KB1dpB/kU+0G9+
         LhwQSPHM27fDqDK1bqmgZi3r1Sy7x2ktzHaRdSTLZUW5VGv6FjnWlYreoEjo8991xVvO
         9mRzrJKIwzRkBtpsvikF8VJWZDKXd7bHuwwJ8xpLqgnqfEafNwVGWtFbcP4tmAaZ10ib
         cFaxOP4EFXjoyPhJy8LQ7VbKWhbignSmqv7Sgv9KT1K7Pk74Ra7zUfNji3o333tqxDvV
         Hv0w==
X-Forwarded-Encrypted: i=1; AL+hErGRES8PZCvbS4tuLVRSblkJocPl7lse4DHDM5+qBJA2P7ju/o42OwErDEZ1OTHhCjdKVgysLkv3M63cAOdGYPVD@lists.infradead.org
X-Gm-Message-State: AB4q+uEDxb3CaPG5xKpjZiLzfhNPoKg1nmyVPrBzVnl+NWuQp1GZyPcN
	GfDTLfY44abEsEE/Qtm3fJ59cj1UIDy4arXAEiWomFIKyKfbXQpEAN/EzP1+ZiT6drcXhgsAHQZ
	uh79bHvgraCnaxYs8632I3SPt+cUf5tJqQaYERq4pv4l0ohAtONulw7G7bEWODyBkXROCb+F3/O
	m4BZqMZOwupeyWUlZl
X-Gm-Gg: AZFdTZcOXK/EJD3RKOQf+a1xotzgiQNr56eC8O+yY7OfNPtazd0SVedWZBlsaOq/eMJ
	5tENSoBT1MfYjcAdSW4lAzAvXNr+262ZWhFt1i7CiMCnVEgfNA0zGC8BRcE72FN9dlus8a16f7l
	POManXxrpkNzMT4xUwTb4ngAHnDgOZaBzGwuPWxzdqNareIbM0YLgPJW8V0eayWH+ZMRm4yENXK
	fdo7hObgH2/I06AUcOyve3wSyRXDCdnNapCrnpiwJA7FrnNggCE3GNXYvPAdBu+NNeJb530gLMD
	iC9VV3grlIbqml3w05QjkMnEkfWLRXgkp7jMwSdXNWzh0RjQlINUHoA5g6CQzJGIuJJs2j90Hk6
	gCfbXBJA1AhSIbvtLpmzYHMEk2tb5jSZhl7Vt85dyzKDTWXN0BeeBe4AZNETL2ftUY0IHxgLMgV
	GXxWrOF2jdzo34QjfJRPnmdVax49AaF8LzcY4OwxepIIL2jnKVaDC8j1CrLhd9OC2Anv659d0pM
	N3eoNNG6jH5
X-Received: by 2002:a05:651c:a32c:b0:3ac:429f:6d99 with SMTP id 38308e7fff4ca-3bba1c52ff7mr4514751fa.2.1797508328638;
        Thu, 17 Dec 2026 03:52:08 -0800 (PST)
X-Received: by 2002:a05:651c:a32c:b0:3ac:429f:6d99 with SMTP id 38308e7fff4ca-3bba1c52ff7mr4514641fa.2.1797508328150;
        Thu, 17 Dec 2026 03:52:08 -0800 (PST)
Received: from localhost ([2001:67c:1560:8007::aac:c3b3])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3bc43bd1281sm351711fa.31.2026.12.17.03.52.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 03:52:07 -0800 (PST)
From: Krystian Kaniewski <krystian.kaniewski@canonical.com>
To: Alexandre Belloni <alexandre.belloni@bootlin.com>
Cc: Michal Simek <michal.simek@amd.com>,
	Harini T <harini.t@amd.com>,
	Tomas Melin <tomas.melin@vaisala.com>,
	linux-rtc@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Krystian Kaniewski <krystian.kaniewski@canonical.com>
Subject: [PATCH] rtc: zynqmp: reprogram an implausible calibration at probe
Date: Thu, 17 Dec 2026 12:52:04 +0100
Message-ID: <20261217115204.3539127-1-krystian.kaniewski@canonical.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_035213_878438_B9FD8DC2 
X-CRM114-Status: GOOD (  21.74  )
X-Spam-Score: -5.4 (-----)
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
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On boards without an RTC battery, RTC_CALIB_RD holds an arbitrary value
after a cold power-on instead of the reset value 0 given in the Xilinx
RTC driver headers. On KV260, 0x001fffff and 0x001fffbf were read, i.e.
max_tick close to 0xffff. Since commit 07dcc6f9c762 ("rtc: zynqmp: Add
calibration set and get support") probe programs the calibration only
when the register reads 0, so such a value is kept. The RTC then
increments its seconds counter about every 65536 cycles of the 32768 Hz
oscillator instead of every 32768 cycles and runs at about half speed.

Keep a retained calibration only when its max_tick is within 1% of the
nominal value, derived from the rtc clock or the calibration property,
which is far beyond crystal compensation, and program the nominal value
otherwise. A calibration set through set_offset within that range is
still preserved across reboots.

Fixes: 07dcc6f9c762 ("rtc: zynqmp: Add calibration set and get support")
Signed-off-by: Krystian Kaniewski <krystian.kaniewski@canonical.com>
---

Notes:
    Tested on KV260 with this change backported to a 6.8-based kernel: after
    a cold power-on without a battery, probe reported "Invalid calibration
    0x1fffbf, setting 0x7fff" and the RTC advanced 60 s per minute instead
    of 30 s. The mainline version is build-tested only.
    
    The 1% limit is a judgement call: set_offset accepts any max_tick from 1
    to 0xffff, so a deliberate offset beyond 1% would no longer survive a
    reboot. Crystal tolerances are in the ppm range, so 1% leaves a wide
    margin while rejecting the observed values.

 drivers/rtc/rtc-zynqmp.c | 29 +++++++++++++++++++++++++++--
 1 file changed, 27 insertions(+), 2 deletions(-)

diff --git a/drivers/rtc/rtc-zynqmp.c b/drivers/rtc/rtc-zynqmp.c
index 5bcb7536e973..9d063b9c1fa9 100644
--- a/drivers/rtc/rtc-zynqmp.c
+++ b/drivers/rtc/rtc-zynqmp.c
@@ -44,6 +44,8 @@
 #define RTC_FR_MASK		0xF0000
 #define RTC_FR_MAX_TICKS	16
 #define RTC_PPB			1000000000
+/* A retained max_tick may differ from the nominal one by up to 1% */
+#define RTC_CALIB_TOLERANCE_DIV	100
 
 struct xlnx_rtc_dev {
 	struct rtc_device	*rtc;
@@ -273,6 +275,23 @@ static irqreturn_t xlnx_rtc_interrupt(int irq, void *id)
 	return IRQ_HANDLED;
 }
 
+/*
+ * The calibration register is kept across reboots and, with a battery, across
+ * power cycles, so a value set through set_offset survives. Without a battery
+ * it can come up with an arbitrary value instead of the reset value 0. Keep a
+ * retained value only if its max_tick is close to the nominal value.
+ */
+static bool xlnx_rtc_calib_valid(struct xlnx_rtc_dev *xrtcdev, u32 calibval)
+{
+	int max_tick = calibval & RTC_TICK_MASK;
+	int freq = xrtcdev->freq;
+
+	if (calibval & ~RTC_CALIB_MASK)
+		return false;
+
+	return abs(max_tick - freq) <= freq / RTC_CALIB_TOLERANCE_DIV;
+}
+
 static int xlnx_rtc_probe(struct platform_device *pdev)
 {
 	struct xlnx_rtc_dev *xrtcdev;
@@ -280,6 +299,7 @@ static int xlnx_rtc_probe(struct platform_device *pdev)
 	u32 pending_alrm_irq;
 	u32 current_time;
 	u32 alarm_time;
+	u32 calibval;
 	int ret;
 
 	xrtcdev = devm_kzalloc(&pdev->dev, sizeof(*xrtcdev), GFP_KERNEL);
@@ -352,9 +372,14 @@ static int xlnx_rtc_probe(struct platform_device *pdev)
 		return -EINVAL;
 	}
 
-	ret = readl(xrtcdev->reg_base + RTC_CALIB_RD);
-	if (!ret)
+	calibval = readl(xrtcdev->reg_base + RTC_CALIB_RD);
+	if (!xlnx_rtc_calib_valid(xrtcdev, calibval)) {
+		if (calibval)
+			dev_warn(&pdev->dev,
+				 "Invalid calibration 0x%x, setting 0x%x\n",
+				 calibval, xrtcdev->freq);
 		writel(xrtcdev->freq, (xrtcdev->reg_base + RTC_CALIB_WR));
+	}
 
 	xlnx_init_rtc(xrtcdev);
 

base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
-- 
2.53.0



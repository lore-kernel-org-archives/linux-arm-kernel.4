Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FBF2606A329
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 13 Dec 2026 11:35:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NfIn15Bq;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BkEGjHO/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=YxETzujCV2XXizfnbL78ehMLhEVET+PZMnnR2Hpc89s=; b=NfIn15BqhJeoUT
	wUeMxsKYqk9UHD38GbsVbWKAnxG+RuMddEtbIVXwNj84BiZjYLbQI3sl0yPcFKT4nhyCqSlfUwkwl
	hTcUb1HvRIhZKaX+YVfv3nxqgsKCpyWRW/wnvjCysKGBXy0FvxYSn2kLYZUiMdX9lt4MoBW2h+0FV
	dNW+onPP9JZ4UiUPLxX/dVR6RtnrreWhtWh8XgOBGDJBRRzXJ1K0av5kok8LXIjqQLCbPmDs5WMfo
	j6JqDcX9/UQIPYqkqXogYL1qAsm820TUZH91h63tcyOL7bY8izFN7fIjS86PIkpw4T7ynF5ZoQhDO
	lsE7iDV3CPCiVDajzVCg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xchr3-00000004jQ2-0Hh8;
	Sun, 13 Dec 2026 11:35:01 +0000
Received: from mail-ej1-x62f.google.com ([2a00:1450:4864:20::62f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xchqd-00000004j2Y-3piH
	for linux-arm-kernel@lists.infradead.org;
	Sun, 13 Dec 2026 11:34:37 +0000
Received: by mail-ej1-x62f.google.com with SMTP id a640c23a62f3a-c530a7692bcso325657666b.2
        for <linux-arm-kernel@lists.infradead.org>; Sun, 13 Dec 2026 03:34:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797161674; x=1797766474; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YxETzujCV2XXizfnbL78ehMLhEVET+PZMnnR2Hpc89s=;
        b=BkEGjHO/zpsHsB5T/Q73uHnYJPcgwcizh5V6zeNJZ2cPTstVHdz5x1GTSJddl8SNlh
         R7xsVGy0AvKRFtC1ssPmmamA4s7pK2mibnzAeuM7RrLHbBKMVXiK3vRv9YQ2ph8/SKbl
         nZvVGIoD2olT8O7vepZI+oScvw9VZb2f7SXMPbqiKzJdH9y5XjTKVQKaUlDC8Ocyu0o7
         6dRiHUKLhItTfcQqRpbDHzVSeDX7vFtyGOgzGX96AdFLzn1WHvnfNyIyyCTeUQ14eDbD
         TYVwj39maU4YSFmGDSfz2rep/LODqpblnej02WB2KWHaHTBMbQrXNYyY0c0eORJhydWF
         n+CA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797161674; x=1797766474;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YxETzujCV2XXizfnbL78ehMLhEVET+PZMnnR2Hpc89s=;
        b=XBf4RtEi4Nhy66ubOp48F2MPsJeGXrx/JZjQRd1mf1Fhd4m4BIs38A0bA51atHBHNM
         1YFGvvKSpSjMZFsvsmNoqNbEhaz4l56nMV5mivuQNc5riKoxA0N0OPch9RV/304KOYeI
         6/pZY4/hpUO5MoDQvtVAvX6MJC09YLbP2MN+L7IG/asCck1Xiz5131poxcgtSiLqPt5d
         r4EaOwe/Pn4+RxQ8hvIfSMOFEIZHaczMyy8+6pXG7hFVB7Gq/rXSdJPacYPPMDpsJvps
         JpVHyauCJjDNlPVxIftUwhHUkhLUwh741QdRako8ewPvpxY9QFVBbr0uHF+9uv/tr+7r
         a7+w==
X-Forwarded-Encrypted: i=1; AL+hErFfVIJKBCPyfumaDogGaKsRbtC9qh/fYnA2RpCsXk9Xbfvl/XYhwPWl3R9mGNTvYQ7NiomE0D0FQ13Hw5+OaEgk@lists.infradead.org
X-Gm-Message-State: AB4q+uERfRDTItkqoQqAb3o/aS4R+a2V0nB9zdjHOdULgKKF59q2YvpO
	sdrK/9xxRUQzPBfIxmDKq5jF+jIbOgnc6Dfv+A1JQV01ScQiK7xvIS56
X-Gm-Gg: AZFdTZcFM7BRVH9Ccp+++Ca/nGUvTztUqg/GFCUQ1ZJsZzjKy+NQkyIGzsgNuO3p8sy
	ZZ7ifR2W30T8s58/fOKn1vNFCXjJsx3rCj6vAZ1qbkjFl6fuwHAPFWhyjRJUDHEge+IHEg8lkEG
	RCfk9r5QKaipQ4ncYqg0vqsjW/jRDIPKdGeN97F/ZNyXafCo+X2+tDLjh3+71x2ZPmm17dZpPK0
	1uHGeC0blJ6BRA5NNRNbM6lA2k5MRmgHAxDqQtdLgRFG7/aITQb89ZH/wtUsggbd1bvcvOVwnQH
	/tixXV2hGQCjfwoqklCbI9D1x8DekrQkSie854yU8ZAEn5QZUyyhuMNn1PzTqbkBmd6M8XP9B7S
	Hpv/KTVynK7mua1XbctA+2cS7+HyIacAG6yCfKcop88/LCkIGGupTfyIlugJYJNPVMJeDIFO1j/
	CkKfdAj4YtY6lAwUzHvD/mfjXVsKR6OBQB1fzMwIYQbojRgfWS/B3mjGaeYdKfpeEuw6iNzW3Jr
	e3KwHhJrfp7Evq+2PZSM4cvC0D6TKsPRdzX4lSrJ8z8JQqyB+hh7QSo+jkKHqp2yKhkztR+6Ccw
	lp3KDPDdGujopJiXyfMuomKTS+10caJ2GK9ptVzlJ1IIMEg=
X-Received: by 2002:a17:907:519a:b0:c52:3373:80bb with SMTP id a640c23a62f3a-c55f3841e88mr193809066b.6.1797161673623;
        Sun, 13 Dec 2026 03:34:33 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5601788f56sm58094366b.22.2026.12.13.03.34.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 03:34:33 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: linux-wireless@vger.kernel.org,
	Arend van Spriel <arend.vanspriel@broadcom.com>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <zajec5@gmail.com>,
	Johannes Berg <johannes@sipsolutions.net>
Cc: Ulf Hansson <ulfh@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	bcm-kernel-feedback-list@broadcom.com,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Wadim Mueller <wafgo01@gmail.com>
Subject: [RFC PATCH 10/25] bcma: Add BCM63178 chip ID
Date: Sun, 13 Dec 2026 12:33:45 +0100
Message-ID: <20261213113411.2139181-11-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213113411.2139181-1-wafgo01@gmail.com>
References: <20261213113411.2139181-1-wafgo01@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_033436_087512_01D1ADC3 
X-CRM114-Status: GOOD (  12.08  )
X-Spam-Score: -1.9 (-)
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
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The WLAN slices of the BCM47622 report chip ID 63178 (0xf6ca). The
vendor driver uses a fixed 50 MHz ALP clock for them
(CASE_EMBEDDED_2x2AX_CORE). I did not use this clock yet.

Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
---
 drivers/bcma/driver_chipcommon_pmu.c | 3 +++
 include/linux/bcma/bcma.h            | 1 +
 2 files changed, 4 insertions(+)

diff --git a/drivers/bcma/driver_chipcommon_pmu.c b/drivers/bcma/driver_chipcommon_pmu.c
index 263ef6fa1d0f..9100783dca20 100644
--- a/drivers/bcma/driver_chipcommon_pmu.c
+++ b/drivers/bcma/driver_chipcommon_pmu.c
@@ -340,6 +340,9 @@ u32 bcma_pmu_get_alp_clock(struct bcma_drv_cc *cc)
 			return 40000 * 1000;
 		else
 			return 20000 * 1000;
+	case BCMA_CHIP_ID_BCM63178:
+		/* always 50Mhz */
+		return 50000 * 1000;
 	default:
 		bcma_warn(bus, "No ALP clock specified for %04X device, pmu rev. %d, using default %d Hz\n",
 			  bus->chipinfo.id, cc->pmu.rev, BCMA_CC_PMU_ALP_CLOCK);
diff --git a/include/linux/bcma/bcma.h b/include/linux/bcma/bcma.h
index b7e79176dd3b..74ff88ef0bec 100644
--- a/include/linux/bcma/bcma.h
+++ b/include/linux/bcma/bcma.h
@@ -209,6 +209,7 @@ struct bcma_host_ops {
 #define BCMA_CHIP_ID_BCM53573	53573
 #define  BCMA_PKG_ID_BCM53573	0
 #define  BCMA_PKG_ID_BCM47189	1
+#define BCMA_CHIP_ID_BCM63178	63178	/* also the WLAN slices of BCM47622 */
 
 /* Board types (on PCI usually equals to the subsystem dev id) */
 /* BCM4313 */
-- 
2.56.1



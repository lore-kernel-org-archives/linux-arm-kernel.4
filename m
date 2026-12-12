Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1DFC606A69C
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 12 Dec 2026 04:55:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=plu8Po3c;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pbEgmM3S
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=NCPosVRSpyVFeRVqf/huSspmexjMKOGt5E2kzEfEPrA=; b=plu8Po3cy+XL/5
	YXrqkKuF2Da/0WhY78lV2UWCye9NRCYoUp1p/gUu9kMDNw8DLwGveml/q66A9H+T7NYwr/ApBhqO6
	pOu4QyJoJQAmVpfokH46ATsGI2EBTVCBhZlolbsjESbRddK0Png+PMDUR2ZaMcYjTjIbo1J5t4Efu
	Ju4i4JuC5VZP2b/KIBcujEAZ+3KYP+Tq7J/iBB12fy+4jdjhC9TYduDgQ2NS3/nIbLkZJSLfUlalF
	CVOHx2qdlP0HSuii1Nilv7/IdYzje2aWEDtuMSGwRVI2zsC4KqHwctLA14ZkdqqR/NHz5LG9H+ZIW
	9apwqDIHrQ2D8vwJVvdw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcF98-00000002Vai-2Pm3;
	Sat, 12 Dec 2026 04:55:46 +0000
Received: from mail-pl1-x632.google.com ([2607:f8b0:4864:20::632])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcF91-00000002VTM-1RJ0
	for linux-arm-kernel@lists.infradead.org;
	Sat, 12 Dec 2026 04:55:40 +0000
Received: by mail-pl1-x632.google.com with SMTP id d9443c01a7336-2f0426a65e0so9184625ad.3
        for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 20:55:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797051338; x=1797656138; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NCPosVRSpyVFeRVqf/huSspmexjMKOGt5E2kzEfEPrA=;
        b=pbEgmM3SYOcTHoThRZgqSsIN9/05jmX5qAT1uTvYBIVrTjVyhscOYENpQM9i5HXv6b
         rQY8hKZfrVAuZxgnymIsAzOA8Y47iUSW/sjiaHhkcxlhZClVkGD+yYXSB+CuaEqAVvfl
         XKj+NgQPZBt+dP+fz1+YuQcggQ1rM8z5uE2uJ/xGx5N5C98Z6YrRnA0SkVvgjPTChE93
         fnrOC0LfXWLTf15c1QO1XndyXUQ2XhIJixZbEvHfL7mBbzciRgd0RV4QJ8ZYHJzMpBFt
         VKJpCCcbfRhUuU4RdWpZdAKAABdql7T4pr0iO2faaoH7wp13DhaqDYleGNestLzRO3Ty
         w+RQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797051338; x=1797656138;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NCPosVRSpyVFeRVqf/huSspmexjMKOGt5E2kzEfEPrA=;
        b=pzt4DGp0AJ/RtCI9WGPIdIk6P0rslVBR+BdUCIwyVi2UXuB9pys+71qwNucd/qMgmN
         Ohae2mkb9t5iHr/e5p5GLD5IuL9VL+tkLvgN9JlpzOu8gjOAXQ7JCoShcur+/WOKC1lX
         u0un/Pptsyk0r8qV17ZKLTUKqrw8yX7XoIINh2CshRJG190gqJFtWdhs4ImGFkQB21j3
         u3iRe1B61wRvMqFJTD40TVnXk1Q4fvqJVbu9Bt2HwmfIbQo/x9t6EjC7yiVbDXLBIEBM
         DJhRSFnpOnwnXO+Ft35CkquaUcMxWT9HR+SusYudj9rK0cKIYnrU8BNLAafbV4B3jbde
         tBLQ==
X-Forwarded-Encrypted: i=1; AL+hErFqLCkkA2JZsV9YO9L19rlmdrIDaC4ZwR9b0F3ioAVhGPQsIm1Bb3MgKYxUVAfHpP3pMqe+XMVKDdkjcFqCzSVP@lists.infradead.org
X-Gm-Message-State: AB4q+uGz6qB0ujxhr79WOC6giepbnBgZiJAjlEGU4zgSEzSuGWD2A1yX
	08gxhnzsn9NcHUpkLhFBgiZ2uGxR0CUfTIhIKV+cpWNrCLbY3ITM7Vto
X-Gm-Gg: AZFdTZeT5Uywutd5S0VuOUuhqFTpgomVy7noZJSiCfrymqqZCsUSkO+oVn3u6BpPlfq
	8GkcQnwwtTepx92iBM4N5GIfiE8wF81sjl6VD7Gs9bShkQe7c7a8/9tDiXXsZEC0KRbreLOTNil
	MLD+9j3fhc33HAFuThFgxxbi1JNZblT5BXppJgb9ZwnesMw6IKKtf/bkAinMqsPWFfvZQ7xgUwB
	QNqX2heefXFEgdo+GdsnukOyTuMDVXMoR5tv07IEZUpkxo7FrHOMpawuB0vQ6VYVcGiW5Cp+XSl
	Rvg3R89ZYbGjEt2PbqV7knyC/oHQQIwmcvT8xkjRB4lx6kgYWn/HkVbEIacGKpFmf9+E1i/JfxG
	3eXMffCdcCFJSqPO47oVmASxRovA+D+Jcdp1+U83m6YGO4zF/wO+viZggrvqi4RLTV3E8q7VWyf
	yJp3S856NGfI0sh4vOIilwdfHuCM1yDP/ls3D7JtpWs9i+1tPdYiC1p847Wn2rmDg4nk6ptsKPb
	w+5n9Au+1reA6935XjBe1rIRxaLN2LRe0/1OHFc4j919jt2mdyfe9bA0CLvvDop5TOjn/EScCyN
	wG6IT/6UYyK5nXhaloF4zlxeaupjdnHsSH7BN0Gvx/6NoNRFzhYy7T2ygdScWkLLNDlSomznBfd
	UCnYIrU34nqvO7wyzu7+IStQrr0AaXbtx4BvpFgmYRCmuN1nbuVd4oWei+TZoc1NJ3GISC9R1EA
	vzSqO4fMBSsCcUEHTjogR0og/Rt3v9f9BNsvYON6bjL31fe9sVx38TF7LmTn4=
X-Received: by 2002:a17:902:dac4:b0:2e9:7dda:bfce with SMTP id d9443c01a7336-2f49f59736dmr5718155ad.74.1797051338421;
        Fri, 11 Dec 2026 20:55:38 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d9a364dsm31399105ad.49.2026.12.11.20.55.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 20:55:37 -0800 (PST)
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
Subject: [PATCH mt76-fixes v3 02/10] wifi: mt76: don't let frames with a bad FCS update station state
Date: Fri, 11 Dec 2026 20:55:19 -0800
Message-ID: <20261212045527.1437149-3-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261212045527.1437149-1-rosenp@gmail.com>
References: <20261212045527.1437149-1-rosenp@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_205539_386653_E56B1537 
X-CRM114-Status: GOOD (  13.27  )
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

Frames with a bad FCS are only received while a monitor interface asks
for them (FIF_FCSFAIL), and mt76_rx_poll_complete() passes them to
mt76_check_sta() like any other frame. Even when the driver doesn't
assign them to a station, mt76_check_sta() looks up the transmitter of
a PS-Poll by its address, so a corrupted frame that looks like a PS-Poll
from an associated station updates its RSSI and inactivity counter, and
in AP mode makes mac80211 release a buffered frame to it. Frames whose
corrupted receiver address matches the device's also count as BSS
airtime.

None of the contents of such a frame can be trusted. Return early from
mt76_check_sta() for them.

Tested with an MT7612U (mt76x2u) AP, a BCM4331 station and a monitor
interface on the AP that asks for frames with a bad FCS, under iperf3
for 30 s each way. Before, all of the 24227 bad-FCS frames went through
the BSS airtime accounting, 2 through the PS-Poll station lookup, and
1431 of 14936 received A-MPDUs were not charged to the station, because
a subframe with a bad FCS came first. After, none of the 23177 bad-FCS
frames got past the new check, every A-MPDU was charged to the station,
and the monitor interface still received all of them.

Fixes: d71ef28636e4 ("mt76: implement AP_LINK_PS")
Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/net/wireless/mediatek/mt76/mac80211.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/net/wireless/mediatek/mt76/mac80211.c b/drivers/net/wireless/mediatek/mt76/mac80211.c
index 92e29c089b99..e7c82cb12b5f 100644
--- a/drivers/net/wireless/mediatek/mt76/mac80211.c
+++ b/drivers/net/wireless/mediatek/mt76/mac80211.c
@@ -1485,6 +1485,14 @@ mt76_check_sta(struct mt76_dev *dev, struct sk_buff *skb)
 	int signal;
 	bool ps;
 
+	/*
+	 * Frames with a bad FCS are only received for monitor interfaces,
+	 * and none of their addresses can be trusted: don't let them
+	 * update the state of a station or the BSS airtime.
+	 */
+	if (status->flag & RX_FLAG_FAILED_FCS_CRC)
+		return;
+
 	hw = mt76_phy_hw(dev, status->phy_idx);
 	if (ieee80211_is_pspoll(hdr->frame_control) && !wcid &&
 	    !(status->flag & RX_FLAG_8023)) {
-- 
2.56.1



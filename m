Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1315F606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 26 Dec 2026 08:20:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LnyvwoE/;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=NJD6g1bs
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=WJXmEgZjg/wjH2efgUlBpH2Bh/pxZ/vvNrCq7CvMyb0=; b=LnyvwoE/jD2qxE
	q8OVYZs7Y4z5VWhD4InYIv82Fz5CV9RFFVzB4bMSyxz4Vl3psbGwodi5O8ZN8EuZP5MiuLymeq8qy
	nIVjRoZXMokvWcgHYwgtRf9obZ0ZPSGP080g5T8w7TswB9Lh16tzDZRrex3yI8+w3igbdmo890RtQ
	yLoOvTtY574LsakW6xo1//i1/yAFgsmAKIurjQEusKXbrHw2APdb2L+mMGA09HgN38P818Y49NXzp
	XCdyLXe2lgTgrN375c+w6+RT84r7qChMRDeLnIN5yP1kHzF4R8ImeyHao7ewgjmfwJU/65b/SJTPY
	rC6Wn9axXzzX/SlPcR7Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhN0Q-0000000H9nJ-0nEv;
	Sat, 26 Dec 2026 08:19:58 +0000
Received: from mail-ed1-x52d.google.com ([2a00:1450:4864:20::52d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhN05-0000000H9UL-1g3H
	for linux-arm-kernel@lists.infradead.org;
	Sat, 26 Dec 2026 08:19:38 +0000
Received: by mail-ed1-x52d.google.com with SMTP id 4fb4d7f45d1cf-6da6da36764so443105a12.0
        for <linux-arm-kernel@lists.infradead.org>; Sat, 26 Dec 2026 00:19:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798273176; x=1798877976; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WJXmEgZjg/wjH2efgUlBpH2Bh/pxZ/vvNrCq7CvMyb0=;
        b=NJD6g1bs5JYgL0kQT5GHhBnwChcIGle4SmlyWgyzQZNW4qv/qd+ncc/MxDDUywHCtV
         Q3BbA22fj9142OTDgU1SCo3Ik21aGhFgoZTTc8BeG51BWNcu7jzuPsESiFBVP45PZdAF
         CpTBnpD+lLqvAPrXxsSiTzup+dMtTt5FImnixn0MOKWcK1qLH+GljxdQe1tLGE4ID7Aw
         drV3qebcpmqsSx4pFvn5jDOcq5MErLIwZ+y0wwp2jeSveRal0gQh+f+hZ7K7fdeeXk1Q
         elM/y1MF9rS9LHDUSVwX9BPT1oLbwr+rOQKWBku/m5s5eBekzbnT3N2QJuhWYiR/Cor1
         hNbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798273176; x=1798877976;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WJXmEgZjg/wjH2efgUlBpH2Bh/pxZ/vvNrCq7CvMyb0=;
        b=1tf69eOTlDNfwhBIDy/pFwMJ35QOy2+gpAC9KT2JeBpsxkrqMSjgjaMbs1AIBrJlnY
         FTG87vxApc0oaadhhVl+hv89icCC6thsmqYS0TtjbBwKRUGUbkuLUPnmTkY7PIP/mdHO
         rHfPzZu7EkO+SRmsFGU7COEP21/YHsHRB/3pijKHlGQ+CRNOubGxYPxFTL3FljnuwnKZ
         b4YLPN7UCeaJVbcLU2S4h9Hv9f7hiXIbQXXdtxUT9AdXD75fezFhEcT/KH+27mA9iqD5
         9MsPa6QHg0MNWh/RwRiaGhB3YV013gulfrsqDv9bBxFu9NoszO8YNzAtm1grdrLEskcA
         2VxQ==
X-Forwarded-Encrypted: i=1; AL+hErFHigxvVgcyZ+Xcv7RsK22DWbh487BfobhZoUQ3q0ydIllILL6aJDfeb7xp0eKglpBvn4bcooFTVKyQyo6776mo@lists.infradead.org
X-Gm-Message-State: AB4q+uFxZ/QsMW8hFG1WIthrvx5o86AyKBGU0xvnsDTzTiACeqokQDMN
	011P7oblX4ImwlCwVdmMm5csr25vlCzip4M5ICQw6CjJV/P/HfOHdedOKiS1Vq27Cws=
X-Gm-Gg: AZFdTZe18YfB3iMB6G0oRbyAeXtp2ZJNsvt//XFYBaoPHQLrWUy/QWaNTkOr4YyY0Qc
	bBrcvMjOVRbKUjNzav9xA6DLeL4row6MNcJokf2u8UP6OMZpjyFUTgG1z+Ti1oZwggWF5NbijIU
	Fzjyh+kmVCEp7glc1GwVYOvTVksDTkeV5ReTPVbUMlpJ4+5m1vi57X6kBpg22lB7CSyuQZq04SI
	WsKUZ0sMXh5qQ8yd7Bva02/oZMSJG6U+ruB5bKccq1LD3Ib5UfWlLoHB+KE4Rv4Imhsk4SQDh5R
	Lod+RHpw7c40roM6fXl/g35qWGIytwX5S/MkLGQQt5jWuWKCoaEsdSjizOKzxhM8ZqFi01Pr8SX
	VUy3m0xtNns5FxrhbW1rwyKyKjDrw817nGW9hobRvebZIGHs/GSzbuAvyc5SsbkokIuT6ywIz/W
	0g4TDx/jq8//H8GrZw+ks81y4KHouDY7Q2XxtaaQ2avgSr925Rj8QmNVWrtcaQ/h4nVTb0pZCXN
	JkLiAgtdA6XmU9VNjwafl0KDoJms04wa3RidsPZXx9WJaLwwgUIwnKlH89LUTnsdTSxi7UGqvWO
	nB0dLY7j1k7M40AEOi4n3dAbw2DB1a4qanTmjZg4ybWtdA8TSrE7wsZ4xKF2pm8mCO9E/3XuIbk
	O7HIVsHz0JO9zxj40QRyvUIK7adeUJbrZuZYQ1wY=
X-Received: by 2002:a05:6402:c9f0:b0:6cf:bb9b:a1ad with SMTP id 4fb4d7f45d1cf-6d2fce4bda5mr7962377a12.6.1798273175768;
        Sat, 26 Dec 2026 00:19:35 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d47381a24fsm3257975a12.22.2026.12.26.00.19.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 00:19:34 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Sat, 26 Dec 2026 08:19:13 +0000
Subject: [PATCH 15/15] scsi: ufs: dwc-google: enable AH8 controller power
 gating
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261226-blazer-ufs-v1-15-b40144510d55@linaro.org>
References: <20261226-blazer-ufs-v1-0-b40144510d55@linaro.org>
In-Reply-To: <20261226-blazer-ufs-v1-0-b40144510d55@linaro.org>
To: Alim Akhtar <alim.akhtar@samsung.com>, 
 Bart Van Assche <bvanassche@acm.org>, Bean Huo <beanhuo@micron.com>, 
 Stanley Jhu <stanleyjhu@google.com>, 
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
 "Martin K. Petersen" <mkp@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, 
 Pedro Sousa <pedrom.sousa@synopsys.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>
Cc: Juan Yescas <jyescas@google.com>, kernel-team@android.com, 
 google-soc@lists.linux.dev, linux-scsi@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
X-Mailer: b4 0.15.2
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261226_001937_467583_AA43FC44 
X-CRM114-Status: GOOD (  10.71  )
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Enable host controller power gating during Auto-Hibern8 on Tensor G5 by
setting LP_AH8_POWER_GATING_EN in REG_BUSTHRTL.

Because controller power gating in Hibern8 loses submission queue
runtime state, Auto-Hibern8 must stay disabled while stopping a
submission queue to abort a command. UFSHCD_QUIRK_AH8_BREAKS_SQ_ABORT
is already set.

Keep LP_POWER_GATING_EN cleared, as controller power gating during
software-initiated Hibern8 can cause controller register reads to time
out on the interconnect.

Keep M-PHY power gating (MPHY_CBULPH8) cleared as well. M-PHY power
gating discards bootloader CDR gain settings and this driver does not
redo M-PHY initialization yet, so enabling it can stall subsequent power
mode changes on host reset or error recovery.

Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/ufs/host/ufs-dwc-google.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/drivers/ufs/host/ufs-dwc-google.c b/drivers/ufs/host/ufs-dwc-google.c
index f706427fa373..d13d7948ae73 100644
--- a/drivers/ufs/host/ufs-dwc-google.c
+++ b/drivers/ufs/host/ufs-dwc-google.c
@@ -413,8 +413,14 @@ static int ufs_dwc_google_link_startup_post(struct ufs_hba *hba)
 	if (ret)
 		return ret;
 
+	/*
+	 * Power gate the controller in Auto-Hibern8 only. Power gating during
+	 * software-initiated Hibern8 can cause controller register reads to
+	 * time out on the interconnect.
+	 */
 	val = ufshcd_readl(hba, REG_BUSTHRTL);
-	val &= ~(LP_AH8_POWER_GATING_EN | LP_POWER_GATING_EN);
+	val |= LP_AH8_POWER_GATING_EN;
+	val &= ~LP_POWER_GATING_EN;
 	ufshcd_writel(hba, val, REG_BUSTHRTL);
 
 	return 0;

-- 
2.98.0.rc2.307.g244b56dba8-goog



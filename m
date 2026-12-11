Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DCA3606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 13:39:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=RFbKuQyP;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FxKZUt08
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ev8d3+xo3xhDELRSOvURnSYyDkv05Teh5t0TRLg5EnA=; b=RFbKuQyP05HKdF
	B7er/Gbyng/hzUR2QWQaU6n+YRvaYr3LR2JrvFwIP1uZowWHoLOsnsK2CsWrHdLhaXazGHwCetm/e
	8L3oQOG6jEIWbrFyXRE2kCt4x/PeC1uQf1DJI1SGIZUNydWCmPnPiKHbsGx6+n34d+crQqmzicX2i
	GcdwqRFWp33R4GGxna2pWIvHP4fXb5epp9ZpvDM8JecGcTDUa+vyqPRlR79WOWHQ3C1d/4mgm87F2
	yxFvkWPX+WpXbxSHUHKAhwQe54St+WSvsD55lSZhXYB6kGChEieEn4UgaOqLRbrO8TlkIfTzdWPSD
	hqhGG2oq3VJsdNwCBTFg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc0pw-00000000pHv-1PwG;
	Fri, 11 Dec 2026 13:39:00 +0000
Received: from mail-pg1-x52a.google.com ([2607:f8b0:4864:20::52a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc0pr-00000000pDl-2Psj
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 13:38:59 +0000
Received: by mail-pg1-x52a.google.com with SMTP id 41be03b00d2f7-ce1525052a1so324264a12.2
        for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 05:38:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796996335; x=1797601135; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ev8d3+xo3xhDELRSOvURnSYyDkv05Teh5t0TRLg5EnA=;
        b=FxKZUt08CwmFiVNGwzYgQI6z4R6+e5wh7h/Yum6WAKJ33UE4qlNKmiebzeqXnNMWAd
         E614ZPg3HbMmRUeD/1sO56NOqG6WwfIcFdoGxJczmt3/Ttp2o6mFFWrNE5UsweNreh51
         Bv2AoHxt+6JwyuwaTZNQhlkUv4ucAKcktsvxUFWPSKRXPx0dYKCU/pSSOIL2hRUswrnr
         d+WyuY9CrkuX3L2XAcMtGDK2nfqtTDlCL3sMYaxmND9qKh04waRn+t5t56ennmbeH/HN
         iSaH63Sfrtl9Dtsm4tecrIC0BnLMxM9KL4ZCr+3CBX3DSxI/InAm4flXC8+VJnNv9ch2
         VniA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796996335; x=1797601135;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ev8d3+xo3xhDELRSOvURnSYyDkv05Teh5t0TRLg5EnA=;
        b=bvWCVlPZQaVIJtbnhkO7XuBqH9ZzDjb0TqpXoY+K54HgWS8teKG/1ie/G4xkQ+qBkC
         t7axpqRBBHmFVIowoC1UmcbrmyjBljK63Wz9OqfSsgkkxfU74FW8X1Rup7ZYe8rjKyDO
         mTZxtPNN055zV7mtNSiPj9XXe6C/55fwO73zlF7FMfhe3fUgltFCSb5Owx97wvuiFekm
         jy8gK6LurmxIpPXV9HxA705bzT04xAvyyeQyZPUuzvPLArOFuyZW157mjoS8bQCZCbj1
         OOhZ2h2jcUQeT7HCq7QNNtF5TP5M2GBF/wJe3RBYZXS/u/7xAqZPKvXNYMpZiwo5Mcdz
         3mNw==
X-Forwarded-Encrypted: i=1; AL+hErHrqS9zOLvMMvHuRafrpeE87kh2CnI3fy1BZyweUFr/++Yf4OA8WC2gebaMHRaPXXZVsAayhD8gemhOcWEAqzD9@lists.infradead.org
X-Gm-Message-State: APuU4Z/otqNET7jwo58zG6yStOftpWwtciMy082CjeNMfqIhpOlqnJVk
	2RxMOxFSJsS7HYqHq9zQ0QJEtiTX6h/izvgvnfdPi2sZu0H+rEk0QIQQ
X-Gm-Gg: AZFdTZcFtxP4hSjtBE2Wslwp1416Bvkcy9Mxi1UInWlqEqDqlOYzPQ/uIid4ReqSU7U
	hd6x3akyGJ0HVo3o4ExqLmKlc0xek5c5qtvb1JrChkANmOi56/S4wYxVHXtIjoqGMnTG1ql2dKL
	Sh5i8yy/usCpDZW+rqPIcT/CBB46r5+FGL4QWu+YU08qWPzIuJBSZyU157b0Dt1vRc69gvwF7aG
	0YyXxdGojEsi/QXAXs0D/vG+JeXAEyHl7LuFTIxzf7EswtYMM/FvU5Jpc+ApfcMNibRv0Q3Ym9Z
	WwPvtePrtXoqj23VCoMUqvX9Soiy0w8LjS0ZORsbqmKn1cXttmVGs1Kd6OkCxscJW5bEeVkuDJS
	4maiPDm6/mKhton08pj8Vpd/xOFd0Xg/HQjKlFMVQU3ZBKS3Ai2PpV81lWRwoK6i7XWo6NuXTYd
	YA6+VIRq6AtkM4mCKc02FQCvmbnVA0B9BFLFtyTf/p9jJud8MKagut8U1X0gNEkfmXiqr5punV3
	gB5cwFDoLJhVzv4dWiiVwS1f4U9TZ09dC0OStHqn223VMw/qnplfAzOJFIxo6tDCv6uJK5d2zuY
	zKqacAnEAf0GCep7iZoqAOsfrNVTU0V+C2VUwzoTxZXYzxsOpkTeB1U8w8Utwi2Ew0eer8TRYdT
	USXDCpEAn5ZSr32xmpoiXCj6kdWIkdeRWxwtJ/Qavm96v/f9rmw==
X-Received: by 2002:a05:6a20:7d9f:b0:3d3:adbf:7781 with SMTP id adf61e73a8af0-41f31272710mr2946246637.22.1796996334663;
        Fri, 11 Dec 2026 05:38:54 -0800 (PST)
Received: from localhost.localdomain ([2405:201:301c:f8cd:2945:4431:52dc:4728])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce195cab41esm1684170a12.27.2026.12.11.05.38.48
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 11 Dec 2026 05:38:54 -0800 (PST)
From: Aryan Sinha <sinha.aryan03@gmail.com>
To: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Tzung-Bi Shih <tzungbi@kernel.org>,
	Benson Leung <bleung@chromium.org>
Cc: Sean Wang <sean.wang@mediatek.com>,
	Louis-Alexis Eyraud <louisalexis.eyraud@collabora.com>,
	Chen-Yu Tsai <wenst@chromium.org>,
	devicetree@vger.kernel.org,
	linux-mediatek@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	chrome-platform@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Aryan Sinha <sinha.aryan03@gmail.com>
Subject: [PATCH v2 3/3] platform/chrome: of_hw_prober: Support trackpad probing on Tarkin
Date: Fri, 11 Dec 2026 19:07:43 +0530
Message-ID: <20261211133756.18950-4-sinha.aryan03@gmail.com>
X-Mailer: git-send-email 2.46.0
In-Reply-To: <20261211133756.18950-1-sinha.aryan03@gmail.com>
References: <20261211133756.18950-1-sinha.aryan03@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_053856_451470_6A4B26CF 
X-CRM114-Status: GOOD (  11.43  )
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
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Tarkin ships with either a Pixart or an Elan trackpad on the same bus.
Both are always powered and expose no reset or enable line, so the dumb
prober can pick whichever one answers, as it does on the Corsola boards.

Signed-off-by: Aryan Sinha <sinha.aryan03@gmail.com>
---
 drivers/platform/chrome/chromeos_of_hw_prober.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/platform/chrome/chromeos_of_hw_prober.c b/drivers/platform/chrome/chromeos_of_hw_prober.c
index 54d894161..215fa9adc 100644
--- a/drivers/platform/chrome/chromeos_of_hw_prober.c
+++ b/drivers/platform/chrome/chromeos_of_hw_prober.c
@@ -111,6 +111,10 @@ static const struct hw_prober_entry hw_prober_platforms[] = {
 		.compatible = "google,steelix",
 		.prober = chromeos_i2c_component_prober,
 		.data = &chromeos_i2c_probe_dumb_trackpad,
+	}, {
+		.compatible = "google,tarkin",
+		.prober = chromeos_i2c_component_prober,
+		.data = &chromeos_i2c_probe_dumb_trackpad,
 	}, {
 		.compatible = "google,voltorb",
 		.prober = chromeos_i2c_component_prober,
-- 
2.46.0



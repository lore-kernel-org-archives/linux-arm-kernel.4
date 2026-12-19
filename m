Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E94FF606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 19 Dec 2026 09:38:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=k3CSl3ls
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=faZR8uDMU/d2jtyBejT2DRAeGuxU8QX8Of9T60UEErk=; b=k3CSl3lsh1wW7gyYKz7aDfBvvv
	4DKCqYWCHcp676UyRVrv0jIcERrvsuQZLOxll5LC0D76EmuS9hIrv+PUoADQGDcxQuZJH4vljsEWK
	VfbRoDK1qkoTJC0eRsFWuqHhMpxrenXBxlAgUOFJe3Bk1hIhecfTN+0a2xXBwJtETq4tqQBAtEycq
	lfmeqC9plInyOxr64LPWSgIJFd342Nf/pwCw0O0xgznw5caPMJs9O1jrC9XnyjJzzmKLllWXVSd/G
	FsLZ4ryo7+2SSsccXvKXbrEFJCMLcC0c+g7hJl6jvIK61+hiTfnE3TxemhSFnHvyEu/8JP1c0zHS4
	8OEoPSSg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeqte-00000004Xnq-1gTT;
	Sat, 19 Dec 2026 09:38:34 +0000
Received: from mail-wr1-f52.google.com ([209.85.221.52])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeqtb-00000004XlA-0GdW
	for linux-arm-kernel@lists.infradead.org;
	Sat, 19 Dec 2026 09:38:32 +0000
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4ecce8cff9aso1457297f8f.1
        for <linux-arm-kernel@lists.infradead.org>; Sat, 19 Dec 2026 01:38:30 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797673109; x=1798277909;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=faZR8uDMU/d2jtyBejT2DRAeGuxU8QX8Of9T60UEErk=;
        b=HjuUXbO5kytZeGK6lc4KtjfoGV0D/8p0q5apx/GloNSDCGym137A4xp3hH1WZx+znK
         oMDp4AZzirWNdFGWobFd+F1sp25jEdsIGSGNpkb9xChKKZ0BHrYG0O8mw/LjQFyX7hgD
         auxKk+fe9YP/9OukfOdfM2GQ95dIqzM2bRsoobVbXiN1qdS3DpukBLbZ2vfgo5MbDvZg
         VRWNiU0tvQqkPWthOM857k1HQ13dhtwBRY+Y3ZAVrjycSSJN5/Q7k0nhCV38ypcSq+H7
         b8EUYj2qdlJPrGcoWam+UBlcg4yJuBeFB3ezhLcz/8YiH7i2fLhreTiyIfmg6tStzywW
         mJMA==
X-Forwarded-Encrypted: i=1; AL+hErG6R2LP87geTx27Tsk8OEzmTjcNnaHvnOjQ5s0RNXzApwB38AFpELJ1jl2yp5KnzuF+nIGBBIwVBemj08Er54nS@lists.infradead.org
X-Gm-Message-State: AB4q+uFXHg55HT84ApGRgO0+G0NBFrSBiFHWG6otFZMZ65EgeciWtwPh
	ZLNHnps+d6dqe2F5+IEaq4jR62f3lYwaLAlRqAY1EFDg9IRfOEAKQGVm
X-Gm-Gg: AZFdTZcIrsy2vKQnS8NcTCNVzAjyq0MDZQls81pxy6eJw32bk31df/f3WFvcAqvXGEo
	zP+8rtREdbWH4jldt0NMjYFif64igENRHkkza2TaVgnEJRJLRutuadxrsQ5Bbn9qRv5f+qKKmge
	7/pS685tz13EfmEebPCh/+VhUj+NzRFBaFnpCtYTUF9USxi9L4A8EMy3Ed+aJrLtM/bD5uqoCCW
	gSdsPIAEj729d8HPdc4rN89BySIApf0kWwsJaU3fo66d5grLKJmR+6xMCwFvhT2bdLFAT+rVVpN
	KNRgZ0qi9wg5kQmpyGiqMe5yZNkeX4ZkQrkPZKJGdxZXlPDH1f9UrPt0mm8LF5VXkbZ+t1voIPK
	Wj0FHYNVtw/GxDNjpqjX6WvmJP8OYNZCgenchy4zc+oNVFvIgPIuFHGuo1p2Lp/hl9UIGe+tSkP
	IXiRt6L3FHCekhe8Ymf7qpHRi6wZzDP6N8lV4fU4l69dZlR0qXcrkQhF2xYcQefvLK7jfR0V8py
	yWdKZjbG4Febsegx/VrDf4ln1lRzIrOp1Jx3k7d7KWqHyRiuvxhIed0MeHq0yclnOPBXpb09aGK
	+ErwK4LuG0W96nUTW+UyyAq432Pyzk8PesU7YoXYFwHdEvXimj6FWvdy9Qp4thbcml4PwWLFoxm
	nAwadEY9IdpPdfXwOhH8sYGq9sofTQbjVOqeUZsFBEn+t4g==
X-Received: by 2002:a05:6000:2504:b0:4df:487:a850 with SMTP id ffacd0b85a97d-4eef52965c0mr1421003f8f.16.1797673109147;
        Sat, 19 Dec 2026 01:38:29 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee1419c5dsm3079595f8f.26.2026.12.19.01.38.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 01:38:28 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>
Cc: Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org
Subject: [PATCH v2 0/3] soc: amlogic: clk-measure: make the T7 measurer work
Date: Sat, 19 Dec 2026 09:38:24 +0000
Message-ID: <20261219093827.1038690-1-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261219_013831_122632_5E2125EE 
X-CRM114-Status: GOOD (  13.03  )
X-Spam-Score: -1.0 (-)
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
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On the T7, every clock in /sys/kernel/debug/meson-clk-msr reads 0 Hz.
The clock measurer registers sit behind a bus clock gate (bit 30 of
SYS_CLK_EN0_REG0). No driver claims that gate, so it is switched off
at the end of boot as an unused clock.

This series lets the binding give the measurer its bus clock, enables
the clock in the driver when the device tree gives one, and adds it to
the T7 node. C3, S7 and A9 have the same gate without a flag that keeps
it on, so they likely have the same problem. I cannot test them, so
their device trees are not changed here.

Tested on the Khadas VIM4: the measurer reads the system clock at
166.66 MHz and the Mali clock at 799.94 MHz.

Changes in v2:
- Binding: require the clock on the T7 (Conor), and allow it on the
  other compatibles instead of forbidding it there. C3, S7 and A9 have
  the same gate (sashiko).
- Patch 1 subject and message updated to match.
- Patches 2 and 3: add Neil's Reviewed-by.
- Link to v1: https://lore.kernel.org/all/20261216161258.1715473-1-tanure@linux.com/

Lucas Tanure (3):
  dt-bindings: soc: amlogic: clk-measure: add the bus clock
  soc: amlogic: clk-measure: enable the bus clock
  arm64: dts: amlogic: t7: add the clock measurer bus clock

 .../soc/amlogic/amlogic,meson-gx-clk-measure.yaml  | 14 ++++++++++++++
 arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi        |  1 +
 drivers/soc/amlogic/meson-clk-measure.c            |  7 +++++++
 3 files changed, 22 insertions(+)


base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
-- 
2.56.1



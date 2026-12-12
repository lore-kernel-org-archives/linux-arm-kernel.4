Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0676D606A329
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 12 Dec 2026 10:31:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0UFAxABZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=M7qxPzVu1zrp/2sspyTESo+rNeCNs30Yg9jUYVOzt3U=; b=0UFAxABZD1LcTp
	V7vax3WqCX1rDHXJkcu14868LCAaknbkeuvI9wvrqtyjmFHZWF8fsO/079W1xMjvcrNhWdjt/eNU4
	yVn8tVPCHBw6LsA+A7NJ6yX7rCWRVyiH2Dddl66X6VqUCZqmmazKJgqszvLQ764S9AwSF0aapsCEy
	4jDOd7acpOlcqPsFhFfKo+fpcaC96rDJskSBCjn6TdVtmQS+AfL0r9RFY1vl73+n5hMDnzwrkFHBd
	FCRmZwV8V+XNWgLgb1uDO5/Onc739JcXDihFeSFjoG9OIURe522379tQ6J357NH9GnAASOnJGSvEl
	h71+zmG0ErANIilI7uOA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcKNy-00000002qWh-1lQB;
	Sat, 12 Dec 2026 10:31:26 +0000
Received: from mail-wm1-f43.google.com ([209.85.128.43])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcKNc-00000002q8M-3NXx
	for linux-arm-kernel@lists.infradead.org;
	Sat, 12 Dec 2026 10:31:08 +0000
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so17670265e9.1
        for <linux-arm-kernel@lists.infradead.org>; Sat, 12 Dec 2026 02:31:04 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797071463; x=1797676263;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=M7qxPzVu1zrp/2sspyTESo+rNeCNs30Yg9jUYVOzt3U=;
        b=bpvYW3Fnv0nzhnHPff3ODwfIVjXPpoIsRvVcGpFKoTqGV7PE3L3MZ8jF59X1agyD9R
         rZDHOl6O/i2S0ii0lxuj0Au7SqE7+JukJFV7QdOiUotpoNfcmhnwPhydSTK8r0NMeHS4
         7fQkBzR5xmkWUdssOSB697G3ODN1pGLAo/AO4dHOvjZOBocdjmv+TNJNJpuM6xmBSEID
         q+Unr9HOGii3ckJZmK1GBrKdwoVddvdGkcpMgu4H1hAf6S1vjraZNEorHQ2JtRejAdYD
         nxW1daPs+XMd8IwwCO0igOE4VEBnaiROYseZedHUEDHDD6q/Uzy8hNtxgyZ9vzsPqYlC
         vv+A==
X-Forwarded-Encrypted: i=1; AL+hErEBdpTE6do1Tzc+SF9yITmFKBQtzASWC/bVs6ZkUPh39A6BTla0XvSEvYctlOSNtZoBGy6Fn4KsdFc4rw5bkqFJ@lists.infradead.org
X-Gm-Message-State: APuU4Z8aV2pI1ufNyUGfgoK/aWH3fo6Pry4L1GoNSzXdoSFjyIWgz8uV
	LEWb7eujR+GL1NmUjQWwyTz8P5OuSewQPnp/XH0g9r1mxkQoirSl/LL1
X-Gm-Gg: AZFdTZe86UUl0Dva6zVG8xBDFV4W0zATDEX4uGSZTDD3EBYHrFZ1Nwt34ZxNasmAi0P
	Gud9uS3iKYM3Qs+lb997aVgEVqQ7d9TRCfxL7yC9girWZ7R4ibopEcNmQRAJVNCc9DF4wwT9MuJ
	yuY84jRTHgVt5IV/tL11BCnIBUN2bgdFguow7DJ0K/fxj66pIN4gf1tyVUb2kPlj5jpqMZQS+yW
	FlmR7HWwhQmJ5eon1CwjoytrFJn8+owHumCBvn3mdURyUWuk7W0uCw2u3k7liJdkvBjAHdY8AB5
	LfHbVVNqbzbl15Gx3KGSpAdBTz1q4de162AD6G3BRteYJwmlDMOOL2einl8Qi1AuUsX9wzmIWFh
	q1wM5P5WeSTkn3iiq2KTGJrWdNv3vqYfv39dbzJBh6aUsgodmyDgSqxhv28bAcDayGu6rabppSP
	uvlkJ2cFUPTagwhRyA39f9+CDvCpgz6u135irV+58dPcLCt2L3qKra7NYnXRebCy/qihU4gpa/y
	EJxj64v5kHJg9mi4GfDfLRXU4a8Pu5A4OuxIoq8lqYM7scwoHnkySs7uLR+vgDx8pzuNB2dGBA2
	sItP8cQsU52q9bUl48utEohKXbmlF+/bK3LfKAIyiO0Zqce1gnIVWEhrGadD5GzMZ/pOc19TM5z
	J3IvMDQLnETI4UEuVIzdZSuEP
X-Received: by 2002:a05:600c:678a:b0:4b6:5dac:b61e with SMTP id 5b1f17b1804b1-4bc368c9085mr12681795e9.32.1797071463079;
        Sat, 12 Dec 2026 02:31:03 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc30be4985sm26842455e9.4.2026.12.12.02.31.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:31:02 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Vinod Koul <vkoul@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Mathias Nyman <mathias.nyman@intel.com>
Cc: Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org,
	linux-phy@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 4/9] usb: host: xhci-plat: add Amlogic T7 support
Date: Sat, 12 Dec 2026 10:30:50 +0000
Message-ID: <20261212103055.170862-5-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261212103055.170862-1-tanure@linux.com>
References: <20261212103055.170862-1-tanure@linux.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261212_023107_027287_025C0869 
X-CRM114-Status: GOOD (  12.23  )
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
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The USB controller of the Amlogic T7 reports 64-bit addressing but uses
only the lower 32 bits of each address. On a board with more than 4GB
of RAM the command and event rings can be placed above 4GB. The
controller then reads from the wrong place and never answers. A plugged
device is not detected, and the only message is "Error while assigning
device slot ID: Command Aborted".

Only the host role of the controller is supported.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 drivers/usb/host/xhci-plat.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/usb/host/xhci-plat.c b/drivers/usb/host/xhci-plat.c
index 94ab45c10c16..4a5065193e39 100644
--- a/drivers/usb/host/xhci-plat.c
+++ b/drivers/usb/host/xhci-plat.c
@@ -121,6 +121,10 @@ static const struct xhci_plat_priv xhci_plat_marvell_armada3700 = {
 	.quirks = XHCI_RESET_ON_RESUME,
 };
 
+static const struct xhci_plat_priv xhci_plat_amlogic_t7 = {
+	.quirks = XHCI_NO_64BIT_SUPPORT,
+};
+
 static const struct xhci_plat_priv xhci_plat_brcm = {
 	.quirks = XHCI_RESET_ON_RESUME | XHCI_SUSPEND_RESUME_CLKS,
 };
@@ -148,6 +152,9 @@ static const struct of_device_id usb_xhci_of_match[] = {
 	}, {
 		.compatible = "brcm,bcm7445-xhci",
 		.data = &xhci_plat_brcm,
+	}, {
+		.compatible = "amlogic,t7-usb",
+		.data = &xhci_plat_amlogic_t7,
 	},
 	{},
 };
-- 
2.56.1



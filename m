Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44AE5606A327
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 13 Dec 2026 11:25:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=AHb/MS96
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ALcQfPiaXPawRznZ9vx2KsLahZBCqxeLAD9BzjGVXok=; b=AHb/MS96WicGKQ
	ZEMxCnHRrFP64iZOrMvop9nm2hZo+78pKipHTY5SrKT60wwOmonzeIyw1R8lxiACC1+iqmchzLizY
	R94WvaiMaah0ZkLZv4BitQH8EC8c1Dn4/CKbFnYm+IWvp/5a6aFbs17sYVh4r92x/Xa9dGbTLZmhQ
	Fg42F/efRU8D9K2SMwLnYZ6x51omY42bNtCyh/7Z7I7mCzdAjAoltfKQYC3TLsI2vxAHGNgIykQkq
	ASufL8m3nZO5Ivezf2AaqR7cIF5TupUORW1WRZ5I1sZyxshJ247WRaZmAbHvXy6F7+ao3WVjDabug
	udmGYNshTTw7jxLFyskA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xchhr-00000004gvP-3yXW;
	Sun, 13 Dec 2026 11:25:31 +0000
Received: from mail-wr1-f44.google.com ([209.85.221.44])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xchhc-00000004gTy-17cz
	for linux-arm-kernel@lists.infradead.org;
	Sun, 13 Dec 2026 11:25:19 +0000
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-48dee593f18so1763048f8f.3
        for <linux-arm-kernel@lists.infradead.org>; Sun, 13 Dec 2026 03:25:15 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797161115; x=1797765915;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ALcQfPiaXPawRznZ9vx2KsLahZBCqxeLAD9BzjGVXok=;
        b=sEuhQlg1JxWOxRHH59YQABmelujeKLT8hbu4sCEmT3APARy0vDS6a3Aq2JYwkUH5Gg
         7MNjEFlnrY3bSLjT7OX94ut3C7hacPBOoRUWlmUTrzlgJStHcfnjC6YrLt/DYEyP/iIw
         Z4WxNEaqmoiIa2EhJLEBcQZCbIJLQu43lJY5EIF42lquHwHBMSWLYBnE58ipZ3rxlpin
         aD81X3VbQoYwUUljvZJTxJUaKAV6Nlna3VH5izjX29u/PY7R5ukZk117qiH/26/Jdf8M
         wDj7zIxtjHLxyBowwZa05mIzhGe+JizmgDGuRI4r4/5irRIi5lv8ZcVLW38HLrhrXq+r
         QLhg==
X-Forwarded-Encrypted: i=1; AL+hErFBPTizzIk9A8YVdCh22mDb6W27A/nexPmQIf7xFFiCw3nGnpOZIm+Gs8YeXW1wPaHNVWITzqJMBFgEvhtlHOiK@lists.infradead.org
X-Gm-Message-State: AB4q+uEhd3FETbyHakPEUaNgApc2M5DYFsQNMUItzAQyZMd1pBfEDpmY
	SXF+q91pHaGWHeReE/NGy5LT9KWjt6UasAv0EEpdgEZkCQPVenQhrv0l
X-Gm-Gg: AZFdTZeGyEAYOyFHc1zvdzKJHSQQ7jpAEmK8Y+9oIycIj4rkRcV+DMrP3krI2KZxBu5
	ok3DqqyWDnTdkI17hgXg8D3PEkLSTMcyZT4kMoEX+zwmpiDaRMYG604kJ3dEmtT4ZM/2lO8eDMT
	IaXcCReONS/hasYbVrflBU8dkQ3LTARBwFdcEZzFiqLuqQHHEAef88FAP6auR8vN1q6qo7h3QWm
	wKzFe1XHSmZDkNhJP1L+xKS1B5WSEOBEe3wChoCEwvNY41VCN9D/s+jEnpuaCHrQD8EJyoOVtRk
	hg/psgXtAmPt3BAFX1QL4pETM7fT59yfr/CAFmB2cHEyZaSIK2Uf699syDO0zdh6OCkGCc/zbPA
	o126ryxnXPzm0G0f13z92RzdjcW7cJ2U8/aMeUr4n7PGKT2CQdGD1KugayLakMTUhbvZcpbWnqi
	9c8gJR5GpOSTWKjZlDrMxqz0XuIX6j4QGOCx3Vp4I9G5Lr+hvSPmgDNFc7p2a779OX37RnX+w2k
	WWb2V2Z0xCarrAYDnTUsOTxp7Ou7dRT3pCsH9uvdvCH7pNZhUuTUzsUMAwkLbdiUE7WtUw1GVoJ
	Kc8/atK6weiAYz1eAcSM38oWPGvuiTcyxSohNsmgS6BWqS+uexCypsOfynBLOMp2dEodL5Gbu3w
	fiZWbji5OqZj5vk6pjAz2t8YN
X-Received: by 2002:a05:6000:240a:b0:48b:9d2:1a6a with SMTP id ffacd0b85a97d-4e55532f2a1mr5186740f8f.1.1797161114622;
        Sun, 13 Dec 2026 03:25:14 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c2093d2sm3651464f8f.14.2026.12.13.03.25.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 03:25:14 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Vinod Koul <vkoul@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Mathias Nyman <mathias.nyman@intel.com>,
	Stephen Boyd <sboyd@kernel.org>
Cc: Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org,
	linux-phy@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 04/10] usb: host: xhci-plat: add Amlogic T7 support
Date: Sun, 13 Dec 2026 11:25:03 +0000
Message-ID: <20261213112510.961141-5-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213112510.961141-1-tanure@linux.com>
References: <20261213112510.961141-1-tanure@linux.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_032516_420489_528D88ED 
X-CRM114-Status: GOOD (  13.31  )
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

The power domain of the controller can be switched off in system
suspend, so the controller state is lost. Reset the controller on
resume instead of trying to restore that state.

Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>
Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 drivers/usb/host/xhci-plat.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/usb/host/xhci-plat.c b/drivers/usb/host/xhci-plat.c
index 94ab45c10c16..15725e5e8322 100644
--- a/drivers/usb/host/xhci-plat.c
+++ b/drivers/usb/host/xhci-plat.c
@@ -121,6 +121,10 @@ static const struct xhci_plat_priv xhci_plat_marvell_armada3700 = {
 	.quirks = XHCI_RESET_ON_RESUME,
 };
 
+static const struct xhci_plat_priv xhci_plat_amlogic_t7 = {
+	.quirks = XHCI_NO_64BIT_SUPPORT | XHCI_RESET_ON_RESUME,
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



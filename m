Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34C44606A32C
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 00:04:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=e6x7zyse;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WPa+KFhL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=sV85h4NF+w9jyO83+77EaahiLPoE5Ka5NtfcIu6gFgs=; b=e6x7zysedImvMq
	9BJADasSwWQl7SpRlqPa3xhj70XzbUKnhwhPi8ovJFwC0CyANp7lcElHR/HXt/H8TSKxlWsXHrIlL
	iXTtJkOyrBKTrG1BjRcZ8z2Iyyb1cj/iRV+AXcynUVkbUlwqsE2DqcP83fW24ale2NcQbWpyg/F4R
	3effvsSdfeeEUaVj+7WIAdeWWkSgchScHrf7JHANjHIRnAcZAKZwsjQLQ7+5xl5h6cevl4R4UR7B1
	igeFKnDK7IJu4IJL8V28Dg+ncIkBr5RjiF0/mJYhruPMjYDZtTK5U57KcSKK6royLq8mWu1+tp9UF
	xci4ZniEh7udr691qdUQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdcV6-0000000BtO0-3Hpv;
	Wed, 16 Dec 2026 00:04:08 +0000
Received: from mail-ot1-x32a.google.com ([2607:f8b0:4864:20::32a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdcUj-0000000Bt6P-0FqH
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 00:03:46 +0000
Received: by mail-ot1-x32a.google.com with SMTP id 46e09a7af769-843cf077f10so1171335a34.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 16:03:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797379424; x=1797984224; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sV85h4NF+w9jyO83+77EaahiLPoE5Ka5NtfcIu6gFgs=;
        b=WPa+KFhLyTHJVO6SBNDhT9dyulASDaDGrGaIKI70vumMZPvuEEaSfJOO2ZHDHS1xY3
         MwCSLxDOA7TxI3QlP4Gk5n6spc2abVaMJR/7JWwY7wtSFqjV4/xitNiNn5pKnoyuueRB
         sy7YifkN2oyoWKBsweOxm7dMIugDjSi+qc68N8BEhiM+zJS8FH3mBykfmK+zqg2fbn+m
         8B3VYYuLPVxA64B13M8INox+kJOcAoM8TkQh4W5EvSnZXKcH4Rd1OQFUBhFVgZD0f2m7
         gkgzZxjMovssWVgAqk/CaqVbN96OQz0xH3w8WrDGJCE1hx898tB2Ch0QmMLZXTYhnN2P
         DekQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797379424; x=1797984224;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sV85h4NF+w9jyO83+77EaahiLPoE5Ka5NtfcIu6gFgs=;
        b=I4auo9FoZOqBlWPOy2pnbaXA0gOrsJiUAIB7MZDEvUTB1p0i/iYSY8n1616QHJBeTL
         BdzpxmYLlfBIM/W/9n3nMSIqjelq76IwsGLqpExHks7xV5QsTcTnwMHIKsgezNfRGmue
         pLayBm22BB0Px+RjDR1JbddkfLUJUERpZT/QHn3shDSIxSDTQhrgskIfwLhEsV8Ig4MH
         iEdamZAToe8b9Wfo3xHkO3OsCq1SfnEyG8l/gBkdblYReM+8wSOMprPMeHPHTovpgi/k
         cjobljNcekBvevEbjaP1VHkT0INdN/FLC1JnlglJ9bHcQBrO8nmwEyqQOHOp4lmoudQk
         JYfg==
X-Forwarded-Encrypted: i=1; AL+hErHw6ys34YgEa8hfXm73OMJj/0wNFzmWblwG6q3opvZDJpCmVqjKwFcRAEJ13DBN9x5mb+Yv0yN9G5QPMD16Wl19@lists.infradead.org
X-Gm-Message-State: AB4q+uFRL6Y0aZMRzqdLbCEuV7TtETcLYPmOBxVFbn46plleeKAjZvpM
	w+WPvRjp3hxzpPCAEmC9Yi/kr+EpOY/KNCMwIHwwsS45u+00uHcMD1Ii
X-Gm-Gg: AZFdTZdogeTmTDDA6DVh7mMWxHdEGh4wrIC7LnAkpCS5Q2zEkZAot/DAufx/GjXG7ew
	J11aKR8MArHaWeL7Ku8Nxq0MaXo3s17Kdcv1BWDiBd8kz4WlFk/oj2XOVHcL2k1y6X8AcwxBCGE
	kf3lWrTNVtcl8vw8BJIcdoVVr/INqf11H1PVvFr6CIDXosSu0/GX6SnZ1m4I4ryaXl2bssAlBWI
	V0+nYPMLS4jW01mzDM0d+ZXXzhprlyQqDirwcLmAUdGu2qmSm8isUK/Ma9nLw2CKvfNB1wOluQ0
	5O4+WCVZWGtjsKFW9w2T/VAINwrdERXl2ifFGif4aE38zJj2T6AmN4vmqLaQJTX3ACOgVlR82pq
	kHLjIT7vges9QNutqYvcd3p7n5E4VRHWOazRxt84IZAOgZbd6Stynhumi48V4EMlpXYzkQA1REJ
	5PrD3s+BJCW1S52bKoeNEdScjjmAhFfhvsVhn/7oKGa1kky4tjn46CrFS4UKop92GU/7cnkk9Nw
	2yoQKfIu0E+JJrVyn0eYZC7anNyyPM7KBLthZmpz0IhPGfUkzZatxE5SnINpP3gXtaPAaP4gg83
	xJDlvCc2JUXDS/eumYWsAecqxwIwODW2u0hf9OAPSKu2TXL6V0R/v9J0vnSPLXn2C1UmiaHEueF
	OACMEV2hqVOp0M0bwULatvKIM4o4Al32L1+Dn9oV6Eqi2kL6QrgYl+UlhwlRbU9O6yJpIMsHzxB
	3+hcF8u0unXH5uyhtzIPIyvl1Xsi19cX6Lm2v6HenmLRHVZk0WEWFmt5mGC1F/iEnrrlIX02XeJ
	UI=
X-Received: by 2002:a05:6830:411a:b0:862:9deb:85c1 with SMTP id 46e09a7af769-8661cc5097dmr303192a34.14.1797379424286;
        Tue, 15 Dec 2026 16:03:44 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86618ab6da5sm1069285a34.0.2026.12.15.16.03.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 16:03:43 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 17:03:10 -0700
Subject: [PATCH v5 11/16] dmaengine: virt-dma: share the DMAengine
 synchronization callback
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-submit-sun6i-dma-lifetime-next-v1-v5-11-71b695390a7b@gmail.com>
References: <20261215-submit-sun6i-dma-lifetime-next-v1-v5-0-71b695390a7b@gmail.com>
In-Reply-To: <20261215-submit-sun6i-dma-lifetime-next-v1-v5-0-71b695390a7b@gmail.com>
To: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>, 
 Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, Arnd Bergmann <arnd@arndb.de>, 
 Maxime Ripard <mripard@kernel.org>, Jens Kuske <jenskuske@gmail.com>, 
 Jean-Francois Moine <moinejf@free.fr>, 
 Robert Jarzmik <robert.jarzmik@free.fr>
Cc: Hongling Zeng <zenghongling@kylinos.cn>, 
 Chengfeng Ye <cyeaa@connect.ust.hk>, 
 Nguyen Minh Tien <tien.nguyenminh@embeddedlinux.blog>, 
 dmaengine@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, Frank Li <Frank.li@oss.nxp.com>, 
 Frank Li <Frank.Li@nxp.com>, Andy Shevchenko <andriy.shevchenko@intel.com>, 
 Amelie Delaunay <amelie.delaunay@foss.st.com>, 
 Keguang Zhang <keguang.zhang@gmail.com>
X-Mailer: b4 0.17-dev
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_160345_131303_A3B28211 
X-CRM114-Status: GOOD (  10.44  )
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

Several virt-dma drivers implement device_synchronize with a wrapper that
only converts the DMA channel and calls vchan_synchronize(). Provide
vchan_dma_synchronize() with the DMAengine callback signature so these
drivers can assign it directly.

Use it in the next patch to wait for sun6i callbacks after stopping the
channel and preventing further completions.

Suggested-by: Frank Li <Frank.li@oss.nxp.com>
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Reviewed-by: Andy Shevchenko <andriy.shevchenko@intel.com> # hsu, idma64, virt-dma
Reviewed-by: Amelie Delaunay <amelie.delaunay@foss.st.com> # stm32, virt-dma
Reviewed-by: Keguang Zhang <keguang.zhang@gmail.com> # loongson1, virt-dma
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/dma/virt-dma.h | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/drivers/dma/virt-dma.h b/drivers/dma/virt-dma.h
index abf2ae737c30..6329c58f285a 100644
--- a/drivers/dma/virt-dma.h
+++ b/drivers/dma/virt-dma.h
@@ -250,4 +250,19 @@ static inline void vchan_synchronize(struct virt_dma_chan *vc)
 	vchan_dma_desc_free_list(vc, &head);
 }
 
+/**
+ * vchan_dma_synchronize - DMAengine callback to synchronize a virtual channel
+ * @chan: DMA channel to synchronize
+ *
+ * Use as device_synchronize when device_terminate_all has stopped the channel
+ * and prevented new callbacks from being scheduled. This waits for callbacks
+ * and frees terminated descriptors through vchan_synchronize().
+ *
+ * Context: non-atomic context, with no locks held that callbacks need.
+ */
+static inline void vchan_dma_synchronize(struct dma_chan *chan)
+{
+	vchan_synchronize(to_virt_chan(chan));
+}
+
 #endif

-- 
2.53.0



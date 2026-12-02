Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FE3C606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 02:43:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fCNn69X7;
	dkim=pass (2048-bit key) header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=bJH2ktLd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=VIMKdAo1VVD3UTco4FsuADsJTnAFZ3LOrXc1IhcZAIc=; b=fCNn69X7RIOCNo
	x7bZsie3gysM5WtWhB5WDC8hLwWcCEQlHUugpplAkAnaCWkP71MzvNzYD3IkeGU5H9/fE/MzXO1fx
	KpXu0jlQWywfyL6eK3PXjD/POyOfK+e45/frh0IsebTRkf1Cw+T/Ezh8zw38I+OQzvn4NQz0titUI
	0kywsh4VC37eX2is6sG1E0sR1GeCMmDfwOcN+//AQNfWYym/QnGqgXO5nflsVnVvkeb3F5ZReTONv
	IkB+PG/cSXZuCsO5u+SZ1cZyq7vgHOmjUoeFgaWu2WRWQdWmXJ9s+sg1p5M5HU66VqyLEZMJI7ml5
	G4rFZTxBKZumQua0ngpA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYaJV-0000000A0w4-20Na;
	Wed, 02 Dec 2026 02:43:21 +0000
Received: from mail-dy1-x132d.google.com ([2607:f8b0:4864:20::132d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYaJT-0000000A0uU-3nHO
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 02:43:21 +0000
Received: by mail-dy1-x132d.google.com with SMTP id 5a478bee46e88-386d1859e1cso6391276eec.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 18:43:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=jclark-com.20260707.gappssmtp.com; s=20260707; t=1796179399; x=1796784199; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VIMKdAo1VVD3UTco4FsuADsJTnAFZ3LOrXc1IhcZAIc=;
        b=bJH2ktLd+CKeGzCXmsQgkiZYcY6DFQtLaOjp3I6Th8S19nFm7cSn8yBUr6OOLxyhOs
         3gQ5FOoksDVuoxk4bFmCfVlz/2zMi6brv1naY3a15Es20IzlDogk1FZAnHvrxE9P7/hQ
         itP/aB7AqafHiOq2UtCysFyX2hLUDByPVf7vYpqyPY5EOoc1hlrvQSBFltK/GIj33b9E
         1PDoYjGGx6zxZA73otpvzeQiN6NxrKzABfLv9NXzZdoAJZ2KFtQDxsfe1iI51E+GteLR
         JxdJhbqttVb2gK3FjwaCM5aXVYLKk66CGe3o0vAOsqYvziVgdlA6rCAwE660BrjhQNnS
         qT3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796179399; x=1796784199;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VIMKdAo1VVD3UTco4FsuADsJTnAFZ3LOrXc1IhcZAIc=;
        b=B32fYm3iBQKcem98Ug9t3CUerpm/Ls94SjpISl5Ouznk6z8/nr9a8uMDk/KaKRc8Ol
         J7tULSGouSOtmhXehLWNXmxnNME/sdfx/59pI5FzCK9CKaMM2PlttxB3aoxf7HproT2a
         2V0Np0ciUm5uLOlDtmuaVbjPxHSE25kFUG/bPjGXI7TOlPJtJ2RFErVVp/YnUQn4YEBV
         +OaTgP7TL1JPLifzXlxAv0CMudZLjILCChTi4Vvu29PhHXD6N2C0qK7eFkKoWIFyOp/d
         QwBFWugDxL8wLSQpW/XdUQo7Nwmp06r9IHkCXaLQXk6OZEhXR4iNa/1RoG2ag8pUWBr6
         GXlg==
X-Forwarded-Encrypted: i=1; AL+hErGuYS5N9f7esOzKv/Jds6ZV8ye0n6kVnJfDxXfz0jgOwjwvuIh/KxCpqIxCIYSZfB4AD5z4xmD/Tpfzt0hNTvI0@lists.infradead.org
X-Gm-Message-State: APuU4Z8YggyCdcu/aNQ1kp1oNDSrbr+eRp/1tDaCBA1F+9tcuu1yZkSl
	ZZIWNnrkwUUDAGbAyQtCW6NAXBZ1+ENVxnuAy4tkKjq/nX/EKR1iQ6dNDqNBsj5PyQ==
X-Gm-Gg: AZFdTZeELS0OtILUvrwYYz0P7MEnMVr9Yi5QcUGFYH/ZYREtDoaVKMWjKcVL+4Amhqb
	xjp9Ja21n6wVM+LMGTu8SuDz6ARYTpW9RvaNLGWbvnwvTVcBeWlDu0e8h4S6OYzB/5gkG4ppFSK
	NkO8d+574yu2gmW5u8vQQ+PFQAGXnt+j9GN2iX0ZXKuu55h0uNnpi+BOF6dY+8qtLVl7o5tjyeJ
	NFrvLsrICPREjX8EVMcMBCQSwgH2QM0uxZ8wrTONg5sEsx2LE0Sm+GlsUQ53f4p4V7Dr3WtvdsP
	LE+wFNalzxv1MYym3gtd7j+R0GNYco5kszfBFXcXkxc8OOkEM8HHduhKmszD8C5qDxBzqWwuPjO
	rh1mmyRevZ1uzvvgBZGu34o+DZ5xeh/PBvtkLNH+7T+bVNhwWgdXl/qOqFzvQWM0p9ZE8/LyP/1
	Ey8Rt7nWvsIRMapz2zN06n3eeJOF4wZIp/SvSegFspLYz8NvO1ORM4NUiA1Cux5tYYDB1e4KpAW
	ZUMY9KfY2eOXg5HPsMaRTdvPuDMs9mtQz8WTWk7nDeV39LXF1P38iA4HrLqHr82nz/DvVthmXl6
	sKHkaCSQX7b61T3paoPBtQwKj5JCk3LNFtmn2n5KV6K1G+v0JPd+aCe2a8bM3pdkwNb2HNherVK
	E4DuxopCqwrYHWVUDeA==
X-Received: by 2002:a05:7300:7b26:b0:36c:dd3b:a3e4 with SMTP id 5a478bee46e88-3856f25f8f2mr42512170eec.3.1796179398799;
        Tue, 01 Dec 2026 18:43:18 -0800 (PST)
Received: from cantal.lan ([58.136.75.118])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385666e7fc3sm100925531eec.8.2026.12.01.18.43.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 18:43:18 -0800 (PST)
From: James Clark <jjc@jclark.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Richard Cochran <richardcochran@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Siddharth Vadapalli <s-vadapalli@ti.com>,
	Roger Quadros <rogerq@kernel.org>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Martin Kaistra <martin.kaistra@linutronix.de>,
	Vadim Fedorenko <vadim.fedorenko@linux.dev>,
	Rahul Sharma <r-sharma3@ti.com>,
	Robert Nelson <robertcnelson@gmail.com>,
	Simon Horman <horms@kernel.org>,
	Nishanth Menon <nm@ti.com>,
	Vignesh Raghavendra <vigneshr@ti.com>,
	netdev@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH net-next v3 2/3] net: ethernet: ti: am65-cpts: wait after each event FIFO pop
Date: Wed,  2 Dec 2026 09:42:57 +0700
Message-ID: <11860c23c6bf9e54dfb10715615641aab8415ee1.1796179313.git.jjc@jclark.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1796179313.git.jjc@jclark.com>
References: <cover.1796179313.git.jjc@jclark.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_184319_954026_7B3AA8F6 
X-CRM114-Status: GOOD (  12.61  )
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The TRM's procedure for reading the CPTS event FIFO says that after a
write to EVENT_POP, TS_PEND is not valid until four CPTS_RFT_CLK periods
plus four CPPI_ICLK periods have passed. am65_cpts_fifo_pop_event() does
not wait, so the next read of TS_PEND in __am65_cpts_fifo_read() can
come before it is valid.

After each pop, read a register so that the pop has reached the CPTS,
then wait 100 ns, which is enough for clocks of 80 MHz or more. This
adds about 300 ns per event, with cpts->lock held.

Signed-off-by: James Clark <jjc@jclark.com>
---
 drivers/net/ethernet/ti/am65-cpts.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/drivers/net/ethernet/ti/am65-cpts.c b/drivers/net/ethernet/ti/am65-cpts.c
index 3ce3b2245efb..d5c0a6a07965 100644
--- a/drivers/net/ethernet/ti/am65-cpts.c
+++ b/drivers/net/ethernet/ti/am65-cpts.c
@@ -7,6 +7,7 @@
 
 #include <linux/clk.h>
 #include <linux/clk-provider.h>
+#include <linux/delay.h>
 #include <linux/err.h>
 #include <linux/if_vlan.h>
 #include <linux/interrupt.h>
@@ -285,6 +286,14 @@ static bool am65_cpts_fifo_pop_event(struct am65_cpts *cpts,
 		event->event2 = am65_cpts_read32(cpts, event_2);
 		event->timestamp |= (u64)am65_cpts_read32(cpts, event_3) << 32;
 		am65_cpts_write32(cpts, AM65_CPTS_EVENT_POP, event_pop);
+		/*
+		 * TS_PEND is valid only once four CPTS_RFT_CLK periods plus
+		 * four CPPI_ICLK periods have passed since a pop. Read a
+		 * register so that the pop has reached the CPTS, then wait.
+		 * 100 ns is enough for clocks of 80 MHz or more.
+		 */
+		am65_cpts_read32(cpts, intstat_raw);
+		ndelay(100);
 		return false;
 	}
 	return true;
-- 
2.56.1



Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD05E606A325
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 01:49:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=HgxwfIhh;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dG4c2F10
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=cY4n4F738KdsULewPqnVPAK9KxMu3EjAqNjZDfk5urY=; b=HgxwfIhhXJ08/I
	xAbwE28QktuBWb2xCJW0eaUUmWsgUfWjZ/cv2NS5t662WCgEwmfF3qhsQOquTLrRObkLWQNdV1+cd
	rzBNFgs93BzWJlb3I6MajDbWeqHkcJQIaT/87mCgGH/dMHIUEyeKZeOsFQunKQ5+U03a7m7GThWPY
	V/cgw3YLOqhBrrEFgbEuAcw/Zi6SAhv5ZzTM3VEgmRLaKsrP6UTv0q1ZIlufasowbLHOKdUcdrham
	1zOI9t20doOAllMPw5FMQny9NFlOw8he+MZ1/AQk10sskTQpOoNC5KVmv9q2ZF5IYX2kYy6o+3tMt
	TQ9m9f00Be34tIknZlwA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbpkw-0000000H2Jg-2kc0;
	Fri, 11 Dec 2026 01:49:06 +0000
Received: from mail-dl1-x122b.google.com ([2607:f8b0:4864:20::122b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbpkr-0000000H2Fg-28EW
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 01:49:02 +0000
Received: by mail-dl1-x122b.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so1010517c88.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 17:49:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796953741; x=1797558541; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cY4n4F738KdsULewPqnVPAK9KxMu3EjAqNjZDfk5urY=;
        b=dG4c2F10hcMnZVo3OGiy0Vbg7vsRWrU2RRmCKyyK3UTqIWzheke86r6Fwfp8ZXoxnR
         MY4PTv37S+B1FSvZCug58IW1LgLctkzp4dO3S9JfXim2ggtsjNftxzTXYagh0bQCP/Zl
         ODYQQzmvUx0AHNfq+fViwFCBeg9ItRkYRjzDoBa7MgxZskDBRvANqYGQbf3eZpR9LX8p
         e5BUlPf1aHvMV5mpshZBs7gzbhK0zjmeQqrJ8emdRonkpVjIK62MKFmnuFO1m3H7aphy
         lk6jhfX4Hmv56b1Sfu2X4LDfqIeBAFOWMoUuv07NPk2Hm4o/k5oeTD+hcA1Gj/3I+2hO
         tGZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796953741; x=1797558541;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cY4n4F738KdsULewPqnVPAK9KxMu3EjAqNjZDfk5urY=;
        b=DSkeUyQMpt5RDHaqsmzjf2k2l41/JI7Gzkzp9cZcJSkrE+iimQ5s5Fun0qdpQlzp71
         1vwIhASHSrpqoAXXu8TO1vRByMKk09NjroHb2Zty91gcG7AOGHeEgXfQLgrRuXGtEtgV
         k3VnYR1fUL2EwSd63GK+rU3imY5X0pyG2o09T+fznVdpxJeNNfqV3dBic/cr2GQlBJWk
         Bk6AKLwg6CuSDNwFQ/JYQxt19jbAQSRI1KSiUDFAZByj/ER6MSDFrsYaQa4MVKFaxluN
         hMdKdqXz3sg7TLGRX39oCRgOZiWLYjN/NhvUpvUhsWtyLJadNxd+k601gGvhXw8W0X6J
         Trmw==
X-Gm-Message-State: APuU4Z+PACL1lKc2w51utnSd4gwNz76cCm8HZsKIySu7ikdsPnI/DcRt
	YgVQHCRgKJcrY+MXjxoFI6hDqT0QuGetnvxC6auMy7RuGa7jyp+57rr6
X-Gm-Gg: AZFdTZfGeXq3pVB96ep5TDm5Je5osOrb3XlfIk7r6Q+cshVF5WbKXT8xL7/P/nXj3J8
	zqWQnxTbSMNKAwbU2OnQGV3LnUHVAkWLQf1Sc09UD7jP+7/MKZcFPtiGdh5CgJWu6SuKabtKubO
	VvwOvXTdFmX9rEFcpETY8kxfpSmgswyJL6w3GWHb09GqcqCp4IhVSJWp+hKstjE758l+b00DLGe
	FH9YHpDvPs8kELT6gpdOvFYo8TrMLm1dx3DEA9aNQSMgNbYZmApUfFh2X4l9bIwk2+wURr90K+u
	U67wRZr6B0J+rGM4+Ont80WrKltjd7LbrkflYGT/3nkCZgj2O7Tz7jCcRXmzvhBTX39r+0+EGZk
	GS26yWVXuztsFAHk1/S7Zcanll33lJk7Ctxcn06TXcpld//oURVBHbdomKJrfLgoATByCwUwGDY
	+AOdUyE1gFlh9bNW13KEig0+fsaxYjXTtzKZxLcLbE30svoLz61IUmEs3S1s9ccABShvxzkg0uH
	sIIx8KO3tRJuGo27xr++Px9lP+ZBZDDw8Y+l5xHTnupA6oHeIkASlS5X0IUnI+Co8SZyByEQBV5
	3afB9JI9KTRkLjoJKFo7/y0EjdfAUdWhLInm
X-Received: by 2002:a05:7023:e52:10b0:137:5b9d:cf87 with SMTP id a92af1059eb24-1b614c19e38mr1114536c88.0.1796953740535;
        Thu, 10 Dec 2026 17:49:00 -0800 (PST)
Received: from yyh-VMware20-1.lan ([45.32.131.238])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b618c27e80sm393283c88.10.2026.12.10.17.48.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 17:49:00 -0800 (PST)
From: Yanghan Ye <yyh94306@gmail.com>
To: Lorenzo Bianconi <lorenzo@kernel.org>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	netdev@vger.kernel.org
Subject: [PATCH net 1/3] net: airoha: npu: acknowledge only the requested WLAN RX IRQ
Date: Thu, 10 Dec 2026 17:48:50 -0800
Message-ID: <20261211014852.2956651-2-yyh94306@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211014852.2956651-1-yyh94306@gmail.com>
References: <20261211014852.2956651-1-yyh94306@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_174901_554309_E283D9E7 
X-CRM114-Status: GOOD (  10.61  )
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

REG_IRQ_STATUS holds pending status bits for both WLAN RX rings, and
the mt76 IRQ handler writes the value returned by
airoha_npu_wlan_irq_status_get() directly back to this write-one-to-clear
register. Returning the unmasked register allows one RX ring handler to
clear the other ring's pending interrupt bit.

Mask the returned status with NPU_IRQ_RX_MASK(q) so each handler only
acknowledges its own ring.

Fixes: 03b7ca3ee5e1 ("net: airoha: npu: Add wlan irq management callbacks")
Signed-off-by: Yanghan Ye <yyh94306@gmail.com>
---
 drivers/net/ethernet/airoha/airoha_npu.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/airoha/airoha_npu.c b/drivers/net/ethernet/airoha/airoha_npu.c
index edec6b111..41e3d0d19 100644
--- a/drivers/net/ethernet/airoha/airoha_npu.c
+++ b/drivers/net/ethernet/airoha/airoha_npu.c
@@ -586,7 +586,7 @@ static u32 airoha_npu_wlan_irq_status_get(struct airoha_npu *npu, int q)
 	u32 val;
 
 	regmap_read(npu->regmap, REG_IRQ_STATUS, &val);
-	return val;
+	return val & NPU_IRQ_RX_MASK(q);
 }
 
 static void airoha_npu_wlan_irq_enable(struct airoha_npu *npu, int q)
-- 
2.43.0



Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B2DD606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 06:53:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4OUDuPFv;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WMP/F80M
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=3kCtyNDnBrNg0HSADfcXpSmaJ/u5ZOzs/hooWwHLbqg=; b=4OUDuPFvVNo4fc7H0Pmwlvr8Kf
	62JgFJYzr2U75g9GFu06LgAd6/xAGtchFJ//XtM32vK3UdtcFI0roonz6eslwvahfrwe16RT8z1pv
	v0/UwUHGHLtrCaLbHBclfXYVCaYkcP6QtuypASozxi+GMRYdd0mGjDdSkpfGNqIpXJXJDsrTENN8V
	GTenc9chyGjnjPzv6A7sSqn8pOjPS6Zqnxoa8kw2ltKAEtgdIrYDOlAX7DVyIkbwefPCTBg7gFMV8
	/4MLRp2+4n+WtITlVHidLa67wOSyKD+rfbw6q+jpfnWIeCcm2Im2Z/NN9E6Xv6yr1QL/iGiPPrzuV
	o49N3u+w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeRpt-00000001O4V-1zPC;
	Fri, 18 Dec 2026 06:53:01 +0000
Received: from mail-pf1-x42b.google.com ([2607:f8b0:4864:20::42b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeRpI-00000001NvW-20QI
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 06:52:34 +0000
Received: by mail-pf1-x42b.google.com with SMTP id d2e1a72fcca58-8f0bb67c65eso1289285b3a.3
        for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 22:52:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797576743; x=1798181543; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=3kCtyNDnBrNg0HSADfcXpSmaJ/u5ZOzs/hooWwHLbqg=;
        b=WMP/F80M7nLN+yoAdiqrLbOWZnZA4Pryb2INXR24+3gqhcLLNRyuhs7wPROBOAKP0w
         RV2DzD7djh/J84SJWzdXf+GFuga4roGXCg9aJDzugc898+z346ELJ6Vnv+E9oBHhYiKC
         SrGVDGGLocckndHHrfiqJ5AIv6et0qUXbqz89t5g5GLN91IH+xkAPQIuDKYbomKHrR2w
         EcGk7NZ/w/THYp+jeGNFOLQxcnI9OJKtxIWJ+iNBWfnl4YD2mMpsH6yDvgywg6+Ep4E+
         TSz2wD3xGowQxvC1A/ZCEB7QuXbQbIzxRQoqw1+12us3DX+scb2571Co/5bW+r8xRD9E
         ZQTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797576743; x=1798181543;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3kCtyNDnBrNg0HSADfcXpSmaJ/u5ZOzs/hooWwHLbqg=;
        b=TRccNtfY7u/+n5b/UmEtAzotw7fwmUixImuJHU1omKO29B25ou3+PP65G9NCyUNWFm
         DNMlF2a21NM6LcY9lcpyjB9U1Xg0bR3CuNdxVMvE/NXrTYhxBHJeswn95qxuGgxO7jlE
         THEgmPg/smuKqtWVGckXlkfT9IDACS2ozZ+eZRozo9lJfIicHLGoTJ9cTG+cX9wenrfv
         uh2K8xavicOABJxTDOCKK7geal0AcHJUWn+2gQMy2q4MK0ANpt+U4DbWybFL0uj18YYD
         P+G17SSelSsLr3sohv9IB/ngaXgXx/tGyoojoAOG8iRTP55SBL0tLjxOBvAtLVKr4ab3
         lwHQ==
X-Forwarded-Encrypted: i=1; AL+hErHl3ZE6/sDwBERHjQ5lujVmWsJjsYPs/zbfiJmEmTdrchCmlFedewtM81Em2D8sPeCa0hT+mkHSCzQNvBg9mNCv@lists.infradead.org
X-Gm-Message-State: AB4q+uGzpROfF6TVUc2qPgVmtlyh7xluzNjzH+92UI3504sECRQB0mIN
	bNlctN2qicJn9yE+cLzBKqP8iiMN4gbXrGCM8l+cYj7c54wsqPG1kC0g
X-Gm-Gg: AZFdTZfnvLLeHxvWFqmBpZxqtNvKOHEgoQiUjKILQNSY+OfHThbcbhBG9/LlStoOoqK
	Jft7JFXofqFiNHM/DUIsqxwgnYC0UWumt7qzHG4Ty6qzem6ZXRUmdzDQQ/E+fpgbjk91dJSo/4t
	PJtiMIh+MArlDgFZqm7QJurs2DMnqcAMBsMy5olkrBykXfOF/QqioCUYVohcmMlBDe1n2qG23S7
	hq457Z/Tc4rpczsx49hjqIfRt+lyuWMtJvXeleiWXWr4OPLz8KNsUIf8bv0hh9lzznlLEX/zw+g
	wPnPg5K3Aqrje+BYEITwoI5RVsdf0OqPNNQNTsef1HOWKWl8/zqJyBPHThUxLZ0cIkeeWWfKQ0A
	jT0OQKrcFhfCjax0TB7bPaLoGk26Thw5X3Wo1xmrq4TfeI30WgxFYwxh3s3ktDixneEeDzCQLk5
	CShV0k2tcrHg1kulBRh9eLjhCUnjwGSeZHydTRMvrnQQvqjHhYMJVESGJMgXozjfY2+3Jg3RLZi
	Ns003sq3gk3v0DYxzgIrtnpYmSXq044uAgSZNcdJiPsyoykkWdzGdHCRlBMSMDVOzWoOEEFoqbF
	Otseeg1aygGdvfatijTvAXaXMhf2QA4OriiveIuOt7Az29XKeeXzFSMgMxXlh5N9UrIG5mYSWG4
	6CjzQJAxeQEen3/do5z9tfD2BbZPYliBvsU4tAigy9klC9jaf/6I=
X-Received: by 2002:a17:90b:4a49:b0:3b8:90a5:9005 with SMTP id 98e67ed59e1d1-3b9701cd626mr3793998a91.15.1797576743026;
        Thu, 17 Dec 2026 22:52:23 -0800 (PST)
Received: from localhost.localdomain ([2409:40f0:102e:8543:af9b:e65e:5f52:824c])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b98c514764sm1275137a91.3.2026.12.17.22.52.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 22:52:22 -0800 (PST)
From: Torra Sowmya <sowmyatorra@gmail.com>
To: kuba@kernel.org,
	matthias.bgg@gmail.com,
	angelogioacchino.delregno@collabora.com,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Cc: kvalo@kernel.org,
	linux-trace-kernel@vger.kernel.org
Subject: [PATCH] wifi: mt7601u: remove unused trace events
Date: Fri, 18 Dec 2026 12:21:56 +0530
Message-ID: <20261218065156.5637-1-sowmyatorra@gmail.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_225231_121619_D65DD578 
X-CRM114-Status: UNSURE (   8.15  )
X-CRM114-Notice: Please train this message.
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

Commit c869f77d6abb ("add mt7601u driver") introduced the ee_read
and mt_tx_status trace events, but no callers were added for them.
Remove both events.

With the tested x86-64 configuration and CONFIG_MT7601U=m, size
reports a reduction of 3588 bytes in trace.o: 2228 bytes in text
and 1360 bytes in data.

Fixes: c869f77d6abb ("add mt7601u driver")
Signed-off-by: Torra Sowmya <sowmyatorra@gmail.com>
---
 drivers/net/wireless/mediatek/mt7601u/trace.h | 29 -------------------
 1 file changed, 29 deletions(-)

diff --git a/drivers/net/wireless/mediatek/mt7601u/trace.h b/drivers/net/wireless/mediatek/mt7601u/trace.h
index 07696b672161..615f300efc1f 100644
--- a/drivers/net/wireless/mediatek/mt7601u/trace.h
+++ b/drivers/net/wireless/mediatek/mt7601u/trace.h
@@ -123,20 +123,6 @@ TRACE_EVENT(mt_vend_req,
 		  !!__entry->buf, __entry->buflen)
 );
 
-TRACE_EVENT(ee_read,
-	TP_PROTO(struct mt7601u_dev *dev, int offset, u16 val),
-	TP_ARGS(dev, offset, val),
-	TP_STRUCT__entry(
-		DEV_ENTRY
-		__field(int, o) __field(u16, v)
-	),
-	TP_fast_assign(
-		DEV_ASSIGN;
-		__entry->o = offset;
-		__entry->v = val;
-	),
-	TP_printk(DEV_PR_FMT "%04x=%04x", DEV_PR_ARG, __entry->o, __entry->v)
-);
 
 DECLARE_EVENT_CLASS(dev_rf_reg_evt,
 	TP_PROTO(struct mt7601u_dev *dev, u8 bank, u8 reg, u8 val),
@@ -327,21 +313,6 @@ TRACE_EVENT(mt_tx_status_cleaned,
 	TP_printk(DEV_PR_FMT "%d", DEV_PR_ARG, __entry->cleaned)
 );
 
-TRACE_EVENT(mt_tx_status,
-	TP_PROTO(struct mt7601u_dev *dev, u32 stat1, u32 stat2),
-	TP_ARGS(dev, stat1, stat2),
-	TP_STRUCT__entry(
-		DEV_ENTRY
-		__field(u32, stat1)	__field(u32, stat2)
-	),
-	TP_fast_assign(
-		DEV_ASSIGN;
-		__entry->stat1 = stat1;
-		__entry->stat2 = stat2;
-	),
-	TP_printk(DEV_PR_FMT "%08x %08x",
-		  DEV_PR_ARG, __entry->stat1, __entry->stat2)
-);
 
 TRACE_EVENT(mt_rx_dma_aggr,
 	TP_PROTO(struct mt7601u_dev *dev, int cnt, bool paged),
-- 
2.47.3



Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 476B0606A685
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 28 Dec 2026 21:01:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=gIXQa2op;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N2Q9Kcv9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=5mW1LZ2L/2D7pBmoyJTekhmeKvz0QAzC6iLf7kElu9A=; b=gIXQa2opR2xyZf
	j2RgvrjjHyzVu7xHSg5sXuciF5HNs+MYst6U5t5nrb/y0bOefxQRtuhGKPyBImwiXMPKDx+I0HX3+
	WP51WnHYlqbPVqR7K3IWPfuetKrkXCNJPuXfEfxK9gqgD7pKW1Hz5zv8WLIGp/eCJSGZWLp5YEVMu
	PkETsD1n3olikU5AVZvqrPBjorHCCQkJBvpQhedBkmjOK67KQnYx9GfIden+TcphkNQosunHM2J80
	z4GQSMhpdAH2hwP8DE13mGQcZ+xHwzEsgVSoFMvK4zlayi1ocRz93N/BlRsNwFsNM5au+RhfdlnC8
	b5LyzllKjWlqG9ukpJoA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiHqm-00000002s9a-0mJQ;
	Mon, 28 Dec 2026 21:01:48 +0000
Received: from mail-oo1-xc2c.google.com ([2607:f8b0:4864:20::c2c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiHqU-00000002s4J-059u
	for linux-arm-kernel@lists.infradead.org;
	Mon, 28 Dec 2026 21:01:31 +0000
Received: by mail-oo1-xc2c.google.com with SMTP id 006d021491bc7-7324cbf47c8so2770101eaf.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 28 Dec 2026 13:01:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798491689; x=1799096489; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5mW1LZ2L/2D7pBmoyJTekhmeKvz0QAzC6iLf7kElu9A=;
        b=N2Q9Kcv9s0c77DXt3/r0mSrokPHVnJFwGE4JQMyhPw5c8rIv7R/6lIAxE0zXLlIFKc
         fXEDIxBMJ4kQGSa2hyHzlcc32Xwicz/XKh3vSfhaGZ2iNJJTHVtBu989uaofrMHMHxZ9
         MXsj9vJc8ciI3DQOV3gBmVgpG5cI9+KxYeikFoq3n869kTKq2IAhuTJS/O9crh/UXQBo
         L5eYZrKBG27EpK5WrNw4olfAJ99yZaH3cK7c9zmmMI3V/Qsn3ymoaVytcDGFo60hAXbp
         6SBXeTN9aHz84driQijMdAUabCHKnP6lBKg2vCDvVi/e7fHb0hQR8s85jaWxoSIEDk9n
         1Pyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798491689; x=1799096489;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5mW1LZ2L/2D7pBmoyJTekhmeKvz0QAzC6iLf7kElu9A=;
        b=UarBZj5eqBZeklNqEvQlXgDQGVgb2gQrWkqP8l0E3HLNl9e3hHLeUmJGjYzm7jmxHx
         UkAO9EOhPjOl4YWBNC30QxLd6QT1rPudmj6vzCTHYZa2+igM1B161deFp/bI5wdgIhRM
         EhRT+WtQH2RINXJA6y3uQhnPqX0W3djsbjnOn0RVuTXeBwLVpLepVLLsCBmlCxufW/01
         ZkKkqbdcV6pY07JGcMXwPlGbo85wFsvCqn5KelSaf90avOeoeM5gGA8tj0QtUCOgApYv
         fzH+lY4qwxfjZSEfbsFkMEJxw/bxzTA3ntwOxV7i0ryH35ArTpW7SBkstEnK81jtt+Zi
         s4ig==
X-Forwarded-Encrypted: i=1; AL+hErHJYUTM9DbhyJAJpeR0kLfOu0R0Fb1mCKj7lDGOz+P9N4J9he3gWUc/UN1ZsV9wB7KU7nxLsi9yciBLVIg3mx4I@lists.infradead.org
X-Gm-Message-State: AB4q+uG/YlyLXLsj8mp6ttARivV/9zkF9GEHjC6x5nEzTfiHzBUQD2rE
	1srvAzzB+qU+SrsKRbBxVI9r/rt4kz6mW6lYhj078+pmErtdrR0elFnm
X-Gm-Gg: AZFdTZcN7hzeU1GipEZneJscfCSzI4GsDY+mosZIAfV8rno9nG1zoI5VRmkw61BuUym
	CsUej8waOM1laY33qtUSFg9Xux9L6bUzcrWXXiJ/Q2BFty+XX51n9c2FE5N9bi68VRk3oxKrueo
	4EmO/Vl80xvVI882x9PzWdnPc90QUiAuMvZgvXSXonZpAHsiSBoEt26yPo91tgW4EcH0bZ3UssZ
	dO0yGqxi4daQ9ymJYo5sYaAVwecW6qh73CqZgbv2BhtT2NaWh1vfnyCna/1m4m2sCCVhGlbhZz1
	15+/HlRaB5LZMgzz4iwWgNXNO8Am0PZ5Rr3l2jLSyey5nKA8rejnv3Qbg3foIZUhuHLF0n4GS5n
	wtuMHErmEr2qBbMp+sLOrMqx8lGIC7DQXeToIwObuVJKPveOOjHz67gKM+VuFeaV3FR+/OEPTwo
	y1+IUFyG0nkrqKnquckzDf036kdrQcYYLLzrJjTDqln4hr2SgjH6+bnP2e2KqfWvUmsP13gU5m+
	QcguGNaD6Ie8YLQe4gLIjzqHiRlmCwpGfuPQSL5JqEeYLDDc4qYuKMmHqHsHISmwBXP8hXBSikm
	UKFhrE9u4ZH9zJeuZTrqaLn/FcDHyU0kscU0RikLd9n/5JRT/TgApIekCFVqQXyquDLGAZLKaGr
	QLPgU5LVk2OPSUGj/kIjLc30YvlOnCYP02pLyUfAKnlDNr3L22wLz2ullwtMJq5s9w5Yla/F5Dn
	fKEXiLHo9E6Ql1KMomh1joHw/BOx1O5pr0LI5T8YWyht020khNDNqjG5zsRgSbjJX5scY6bBPs7
	BdDWCUkvB+V4UkVWMGDVYIkNQ==
X-Received: by 2002:a05:6820:4b88:b0:726:ee7:7f33 with SMTP id 006d021491bc7-73ac5af184bmr14083002eaf.43.1798491689315;
        Mon, 28 Dec 2026 13:01:29 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-732d3ee8ac4sm18888364eaf.8.2026.12.28.13.01.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:01:28 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 28 Dec 2026 14:00:59 -0700
Subject: [PATCH v6 3/8] dmaengine: sun4i: keep active byte count out of
 queued residue
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261228-submit-sun4i-dma-callback-lifetime-v1-v6-3-1d58e487b30a@gmail.com>
References: <20261228-submit-sun4i-dma-callback-lifetime-v1-v6-0-1d58e487b30a@gmail.com>
In-Reply-To: <20261228-submit-sun4i-dma-callback-lifetime-v1-v6-0-1d58e487b30a@gmail.com>
To: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>, 
 Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, Hans de Goede <hansg@kernel.org>, 
 =?utf-8?q?Emilio_L=C3=B3pez?= <emilio@elopez.com.ar>, 
 Maxime Ripard <mripard@kernel.org>
Cc: dmaengine@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_130130_069942_1C01A42C 
X-CRM114-Status: GOOD (  14.37  )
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When a second transfer is queued on a virtual channel, querying its
residue can include the remaining byte count of the transfer already
running on the physical channel. That hardware count does not belong to
the queued cookie, so the reported residue can be wrong. The physical
channel pointer is also sampled before taking the virtual channel lock,
racing with completion and termination.

Read the physical channel pointer under the virtual channel lock and
use its byte count only when the queried descriptor's first promise is
the promise currently running. A queued descriptor then reports its
full remaining length.

Fixes: b096c1377d1e ("dmaengine: sun4i: Add support for the DMA engine on sun[457]i SoCs")
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/dma/sun4i-dma.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/dma/sun4i-dma.c b/drivers/dma/sun4i-dma.c
index 776b3951ea1c..94f17ad15ba6 100644
--- a/drivers/dma/sun4i-dma.c
+++ b/drivers/dma/sun4i-dma.c
@@ -1047,7 +1047,7 @@ static enum dma_status sun4i_dma_tx_status(struct dma_chan *chan,
 					   struct dma_tx_state *state)
 {
 	struct sun4i_dma_vchan *vchan = to_sun4i_dma_vchan(chan);
-	struct sun4i_dma_pchan *pchan = vchan->pchan;
+	struct sun4i_dma_pchan *pchan;
 	struct sun4i_dma_contract *contract;
 	struct sun4i_dma_promise *promise;
 	struct virt_dma_desc *vd;
@@ -1075,7 +1075,8 @@ static enum dma_status sun4i_dma_tx_status(struct dma_chan *chan,
 	 */
 	promise = list_first_entry_or_null(&contract->demands,
 					   struct sun4i_dma_promise, list);
-	if (promise && pchan) {
+	pchan = vchan->pchan;
+	if (promise && pchan && promise == vchan->processing) {
 		bytes -= promise->len;
 		if (pchan->is_dedicated)
 			bytes += readl(pchan->base + SUN4I_DDMA_BYTE_COUNT_REG);

-- 
2.53.0



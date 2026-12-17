Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 206C1606A329
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 12:04:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=DKJlZdXw;
	dkim=pass (2048-bit key) header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=t0ZsjtSx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=koo9876mjRL+DgRlx7FiNHp1NxpQdFDXpE3AFXnnUzU=; b=DKJlZdXwGh9SakT1Yi2JFJrKQ2
	BHj2HapvQK0IPLqewuIFsARqV/xR9/dcKYgxs2XjfkCWQmJrUSupFcq/hHgIbHiU81ELPlNDlwlbD
	Fhk9OYxXReTv95Svo7/5EsCTuhl6hw/ujUpm8/TfK5tthz2HCY2Ac5USLP0NLl/z8dpg7F17PvZel
	14dLMH5JgT6TzB/26S0UvSRAYuTIuJHjKWM59gbvr9kz9jkVNfdKfI1R6n9hcW5jizI69KuQ4kX4s
	9iTXvEzMhAnxne8cvdEQFopobPgY0kVXOoExaF3TlerZE+d16mvhnKgSpPCGw1pSTO2vwb4thmWm6
	IH4lcuHg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeADo-0000000GfjW-2M81;
	Thu, 17 Dec 2026 12:04:32 +0000
Received: from mail-pg1-x534.google.com ([2607:f8b0:4864:20::534])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeADl-0000000GfiZ-1FSd
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 12:04:31 +0000
Received: by mail-pg1-x534.google.com with SMTP id 41be03b00d2f7-cd62c570b5dso501026a12.2
        for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 04:04:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=jclark-com.20260707.gappssmtp.com; s=20260707; t=1797509068; x=1798113868; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=koo9876mjRL+DgRlx7FiNHp1NxpQdFDXpE3AFXnnUzU=;
        b=t0ZsjtSxUAd4PbK3Krk6wZ32sqAckMDwgUyHQKJXqYHImou+t+n9pM34mOnNmzEhaU
         Xq84HZYRM7ggRCLZF2LJ6wzUW02eOyQVLf2CQhqJGd8X8lvLiaY7czme/6FXZOCUsobR
         0F76+YPF8nNxDoBbbG0UoIMCpxttdYlOpKtaX9KziY4q/I3A1iaIy2mavKgGlGxiOHib
         oyiku7ZJFotaqvqSFH1sQo3qsArSuuhV9F4GJG1C8k4Q2qndk6bSnZMUiPX7p78RtSGo
         CEn3wwbnxEodf2LH2uFoJqUK7FeW22EUVV3OjeSN+ZE1fExFCckrcMOBDtq5CUNfz7Oo
         V+iQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797509068; x=1798113868;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=koo9876mjRL+DgRlx7FiNHp1NxpQdFDXpE3AFXnnUzU=;
        b=isWlEd5NMCxnUMrQSJOw/4H2LdwNTnHlVMcy5ViQWUTzrIRj+rAd+9DahM2nAsvbfQ
         q6kx2JZsKkROAc+fCBCeG6QrSGQe07qlLukazdkCgGYpzL+61c//KOx9+QUgcZX+cwjE
         TWyfQjfYq5l6XfmD3G5Ey85Nib+vsM4iQdUVvTPqpZCq+5yYFiBtzX+ECBB87AJW8qhd
         WDY6fK4bcX1xpoi37lagSJ0iEqvZREvcLdNsamDS6ggjxqjz73IY9ViC9dWWYHNC5su2
         n5j7xEYQtTFVp6SusboiHj/7b3RWs2PckrMoJE693jE7zAM9VDQjRscgOqKmW1f3LMTo
         /KKA==
X-Forwarded-Encrypted: i=1; AL+hErFbCafRfyXyITcGJVBVRvSzZWxV0e+cxBeemns/OPg1KTvltRe19MuV7x9YQf2pSlOAvJ0wLYmjka6V3k6nVoIn@lists.infradead.org
X-Gm-Message-State: AB4q+uFiWvBERig4Mdt4eorfyxB45hahK2zra8QFjcd2Xh3I7GDiG+iN
	wl30ILCG8yHx5CiNcoWlCqM1uFlAkZS5gjSpgDVraU88FOI3szxTnje1riBtEbr+oQ==
X-Gm-Gg: AZFdTZdWubAz78dj3/wQ59gnOyPe08s3M4qeUPCTAxHM1BuYgOn9GzlQgbvFxWTPuA2
	Ys9SrzRkLRto6zQfU0M1rWTaCujSyDxPiyJVoIjXg7pM4iFQ3bdRQNAqXkQqi0KiNem5lr924M0
	tbYtSdZ0OarcGKjgfYdHbiV84wpD3ClyGXD6dBvQ2ZOhmldGtFvP48p8Cd8mszkHxDUxd+R3qsq
	a9rA4AhjZFO8p1icTz4FmKJa+gbSniOX+Y8LpCeiBf8MgZM9xtOxIA0N+Nriym/bKkMrOA3baZB
	3smIcdP3O/KEaM046Yd3YLNPkN25Q7ygHH14Lr8WV/nftOFLpPXibR74HXdGE5cdUL3S6JAHKw4
	Thbgeq/ls0ZMMEnfFY21wgoUUONpdD49xcNWEnj70714UqXWORzdqUv11lHKrs6moufw87QXvkC
	ZelXs9ITqHiKHGsCZx9r0iKG0bA2rUm00pVfXioojzlmwGxlsVJHL1l2jWFa9d+EgxYux4N3CU4
	HxckRoKjy3nhxZ1Km/73FMZ9Z0/AhOj0IlvFOU/cQ9tmY8dutbttfAjH4gEeUijp8KWxHkKFCHT
	v5MmMgo94XO2z6umYphh+dO5tOVbb28bsZm+U5Q2fEr0cBD7vzCvxFXxdIxJSgiFIv5j1MSIpNX
	bT5OJI7LvgGvW+3vkRgrXlV1E+3SCK50gsw50csHe
X-Received: by 2002:a17:902:e5ca:b0:2f0:6576:280f with SMTP id d9443c01a7336-2f548caa25amr18261695ad.19.1797509068277;
        Thu, 17 Dec 2026 04:04:28 -0800 (PST)
Received: from cantal.lan ([58.136.231.126])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509cc6a8esm73194715ad.61.2026.12.17.04.04.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 04:04:27 -0800 (PST)
From: James Clark <jjc@jclark.com>
To: Maxime Chevallier <maxime.chevallier@bootlin.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	Furong Xu <0x1207@gmail.com>,
	Serge Semin <fancer.lancer@gmail.com>,
	Jacob Keller <jacob.e.keller@intel.com>,
	Jose Abreu <Jose.Abreu@synopsys.com>,
	Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>,
	netdev@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH net v2 0/2] net: stmmac: xgmac: fix flexible PPS outputs 1-3 before core 3.20
Date: Thu, 17 Dec 2026 19:04:19 +0700
Message-ID: <20261217120421.1533890-1-jjc@jclark.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_040429_335070_08CF4F1C 
X-CRM114-Status: GOOD (  10.57  )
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
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On XGMAC cores before 3.20, PPSEN0 switches all PPS outputs between
fixed and flexible mode, while PPSEN1-3 are read-only 0. While PPSEN0
is clear, every output carries the fixed mode signal (1 PPS after
reset).

Patch 1 fixes enabling flexible PPS outputs 1-3 on these cores by
clearing output 0's field and setting PPSEN0 when it is clear. Patch 2
applies the same handling to the disable path, so disabling outputs 1-3
after a MAC reset stops the fixed 1 PPS.

I used an LLM coding assistant to help prepare these patches.

This can be tested on the DE25-Nano with the FPGA design at
https://github.com/jclark/de25-nano-debian, which connects PPS output 1
to pin 6 of JP1. My notes on commit 5b9348168b13 ("net: stmmac: xgmac:
fix disabling flexible PPS output") mistakenly said output 0 was
connected to pin 6: disabling output 0 left about 15 pulses a second on
pin 6 because clearing PPSEN0 puts all outputs in fixed mode.

Changes in v2:
- Patch 1: passed priv to flex_pps_config to read priv->synopsys_id
  instead of MAC_Version (Maxime); gave dwxlgmac2_ops its own callback;
  documented the output 0 side effect and XLGMAC scope (Sashiko)
- Patch 2: added fix for disabling outputs 1-3 while PPSEN0 is clear
  (Sashiko)
- Link to v1: https://lore.kernel.org/all/20261210111619.874604-1-jjc@jclark.com/

James Clark (2):
  net: stmmac: xgmac: fix flexible PPS outputs 1-3 before core 3.20
  net: stmmac: xgmac: fix disabling flexible PPS outputs 1-3 before core
    3.20

 drivers/net/ethernet/stmicro/stmmac/common.h  |  1 +
 drivers/net/ethernet/stmicro/stmmac/dwmac5.c  |  4 +-
 drivers/net/ethernet/stmicro/stmmac/dwmac5.h  |  4 +-
 .../ethernet/stmicro/stmmac/dwxgmac2_core.c   | 64 +++++++++++++------
 drivers/net/ethernet/stmicro/stmmac/hwif.h    |  9 +--
 5 files changed, 56 insertions(+), 26 deletions(-)


base-commit: 57f37cc793dcbf3dc40dd35493c128e2577eadd2
-- 
2.56.1



Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60269606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 01:56:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=tNI+TCzj;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=YWi5FEWD;
	dkim=pass (2048-bit key) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=JQzrI53k
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:CC:To:From:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=0Zhdw7M2hnDZG2X9DX7mlly6qSxCcxXLE3xZD8vt9/A=; b=tNI+TCzj9bLxMeue7HcsprZNbL
	s4VM8bsJIjDuEh63g8OL93sYFDD76hp34LzhgkRQ0x4Ie2ScYhx/NUFNPZZg0Om2AHMTwWlqmKd6Q
	ThK3sO2Xvm7LkH5if+MU+pQJ/Esijb6FSt7NOLjQqh8yyavDjj0lkTiP28VD3kepbgCuevmbqHjYM
	aHbXRP6OWyDXsufbrYUGFTQiQIN9OxSqdDE6u6p4+WdQFiUdG0OiFW5a0dvjsu0va7YtM7D5xTHUM
	4E8a3ICrevWRHFBsWckpuq+f/d4X2tDmPjeQ81iGqHysFpPujdeNdbbMWEmwKOZjMaJPCxRxHBJk4
	TmSXGakw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaNxm-00000004Nqj-0cV3;
	Mon, 07 Dec 2026 01:56:22 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaNxk-00000004Nqa-17bp;
	Mon, 07 Dec 2026 01:56:20 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Type:Content-Transfer-Encoding
	:MIME-Version:Message-ID:Date:Subject:CC:To:From:Sender:Reply-To:Content-ID:
	Content-Description:In-Reply-To:References;
	bh=0Zhdw7M2hnDZG2X9DX7mlly6qSxCcxXLE3xZD8vt9/A=; b=YWi5FEWD9kmec069Xpat4dletu
	knYV9mUjwWAyZ+W20gDWL2Q9/QJvqj9Npcb5thWHnw+WYljxc9nTf7G6sYWMg2GxW4oOFsg5l1n8D
	3kozIpcgoJ7h1ql2haoCrSDpFTXoLrOC7Mt7kCkAaDGkmCeBx82K2YYTyT6b/RLjybnUV7lZ/D+Kp
	8gYmew8vtEetOsXYL1ImVhinneOrSUN6R1BTuNjNMWdAsi60IL60Whch8twGkNqfWg0Q46KDNGWiQ
	SNnzjjs4KLiFsd3JJINrjDwvtCAfneGgh9O70s/mU+ZJGlZn7DvOskHSCb0m410yls5rmZtKZWyfP
	SkFZQQQw==;
Received: from rtits2.realtek.com ([211.75.126.72] helo=rtits2.realtek.com.tw)
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaNxa-0000000Fwq4-3JM4;
	Mon, 07 Dec 2026 01:56:15 +0000
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6B71tbfeF547393, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1796608537; bh=0Zhdw7M2hnDZG2X9DX7mlly6qSxCcxXLE3xZD8vt9/A=;
	h=From:To:CC:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding:Content-Type;
	b=JQzrI53kFyiwNSDIRkyEf3G1bYx2Ju9n89mIjdb4I7wCjL/9B5/mGUz6HDrgLjfG1
	 ww/9jlavL8mktYStiyVcVBpqN4HasGRA2IK+Lqt4hOycow/BFgusak8UEQJJiXVWk3
	 shUacL9cXeu8JRUj/3kFL4QC9LUILJCHv+Mdkd9IefeChCusXyx+ltvA7PkhO2SH0O
	 IibrXSAk5qjpHWLQLg+418zBbAQCKjgf9/c8dNnbkQORdcIWFlGdvqCH0GFlfozK/x
	 MGexFmqBl9LfXGhk3BeZV6T7PhVWTKiAkbnahjMZOJjm8jIO/AF3J01DIWKRRrywnU
	 U88x7lbV04eOQ==
Received: from mail.realtek.com (rtkexhmbs02.realtek.com.tw[172.21.6.41])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6B71tbfeF547393
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Mon, 7 Dec 2026 09:55:37 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS02.realtek.com.tw (172.21.6.41) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Mon, 7 Dec 2026 09:55:37 +0800
Received: from RTKEXHMBS05.realtek.com.tw (10.21.1.55) by
 RTKEXHMBS06.realtek.com.tw (10.21.1.56) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Mon, 7 Dec 2026 09:55:37 +0800
Received: from cn1dhc-k02 (172.21.252.101) by RTKEXHMBS05.realtek.com.tw
 (10.21.1.55) with Microsoft SMTP Server id 15.2.2562.56 via Frontend
 Transport; Mon, 7 Dec 2026 09:55:36 +0800
From: Yu-Chun Lin <eleanor.lin@realtek.com>
To: <soc@kernel.org>
CC: <james.tai@realtek.com>, <eleanor.lin@realtek.com>,
	<linux-kernel@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>,
	<linux-realtek-soc@lists.infradead.org>
Subject: [GIT PULL] arm64: realtek: Device tree updates for v7.5
Date: Mon, 7 Dec 2026 09:55:36 +0800
Message-ID: <20261207015536.3176338-1-eleanor.lin@realtek.com>
X-Mailer: git-send-email 2.50.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_015613_161869_86747B73 
X-CRM114-Status: UNSURE (   6.10  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -0.2 (/)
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
X-Spam-Status: No, score=-24.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,INCLUDES_PULL_REQUEST,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/yu_chun/linux.git/ tags/realtek-dt-v7.5

for you to fetch changes up to fab8c0658782454266d6cae725b6683b23590608:

  arm64: dts: realtek: Add RTD syscon compatibles (2026-11-06 15:04:25 +0800)

----------------------------------------------------------------
arm64: realtek: Device tree updates for v7.5

This pull request contains a single patch from Rob Herring that adds
SoC-specific syscon compatible strings to the RTD1295, RTD1395, and
RTD1619 device trees, as already defined in the bindings.

----------------------------------------------------------------
Rob Herring (Arm) (1):
      arm64: dts: realtek: Add RTD syscon compatibles

 arch/arm64/boot/dts/realtek/rtd129x.dtsi | 11 ++++++-----
 arch/arm64/boot/dts/realtek/rtd139x.dtsi | 11 ++++++-----
 arch/arm64/boot/dts/realtek/rtd16xx.dtsi | 11 ++++++-----
 3 files changed, 18 insertions(+), 15 deletions(-)


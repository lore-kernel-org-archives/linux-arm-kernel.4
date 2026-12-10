Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 238C8606A336
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 03:47:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PjLJCTDZ;
	dkim=pass (2048-bit key, unprotected) header.d=gahingwoo.com header.i=@gahingwoo.com header.a=rsa-sha256 header.s=fm2 header.b=my07H9FM;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=ZgL1qAfX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=iEfen4xGSkTEQBlmpsEZjjN/x7QJr/H+BQY7QNUYSA8=; b=PjLJCTDZD4ZcmpynZRDeY/+kpd
	/KR0r5isu4FXqMv8R/vZuCTzjz6shueO431FiftgctjaJT66Y4rxmqIIxQDUz+WZy3BUMTPFo6r5x
	rDEi+QYAvqLcyPdcJ7fY3ahv0AO/hYCVAeSIzZzgra00bqlYV9L1ZD07xhPPHi7j0yT/gnVwXV1bD
	rC3Slecge1rGDt9TjVg8RHEAY1LqjK4JWZGcoLkTz2IrgY8ZBTIlUEAKysiHvrkjofGS+mTxLV6SU
	5YVIHOhlkCgBqRCCcDYN8L9IkzikMqfqwD9R79aGE4TpuHAcLz8xyH27Wdd9pET/k98DtxOjAWj+P
	ksAHrRQw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbV7Q-0000000Dp6t-2U90;
	Thu, 10 Dec 2026 03:46:56 +0000
Received: from fhigh-a5-smtp.messagingengine.com ([103.168.172.156])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbV7N-0000000Dp5r-3HD5
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 03:46:55 +0000
Received: from phl-compute-09.internal (phl-compute-09.internal [10.202.2.49])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 1BEEB140020B
	for <linux-arm-kernel@lists.infradead.org>; Wed,  9 Dec 2026 22:46:50 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-09.internal (MEProxy); Wed, 09 Dec 2026 22:46:50 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gahingwoo.com;
	 h=cc:cc:content-transfer-encoding:content-type:date:date:from
	:from:in-reply-to:message-id:mime-version:reply-to:subject
	:subject:to:to; s=fm2; t=1796874409; x=1796960809; bh=iEfen4xGSk
	TEQBlmpsEZjjN/x7QJr/H+BQY7QNUYSA8=; b=my07H9FMhFyLfjPEx5e/946ZSI
	EPGX59IbWIJjUjw8iuLMTY6P4yWyhZmChuYR3OiFT30eb+K5lQ4F1HXbpoq/HKXF
	GunoigwpM7So95bkF1QIvXmNbQNSTSdN4+WrsAuld8aITgSa+Q4tsKm1BJpHzkv9
	yobItnk8raZ73cq6Xek73b0HYWJxq56CZEu1J061a+hV6NS9yM7f7ArjOfOKYtRU
	JLllksWMpJwdFrI/6Xkz/KGsX1Yxbbpwf8ljlmZ2kipf45E0TZWH79F2zqEh3OkN
	6lh/hFNAAMCECZUEC8ptZqI02t7NTTKpKEDgS7rYyiPzMkWg7VEbzUF+IqXw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:message-id:mime-version:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796874409; x=1796960809; bh=iEfen4xGSkTEQBlmpsEZjjN/x7QJr/H+BQY
	7QNUYSA8=; b=ZgL1qAfXBHKSlyvBU4kA0ZDewqM7Rm1Tsf/fL3DSREF6gnDO3SO
	EwD+GGM8x6jiIsaLE0isI+WwjJ6nKWXmygdJnoIXrAcPNA62VmhriygAUrCPoL3j
	Ns1fch+9xOY/BLSAk73HBGsY7oGeddCFcD8IHs4KV6y6UV2Jq1/RPZhPNjrz4U8l
	7Cx1eCQBEmntMbCzSa4Hd9tALyGKhLai3jpMG8x6pem7cl54pJCIymBLK3W0MTKh
	yJPOfH8spXPbWsbFxLWq9t7ONQoyV5NrWkPLXerNJWTPcxI+t9a9xwYiavL5tQ9z
	5BF0aQfncLVjqBDjxxuXj2+bpCDiYa+/zww==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=gahingwoo.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796874409; d=gahingwoo.com;
	mf=PGdhaGluZ0BnYWhpbmd3b28uY29tPg==;
	rt=PGxpbnV4LWFybS1rZXJuZWxAbGlzdHMuaW5mcmFkZWFkLm9yZz4=;
	s=fm2:rsa-sha256:aOLMAqeoUd+zq3n53b2Qfx6KA//TCqKUhsRpdK/quCtarje
	+qamMviXoqRhuvaaIJ4D/hoWOPmW5lnaljlPP9Mbww6OAcC/9wro7cmtgmKLTlJ+
	wYqf0f2+n7CR/33YwpZadLVVB5JAtC7oD29CeUu4yPuNDema4c12Ne8/ggje9+N1
	RHMTwTqAE2cp23e9y1GSfH9QWAU558n2DNXHtepGKJdIgCNxXneHpc8NR9mn16AY
	bBtSUwtUX64z8d5hprodbEpgLz/w0r3QiZbVwodgdjkPEbRvCq+hYfiEmQXcoutq
	fqIJAtqxhBW7YufbcDedjQKY55zyjaps/+bOSMQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=9;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	message-id,mime-version,subject,to;
Message-Instance: m=1; h=sha256:vv1NeqzdOHAys+GBBR23zBfp1rxy41e4mgJGRHtAaK8=:gRwYcurL4XbXDhuQxJ4hgs3LpEZhhtMxVpeLNZSyGIE=;
X-ME-Sender: <xms:qSAaa8RRfOE8UsAbhTQ3ZtNjmA4D8dn9_MjjyWAeJpQhnOBH8iNN0g>
    <xme:qSAaa2XP4IM0iSf6BEt2L1jGTb5HShYjrUx1f0zgfRz2PYzAYAXLCcXwDxgCgQ8h6
    CF0IelxDsfQSUTzOZnnVXI67tgiSTQlUEopbp9-CplhVbBNI7mhJCot>
X-ME-Received: <xmr:qSAaa-REz1uvcoxhMw3NYonybz5k9q1GkG7-k09jU5RRNRp3hsDR8c_yB_MPxbGAw7oKqGGFUNQv_W3A5PIXTwWPyqWm1xehwkjIWc64Sw>
X-ME-Proxy-Cause: dmFkZTEdAqeBLcp91zA6BvuLNQKlwS0NCZLk/VUGKje8rCbG5TTgWIz67Jdqq3GsgABzsd
    4uX6mvk0Z4QYZnCgFmXaEOBKTlAqcbGzBpcyxm6FAXnjt6eGtrWHy6paZQ5eRARrcTtR5N
    irkkpTHFxpdGCp9S8smfAIR+Y0yJN2bxpD17NMuEQrgEBfp9TI7P4Avq0l4KZunLQFWecP
    w4bC23RjtaCIHmx50NvS9+YVlxwrtYMpkofLmog7clFGOWuniVSJkOURth9jtaSinu0vtU
    yaKSpn4hZfn9cbxMZZjj/AnwnihLLSUMAZpWhiS95wenU+1f+2czT2LMftxhY2wzVINQoC
    vNvG8xkT15sTLzu1fIPHypLVu8Xf9qmTCZ7JyUvK2H1C3LGOY+8l0G0kOrNsGRPkGf4zkt
    a81ntFSR0d6ErvCIrwj9MksOzRExt3+Nf/sHO9OFDLuZCXPyV3fx2J3UbRDwt+IWwYroM6
    YLmbW79dVi9lFRMyJC0Q4w4GTJUmJ4vxdElU89L4AP1CJ4j4QnUiIaiQAEuwpNgRonZOoW
    mmX8oHUOJiMrPcGVfOkygs8Tn7qI87qm5T9TKVAugu7h6cb/1utx3tez67/VMXdoxi76HL
    DzxTMHzOig8DCbv0JtDT69rLgJRMzyZ8igxh95ssCyJsNwLozv6RM3YJ4r+g
X-ME-Proxy: <xmx:qSAaa20uyrm83mwBNfzI9qTQpMZYsIzRWwG5Xz7IsrAG27PIaG_sCQ>
    <xmx:qSAaa2eKZW_T6rQ_lKshdi3-NoZCqhDO0ryAMXH3uxwfRIDr5HteFA>
    <xmx:qSAaa2Pvimpq_idX9QFI-919iBf1N1q3TNO6yt4464OkI0rwh625vw>
    <xmx:qSAaayVIP027ZaA6aKxEijNFiJSCSf1wCOF21LhvJjttcxWu-8UE8g>
    <xmx:qSAaa1O-tbHq5cxRGwCFFd6GFp_Bo3URQIf05xrW_3VwlURIIDnvGJp->
Feedback-ID: i7a5e4b5f:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 9 Dec 2026 22:46:46 -0500 (EST)
From: Jiaxing Hu <gahing@gahingwoo.com>
To: Heiko Stuebner <heiko@sntech.de>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Jiaxing Hu <gahing@gahingwoo.com>
Subject: [PATCH 0/2] Add LCKFB TaishanPi 4M
Date: Thu, 10 Dec 2026 16:46:22 +1300
Message-ID: <20261210034624.430113-1-gahing@gahingwoo.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_194654_222675_06798345 
X-CRM114-Status: UNSURE (   7.88  )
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The LCKFB TaishanPi 4M is an RK3588 single board computer. This series
adds its binding and device tree.

Tested on the board with an Armbian 7.3.8 kernel: eMMC boot, both
Gigabit Ethernet ports, HDMI0, USB 3.0, USB-C data, NVMe (M.2 M-key),
RTL8852BE Wi-Fi (M.2 E-key), the fan and the UART2 console.

Jiaxing Hu (2):
  dt-bindings: arm: rockchip: Add LCKFB TaishanPi 4M
  arm64: dts: rockchip: Add LCKFB TaishanPi 4M

 .../devicetree/bindings/arm/rockchip.yaml     |    5 +
 arch/arm64/boot/dts/rockchip/Makefile         |    1 +
 .../dts/rockchip/rk3588-lckfb-tspi-4m.dts     | 1197 +++++++++++++++++
 3 files changed, 1203 insertions(+)
 create mode 100644 arch/arm64/boot/dts/rockchip/rk3588-lckfb-tspi-4m.dts


base-commit: b26739a0015c6bf48c488be6965c86b4ae0e95b9
-- 
2.43.0



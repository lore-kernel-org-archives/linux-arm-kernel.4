Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A91EA606A335
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 05:09:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Q4rL5prx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:CC:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-ID:Date:Subject:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=GOdjAjsOpzE4dPVwQil3Ieng3bcjpIFSLAkHxCJbVAc=; b=Q4rL5prx9wYyOU47/nc7ubotvB
	tFoNdtReL4Hw7bMeTHAvMwMfgOM/caux/NfThmrPPJGO/ngBOnHT6dGP8ydaKqKXWf/SCs7nZHCf3
	MG7925pgnJdt2oOubYMQtVPCpIGGTd0QA0eNwqh5AURN5naRUPZ4tkUk2N2JHaNJXKI0XzO1e4EQR
	qrQ5kpKsFBoGHhi8fAQm3kHzSF6WtxhyTJKz8rkJlefa19zI4kfmcUyfQppFShaALbyHIF9F/ZjxJ
	V0VO6B6keApfcdIPzfK/Q/hYQDWpvPYGaWfUTfw1SFD0E3XV4v9V4ipAAnW8lBuXkDy4nOASQlaY4
	VwoNWSgg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfVeR-00000007Bv1-2GiU;
	Mon, 21 Dec 2026 05:09:35 +0000
Received: from mail.aspeedtech.com ([211.20.114.72] helo=twmbx01.aspeedtech.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfVeM-00000007Bu5-0jkG
	for linux-arm-kernel@lists.infradead.org;
	Mon, 21 Dec 2026 05:09:33 +0000
Received: from TWMBX01.aspeed.com (192.168.0.62) by TWMBX01.aspeed.com
 (192.168.0.62) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.1748.39; Mon, 21 Dec
 2026 13:09:19 +0800
Received: from [127.0.1.1] (192.168.10.13) by TWMBX01.aspeed.com
 (192.168.0.62) with Microsoft SMTP Server id 15.2.1748.39 via Frontend
 Transport; Mon, 21 Dec 2026 13:09:19 +0800
From: Jacky Chou <jacky_chou@aspeedtech.com>
Subject: [PATCH 0/3] ARM: dts: aspeed: Drop redundant faraday,ftgmac100
 fallback compatible
Date: Mon, 21 Dec 2026 13:09:18 +0800
Message-ID: <20261221-b4-fix-ftgmac100-compat-v1-0-a29287f9f764@aspeedtech.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAH60KGsC/x2MywqAIBAAf0X23IJuL+hXooPZVnsoRSWC6N+Tj
 gMz80DiKJxgUA9EviSJPwuYSoHb7bkxylIYSFNniAzODa5y45q3wzqjNTp/BJtRU9vbZe5bphp
 KHSIX7z+P0/t+bK3ZBGkAAAA=
X-Change-ID: 20261221-b4-fix-ftgmac100-compat-0257adb75e23
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Joel Stanley <joel@jms.id.au>, "Andrew
 Jeffery" <andrew@codeconstruct.com.au>, Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>
CC: <devicetree@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>,
	<linux-aspeed@lists.ozlabs.org>, Jacky Chou <jacky_chou@aspeedtech.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797829759; l=1447;
 i=jacky_chou@aspeedtech.com; s=20251031; h=from:subject:message-id;
 bh=WlLr1gPlSJk0H37w1yJe3YEtVQ+r1oZc6oUAsjlBe30=;
 b=JZ+CDrg+DENOGBpxFlbSrN1qGSVqQ5ZndGPq+15Pda5fiHWBovWHCkHDWdiIAaUEo4TuXW2j5
 vTX0MdjKFp6B05SxukSCmHOtuCUHkV6J93WH181obrfnri2IAfpBYx9
X-Developer-Key: i=jacky_chou@aspeedtech.com; a=ed25519;
 pk=8XBx7KFM1drEsfCXTH9QC2lbMlGU4XwJTA6Jt9Mabdo=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_210930_223812_63BBCBB4 
X-CRM114-Status: UNSURE (   6.47  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-18.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Companion for the pending net-next dt-bindings change that drops the
two-string compatible form from
Documentation/devicetree/bindings/net/faraday,ftgmac100.yaml (see the
"dt-bindings: net: ftgmac100: Make Aspeed compatibles standalone"
thread [1], in particular Rob Herring's note [2]). Once that binding
lands, dtbs_check will flag every aspeed-g4/g5/g6.dtsi MAC node here
for having a too-long compatible list.

Verified with dt-validate against the updated schema: all 8 affected
nodes (2x AST2400, 2x AST2500, 4x AST2600) pass cleanly after dropping
the fallback string.

[1] https://lore.kernel.org/r/20261208-support_ast2700-v7-0-02c08cf464e5@aspeedtech.com
[2] https://lore.kernel.org/r/20261208135455.GA3751271-robh@kernel.org

Signed-off-by: Jacky Chou <jacky_chou@aspeedtech.com>
---
Jacky Chou (3):
      ARM: dts: aspeed: ast2400: Drop redundant faraday,ftgmac100 fallback
      ARM: dts: aspeed: ast2500: Drop redundant faraday,ftgmac100 fallback
      ARM: dts: aspeed: ast2600: Drop redundant faraday,ftgmac100 fallback

 arch/arm/boot/dts/aspeed/aspeed-g4.dtsi | 4 ++--
 arch/arm/boot/dts/aspeed/aspeed-g5.dtsi | 4 ++--
 arch/arm/boot/dts/aspeed/aspeed-g6.dtsi | 8 ++++----
 3 files changed, 8 insertions(+), 8 deletions(-)
---
base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
change-id: 20261221-b4-fix-ftgmac100-compat-0257adb75e23

Best regards,
-- 
Jacky Chou <jacky_chou@aspeedtech.com>



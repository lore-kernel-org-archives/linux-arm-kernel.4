Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14B03606A322
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 19:59:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=niwEJ48d;
	dkim=pass (1024-bit key, unprotected) header.d=lineageos.org header.i=@lineageos.org header.a=rsa-sha256 header.s=fe-2eefaa527c header.b=pkwUvH2V;
	dkim=pass (1024-bit key, unprotected) header.d=forwardemail.net header.i=@forwardemail.net header.a=rsa-sha256 header.s=default header.b=USsGN0W2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=fVgxp67Oxn2zON+yZYfyGCOx2CHAmbRX0EOhXZyMAzA=; b=niwEJ48d4dNp0E8ICrAL0HPo/J
	GPdsrzQYvGL1g5024J6IE+8QIiPd44H2fc+XG7viCau7+DZeTFRbTxkpilj1EczuZBZttwxAhtKE3
	oM186ukV9w2D68rBnMx+pOW99uonccgfERzuZAzvWQXts+mEUvZM7HB1YUUr2l7g+EC/YnbcF7Bdd
	mgqPe7tfKFdi8wst//BdLzz4Vl2hBaqzOF+9qCGUvRRMqpcn5DK5+9WYLy0Dh/vp58clNtysczlUP
	bOfb72tmxXiP6MGlARN0NBAX6o6aQyJ/yXsg4QAYFfXrVf+SSyMOZQObjcABlCZgD1lN5jiWtpFMC
	R5QBO99A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZCdy-0000000FqEt-12as;
	Thu, 03 Dec 2026 19:39:02 +0000
Received: from smtp.forwardemail.net ([121.127.44.73])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZCdv-0000000FqCs-2zWJ
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 19:39:01 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=lineageos.org;
 h=Content-Transfer-Encoding: MIME-Version: Message-ID: Date: Subject: Cc:
 To: From: CFBL-Address: CFBL-Feedback-ID; q=dns/txt; s=fe-2eefaa527c;
 t=1796326735; bh=fVgxp67Oxn2zON+yZYfyGCOx2CHAmbRX0EOhXZyMAzA=;
 b=pkwUvH2Vsm+UM70f/yvqxmbfhSjCfSdZU4jWZal+JMRGjENattXCTNsEn92q16ym426V2NrMD
 JgYWwuKKkMDUwFKYBETqtFAfCczQPT3SWXlYHTAq+JNSJoW7q+L65eSaa51M0ajl0HQQxodn6EQ
 9B7KQInJKNjQbipYqxwXD2c=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=forwardemail.net;
 h=Content-Transfer-Encoding: MIME-Version: Message-ID: Date: Subject: Cc:
 To: From: CFBL-Address: CFBL-Feedback-ID; q=dns/txt; s=default;
 t=1796326735; bh=fVgxp67Oxn2zON+yZYfyGCOx2CHAmbRX0EOhXZyMAzA=;
 b=USsGN0W2YkUK1xMPbn7obW0UnD7phir8ptgrZnmVrLfX8KMoEOz3r5JMsL7QUg6NerQvZk1Fa
 UjQmgOvXDzoXNc3+3cKsfsR931A21A5DRNt5flqhXkXvsdYH60DvWNsWaeKKYIpPVmmXiRuLGVG
 E2azrt5X1sFDKwgHdR0FHOc=
CFBL-Feedback-ID: 6b11c54eee74d5a95bc02f23:f5f62bd6a9ee61428cc923cce34b9956
CFBL-Address: abuse@forwardemail.net; report=arf
X-Forward-Email-ID: 6b11c54eee74d5a95bc02f23
X-Forward-Email-Sender: rfc822; tturner@lineageos.org,
 smtp.forwardemail.net, 121.127.44.73
X-Forward-Email-Version: 2.19.47
X-Forward-Email-Website: https://forwardemail.net
X-Complaints-To: abuse@forwardemail.net
X-Report-Abuse: abuse@forwardemail.net
X-Report-Abuse-To: abuse@forwardemail.net
From: Thomas Turner <tturner@lineageos.org>
To: semen.protsenko@linaro.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	peter.griffin@linaro.org
Cc: alim.akhtar@samsung.com,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	tturner@lineageos.org,
	alexey.klimov@linaro.org,
	phone-devel@vger.kernel.org
Subject: [PATCH] arm64: dts: exynos850-a217f: Move ramoops past the debug snapshot header
Date: Thu,  3 Dec 2026 19:38:48 +0000
Message-ID: <20261203193848.2516002-1-tturner@lineageos.org>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_113859_820409_B6EAFE54 
X-CRM114-Status: GOOD (  10.09  )
X-Spam-Score: -2.0 (--)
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The ramoops region at 0xf0000000 was coming back empty after a reset,
as S-Boot keeps its debug snapshot header there and reinitialises that
memory on every boot.

The vendor kernel places its kernel log area right after the header, at
0xf0010000, and that range is preserved across resets, so move the
ramoops region there.

Fixes: 3836879a69ff ("arm64: dts: exynos: Add initial support for Samsung Galaxy A21s (SM-A217F)")
Signed-off-by: Thomas Turner <tturner@lineageos.org>
---
 arch/arm64/boot/dts/exynos/exynos850-a217f.dts | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/boot/dts/exynos/exynos850-a217f.dts b/arch/arm64/boot/dts/exynos/exynos850-a217f.dts
index b5b66c015e1e..774995e66034 100644
--- a/arch/arm64/boot/dts/exynos/exynos850-a217f.dts
+++ b/arch/arm64/boot/dts/exynos/exynos850-a217f.dts
@@ -86,9 +86,9 @@ reserved-memory {
 		#address-cells = <2>;
 		#size-cells = <1>;
 
-		ramoops@f0000000 {
+		ramoops@f0010000 {
 			compatible = "ramoops";
-			reg = <0x0 0xf0000000 0x200000>;
+			reg = <0x0 0xf0010000 0x200000>;
 			record-size = <0x20000>;
 			console-size = <0x20000>;
 			ftrace-size = <0x100000>;
-- 
2.47.3



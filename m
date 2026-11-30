Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C2F4606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 02:04:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=EKjt0jFm;
	dkim=pass (2048-bit key) header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=L588JsMf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=SaxT1UdeYr/MMX7gUWqGK5YI4SUF6NHb3+JuaCi3Pkw=; b=EKjt0jFmJaKE4M
	3qDERxKVd3E4OZrJmZcmFxDMj8cl81FMBDquPOVhMcknzCcWKvKHkXH3BDwgSvM+AxPU0TIyZr+lv
	v7kbKWsIsVtuewBsHiqpEFWdeSWlQUttt8iB5DmyzrIqAo2SZC8/QFc4aallth23c5lx8snY/T2W8
	HfMgjMO9ZMjZIGj4Fdj+dRT5OPV2VbY/t6TFtpSwsLeAQ9hse5jp3OPHVUearHcFZu0UWZloyTcrs
	xuAgIPofxFVjL2t7GdWk3KwLyF0poY+zFbz5toxC+ZsyMQAp2NGZ7p+2lzlj0Ag+6fGoV+aago4R2
	zC8XgATkFmPmMDX13zFQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXqkP-00000002t7K-1IuY;
	Mon, 30 Nov 2026 02:04:05 +0000
Received: from watt.d-silva.org ([119.15.109.137] helo=www.nmnhosting.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXqk0-00000002suL-0055
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 02:03:43 +0000
Received: from Hawking.lan (hawking.lan [10.0.1.4])
	by www.nmnhosting.com (Postfix) with ESMTP id 5B0FB4585A;
	Mon, 30 Nov 2026 13:03:31 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=d-silva.org; s=2025a;
	t=1796004211;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=SaxT1UdeYr/MMX7gUWqGK5YI4SUF6NHb3+JuaCi3Pkw=;
	b=L588JsMfpeVKiZqYhObtaZUZRz/bBm9VLifTrUNhjUGGAav+ABpDIgDbiDwNAboZHPmPDY
	kIW4J6b+HNAFX+YAOiuIlsMnAiBhqz/Is9aZ8EsezSIJ9v4PTtYzwLI8wnWKKHMF8dNmxt
	1fDzI+SXydi4llkY2DZWJgPvipgTjDWiszf60mnEdcNA+2OITNhDfjeY6q1/xy/DJVwl9d
	QndcTDxns17sNP7UU1XDAmbyLv48CEd0hSGdsdZCIawwXvsnfo2a2t5HRyosBq5w2PJjrE
	IrGsIy7B5zi5mWq4ISLIb2W79G7nOvmULKhp6gFPStg0M3EwJGCHOGq0G9ah9w==
X-GPT-Reason: This email is classified as legitimate personal/professional
	correspondence. The intended mailbox (alastair@d-silva.org) aligns
	perfectly with the sender's identity (alastair@d-silva.org) and
	the content is a technical patch description for a hardware project.
	There are no indicators of phishing, no urgency or fear tactics,
	and the lack of URLs is consistent with a standard developer mailing
	list or technical commit message.
From: Alastair D'Silva <alastair@d-silva.org>
To: Herbert Xu <herbert@gondor.apana.org.au>,
	"David S . Miller" <davem@davemloft.net>,
	Olivia Mackall <olivia@selenic.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>
Cc: Andre Przywara <andre.przywara@arm.com>,
	linux-crypto@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Alastair D'Silva <alastair@d-silva.org>
Subject: [PATCH v2 4/4] arm64: dts: allwinner: sun60i-a733-orangepi-4-pro: Enable Crypto Engine
Date: Mon, 30 Nov 2026 13:02:53 +1100
Message-ID: <20261130020253.3574516-6-alastair@d-silva.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130020253.3574516-1-alastair@d-silva.org>
References: <20261130020253.3574516-1-alastair@d-silva.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_180342_649438_D71CA08B 
X-CRM114-Status: UNSURE (   9.40  )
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Enable the Crypto Engine TRNG on the Xunlong OrangePi 4 Pro.

Signed-off-by: Alastair D'Silva <alastair@d-silva.org>
---
 arch/arm64/boot/dts/allwinner/sun60i-a733-orangepi-4-pro.dts | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/arch/arm64/boot/dts/allwinner/sun60i-a733-orangepi-4-pro.dts b/arch/arm64/boot/dts/allwinner/sun60i-a733-orangepi-4-pro.dts
index df70967264ed..f63fe124d108 100644
--- a/arch/arm64/boot/dts/allwinner/sun60i-a733-orangepi-4-pro.dts
+++ b/arch/arm64/boot/dts/allwinner/sun60i-a733-orangepi-4-pro.dts
@@ -27,6 +27,10 @@ memory@40000000 {
 	};
 };
 
+&ce {
+	status = "okay";
+};
+
 &mmc0 {
 	vmmc-supply = <&reg_dldo1>;
 	cd-gpios = <&pio 5 6 (GPIO_ACTIVE_LOW | GPIO_PULL_UP)>; /* PF6 */
-- 
2.53.0



Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 994E5606A329
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 12 Dec 2026 11:00:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hbegFwJq;
	dkim=pass (2048-bit key, unprotected) header.d=aurorasilicon.org header.i=@aurorasilicon.org header.a=rsa-sha256 header.s=sig1 header.b=QGNju/mC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=kvg53FUk8ZLBbcIV597ULdzKWN6a9xeftY8IRRstcC4=; b=hbegFwJq1eS2yz
	9xKfHrFw2pTpVPngiNjgub5JjamnR0Jsx1IneTmMtm7mfP2TycUWMp89++2r98x6srrudAU/GTWPt
	ilBrtu2h91GBNXGWB7a99lQ0KRcJDmTUHImhsko76CQ67RLS69bxaoJS5NPaPJ+py9zz1ASVbU6NX
	K1raxzk3ez1Y/5PKWdtOEdFtUYjTYv3h5ysW39GrFYkCKfr5e3UxUOI43Fe9P/2KDeM5MGzkkt4EU
	biGkNA6k8wRswFlGJ0bPj2J12bbBMjZ00O654j5GA63B6H5jeeFyVqrKAlLohrWgAdgbqAGakVZc8
	PI9ZrUwNDzMLARBIsDlw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcKq7-00000002uct-1hqT;
	Sat, 12 Dec 2026 11:00:31 +0000
Received: from mr-2006l-snip6-10.eps.apple.com ([2a01:b747:3000:204::78] helo=outbound.mr.icloud.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcKpt-00000002uZB-2YVR
	for linux-arm-kernel@lists.infradead.org;
	Sat, 12 Dec 2026 11:00:21 +0000
Received: from outbound.mr.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-west-2a-100-percent-2 (Postfix) with ESMTPS id 7EDDE180028C;
	Sat, 12 Dec 2026 11:00:14 +0000 (UTC)
X-ICL-RepId: 01a269e9-1c24-7232-98da-31783eafbae3
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=aurorasilicon.org; s=sig1; t=1797073214; x=1828609214; bh=kvg53FUk8ZLBbcIV597ULdzKWN6a9xeftY8IRRstcC4=; h=From:Date:Subject:MIME-Version:Content-Type:Message-Id:To:x-icloud-hme; b=QGNju/mCK7egywB/uUU7TbaozZSvCReS3InFYpnSKUr8Hp3Sb+ufFkHxc0mgOj9w2foUtOQ4isnhEB7X0omLz2q6QBVdRPDyjiGQH+th1uJuYD5g6Yk71Fhp3w3095oF3i+RYW7l+HuuKg74aXncT76C4ZLTMvxXm/mEk04zbKQHCXejd7nGNBjbP0nfqo3hFS6PN3D0lOPRXa7DnWPIPSJm1FnimxviF7DLTJbpMNXdxYC/V+Jd8yWwcKMVrS35SQNxlGtCsegJnEr1wEqrAmLgjOFPOJlkozgtWOBH8Ui9AMIyRKeX/kizKcHyvZ1Gc3ftKmwTnEF8WQCnD+cEdA==
mail-alias-created-date: 1786334582283
Received: from [100.86.161.70] (unknown [17.156.200.36])
	by p00-icloudmta-asmtp-us-west-2a-100-percent-2 (Postfix) with ESMTPSA id 5EC6218002B0;
	Sat, 12 Dec 2026 11:00:12 +0000 (UTC)
From: Ryan Murray <ryan@aurorasilicon.org>
Date: Sat, 12 Dec 2026 22:00:05 +1100
Subject: [PATCH 2/9] arm64: dts: apple: t8142: Fix the I2C interrupt
 numbers
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261212-patchdrop-arm64-dts-apple-correct-the-t8140-and-t8-e5nkx-v1-2-54315d7a72ec@aurorasilicon.org>
References: <20261212-patchdrop-arm64-dts-apple-correct-the-t8140-and-t8-e5nkx-v1-0-54315d7a72ec@aurorasilicon.org>
In-Reply-To: <20261212-patchdrop-arm64-dts-apple-correct-the-t8140-and-t8-e5nkx-v1-0-54315d7a72ec@aurorasilicon.org>
To: Sven Peter <sven@kernel.org>, Janne Grunau <j@jannau.net>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: Neal Gompa <neal@gompa.dev>, asahi@lists.linux.dev, 
 linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, dj@aurorasilicon.org, 
 Ryan Murray <ryan@aurorasilicon.org>
X-Mailer: b4 0.16.0
X-Authority-Info-Out: v=2.4 cv=YOgKWhGx c=1 sm=1 tr=0 ts=6b1d293e
 cx=c_apl:c_pps:t_out a=9mRn2PO/+PIrVdEbaIuMPg==:117
 a=9mRn2PO/+PIrVdEbaIuMPg==:17 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=Lz8lNifEoAKVmCoaIBl5:22 a=50o8XvzfaAj-AnhJYp_H:22
 a=CKCxWeCRAAAA:8 a=h_euo9Sb4dAZXZ7L3_UA:9 a=QEXdDO2ut3YA:10
 a=98DSvwJP-PC3Li7B9DIO:22
X-Proofpoint-GUID: irCZGTWw9psm58sEGivCJ3oTZwUmDh1Y
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDA0MyBTYWx0ZWRfX2VBjMy+jn1Pq
 qgnP0rL5G5vnnQsnR87blQlU4E+/4ailGhJfGFWKQ/WGQKIdrusQviGVb6GYzsnQLJw34iZtALb
 LOK0TMzlltGdMzy5AygX53jbDYT7F/0=
X-Proofpoint-ORIG-GUID: irCZGTWw9psm58sEGivCJ3oTZwUmDh1Y
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDA0MyBTYWx0ZWRfX0ZZ+tMJT7IP9
 xoAlWai5Mg9EJjGWNaSXe4ByzAjODwDAeJulYUcCNCHkT65RksWv95/7adGV+TQykLdxxvt7An5
 gdFB9jPcljAdWL4kc+Tx0+CInuVgqmny3V1AF62XCydYf2RbFA4NOI11GDAdw07EgQDndHGmHFF
 iQrgmbaJXf1MivoLFSr0R1eo6gj77Nr0R67t/zQnscLZdM7qsHWSzhmTEBZG6IfaxjEHk0e7inH
 KwaCeuF1rJoQTZ4eqUq/6fY1pbCvy4cq+l+9vnuLvFQPFP5/u+52mye+V4HnC+SliBx6R21vp2O
 7nkNbb+r5I78LC0cObtgEj6cIeCFIw/cYeyj9BF8E7Yf69YdrPcgZnrGNfmJvk=
X-JNJ: AAAAAAAB1fWiseW5axzk6vzsTQyeGDpJ3ZaLOw0va0vrpeNqq0wrICL57wHHsXyL+A4X9H
 kb7H/0GSGqz56L+2oWOMBzzCoxDVLVUmoPT5lI4WdXMqG4QiZIUdx2EoWJBHQyrwoKSufn
 EEJUlWdzS/luEz2ZN5Xj+F2Hsx9pbswEsthXlRVG5AXW+WrSY/7Kdg8aBRU4XB+ewAkeTC
 lXmTr5mx/NegHtlMcCW1e0zvyMYPWA2iGccu6cXywA63mJKFsJ/UmxUdZcMI8b72qzIZbJ
 etgUJT7Kc7uAWY1HqXw8DCFTOSMvCpg+5k3LujwW1XPxvoR1noH+SwWlc0sU9OiTcBvt5E
 rHaSw7ufXsukAGn5hdO7vFGu2MOEGB94kalaVGoYrtzdYlXUU7l9vn1acWVQumD6Ailf/9
 AJqlc4bfo2OHQFyCcRHKl1HEP5WIwGhCMb+/+HMOYZUK7kZCO11FTFpOxerfPlti4dJnK6
 PdBHbQ/9i+7o/1aUAJ7c5FfVPwsEHp+XwL+MApOAVPPRzRFZW5+h3AZV7NBtjHRXYJOXuo
 EPplB6SvDY/sqAiNtyu7JLEs1JJNy4VK6sjozYO32/R1rb9MY/PQTHOlxcCVLH8dJUHigR
 h5z022dqfOD6Phe4JBs0nqapoIUu3puuZI4lxbq1luZWnEHgdpIfoveu+wu71vhPnMdk7a
 vgGtNsu3VLWKtvIFe/O9LkMZlX/w9tGN3zf8conJ3Wb0HjCSUuyq5IcFj3UuWxYTumhOUz
 kv6sHQM3E1mamLc6y2G9SjpTscu78DUGNOeR5Ew/QXu3M6oXGSl0PzIMpeEjI2SA2idL1P
 xWRdtJKgmkE+RqA5PHksGZDDjzMHVpxyRwIKD28QEaxYcgFP0tKoW/pwKEBfJ8qbyLuG8f
 a7IEZVHLFwRKQMNpgcTOTK5BX3hA==
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261212_030017_700123_B33DB647 
X-CRM114-Status: GOOD (  10.62  )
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The five I2C controllers on J704 use AIC interrupts 1247 through
1251. The three controllers present on J813 and J815 use the same
numbers as their counterparts on J704.

If the PA Semi driver successfully requests one of the old interrupt
numbers, it waits for completions on an unrelated line. It falls back
to polling if the request fails. Use the numbers from the Apple device
tree before enabling the buses.

Fixes: e0856d119ac3 ("arm64: dts: apple: Add minimal t8142 (M5) device trees")
Signed-off-by: Ryan Murray <ryan@aurorasilicon.org>
---
 arch/arm64/boot/dts/apple/t8142.dtsi | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/arch/arm64/boot/dts/apple/t8142.dtsi b/arch/arm64/boot/dts/apple/t8142.dtsi
index a8003d144..eb0ffc6ea 100644
--- a/arch/arm64/boot/dts/apple/t8142.dtsi
+++ b/arch/arm64/boot/dts/apple/t8142.dtsi
@@ -391,7 +391,7 @@ i2c0: i2c@3a5010000 {
 			#address-cells = <0x1>;
 			clocks = <&clkref>;
 			interrupt-parent = <&aic>;
-			interrupts = <AIC_IRQ 1062 IRQ_TYPE_LEVEL_HIGH>;
+			interrupts = <AIC_IRQ 1247 IRQ_TYPE_LEVEL_HIGH>;
 			pinctrl-0 = <&i2c0_pins>;
 			pinctrl-names = "default";
 			power-domains = <&ps_i2c0>;
@@ -407,7 +407,7 @@ i2c1: i2c@3a5014000 {
 			#address-cells = <0x1>;
 			clocks = <&clkref>;
 			interrupt-parent = <&aic>;
-			interrupts = <AIC_IRQ 1063 IRQ_TYPE_LEVEL_HIGH>;
+			interrupts = <AIC_IRQ 1248 IRQ_TYPE_LEVEL_HIGH>;
 			pinctrl-0 = <&i2c1_pins>;
 			pinctrl-names = "default";
 			power-domains = <&ps_i2c1>;
@@ -423,7 +423,7 @@ i2c2: i2c@3a5018000 {
 			#address-cells = <0x1>;
 			clocks = <&clkref>;
 			interrupt-parent = <&aic>;
-			interrupts = <AIC_IRQ 1064 IRQ_TYPE_LEVEL_HIGH>;
+			interrupts = <AIC_IRQ 1249 IRQ_TYPE_LEVEL_HIGH>;
 			pinctrl-0 = <&i2c2_pins>;
 			pinctrl-names = "default";
 			power-domains = <&ps_i2c2>;
@@ -439,7 +439,7 @@ i2c3: i2c@3a501c000 {
 			#address-cells = <0x1>;
 			clocks = <&clkref>;
 			interrupt-parent = <&aic>;
-			interrupts = <AIC_IRQ 1065 IRQ_TYPE_LEVEL_HIGH>;
+			interrupts = <AIC_IRQ 1250 IRQ_TYPE_LEVEL_HIGH>;
 			pinctrl-0 = <&i2c3_pins>;
 			pinctrl-names = "default";
 			power-domains = <&ps_i2c3>;
@@ -455,7 +455,7 @@ i2c4: i2c@3a5020000 {
 			#address-cells = <0x1>;
 			clocks = <&clkref>;
 			interrupt-parent = <&aic>;
-			interrupts = <AIC_IRQ 1066 IRQ_TYPE_LEVEL_HIGH>;
+			interrupts = <AIC_IRQ 1251 IRQ_TYPE_LEVEL_HIGH>;
 			pinctrl-0 = <&i2c4_pins>;
 			pinctrl-names = "default";
 			power-domains = <&ps_i2c4>;

-- 
2.56.1


